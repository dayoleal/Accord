//
//  PerfumeSectionViewModelTests.swift
//  AccordTests
//
//  Created by Dayô Araújo on 17/10/26.
//

import XCTest
@testable import Accord

final class PerfumeSectionViewModelTests: XCTestCase {

    private let catalog = FakeCatalog(perfumes: [
        Fixtures.card(name: "A", families: ["floral"], top: ["rose"], heart: [], base: []),
        Fixtures.card(name: "B", families: ["woody"], top: [], heart: ["musk"], base: []),
        Fixtures.card(name: "C", families: ["floral", "woody"], top: [], heart: [], base: ["rose"])
    ])

    func testFiltersByFamily() {
        let sut = PerfumeSectionViewModel(filter: .family("floral"), catalog: catalog)

        XCTAssertEqual(sut.perfumes.map(\.name), ["A", "C"])
    }

    func testFiltersByNote() {
        let sut = PerfumeSectionViewModel(filter: .note("rose"), catalog: catalog)

        XCTAssertEqual(sut.perfumes.map(\.name), ["A", "C"])
    }

    func testAllReturnsEverything() {
        let sut = PerfumeSectionViewModel(filter: .all, catalog: catalog)

        XCTAssertEqual(sut.perfumes.count, 3)
    }
}
