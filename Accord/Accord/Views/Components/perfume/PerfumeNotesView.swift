//
//  PerfumeNotesView.swift
//  Accord
//
//  Created by Dayô Araújo on 15/07/25.
//

import SwiftUI

/// The olfactory pyramid of a perfume: top, heart and base notes.
struct PerfumeNotesView: View {

    /// The perfume whose notes are displayed.
    var perfume: Card

    var body: some View {
        VStack(alignment: .leading, spacing: 40) {
            HStack(spacing: 50) {
                Text("Topo:")
                ForEach(perfume.top) { note in
                    Image(note.image)
                        .resizable()
                        .frame(width: 90, height: 90)
                }
            }

            HStack(spacing: 50) {
                Text("Meio:")
                ForEach(perfume.heart) { note in
                    Image(note.image)
                        .resizable()
                        .frame(width: 90, height: 90)
                }
            }

            HStack(spacing: 50) {
                Text("Base:")
                ForEach(perfume.base) { note in
                    Image(note.image)
                        .resizable()
                        .frame(width: 90, height: 90)
                }
            }
        }
        .fontWeight(.bold)
        .font(.title3)
    }
}

#Preview {
    PerfumeNotesView(perfume: .sample)
        .padding()
        .background(Color(.deepPurple))
        .foregroundStyle(.white)
}
