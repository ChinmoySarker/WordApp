//
//  RemoteImageView.swift
//  Myapp
//
//  Created by Dey 2 on 3/8/25.
//

import Foundation
import SwiftUI
struct RemoteImageView : View{
  //  let imageURL = URL(string: "https://example.com/image.jpg")!
    let imageURL = URL(string: "https://static.vecteezy.com/system/resources/thumbnails/057/068/323/small/single-fresh-red-strawberry-on-table-green-background-food-fruit-sweet-macro-juicy-plant-image-photo.jpg")!

    var body: some View {
            AsyncImage(url: imageURL) { phase in
                switch phase {
                case .empty:
                    ProgressView() // Loading indicator
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                case .failure:
                    Image(systemName: "xmark.circle") // Error placeholder
                @unknown default:
                    EmptyView()
                }
            }
            .frame(width: 200, height: 200)
        }
    }
#Preview {
    RemoteImageView()
}
