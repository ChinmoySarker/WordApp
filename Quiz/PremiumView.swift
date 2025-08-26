//
//  PremiumView.swift
//  Myapp
//
//  Created by Dey 2 on 12/8/25.
//
// MARK: - Premium Screen

import Foundation
import SwiftUI

struct PremiumView: View {
    var body: some View {
        VStack(spacing: 0) {
            TopBarView()
            
            ScrollView {
                VStack(spacing: 20) {
                    Text("Premium")
                        .font(.title2)
                        .bold()
                        .padding(.top, 10)
                    
                    PremiumCardView(
                        image: "sci_fi", // Replace with asset name
                        title: "Sci-Fi World",
                        subtitle: "Conquer the world \n through neons and AI.",
                        levels: 50,
                        coinPrice: 1000,
                        cashPrice: "£4.99"
                    )
                    
                    PremiumCardView(
                        image: "Star Wars",
                        title: "Star Wars",
                        subtitle: "Explore this galaxy far,\n far away....",
                        levels: 50,
                        coinPrice: 1000,
                        cashPrice: "£2.99"
                    )
                    PremiumCardView(
                        image: "anime",
                        title: "Anime",
                        subtitle: "Suitable only for ninjas, \n super sayans or otaku" ,
                        levels: 50,
                        coinPrice: 1000,
                        cashPrice: "£3.99"
                    )
                    PremiumCardView(
                        image: "disney classic", // Replace with asset name
                        title: "Disney Classics",
                        subtitle: "Explore all sides of the magical Disney world" ,
                        levels: 50,
                        coinPrice: 1000,
                        cashPrice: "£3.99"
                    )
                    PremiumCardView(
                        image: "Soccer Pitch", // Replace with asset name
                        title: "Soccer Pitch",
                        subtitle: "All your favorite soccer players,\n teams and stadiums" ,
                        levels: 100,
                        coinPrice: 1000,
                        cashPrice: "£3.99"
                    )
                    ImageTextView(icon: "null", label: "Restore Purchase", backgroundColor: .purple)
                        .onTapGesture {
                            withAnimation(.easeOut) {
                                
                            }
                        }
                        .transition(.opacity.combined(with: .scale))
                }
                .padding()
            }
            .background(Color(hex: "#FFFFFF").ignoresSafeArea())
        }
    }
}

#Preview {
    PremiumView()
}
