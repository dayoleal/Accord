//
//  NoteCard.swift
//  Accord
//
//  Created by Dayô Araújo on 14/07/25.
//

import CoreGraphics
import Foundation

/// An olfactory note, such as *Rosa* or *Baunilha*.
///
/// Notes are displayed in the home list and are used to filter the perfume catalog
/// through ``PerfumeFilter/note(_:)``.
struct NoteCard: Identifiable, Hashable {

    /// Identifier of the note in the API, such as `"rose"`. It never changes.
    var id: String

    /// Name of the picture in the asset catalog.
    var image: String

    /// Name displayed to the user.
    var name: String

    /// Width, in points, used to draw the picture.
    var width: CGFloat

    /// Height, in points, used to draw the picture.
    var height: CGFloat
}
