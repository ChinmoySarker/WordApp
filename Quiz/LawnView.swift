
import Foundation
import SwiftUI

import SwiftUI

struct LawnView: View {
    @State private var answer: [String] = Array(repeating: "", count: 5)
    let clues = ["Garden", "Park", "Green", "Lawn"]
    let letters = ["S","E","S","A","T","R","G","M","O","V","W","I","Q","J"]
    let correctAnswer = ["G","R","A","S","S"]
    @State private var usedIndices: Set<Int> = []
    @State private var currentLevelIndex = 0
    
    @State private var userInput: [String] = []
    @State private var animateClear = false
    @State private var shake = false
    @State private var highlightCorrect = false
    @State private var correctIndices: Set<Int> = []
    
    var currentLevel: GameLevel {
        levels[currentLevelIndex]
    }

    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()
            
            VStack(spacing: 20) {
                
                // MARK: Top Bar
                HStack {
                    Button(action: {}) {
                        Image(systemName: "arrow.left")
                            .foregroundColor(.white)
                            .padding()
                            .background(Circle().fill(Color.yellow.opacity(0.5)))
                    }
                    
                    Spacer()
                    
                    
                    Spacer()
                    
                    HStack(spacing: 0) {
                        ZStack{
                            HStack(spacing: 4) {
                                Image("coin")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 18, height: 18)
                                
                                Text("60")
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
                .padding(.horizontal)
                .background(Color.purple)
                
                VStack {
                    Image(systemName: "globe.europe.africa.fill")
                        .resizable()
                        .frame(width: 40, height: 40)
                        .foregroundColor(.green)
                    Text("Level 9")
                        .font(.headline)
                        .foregroundColor(.yellow)
                }
                
                // MARK: Clues Box
                VStack(spacing: 8) {
                    ForEach(currentLevel.clues, id: \.self) { clue in
                        Text(clue)
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.purple)
                            .cornerRadius(8)
                    }
                }
                .padding()
                .background(Color.white.opacity(0.2))
                .cornerRadius(16)
                .padding(.horizontal)
                
                // MARK: Answer Slots
                HStack(spacing: 12) {
                    ForEach(0..<answer.count, id: \.self) { index in
                        Text(answer[index])
                            .font(.title)
                            .frame(width: 45, height: 45)
                            .background(RoundedRectangle(cornerRadius: 8).fill(Color.purple.opacity(0.5)))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(index == 0 ? Color.orange : Color.clear, lineWidth: 3))
                            .foregroundColor(.white)
                            .scaleEffect(correctIndices.contains(index) ? 1.3 : 1.0)
                            .animation(.spring(response: 0.3, dampingFraction: 0.4), value: correctIndices)
                    }
                }
                .padding(.top, 20)
                .modifier(ShakeEffect(animatableData: CGFloat(shake ? 1 : 0)))
                
                Spacer()
                
                // MARK: Keyboard
                
                
                // MARK: Bottom Buttons
                HStack(spacing: 20) {
                    Button(action: {}) {
                        Image(systemName: "lock.fill")
                            .foregroundColor(.yellow)
                            .frame(width: 60, height: 50)
                            .background(Color.red)
                            .cornerRadius(12)
                    }
                    
                    Button(action: {}) {
                        Image(systemName: "arrow.triangle.2.circlepath")
                            .foregroundColor(.yellow)
                            .frame(width: 60, height: 50)
                            .background(Color.blue)
                            .cornerRadius(12)
                    }
                    
                    Button(action: {}) {
                        HStack {
                            Image(systemName: "lightbulb.fill")
                            Text("20")
                                .fontWeight(.bold)
                        }
                        .foregroundColor(.yellow)
                        .frame(width: 100, height: 50)
                        .background(Color.purple)
                        .cornerRadius(12)
                    }
                }
                .padding(.bottom)
                
                let letterColumns = Array(repeating: GridItem(.flexible(), spacing: 10), count: 7)
                let columns = Array(repeating: GridItem(.flexible(), spacing: 10), count: 7)
                LazyVGrid(columns: letterColumns, spacing: 15) {
                    ForEach(currentLevel.letters.indices, id: \.self) { index in
                        let letter = currentLevel.letters[index]
                        Button(action: {
                            onLetterTapped(letter, index: index)
                        }) {
                            Text(letter)
                                .font(.title2)
                                .bold()
                                .frame(width: 50, height: 50)
                                .background(usedIndices.contains(index) ? Color.gray.opacity(0.3) : Color.blue.opacity(0.5))
                                .cornerRadius(8)
                                .foregroundColor(.black)
                        }
                    }
                }
                .padding(.horizontal)
                Spacer()
            }
        }
    }
    
    private func onLetterTapped(_ letter: String, index: Int) {
        // already used → remove
        if usedIndices.contains(index) {
            if let slot = answer.firstIndex(of: letter) {
                answer[slot] = ""
            }
            usedIndices.remove(index)
        } else {
            // place in first empty slot
            if let emptySlot = answer.firstIndex(of: "") {
                answer[emptySlot] = letter
                usedIndices.insert(index)
            }
        }
        
        // check if filled
        if !answer.contains("") {
            if answer == currentLevel.correctAnswer {
                for i in answer.indices {
                    DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.2) {
                        withAnimation {
                           _ = correctIndices.insert(i)
                        }
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.2 + 0.3) {
                        withAnimation {
                           _=correctIndices.remove(i)
                        }
                    }
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + Double(answer.count) * 0.25 + 0.5) {
                    //resetGame()
                    nextLevel()
                }
            }
            else {
                withAnimation { shake = true }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                    shake = false
                    //resetGame()
                }
            }
        }
        
    }
    
    private func nextLevel() {
        currentLevelIndex += 1
        if currentLevelIndex >= levels.count {
            currentLevelIndex = 0 // loop back to first level or show "game completed"
        }
        // Reset for new level
        answer = Array(repeating: "", count: currentLevel.correctAnswer.count)
        usedIndices.removeAll()
        correctIndices.removeAll()
    }
    private func resetGame() {
        answer = Array(repeating: "", count: 5)
        usedIndices.removeAll()
        highlightCorrect = false
    }
    // MARK: Letter tapped logic
    
    
    // MARK: Shake Animation Effect
    struct ShakeEffect: GeometryEffect {
        var amount: CGFloat = 10
        var shakesPerUnit = 3
        var animatableData: CGFloat
        
        func effectValue(size: CGSize) -> ProjectionTransform {
            ProjectionTransform(CGAffineTransform(translationX:
                                                    amount * sin(animatableData * .pi * CGFloat(shakesPerUnit)),
                                                  y: 0))
        }
    }
}

#Preview {
    LawnView()
}

