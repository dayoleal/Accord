//
//  PerfumeSectionViewModelTests.swift
//  AccordTests
//
//  Created by Dayô Araújo on 17/10/26.
//

import XCTest
@testable import Accord

@MainActor
final class PerfumeSectionViewModelTests: XCTestCase {

    private let catalog = FakeCatalog(perfumes: [
        Fixtures.card(name: "A", families: ["floral"], top: ["rose"], heart: [], base: []),
        Fixtures.card(name: "B", families: ["woody"], top: [], heart: ["musk"], base: []),
        Fixtures.card(name: "C", families: ["floral", "woody"], top: [], heart: [], base: ["rose"])
    ])

    func testFiltersByFamily() async {
        let sut = PerfumeSectionViewModel(filter: .family("floral"), catalog: catalog)

        await sut.load()

        XCTAssertEqual(sut.perfumes.map(\.name), ["A", "C"])
    }

    func testFiltersByNote() async {
        let sut = PerfumeSectionViewModel(filter: .note("rose"), catalog: catalog)

        await sut.load()

        XCTAssertEqual(sut.perfumes.map(\.name), ["A", "C"])
    }

    func testLoadsTheNextPageOnlyAfterTheLastPerfume() async {
        var catalog = catalog
        catalog.pageSize = 2
        let sut = PerfumeSectionViewModel(filter: .all, catalog: catalog)
        await sut.load()
        XCTAssertEqual(sut.perfumes.map(\.name), ["A", "B"])

        await sut.loadMore(after: sut.perfumes[0])
        XCTAssertEqual(sut.perfumes.map(\.name), ["A", "B"])

        await sut.loadMore(after: sut.perfumes[1])
        XCTAssertEqual(sut.perfumes.map(\.name), ["A", "B", "C"])

        await sut.loadMore(after: sut.perfumes[2])
        XCTAssertEqual(sut.perfumes.map(\.name), ["A", "B", "C"])
    }

    func testComingBackToTheScreenDoesNotLoadAgain() async {
        let sut = PerfumeSectionViewModel(filter: .all, catalog: catalog)

        await sut.load()
        await sut.load()

        XCTAssertEqual(sut.perfumes.count, 3)
    }

    func testFailureShowsAMessage() async {
        let sut = PerfumeSectionViewModel(filter: .all, catalog: FakeCatalog(error: APIError.timedOut))

        await sut.load()

        XCTAssertEqual(sut.errorMessage, APIError.timedOut.errorDescription)
    }
}
