//
//  PerfumeSection.swift
//  Accord
//
//  Created by Dayô Araújo on 16/07/25.
//

import SwiftUI

/// A two-column grid of perfume cards.
struct PerfumeSection: View {

    @StateObject private var viewModel: PerfumeSectionViewModel

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    /// Creates the grid.
    ///
    /// - Parameter viewModel: Loads the perfumes to display.
    init(viewModel: PerfumeSectionViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        LazyVGrid(columns: columns, spacing: -50) {
            ForEach(viewModel.perfumes) { card in
                CardView(card: card)
                    .task {
                        await viewModel.loadMore(after: card)
                    }
            }
        }
        .padding(EdgeInsets(top: 0, leading: 15, bottom: 100, trailing: 15))
        .task {
            await viewModel.load()
        }
        .errorAlert(message: $viewModel.errorMessage)
    }
}

#Preview {
    PerfumeSection(viewModel: AppDependencies.preview.makePerfumeSectionViewModel(filter: .family("fruity")))
}
