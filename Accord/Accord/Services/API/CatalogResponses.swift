//
//  CatalogResponses.swift
//  Accord
//
//  Created by Dayô Araújo on 01/01/27.
//

import Foundation

// The JSON of the catalog endpoints. These types only mirror the API: screens use the types in Models.

/// One page of a list.
struct PageResponse<Item: Decodable>: Decodable {
    let items: [Item]

    /// The number of this page. The first one is 0.
    let page: Int

    let size: Int
    let totalItems: Int
    let totalPages: Int
}

/// The same text in two languages. Either can be missing.
struct LocalizedTextResponse: Decodable, Equatable {
    let en: String?
    let pt: String?
}

struct BrandResponse: Decodable, Equatable {
    let slug: String
    let name: String
}

enum GenderResponse: String, Decodable {
    case female = "FEMALE"
    case male = "MALE"
    case unisex = "UNISEX"
}

/// A perfume in a list.
struct PerfumeSummaryResponse: Decodable, Equatable {
    let slug: String
    let name: String
    let brand: BrandResponse
    let concentration: String?
    let releaseYear: Int?
    let gender: GenderResponse?

    /// The path of the photo on the server, such as `/media/perfumes/poison.jpg`.
    let imageUrl: String?
}

/// Everything about one perfume.
struct PerfumeDetailResponse: Decodable, Equatable {

    /// The scent pyramid. Notes without a known layer are in `unplaced`.
    struct Notes: Decodable, Equatable {
        let top: [CatalogItemResponse]
        let heart: [CatalogItemResponse]
        let base: [CatalogItemResponse]
        let unplaced: [CatalogItemResponse]
    }

    struct Image: Decodable, Equatable {
        let url: String
        let author: String?
        let license: String?
        let sourceUrl: String?
    }

    /// Where the data comes from.
    struct Source: Decodable, Equatable {
        let name: String
        let license: String?
        let url: String?
        let perfumeUrl: String?
    }

    let slug: String
    let name: String
    let brand: BrandResponse
    let concentration: String?
    let releaseYear: Int?
    let gender: GenderResponse?
    let countryCode: String?
    let description: LocalizedTextResponse
    let families: [CatalogItemResponse]
    let notes: Notes
    let image: Image?
    let source: Source
}

/// A family or note of a perfume.
struct CatalogItemResponse: Decodable, Equatable {
    let slug: String
    let name: LocalizedTextResponse
}

/// A family or note that can be used as a filter.
struct FilterOptionResponse: Decodable, Equatable {
    let slug: String
    let name: LocalizedTextResponse
    let perfumeCount: Int
}

/// A group of similar notes, such as fruits.
struct NoteGroupResponse: Decodable, Equatable {
    let slug: String
    let name: LocalizedTextResponse
    let notes: [FilterOptionResponse]
}
