//
//  AppCopyrightTests.swift
//  YouTubeWidgetAppTests
//

import XCTest
@testable import YouTubeWidgetApp

final class AppCopyrightTests: XCTestCase {
    func testNotice() {
        XCTAssertEqual(AppCopyright.notice, "© 2024 Takumi Muraishi")
    }

    func testAllRightsReserved() {
        XCTAssertEqual(AppCopyright.allRightsReserved, "© 2024 Takumi Muraishi. All rights reserved.")
    }

    /// 表示の年と名義が、リポジトリの LICENSE の 1 行目とそろっているか
    func testNoticeMatchesLicense() throws {
        let licenseURL = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .appendingPathComponent("LICENSE")
        let firstLine = try XCTUnwrap(
            try String(contentsOf: licenseURL, encoding: .utf8)
                .split(separator: "\n", omittingEmptySubsequences: false)
                .first
        )
        let expected = AppCopyright.notice.replacingOccurrences(of: "© ", with: "Copyright (c) ")
        XCTAssertTrue(firstLine.hasPrefix(expected), "LICENSE: \(firstLine)")
    }
}
