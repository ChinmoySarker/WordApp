
import Foundation
import SwiftUI


struct LandingView: View {
    init() {
        // Remove default TabView background color
        UITabBar.appearance().backgroundImage = UIImage()
        UITabBar.appearance().shadowImage = UIImage()
        UITabBar.appearance().backgroundColor = .clear
    }
    
    var body: some View {
        ZStack {
            // Shared background
            Image("galaxy_one")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // Top bar
                HStack {
                    Image(systemName: "person.circle")
                        .font(.system(size: 24))
                        .foregroundColor(.white)
                    
                    Text("My App")
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Button(action: {
                        print("Settings tapped")
                    }) {
                        Image(systemName: "gearshape")
                            .font(.system(size: 22))
                            .foregroundColor(.white)
                    }
                }
                .padding()
                .background(Color.black.opacity(0.4))
                
                // Tab content
                TabView {
                    Home()
                        .background(Color.clear)
                        .tabItem { Label("Home", systemImage: "house") }
                    
                    PremiumView()
                        .background(Color.clear)
                        .tabItem { Label("Premium", systemImage: "star") }
                    
                    MissionsView()
                        .background(Color.clear)
                        .tabItem { Label("Missions", systemImage: "flag") }
                    
                    StoreView()
                        .background(Color.clear)
                        .tabItem { Label("Store", systemImage: "cart") }
                }
                .background(Color.clear) // Make the TabView itself transparent
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}


#Preview {
    LandingView()
}
