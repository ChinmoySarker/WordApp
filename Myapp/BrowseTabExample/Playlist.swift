//
//  Playlist.swift
//  Myapp
//
//  Created by Dey 2 on 29/7/25.
//

import Foundation
import SwiftUI
struct Playlist: Identifiable, Hashable {
    let id = UUID()
    let name: String
    var imafe: String = "music.note.list" // Fallback system image

    init(_ name: String, imafe: String = "music.note.list") {
        self.name = name
        self.imafe = imafe
    }

    func detailView() -> some View {
        Text("Playlist: \(name)")
    }
}

