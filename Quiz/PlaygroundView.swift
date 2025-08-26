import SwiftUI

struct PlaygroundView: View {
    @EnvironmentObject var gameData: GameData
    @Binding var isNavigateToPlayground: Bool
    
    @State private var answer: [String] = []
    @State private var usedIndices: Set<Int> = []
    @State private var selectedSlotForLetter: [Int: Int] = [:]
    @State private var wrongAnswerShake = false
    
    let levels: [GameLevel]
    
    @State private var isLevelCleared = false
    @State private var animatePop: [Bool] = []
    
    private var currentLevel: GameLevel? {
        guard gameData.currentLevelIndex < levels.count else { return nil }
        return levels[gameData.currentLevelIndex]
    }
    
    init(isNavigateToPlayground: Binding<Bool>, levels: [GameLevel]) {
        self._isNavigateToPlayground = isNavigateToPlayground
        self.levels = levels
        
        if let firstLevel = levels.first {
            _answer = State(initialValue: Array(repeating: "", count: firstLevel.correctAnswer.count))
            _animatePop = State(initialValue: Array(repeating: false, count: firstLevel.correctAnswer.count))
        } else {
            _answer = State(initialValue: [])
            _animatePop = State(initialValue: [])
        }
    }
    

    
    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()
            
            VStack(spacing: 20) {
                if let level = currentLevel {
                    
                    // Top Bar
                    HStack {
                        Button(action: { isNavigateToPlayground = false }) {
                            Image(systemName: "arrow.left")
                                .foregroundColor(.white)
                                .padding()
                                .background(Color.purple)
                                .clipShape(Circle())
                        }
                        Spacer()
                        HStack(spacing: 4) {
                            Image("coin")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 18, height: 18)
                            Text("\(gameData.coins)")
                                .foregroundColor(.white)
                                .bold()
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 4)
                        .background(Color.purple)
                        .cornerRadius(12)
                    }
                    .padding(.horizontal)
                    .padding(.top)
                    
                    // Level Section
                    Text("Level \(gameData.currentLevelIndex + 1)")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.yellow)
                    
                    // Clues
                    VStack(spacing: 10) {
                        ForEach(level.clues, id: \.self) { clue in
                            Text(clue)
                                .font(.headline)
                                .foregroundColor(.white)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.indigo)
                                .cornerRadius(8)
                        }
                    }
                    .padding(.horizontal)
                    
                    // Answer Slots
                    HStack(spacing: 8) {
                        ForEach(0..<level.correctAnswer.count, id: \.self) { index in
                            Text(answer.indices.contains(index) ? answer[index] : "")
                                .frame(width: 50, height: 50)
                                .background(Color.purple.opacity(0.3))
                                .cornerRadius(8)
                                .scaleEffect(animatePop.indices.contains(index) && animatePop[index] ? 1.2 : 1.0)
                                .animation(.spring(response: 0.4, dampingFraction: 0.5).delay(Double(index) * 0.15), value: animatePop)
                                .offset(x: wrongAnswerShake ? (index % 2 == 0 ? -6 : 6) : 0)
                                .animation(wrongAnswerShake ? Animation.linear(duration: 0.1).repeatCount(3, autoreverses: true) : .default, value: wrongAnswerShake)
                        }
                    }
                    .padding(.vertical)
                    
                    // Letters Grid
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 12) {
                        ForEach(Array(level.letters.enumerated()), id: \.offset) { index, letter in
                            Button(action: { onLetterTapped(index: index) }) {
                                Text(letter)
                                    .font(.title2)
                                    .frame(width: 45, height: 45)
                                    .background(selectedSlotForLetter[index] != nil ? Color.green.opacity(0.6) : Color.gray.opacity(0.5))
                                    .cornerRadius(8)
                            }
                        }
                    }

                    .padding()
                    
                    Spacer()
                    
                    // Next Level Button
                    if isLevelCleared {
                        Button(action: { loadNextLevel() }) {
                            Text("Next Level")
                                .foregroundColor(.white)
                                .bold()
                                .frame(width: 180, height: 55)
                                .background(Color.orange)
                                .cornerRadius(28)
                                .shadow(radius: 5)
                        }
                        .padding(.bottom)
                    }
                } else {
                    Text("No Level Found").foregroundColor(.red)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        
    }
    
//    private func onLetterTapped(index: Int) {
//        guard let level = currentLevel else { return }
//        
//        if let slotIndex = selectedSlotForLetter[index] {
//            if answer.indices.contains(slotIndex) { answer[slotIndex] = "" }
//            usedIndices.remove(index)
//            selectedSlotForLetter.removeValue(forKey: index)
//            return
//        }
//        
//        guard let emptyIndex = answer.firstIndex(of: "") else { return }
//        answer[emptyIndex] = level.letters[index]
//        usedIndices.insert(index)
//        selectedSlotForLetter[index] = emptyIndex
//        
//        if !answer.contains("") {
//            if answer == level.answer {
//                gameData.coins += 1
//                for i in answer.indices {
//                    DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.15) {
//                        if animatePop.indices.contains(i) { animatePop[i] = true }
//                    }
//                }
//                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { isLevelCleared = true }
//            } else {
//                withAnimation { wrongAnswerShake = true }
//                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { wrongAnswerShake = false }
//            }
//        }
//    }
//
    
    private func onLetterTapped(index: Int) {
        guard let level = currentLevel else { return }

        // Remove letter if already used
        if let slotIndex = selectedSlotForLetter[index] {
            if answer.indices.contains(slotIndex) { answer[slotIndex] = "" }
            usedIndices.remove(index)
            selectedSlotForLetter.removeValue(forKey: index)
            return
        }

        // Insert letter into first empty slot
        guard let emptyIndex = answer.firstIndex(where: { $0.isEmpty }) else { return }
        answer[emptyIndex] = level.letters[index]
        usedIndices.insert(index)
        selectedSlotForLetter[index] = emptyIndex

        // Only check answer when all slots are filled
        if !answer.contains("") {
            if answer == level.correctAnswer {
                gameData.coins += 1
                for i in answer.indices {
                    DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.15) {
                        if animatePop.indices.contains(i) { animatePop[i] = true }
                    }
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { isLevelCleared = true }
            } else {
                // Wrong answer
                withAnimation { wrongAnswerShake = true }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { wrongAnswerShake = false }
            }
        }
    }

    private func loadNextLevel() {
        let nextIndex = gameData.currentLevelIndex + 1
        guard nextIndex < levels.count else { return }
        
        gameData.currentLevelIndex = nextIndex
        let nextLevel = levels[nextIndex]
        
        answer = Array(repeating: "", count: nextLevel.correctAnswer.count)
        animatePop = Array(repeating: false, count: nextLevel.correctAnswer.count)
        usedIndices.removeAll()
        selectedSlotForLetter.removeAll()
        isLevelCleared = false
    }

}

// MARK: - Preview
struct PlaygroundView_Previews: PreviewProvider {
    static var previews: some View {
        PlaygroundView(isNavigateToPlayground: .constant(true), levels: levels)
            .environmentObject(GameData())
    }
}
