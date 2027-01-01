//
//  Family.swift
//  Accord
//
//  Created by Dayô Araújo on 16/07/25.
//

import CoreGraphics
import Foundation

/// An olfactory family, such as *Floral* or *Amadeirado*.
///
/// Families are displayed in the home carousel and are used to filter the perfume catalog
/// through ``PerfumeFilter/family(_:)``.
struct Family: Identifiable, Hashable {

    /// Identifier of the family in the API, such as `"floral"`. It never changes.
    var id: String

    /// Name of the *detailed* picture in the asset catalog (`.dy` suffix).
    var image: String

    /// Name displayed to the user.
    var name: String

    /// Name of the *symbol* picture (`.sy` suffix) in the asset catalog.
    var symbol: String

    /// Trailing padding, in points, used to position the title over the banner image.
    var trailing: CGFloat
}
