//
//  PerfumeFilterTests.swift
//  AccordTests
//
//  Created by Dayô Araújo on 17/10/26.
//

import XCTest
@testable import Accord

final class PerfumeFilterTests: XCTestCase {

    private let floralRose = Fixtures.card(name: "A", families: ["floral"], top: ["rose"], heart: [], base: [])
    private let woodyMusk = Fixtures.card(name: "B", families: ["woody"], top: [], heart: ["musk"], base: [])

    func testAllMatchesEverything() {
        XCTAssertTrue(PerfumeFilter.all.matches(floralRose))
        XCTAssertTrue(PerfumeFilter.all.matches(woodyMusk))
    }

    func testNoteFilter() {
        XCTAssertTrue(PerfumeFilter.note("rose").matches(floralRose))
        XCTAssertFalse(PerfumeFilter.note("rose").matches(woodyMusk))
        XCTAssertTrue(PerfumeFilter.note("musk").matches(woodyMusk))
    }

    func testFamilyFilter() {
        XCTAssertTrue(PerfumeFilter.family("floral").matches(floralRose))
        XCTAssertFalse(PerfumeFilter.family("floral").matches(woodyMusk))
    }

    func testNameFilterIgnoresCaseAndDiacritics() {
        let perfume = Fixtures.card(name: "Âmbar Noir")

        XCTAssertTrue(PerfumeFilter.name("ambar").matches(perfume))
        XCTAssertFalse(PerfumeFilter.name("rosa").matches(perfume))
    }

    func testEmptyNoteOrFamilyMatchesNothing() {
        // The old implementation used "" to mean "no filter"; now it is just a value that matches nothing.
        XCTAssertFalse(PerfumeFilter.note("").matches(floralRose))
        XCTAssertFalse(PerfumeFilter.family("").matches(floralRose))
    }
}
