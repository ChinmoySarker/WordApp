//
//  SlideToogleExample.swift
//  Myapp
//
//  Created by Dey 2 on 31/7/25.
//

import Foundation
import SwiftUI
struct SlideToogleExample: View {
    @State var show = false
    var body: some View {
        VStack {
            if show{
                Rectangle().fill().frame(width:100,height: 100)
                    .transition(.move(edge: .leading))
            }
            Button("Toogle"){
                withAnimation(.easeInOut(duration: 0.5)){
                    show.toggle()
                }
            }
        }
    }
}
#Preview {
    SlideToogleExample()
}
