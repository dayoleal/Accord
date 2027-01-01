//
//  PerfumePage.swift
//  Accord
//
//  Created by Dayô Araújo on 01/01/27.
//

/// One part of a long list of perfumes.
struct PerfumePage: Equatable {

    /// The perfumes of this page, in catalog order.
    var perfumes: [Card]

    /// `true` if there is another page after this one.
    var hasMore: Bool
}
