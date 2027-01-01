//
//  HomeViewModel.swift
//  Accord
//
//  Created by Dayô Araújo on 17/10/26.
//

import Foundation

/// Provides the content of the home tab: perfumes, olfactory families and notes.
@MainActor
final class HomeViewModel: ObservableObject {

    /// Perfumes shown in the first carousel.
    @Published private(set) var perfumes: [Card] = []

    /// Olfactory families shown in the 3D carousel.
    @Published private(set) var families: [Family] = []

    /// Olfactory notes shown in the last list.
    @Published private(set) var notes: [NoteCard] = []

    /// Message to show when the content cannot be loaded.
    @Published var errorMessage: String?

    private let catalog: CatalogProviding
    private let notifications: NotificationScheduling

    /// Creates the view model.
    ///
    /// - Parameters:
    ///   - catalog: Where the home content comes from.
    ///   - notifications: Used to ask for the notification permission.
    init(catalog: CatalogProviding, notifications: NotificationScheduling) {
        self.catalog = catalog
        self.notifications = notifications
    }

    /// Loads the content, unless it is already on screen.
    func load() async {
        guard perfumes.isEmpty else { return }

        do {
            async let firstPage = catalog.fetchPerfumes(matching: .all, page: 0)
            async let families = catalog.fetchFamilies()
            async let notes = catalog.fetchNotes()
            (self.perfumes, self.families, self.notes) = try await (firstPage.perfumes, families, notes)
        } catch is CancellationError {
            // The user left the screen. The content loads when they come back.
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    /// Asks the user for permission to send notifications.
    ///
    /// The system only shows the alert the first time; later calls return immediately.
    func requestNotificationPermission() async {
        await notifications.requestAuthorization()
    }
}
