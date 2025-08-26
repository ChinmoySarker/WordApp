//
//  MusicTab.swift
//  Myapp
//
//  Created by Dey 2 on 29/7/25.
//

import SwiftUI
import Foundation

enum MusicTab: Hashable {
    case listenNow
    case radio
    case search
    case browse
    case library(MusicLibraryTab)
    case playlists(Playlist)
    
    var showInBrowseTab: Bool {
        switch self {
        case .library, .playlists:
            return true
        default:
            return false
        }
    }
    
    func detail() -> some View {
        switch self {
        case .listenNow:
            return AnyView(Text("Listen Now Detail"))
        case .radio:
            return AnyView(Text("Radio Detail"))
        case .search:
            return AnyView(Text("Search Detail"))
        case .browse:
            return AnyView(Text("Browse Detail"))
        case .library(let tab):
            return AnyView(Text("Library Detail: \(tab.rawValue)"))
        case .playlists(let playlist):
            return AnyView(playlist.detailView())
        }
    }
}


