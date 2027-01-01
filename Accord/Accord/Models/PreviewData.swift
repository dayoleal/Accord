//
//  PreviewData.swift
//  Accord
//
//  Created by Dayô Araújo on 17/10/26.
//

import Foundation

/// Small, ready-to-use samples for SwiftUI previews and tests.
extension Card {

    /// A sample perfume.
    static let sample = Card(
        id: "serge-lutens-sarrasins",
        image: "serrasins",
        name: "Sarrasins",
        brand: "Serge Lutens",
        description: "Perfume que gira em torno de um jasmim denso e selvagem. As notas de couro e especiarias aparecem aos poucos, misturadas a um leve toque resinoso.",
        families: [.sample],
        top: [.sample],
        heart: [.sample],
        base: [.sample],
        width: 130,
        height: 200
    )
}

extension Family {

    /// A sample olfactory family.
    static let sample = Family(id: "fruity", image: "fruity.dy", name: "Frutado", symbol: "fruity.sy", trailing: 230)
}

extension NoteCard {

    /// A sample olfactory note.
    static let sample = NoteCard(id: "rose", image: "rose", name: "Rosa", width: 85, height: 85)
}
