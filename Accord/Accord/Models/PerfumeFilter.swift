//
//  PerfumeFilter.swift
//  Accord
//
//  Created by Dayô Araújo on 17/10/26.
//

import Foundation

/// A rule used to narrow down the perfumes shown to the user.
///
/// The filter replaces the "empty string means *no filter*" convention used by the previous
/// implementation with an explicit, type-safe description of what is being filtered.
///
/// ```swift
/// let floral = PerfumeFilter.family("floral")
/// let withRose = catalog.perfumes.filter(floral.matches)
/// ```
enum PerfumeFilter: Equatable {

    /// Matches every perfume.
    case all

    /// Matches perfumes that contain the given note at any level of the pyramid.
    case note(NoteCard.ID)

    /// Matches perfumes that belong to the given olfactory family.
    case family(Family.ID)

    /// Matches perfumes whose name contains the given text, ignoring case and diacritics.
    case name(String)

    /// Evaluates the filter against a perfume.
    ///
    /// - Parameter card: The perfume to be evaluated.
    /// - Returns: `true` when the perfume satisfies the filter.
    func matches(_ card: Card) -> Bool {
        switch self {
        case .all:
            return true
        case .note(let id):
            return card.hasNote(id)
        case .family(let id):
            return card.hasFamily(id)
        case .name(let text):
            return card.name.localizedStandardContains(text)
        }
    }
}
