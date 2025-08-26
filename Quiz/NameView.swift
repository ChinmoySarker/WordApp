//
//  Name.swift
//  Myapp
//
//  Created by Dey 2 on 6/8/25.
//

import Foundation
import SwiftUI
struct NameView : View {
    @State private var inputText: String = ""
    @State private var isSelected = false
    @State private var isNavigate = false
    var body: some View {
        
        ZStack{
            LinearGradient(
                colors: [Color.blue.opacity(0.8), Color.white.opacity(0.8)], startPoint: .topLeading, endPoint: .bottomTrailing
            ).ignoresSafeArea()
            VStack{
                VStack{
                    Text("Create nickname").font(.system(size: 25)).foregroundColor(.black).font(.headline)
                    Text("For your game profile").font(.system(size: 20)).foregroundColor(.black).opacity(0.7).font(.title)
                    Spacer()
                }
                
                VStack{
                    VStack(alignment: .leading){
                        Text("Enter your name:")
                            .font(.headline)
                            .padding(.bottom, 4)
                        
                        TextField("Your nickname", text: $inputText)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(8)
                            .shadow(radius: 1).cornerRadius(4)
                        
                        VStack(alignment:.center){
                            Text("You can go back to this step later")
                                .font(.callout)
                                .padding(.bottom, 4)
                        }.frame(maxWidth: .infinity)
                            .multilineTextAlignment(.center)
                        
                    }
                    .padding()
                    Spacer()
                    
                    
                }
                Spacer()
                VStack{
                    Spacer()
                    
                    Button(action: {
                        isNavigate = true
                    }) {
                        Text("Continue")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 300, height: 50)
                            .background(Color.green.opacity(0.9))
                            .cornerRadius(8)
                    }
                    NavigationLink(destination: LandingView(), isActive: $isNavigate){
                        EmptyView()
                    }
                    
                    Text("Skip")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.gray)
                        .frame(width: 300, height: 50)
                        .cornerRadius(4)
                    
                }
                
            }
        }
        .navigationBarBackButtonHidden(true)
        .statusBar(hidden: true)
    }
    

}
#Preview {
    NavigationStack{
        NameView()
    }
}
