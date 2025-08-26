
import Foundation
import SwiftUI

struct HamoView: View {
    @EnvironmentObject var gameData: GameData
    //@State private var progress: Double = 0.0
    @State private var isLandingNavigate = false
    @State private var isNavigateToPlayground = false
    
    private var progress: Double {
            Double(gameData.currentLevelIndex + 1) / 50.0   // +1 since levelIndex starts from 0
        }
    var body: some View {
        NavigationStack {
            VStack {
                TopBarView()
                VStack{
                    Spacer()
                    Image("logo")
                        .resizable()
                        .frame(width: 200, height: 200)
                        .padding()
                    Text("Earth")
                        .font(.system(size: 48, weight: .bold))
                        .foregroundColor(.yellow)
                        .multilineTextAlignment(.center)
                    
                    Text("Discover the mysteries of our home planet \n we all call home")
                        .font(.system(size: 16, weight: .regular))
                        .foregroundColor(.black)
                        .multilineTextAlignment(.center)
                    
//                    HStack {
//                        RoundedRectangle(cornerRadius: 10)
//                            .frame(width: 200 * progress, height: 10)   // ✅ width depends on progress
//                            .foregroundColor(.green)
//                            .animation(.linear(duration: 1), value: progress)
//                    }
//                    .frame(width: 200, height: 10)
//                    .background(
//                        RoundedRectangle(cornerRadius: 10)
//                            .fill(Color.black.opacity(0.3))
//                    )
//                    .clipShape(RoundedRectangle(cornerRadius: 10))
//                    .padding()zzzz
                    
                    Text("\(gameData.coins)/50")
                        .font(.system(size: 16, weight: .regular))
                        .foregroundColor(.green)
                        .multilineTextAlignment(.center)
                    Spacer()
                    
                    ImageTextView(icon: "play", label: "\(gameData.coins)", backgroundColor: .orange)
                        .onTapGesture {
                            withAnimation(.easeOut) {
                                isNavigateToPlayground = true
                            }
                        }
                        .transition(.opacity.combined(with: .scale))
                    
                    NavigationLink(
                        "",
//                        destination: PlaygroundView(
//                            isNavigateToPlayground: $isNavigateToPlayground,
//                            levels: levels // <-- pass your levels array here
//                        ),
                        destination: LawnView(),
                        isActive: $isNavigateToPlayground
                    )
                    
                    Spacer()
                    
                }
            }
        }
    }
}
#Preview {
    HamoView().environmentObject(GameData())
}
