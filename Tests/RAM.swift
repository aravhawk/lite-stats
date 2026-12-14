//
//  RAM.swift
//  Tests
//
//  Created by Serhiy Mytrovtsiy on 16/04/2022.
//  Using Swift 5.0.
//  Running on macOS 10.15.
//
//  Copyright © 2022 Serhiy Mytrovtsiy. All rights reserved.
//

import XCTest
@testable import Kit

class RAM: XCTestCase {
    func testProcessSampler_cpuUsagePercent() throws {
        XCTAssertEqual(ProcessSampler.cpuUsagePercent(current: 2_000_000_000, previous: 1_000_000_000, elapsed: 1), 100)
        XCTAssertEqual(ProcessSampler.cpuUsagePercent(current: 1_500_000_000, previous: 1_000_000_000, elapsed: 2), 25)
        XCTAssertEqual(ProcessSampler.cpuUsagePercent(current: 1_000_000_000, previous: 1_000_000_000, elapsed: 1), 0)
        XCTAssertEqual(ProcessSampler.cpuUsagePercent(current: 2_000_000_000, previous: 1_000_000_000, elapsed: 0), 0)
    }

    func testProcessSampler_bytesPerSecond() throws {
        XCTAssertEqual(ProcessSampler.bytesPerSecond(current: 4_000, previous: 1_000, elapsed: 3), 1_000)
        XCTAssertEqual(ProcessSampler.bytesPerSecond(current: 1_000, previous: 1_000, elapsed: 3), 0)
        XCTAssertEqual(ProcessSampler.bytesPerSecond(current: 1_000, previous: 2_000, elapsed: 3), 0)
        XCTAssertEqual(ProcessSampler.bytesPerSecond(current: 4_000, previous: 1_000, elapsed: 0), 0)
        XCTAssertEqual(ProcessSampler.bytesPerSecond(current: UInt64.max, previous: 0, elapsed: 1e-12), Int.max)
        XCTAssertEqual(ProcessSampler.bytesPerSecond(current: 1_000_000_000_000, previous: 0, elapsed: 1e-300), Int.max)
    }

    func testUnits_getReadableSpeed() throws {
        XCTAssertEqual(Units(bytes: -5).getReadableSpeed(), "0 KB/s")
        XCTAssertEqual(Units(bytes: 999).getReadableSpeed(), "0 KB/s")
        XCTAssertEqual(Units(bytes: 1_000).getReadableSpeed(), "1 KB/s")
        XCTAssertEqual(Units(bytes: 999_499).getReadableSpeed(), "999 KB/s")
        XCTAssertEqual(Units(bytes: 999_999).getReadableSpeed(), "1.0 MB/s")
        XCTAssertEqual(Units(bytes: 99_949_999).getReadableSpeed(), "99.9 MB/s")
        XCTAssertEqual(Units(bytes: 99_999_999).getReadableSpeed(), "100 MB/s")
        XCTAssertEqual(Units(bytes: 999_999_999).getReadableSpeed(), "1.0 GB/s")
        XCTAssertEqual(Units(bytes: 999).getReadableSpeed(base: .bit), "8 Kb/s")
        XCTAssertEqual(Units(bytes: 125_000_000).getReadableSpeed(base: .bit), "1.0 Gb/s")
        XCTAssertEqual(Units(bytes: Int64.max).getReadableSpeed(base: .bit, omitUnits: true), String(format: "%.1f", Double(Int64.max) / 1e9 * 8))
    }

    func testDiskSize_getReadableMemory() throws {
        XCTAssertEqual(DiskSize(-5_000_000_000).getReadableMemory(), "0 KB")
        XCTAssertEqual(DiskSize(999).getReadableMemory(), "0 KB")
        XCTAssertEqual(DiskSize(999_499).getReadableMemory(), "999 KB")
        XCTAssertEqual(DiskSize(999_999).getReadableMemory(), "1 MB")
        XCTAssertEqual(DiskSize(999_999_999).getReadableMemory(), "1.0 GB")
        XCTAssertEqual(DiskSize(250_000_000_000).getReadableMemory(), "250.0 GB")
        XCTAssertEqual(DiskSize(999_999_999_999).getReadableMemory(), "1.0 TB")
        XCTAssertEqual(DiskSize(2_000_000_000_000).getReadableMemory(), "2.0 TB")
    }
}
