
import Foundation
import SwiftUI

struct CustomLinearProgressBar: View {
    var progress: Double // Should be 0.0 to 1.0
    
    var body: some View {
        ZStack(alignment: .leading) {
            // Background Bar
            RoundedRectangle(cornerRadius: 10)
                .frame(height: 12)
                .foregroundColor(.black)
            
            // Foreground Progress Bar
            GeometryReader { geometry in
                RoundedRectangle(cornerRadius: 10)
                    .frame(width: geometry.size.width * progress, height: 12)
                    .foregroundColor(.green)
                    .animation(.linear(duration: 0.0),value: progress)
            }
        }
        .frame(height: 12)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .padding(.horizontal, 20)
    }
}
#Preview {
    CustomLinearProgressBar(progress: 0.6)
}
