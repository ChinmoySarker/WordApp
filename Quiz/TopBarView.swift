//
//  TopBarView.swift
//  Myapp
//
//  Created by Dey 2 on 12/8/25.
//
// MARK: - Common Top Bar
import Foundation
import SwiftUI

struct TopBarView: View {
    @EnvironmentObject var gameData: GameData
    var body: some View {
        HStack {
            HStack(spacing: 8) {
                Image("lion_emoji")
                    .resizable()
                    .frame(width: 30, height: 30)
                    .padding(6)
                    .background(Color.white)
                    .clipShape(Circle())
                
                Button(action: {}) {
                    Image(systemName: "gearshape.fill")
                        .foregroundColor(.blue)
                        .frame(width: 30, height: 30)
                        .padding(6)
                        .background(Color.white)
                        .clipShape(Circle())
                }
            }
            
            Button(action: {}) {
                Image(systemName: "trophy.fill")
                    .foregroundColor(.yellow)
                    .frame(width: 30, height: 30)
                    .padding(6)
                    .background(Color(hex: "#FFFFFF").opacity(0.9))
                    .clipShape(Circle())
            }
            
            
        
            Spacer()
            
            
//            HStack(spacing: 4) {
//                Button(action: {}) {
//                    Image(systemName: "plus.circle.fill")
//                        .foregroundColor(.green)
//                }
//                Text("10")
//                    .foregroundColor(.white)
//                    .bold()
//            }
//            .padding(.horizontal, 8)
//            .background(Color.purple.opacity(0.4))
//            .clipShape(Capsule())
            
            HStack(spacing: 0) {
                ZStack{
                    HStack(spacing: 4) {
                        Image("coin")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 18, height: 18)
                        
                        Text("\(gameData.coins)")
                            .foregroundColor(.black)
                            .bold()
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 4)
                    .background(Color.white)
                    .cornerRadius(12)
                    
                    Button(action: {}) {
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(.green)
                            .font(.system(size: 20))
                            . padding(1)
                            .background(Circle().fill(Color.purple))

                    }.offset(x: -35)
                        .zIndex(1)
                }
            }
        }
        .padding()
        .background(Color.purple)
    }
}

#Preview {
    TopBarView().environmentObject(GameData())
}
