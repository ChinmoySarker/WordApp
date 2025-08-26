//
//  ScaleRotateExample.swift
//  Myapp
//
//  Created by Dey 2 on 31/7/25.
//

import Foundation
import SwiftUI

struct ScaleRotateExample: View {
    @State var inAnimation = false
    var body: some View {
        VStack{
            
            Image(systemName: "star.fill")
                .font(.system(size:80))
                .frame(width: 200, height: 200)
                .rotationEffect(.degrees(inAnimation ? 360 : 0))
                .scaleEffect(inAnimation ? 2 : 1)
                .animation(.spring(),value: inAnimation)
            
                
            
            Button("Animate"){
                withAnimation{
                    inAnimation.toggle()
                }
            }
        }
    }
}
#Preview {
    ScaleRotateExample()
}
