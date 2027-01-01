//
//  StaticCatalogTests.swift
//  AccordTests
//
//  Created by Dayô Araújo on 17/10/26.
//

import UIKit
import XCTest
@testable import Accord

final class StaticCatalogTests: XCTestCase {

    private let catalog = StaticCatalog()

    // MARK: Filtering and pages

    func testFilterByFamilyOnlyReturnsPerfumesOfThatFamily() async throws {
        let result = try await catalog.fetchPerfumes(matching: .family("woody"), page: 0).perfumes

        XCTAssertFalse(result.isEmpty)
        XCTAssertTrue(result.allSatisfy { $0.hasFamily("woody") })
    }

    func testSearchesByPartOfTheName() async throws {
        let result = try await catalog.fetchPerfumes(matching: .name("poi"), page: 0)

        XCTAssertEqual(result.perfumes.map(\.name), ["Poison"])
    }

    func testSplitsPerfumesIntoPages() async throws {
        let perfumes = ["A", "B", "C"].map { Fixtures.card(name: $0) }
        let catalog = StaticCatalog(perfumes: perfumes, pageSize: 2)

        let first = try await catalog.fetchPerfumes(matching: .all, page: 0)
        let second = try await catalog.fetchPerfumes(matching: .all, page: 1)
        let third = try await catalog.fetchPerfumes(matching: .all, page: 2)

        XCTAssertEqual(first, PerfumePage(perfumes: Array(perfumes[0...1]), hasMore: true))
        XCTAssertEqual(second, PerfumePage(perfumes: [perfumes[2]], hasMore: false))
        XCTAssertEqual(third, PerfumePage(perfumes: [], hasMore: false))
    }

    // MARK: Data integrity

    func testCatalogIsNotEmpty() {
        XCTAssertFalse(catalog.perfumes.isEmpty)
        XCTAssertFalse(catalog.families.isEmpty)
        XCTAssertFalse(catalog.notes.isEmpty)
    }

    func testIdentifiersAreUnique() {
        for ids in [catalog.perfumes.map(\.id), catalog.families.map(\.id), catalog.notes.map(\.id)] {
            XCTAssertEqual(Set(ids).count, ids.count)
        }
    }

    func testEveryFamilyAndNoteOfAPerfumeIsInTheCatalog() {
        for perfume in catalog.perfumes {
            XCTAssertTrue(perfume.families.allSatisfy(catalog.families.contains), perfume.name)
            XCTAssertTrue(perfume.allNotes.allSatisfy(catalog.notes.contains), perfume.name)
        }
    }

    func testEveryReferencedImageExistsInTheAssetCatalog() {
        let bundle = Bundle(for: PersistenceController.self)

        var imageNames = Set<String>()
        for perfume in catalog.perfumes {
            imageNames.insert(perfume.image)
        }
        for family in catalog.families {
            imageNames.insert(family.image)
            imageNames.insert(family.symbol)
        }
        for note in catalog.notes {
            imageNames.insert(note.image)
        }

        for name in imageNames.sorted() {
            XCTAssertNotNil(UIImage(named: name, in: bundle, compatibleWith: nil), "Missing image asset: \(name)")
        }
    }
}
