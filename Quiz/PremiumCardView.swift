//
//  PremiumCardView.swift
//  Myapp
//
//  Created by Dey 2 on 12/8/25.
//

// MARK: - Premium Card View

import Foundation
import SwiftUI

struct PremiumCardView: View {
    let image: String
    let title: String
    let subtitle: String
    let levels: Int
    let coinPrice: Int
    let cashPrice: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 12) {
                Image(image)
                    .resizable()
                    .frame(width: 50, height: 50)
                    .padding(.horizontal)
                    .background(Circle().fill(Color.white)).clipShape(Circle())
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                        .foregroundColor(.orange)
                    
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .lineLimit(2)
                }
                
                Spacer()
            }
            
            HStack {
                Label("\(levels) levels", systemImage: "lock.fill")
                    .foregroundColor(.gray)
                    .font(.caption)
                
                Spacer()
                
                HStack(spacing: 10) {
                    Button(action: {}) {
                        Text("\(coinPrice)")
                            .padding(.horizontal, 16)
                            .padding(.vertical, 6)
                            .background(Color.purple)
                            .cornerRadius(10)
                            .foregroundColor(.white)
                    }
                    
                    Button(action: {}) {
                        Text(cashPrice)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 6)
                            .background(Color.green)
                            .cornerRadius(10)
                            .foregroundColor(.white)
                    }
                }
            }
        }
        .padding()
        .background(Color(hex: "#120A33"))
        .cornerRadius(15)
    }
}

#Preview {
    PremiumView()
}
