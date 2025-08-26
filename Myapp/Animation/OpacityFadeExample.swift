//
//  OpacityFadeExample.swift
//  Myapp
//
//  Created by Dey 2 on 31/7/25.
//

import Foundation
import SwiftUI

public struct OpacityFadeExample: View {
    @State private var isVisible = false
    public var body: some View {
        VStack{
            
            Text("Hello, swiftUI!")
                .font(.largeTitle)
                .opacity(isVisible ? 1 : 0)
            
            Button("Fade"){
                withAnimation{
                    isVisible.toggle()
                }
            }
        }
    }
}
#Preview {
    OpacityFadeExample()
}
