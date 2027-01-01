//
//  CatalogResponsesTests.swift
//  AccordTests
//
//  Created by Dayô Araújo on 01/01/27.
//

import XCTest
@testable import Accord

/// Checks the types against JSON copied from the API and shortened.
final class CatalogResponsesTests: XCTestCase {

    func testDecodesAPageOfPerfumes() throws {
        let page = try decode(PageResponse<PerfumeSummaryResponse>.self, from: """
        {
          "items": [
            {
              "slug": "dior-poison", "name": "Poison", "brand": {"slug": "dior", "name": "Dior"},
              "concentration": "eau-de-toilette", "releaseYear": 1985, "gender": "FEMALE",
              "imageUrl": "/media/perfumes/poison.jpg"
            },
            {
              "slug": "tokyomilk-tainted-love", "name": "Tainted Love",
              "brand": {"slug": "tokyomilk", "name": "TokyoMilk"},
              "concentration": null, "releaseYear": null, "gender": null, "imageUrl": null
            }
          ],
          "page": 0, "size": 2, "totalItems": 27, "totalPages": 14
        }
        """)

        XCTAssertEqual(page.items.map(\.name), ["Poison", "Tainted Love"])
        XCTAssertEqual(page.items.first?.gender, .female)
        XCTAssertNil(page.items.last?.imageUrl)
        XCTAssertEqual(page.totalPages, 14)
    }

    func testDecodesAPerfume() throws {
        let perfume = try decode(PerfumeDetailResponse.self, from: """
        {
          "slug": "dior-poison", "name": "Poison", "brand": {"slug": "dior", "name": "Dior"},
          "concentration": "eau-de-toilette", "releaseYear": 1985, "gender": "FEMALE", "countryCode": "FR",
          "description": {"en": "Coriander, then tuberose.", "pt": null},
          "families": [{"slug": "white-floral", "name": {"en": "White floral", "pt": "Floral branco"}}],
          "notes": {
            "top": [{"slug": "coriander", "name": {"en": "Coriander", "pt": "Coentro"}}],
            "heart": [{"slug": "tuberose", "name": {"en": "Tuberose", "pt": "Tuberosa"}}],
            "base": [{"slug": "opoponax", "name": {"en": "Opoponax", "pt": "Opopânace"}}],
            "unplaced": []
          },
          "image": {
            "url": "/media/perfumes/poison.jpg", "author": "Unknown", "license": "MIT, declared by the publisher",
            "sourceUrl": "https://huggingface.co/datasets/doevent/perfume"
          },
          "source": {
            "name": "Scento Perfume Database", "license": "CC BY 4.0",
            "url": "https://github.com/Scento-com/perfume-dataset", "perfumeUrl": null
          }
        }
        """)

        XCTAssertNil(perfume.description.pt)
        XCTAssertEqual(perfume.families.first?.name.pt, "Floral branco")
        XCTAssertEqual(perfume.notes.top.map(\.slug), ["coriander"])
        XCTAssertEqual(perfume.notes.base.map(\.slug), ["opoponax"])
        XCTAssertEqual(perfume.image?.url, "/media/perfumes/poison.jpg")
        XCTAssertEqual(perfume.source.license, "CC BY 4.0")
    }

    func testDecodesNotesByGroup() throws {
        let groups = try decode([NoteGroupResponse].self, from: """
        [
          {
            "slug": "amber", "name": {"en": "Amber", "pt": "Âmbar"},
            "notes": [{"slug": "ambergris", "name": {"en": "Ambergris", "pt": "Âmbar gris"}, "perfumeCount": 982}]
          }
        ]
        """)

        XCTAssertEqual(groups.first?.notes.first?.perfumeCount, 982)
    }

    private func decode<Response: Decodable>(_ type: Response.Type, from json: String) throws -> Response {
        try JSONDecoder().decode(type, from: Data(json.utf8))
    }
}
