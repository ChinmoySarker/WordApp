//
//  ColorMoveExample.swift
//  Myapp
//
//  Created by Dey 2 on 31/7/25.
//

import Foundation
import SwiftUI

struct ColorMoveExample: View {
    @State var myMove = false
    var body: some View {
        VStack{
            Circle()
                .fill(myMove ? .red : .green)
                .frame(width: 100, height: 100)
                .offset(x: myMove ? 100 : 0 , y: myMove ? 00 : 150)
               
            
            Button("Move and change color"){
                withAnimation{myMove.toggle()}
            }
        }
    }
}
#Preview {
    ColorMoveExample()
}
