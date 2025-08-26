//
//  GameData.swift
//  Myapp
//
//  Created by Dey 2 on 24/8/25.
//

import Foundation
import SwiftUI

class GameData: ObservableObject {
    @AppStorage("coins") var coins: Int = 0
    @AppStorage("currentLevelIndex") var currentLevelIndex: Int = 0
}
