//
//  ImageTextView.swift
//  Myapp
//
//  Created by Dey 2 on 7/8/25.
//

import Foundation
import SwiftUI
struct ImageTextView: View {
    
    let icon: String
    let label: String
    let backgroundColor: Color
    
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
                    .foregroundStyle(Color.white)
            }
            .padding()
            .frame(height: 50)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(backgroundColor)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.blue, lineWidth: 1)
                    )
            )
        }
    }
}
#Preview {
    ImageTextView(icon: "person.circle", label: "Profile", backgroundColor: Color.gray)
}
