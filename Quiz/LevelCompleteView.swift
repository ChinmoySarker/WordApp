////
////  LevelCompleteView.swift
////  Myapp
////
////  Created by Dey 2 on 25/8/25.
////
//
//import Foundation
//import SwiftUI
//
//struct LevelCompleteView: View {
//    @EnvironmentObject var gameData: GameData
//    var currentLevel: Int
//    var onContinue: () -> Void
//    
//    var body: some View {
//        ZStack {
//            // Dim background
//            Color.black.opacity(0.6)
//                .ignoresSafeArea()
//            
//            VStack(spacing: 20) {
//                // Main popup card
//                VStack(spacing: 20) {
//                    
//                    Text("Fantastic!")
//                        .font(.system(size: 28, weight: .bold))
//                        .foregroundColor(.primary)
//                    
//                    Text("Level \(currentLevel) completed")
//                        .font(.system(size: 20, weight: .semibold))
//                        .foregroundColor(.gray)
//                    
//                    // Gift Icon with Progress Ring
//                    ZStack {
//                        Circle()
//                            .stroke(Color.gray.opacity(0.2), lineWidth: 8)
//                            .frame(width: 120, height: 120)
//                        
//                        Circle()
//                            .trim(from: 0, to: CGFloat((Double(currentLevel % 5) / 5.0)))
//                            .stroke(Color.green, style: StrokeStyle(lineWidth: 8, lineCap: .round))
//                            .rotationEffect(.degrees(-90))
//                            .frame(width: 120, height: 120)
//                            .animation(.easeOut, value: currentLevel)
//                        
//                        Image(systemName: "gift.fill")
//                            .resizable()
//                            .scaledToFit()
//                            .frame(width: 60, height: 60)
//                            .foregroundColor(.yellow)
//                    }
//                    
//                    Text("Only \(5 - (currentLevel % 5)) levels left to unlock this special box")
//                        .font(.system(size: 16))
//                        .foregroundColor(.primary)
//                        .multilineTextAlignment(.center)
//                        .padding(.horizontal)
//                    
//                }
//                .padding()
//                .background(Color.white)
//                .cornerRadius(20)
//                .shadow(radius: 10)
//                
//                // Reward Button
//                Button(action: {
//                    gameData.coins += 20
//                }) {
//                    HStack {
//                        Image(systemName: "play.rectangle.fill")
//                        Text("Get 20 Coins")
//                            .font(.system(size: 18, weight: .bold))
//                    }
//                    .foregroundColor(.white)
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(Color.green)
//                    .cornerRadius(15)
//                }
//                .padding(.horizontal, 40)
//                
//                // Continue Button
//                Button(action: {
//                    onContinue()
//                }) {
//                    Text("Continue")
//                        .font(.system(size: 18, weight: .bold))
//                        .foregroundColor(.white)
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(Color.orange)
//                        .cornerRadius(15)
//                }
//                .padding(.horizontal, 40)
//            }
//            .padding(.vertical, 40)
//        }
//    }
//}
//#Preview {
//    LevelCompleteView(currentLevel: 11, onContinue: {})
//            .environmentObject(GameData())
//}
