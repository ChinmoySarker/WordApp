
import Foundation
import SwiftUI
struct SplashView: View {
    @State private var isNavigate = false
    @State private var progress: Double = 0.0
    @State private var showProgressBar = true
    @State private var isLandingNavigate = false

    var body: some View {
        NavigationStack {
            ZStack {
                Image("galaxy_white")
                    .resizable().scaledToFill()
                    .ignoresSafeArea().opacity(0.8)

                VStack {
                    Spacer()
                    Image("my_quiz")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150, height: 150)
                    Text("WORDS UP")
                        .font(.system(size: 48, weight: .bold))
                        .foregroundColor(.purple)
                        .multilineTextAlignment(.center)
                    Spacer()

                    // Progress or Play button
                    if showProgressBar {
                        HStack {
                            RoundedRectangle(cornerRadius: 10)
                                .frame(width: 200 * progress, height: 10)
                                .foregroundColor(.green)
                                .animation(.linear(duration: 3), value: progress)

                            Spacer()
                        }
                        .frame(width: 200, height: 10)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.black.opacity(0.3))
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .padding()
                    } else {
                        ImageTextView(icon: "play", label: "Play", backgroundColor: .orange)
                            .onTapGesture {
                                withAnimation(.easeOut) {
                                    isLandingNavigate = true
                                }
                            }
                            .transition(.opacity.combined(with: .scale))
                    }

                    Spacer()

                    if showProgressBar {
                        Button(action: { isNavigate = true }) {
                            Text("Unlock an extra hint to boost \n your change")
                                .font(.system(size: 18, weight: .light))
                                .foregroundColor(.white)
                                .frame(width: 300, height: 60)
                                .background(Color.blue.opacity(0.9))
                                .cornerRadius(8)
                        }
                    } else {
                        ImageTextView(icon: "facebook", label: "Sign in with Facebook", backgroundColor: .blue)
                            .transition(.opacity.combined(with: .scale))
                    }

                    Text("Unlock an extra hint to boost \n your change")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.black)
                        .multilineTextAlignment(.center)

                    Spacer()
                }

                // Persistent NavigationLink — must be here, not inside the if/else
                NavigationLink("", destination: LandingTabView(), isActive: $isLandingNavigate)
                    .hidden()
            }
            .onAppear {
                progress = 0.0
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    progress = 1.0
                }

                DispatchQueue.main.asyncAfter(deadline: .now() + 3.1) {
                    withAnimation {
                        showProgressBar = false
                    }
                }
            }
        }
    }
}

#Preview {
   //SplashView()
    NavigationStack {
           SplashView()
       }
}
