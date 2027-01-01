//
//  CatalogProviding.swift
//  Accord
//
//  Created by Dayô Araújo on 17/10/26.
//

/// A source of the perfumes, olfactory families and notes shown by the app.
///
/// View models depend on this protocol instead of on global arrays. That makes them testable with a
/// fake catalog, and allows the data to come from a server. Every method is asynchronous and can fail
/// for that reason.
protocol CatalogProviding {

    /// Returns one page of the perfumes that satisfy a filter.
    ///
    /// - Parameters:
    ///   - filter: The rule perfumes must match.
    ///   - page: The number of the page. The first one is 0.
    func fetchPerfumes(matching filter: PerfumeFilter, page: Int) async throws -> PerfumePage

    /// Returns every olfactory family in the catalog.
    func fetchFamilies() async throws -> [Family]

    /// Returns every olfactory note in the catalog.
    func fetchNotes() async throws -> [NoteCard]
}
