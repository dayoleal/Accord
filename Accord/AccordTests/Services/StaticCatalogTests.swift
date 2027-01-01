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

    // MARK: Searching and filtering

    func testSearchWithEmptyTextReturnsNothing() {
        XCTAssertTrue(catalog.searchPerfumes(named: "").isEmpty)
    }

    func testSearchMatchesByNamePartIgnoringCase() {
        let names = catalog.searchPerfumes(named: "poi").map(\.name)

        XCTAssertEqual(names, ["Poison"])
    }

    func testSearchIgnoresDiacriticsAndCase() {
        let fake = FakeCatalog(perfumes: [Fixtures.card(name: "Âmbar Noir")])

        XCTAssertEqual(fake.searchPerfumes(named: "ambar").count, 1)
    }

    func testSearchWithoutMatchReturnsNothing() {
        XCTAssertTrue(catalog.searchPerfumes(named: "zzzz").isEmpty)
    }

    func testFilterByFamilyOnlyReturnsPerfumesOfThatFamily() {
        let result = catalog.filteredPerfumes(by: .family("woody"))

        XCTAssertFalse(result.isEmpty)
        XCTAssertTrue(result.allSatisfy { $0.hasFamily("woody") })
    }

    func testFilterByNoteOnlyReturnsPerfumesWithThatNote() {
        let result = catalog.filteredPerfumes(by: .note("wood"))

        XCTAssertFalse(result.isEmpty)
        XCTAssertTrue(result.allSatisfy { $0.hasNote("wood") })
    }

    func testFilterAllReturnsTheWholeCatalog() {
        XCTAssertEqual(catalog.filteredPerfumes(by: .all), catalog.perfumes)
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
