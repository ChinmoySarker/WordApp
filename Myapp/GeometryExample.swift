//
//  GeometryExample.swift
//  Myapp
//
//  Created by Dey 2 on 29/7/25.
//

import SwiftUI

struct GeometryExample: View {
    var body: some View {
        GeometryReader{
           geo in
            Text("Hello")
                .frame(width: geo.size.width,height: geo.size.height*7/5)
        }
        .background(Color.gray.opacity(0.2))
    }
}

#Preview {
    GeometryExample()
}
