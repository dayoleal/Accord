//
//  SearchViewModelTests.swift
//  AccordTests
//
//  Created by Dayô Araújo on 17/10/26.
//

import XCTest
@testable import Accord

@MainActor
final class SearchViewModelTests: XCTestCase {

    private let catalog = FakeCatalog(perfumes: [
        Fixtures.card(name: "Poison"),
        Fixtures.card(name: "Plum de Velours"),
        Fixtures.card(name: "Feerie")
    ])

    func testHasNoResultsWhileTheFieldIsEmpty() async {
        let sut = SearchViewModel(catalog: catalog)

        await sut.search()

        XCTAssertTrue(sut.results.isEmpty)
    }

    func testResultsFollowTheSearchText() async {
        let sut = SearchViewModel(catalog: catalog)

        sut.searchText = "p"
        await sut.search()
        XCTAssertEqual(sut.results.map(\.name), ["Poison", "Plum de Velours"])

        sut.searchText = "poison"
        await sut.search()
        XCTAssertEqual(sut.results.map(\.name), ["Poison"])
    }

    func testNoMatchGivesNoResults() async {
        let sut = SearchViewModel(catalog: catalog)

        sut.searchText = "xyz"
        await sut.search()

        XCTAssertTrue(sut.results.isEmpty)
    }

    func testClearingTheFieldClearsTheResults() async {
        let sut = SearchViewModel(catalog: catalog)
        sut.searchText = "poison"
        await sut.search()

        sut.searchText = ""
        await sut.search()

        XCTAssertTrue(sut.results.isEmpty)
    }

    func testFailureShowsAMessage() async {
        let sut = SearchViewModel(catalog: FakeCatalog(error: APIError.unreachable))

        sut.searchText = "poison"
        await sut.search()

        XCTAssertEqual(sut.errorMessage, APIError.unreachable.errorDescription)
    }
}
