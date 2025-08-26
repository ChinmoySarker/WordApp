//
//  GridUIView.swift
//  Myapp
//
//  Created by Dey 2 on 29/7/25.
//

import SwiftUI

struct GridUIView: View {
    let items = Array(1...20)
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    var body: some View {
        ScrollView {
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(items, id: \.self) { item in
                            
                            HStack{  Text("Item \(item)")
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.blue)
                                    .foregroundColor(.white)
                                    .cornerRadius(8)
                                Image(systemName: "photo")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(height: 100)
                                    .padding()
                            }
                        }
                    }
                    .padding()
                }
    }
}

#Preview {
    GridUIView()
}
