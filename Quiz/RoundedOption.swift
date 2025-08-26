
import Foundation
import  SwiftUI
struct RoundedOption: View {
    let icon: String
    let label: String
    @Binding var isSelected: Bool

    var body: some View {
        ZStack(alignment: .topTrailing) {
            HStack {
                Image(icon)
                    .resizable()
                    .scaledToFit()
                    .tint(.blue)
                    .opacity(0.5)
                    .frame(width: 15, height: 15)
                Text(label)
                    .font(.system(size: 12, weight: .medium))
            }
            .padding()
            .frame(height: 40)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isSelected ? Color.blue : Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.blue, lineWidth: 1)
                    )
            )

            if isSelected {
                Image("done")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 8, height: 8)
                    .scaleEffect(2.0)
                    .padding(3)
                    .background(Color.white)
                    .foregroundColor(.white)
                    .clipShape(Circle())
                    .offset(x: 2, y: -5)
            }
        }
        .onTapGesture {
            isSelected.toggle()
        }
    }
}

