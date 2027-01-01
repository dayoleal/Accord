//
//  SearchViewModel.swift
//  Accord
//
//  Created by Dayô Araújo on 17/10/26.
//

import Foundation

/// Provides the results of the search tab.
@MainActor
final class SearchViewModel: ObservableObject {

    /// The text typed in the search field. Bind it to `.searchable`.
    @Published var searchText: String = ""

    /// Perfumes whose name matches ``searchText``. Empty while the field is empty.
    @Published private(set) var results: [Card] = []

    /// Message to show when the search fails.
    @Published var errorMessage: String?

    private let catalog: CatalogProviding

    /// Creates the view model.
    ///
    /// - Parameter catalog: Where perfumes are searched.
    init(catalog: CatalogProviding) {
        self.catalog = catalog
    }

    /// Updates ``results``. Call it whenever ``searchText`` changes, and cancel the previous call.
    func search() async {
        guard !searchText.isEmpty else {
            results = []
            return
        }

        do {
            let page = try await catalog.fetchPerfumes(matching: .name(searchText), page: 0)
            try Task.checkCancellation()
            results = page.perfumes
        } catch is CancellationError {
            // The text changed, so a newer search is running.
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
