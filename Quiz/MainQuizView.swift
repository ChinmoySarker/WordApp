import SwiftUI

struct MainQuizView: View {
    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 20) {
            
                ZStack {
                    Rectangle()
                        .fill(Color.green)
                    
                    Image("banana")
                        .resizable()
                        .scaledToFill()
                }
                .frame(height: geometry.size.height * 0.3)
                .clipShape(RoundedRectangle(cornerRadius: 12)) // ✅ Proper clipping
            
            
                Text("Which planet is known as the Red Planet?")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

            
                VStack(spacing: 12) {
                    ForEach(["A. Banana", "B. Coconut", "C. Mango", "D. Orange"], id: \.self) { option in
                        Button(action: {
                            print("Selected: \(option)")
                        }) {
                            Text(option)
                                .padding()
                                .frame(maxWidth: .infinity)  // frame after padding
                                .background(Color.blue.opacity(0.1))
                                .cornerRadius(8)
                        }

                    }
                }.padding(.horizontal)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
    }
}

#Preview {
    MainQuizView()
}
