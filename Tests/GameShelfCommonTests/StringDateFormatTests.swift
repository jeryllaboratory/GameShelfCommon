// StringDateFormatTests.swift
// GameShelfCommon
//
// Created by Jery I D Lenas on 08/06/26.
// Copyright © 2026 JERYL.ID All rights reserved.
//

@testable import GameShelfCommon
import XCTest

final class StringDateFormatTests: XCTestCase {

    func testToDisplayDateWithValidInputReturnsFormattedUppercaseDate() {
        XCTAssertEqual("2013-09-17".toDisplayDate(), "SEP 17 2013")
    }

    func testToMonthDayDisplayDateWithValidInputReturnsFormattedUppercaseDate() {
        XCTAssertEqual("2013-09-17".toMonthDayDisplayDate(), "SEP 17")
    }

    func testToDisplayDateWithInvalidInputReturnsNil() {
        XCTAssertNil("invalid-date".toDisplayDate())
    }
}
