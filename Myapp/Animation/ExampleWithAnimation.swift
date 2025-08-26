//
//  ExampleWithAnimation.swift
//  Myapp
//
//  Created by Dey 2 on 31/7/25.
//

import SwiftUI
struct ExampleWithAnimation: View {
    @State var showDetails : Bool = false
    @State var showSomethings : Bool = false
    var body : some View {
        VStack{
            if showDetails{
                Text("Here are some details")
                    .font(.headline)
                    .transition(.opacity)
            }
            
            Button("Toggle Details"){
                withAnimation(.easeOut(duration: 0.5)){
                    showDetails.toggle()
                }
            }
            
            if showSomethings{
                Text("Here are some things")
                    .font(.headline).transition(.opacity)
            }
            Button("Toogle Something"){
                withAnimation(.bouncy (duration: 0.5)){
                    showSomethings.toggle()
                }
            }
        }
        
    }
}

#Preview{
    ExampleWithAnimation()
}
