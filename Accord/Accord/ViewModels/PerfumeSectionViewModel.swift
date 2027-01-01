//
//  PerfumeSectionViewModel.swift
//  Accord
//
//  Created by Dayô Araújo on 17/10/26.
//

import Foundation

/// Provides the perfumes shown in the grid of a family or note screen, one page at a time.
@MainActor
final class PerfumeSectionViewModel: ObservableObject {

    /// The perfumes loaded so far, in catalog order.
    @Published private(set) var perfumes: [Card] = []

    /// Message to show when a page cannot be loaded.
    @Published var errorMessage: String?

    private let filter: PerfumeFilter
    private let catalog: CatalogProviding

    /// The page to load next, or `nil` after the last one.
    private var nextPage: Int? = 0
    private var isLoading = false

    /// Creates the view model.
    ///
    /// - Parameters:
    ///   - filter: Which perfumes to show.
    ///   - catalog: Where perfumes come from.
    init(filter: PerfumeFilter, catalog: CatalogProviding) {
        self.filter = filter
        self.catalog = catalog
    }

    /// Loads the first page, unless it is already on screen.
    func load() async {
        guard perfumes.isEmpty else { return }
        await loadNextPage()
    }

    /// Loads the next page when the last perfume of the grid appears.
    ///
    /// - Parameter perfume: The perfume that appeared.
    func loadMore(after perfume: Card) async {
        guard perfume.id == perfumes.last?.id else { return }
        await loadNextPage()
    }

    private func loadNextPage() async {
        guard let page = nextPage, !isLoading else { return }
        isLoading = true
        defer { isLoading = false }

        do {
            let result = try await catalog.fetchPerfumes(matching: filter, page: page)
            perfumes += result.perfumes
            nextPage = result.hasMore ? page + 1 : nil
        } catch is CancellationError {
            // The user left the screen. The page loads when they come back.
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
