//
//  Card.swift
//  Accord
//
//  Created by Dayô Araújo on 14/07/25.
//

import CoreGraphics
import Foundation

/// A perfume available in the Accord catalog.
///
/// `Card` is the main domain model of the app. It is a plain value type that knows nothing about
/// SwiftUI, so it can be created freely in unit tests and previews.
///
/// - SeeAlso: ``CatalogProviding`` to learn how cards are loaded.
struct Card: Identifiable, Hashable {

    /// Identifier of the perfume in the API, such as `"dior-poison"`. It never changes.
    var id: String

    /// Name of the bottle image in the asset catalog.
    var image: String

    /// Commercial name of the perfume, displayed in lists and in the detail screen.
    var name: String

    /// Brand (house) that created the perfume.
    var brand: String

    /// Free text that describes the scent. Written in Brazilian Portuguese.
    var description: String

    /// The olfactory families that define this perfume.
    var families: [Family]

    /// The top (first impression) notes.
    var top: [NoteCard]

    /// The heart notes.
    var heart: [NoteCard]

    /// The base notes.
    var base: [NoteCard]

    /// Width, in points, used to draw the bottle image.
    var width: CGFloat

    /// Height, in points, used to draw the bottle image.
    var height: CGFloat
}

extension Card {

    /// Every note of the perfume, in pyramid order: top, heart and base.
    var allNotes: [NoteCard] {
        top + heart + base
    }

    /// Checks whether the perfume has a given note in any level of its pyramid.
    ///
    /// - Parameter id: The identifier of the note (for example `"rose"`).
    func hasNote(_ id: NoteCard.ID) -> Bool {
        allNotes.contains { $0.id == id }
    }

    /// Checks whether the perfume belongs to a given olfactory family.
    ///
    /// - Parameter id: The identifier of the family (for example `"floral"`).
    func hasFamily(_ id: Family.ID) -> Bool {
        families.contains { $0.id == id }
    }
}
