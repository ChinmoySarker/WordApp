//
//  AnimationView.swift
//  Myapp
//
//  Created by Dey 2 on 30/7/25.
//

import Foundation
import SwiftUI

struct AnimationView: View {
    @State private var isScaled: Bool = false
    @State private var showBox: Bool = false
    @State private var offset: CGFloat = 0
    
    var body: some View{
        VStack{
            if showBox{
                Rectangle().fill(Color.blue)
                    .frame(width: 200, height: 200)
                    .tracking(10)
            }
            Button("Toggole"){
                withAnimation{showBox.toggle()}}
            Circle()
                .frame(width: isScaled ? 200 : 100, height: isScaled ? 200 : 100)
                .foregroundColor(.purple)
                .animation(.easeOut,value: isScaled)
                
            Button("Scale"){
                isScaled.toggle()
            
            }
        }
        VStack{
            Rectangle()
                .frame(width: 100,height: 100)
                .offset(x: offset)
            HStack{
                Button("Move Right"){
                    withAnimation(.spring()){
                        offset+=50
                    }
                }
                Button("Move Left"){
                    withAnimation(.spring()){
                        offset-=50
                    }
                }
            }
        }
    }
}
#Preview {
    AnimationView()
}
