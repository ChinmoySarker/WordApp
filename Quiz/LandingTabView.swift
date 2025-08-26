
import Foundation
import SwiftUI

struct LandingTabView: View {
    var body: some View {
        TabView {
            HamoView()
                .tabItem {
                    Image(systemName: "globe")
                    Text("Hamo")
                }
            
            PremiumView()
                .tabItem {
                    Image(systemName: "star.circle.fill")
                    Text("Premium")
                }
            
            MissionsView()
                .tabItem {
                    Image(systemName: "flag.circle.fill")
                    Text("Missions")
                }
            
            StoreView()
                .tabItem {
                    Image(systemName: "cart.fill")
                    Text("Store")
                }
        }
        .navigationBarBackButtonHidden(true)
    }
}
extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        _ = scanner.scanString("#")
        
        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)
        
        let r = Double((rgb >> 16) & 0xFF) / 255.0
        let g = Double((rgb >> 8) & 0xFF) / 255.0
        let b = Double(rgb & 0xFF) / 255.0
        
        self.init(red: r, green: g, blue: b)
    }
}

// MARK: - Preview
#Preview {
    ContentView()
}

