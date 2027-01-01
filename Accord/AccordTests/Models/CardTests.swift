//
//  CardTests.swift
//  AccordTests
//
//  Created by Dayô Araújo on 17/10/26.
//

import XCTest
@testable import Accord

final class CardTests: XCTestCase {

    func testAllNotesKeepsPyramidOrder() {
        let card = Fixtures.card(top: ["rose", "orchid"], heart: ["musk"], base: ["amber"])

        XCTAssertEqual(card.allNotes.map(\.id), ["rose", "orchid", "musk", "amber"])
    }

    func testHasNoteLooksAtEveryLevel() {
        let card = Fixtures.card(top: ["rose"], heart: ["musk"], base: ["amber"])

        XCTAssertTrue(card.hasNote("rose"))
        XCTAssertTrue(card.hasNote("musk"))
        XCTAssertTrue(card.hasNote("amber"))
        XCTAssertFalse(card.hasNote("peach"))
    }

    func testHasFamily() {
        let card = Fixtures.card(families: ["floral", "woody"])

        XCTAssertTrue(card.hasFamily("floral"))
        XCTAssertFalse(card.hasFamily("citric"))
    }
}
