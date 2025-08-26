//
//  ObservedAnimationView.swift
//  Myapp
//
//  Created by Dey 2 on 3/8/25.
//

import Foundation
import SwiftUI

class AnimationModel : ObservableObject {
    @Published var isAnimate = false
}

struct ObservedAnimationView: View {
    @ObservedObject var model = AnimationModel()
    
    var body: some View {
        Circle().scaleEffect(model.isAnimate ? 2:1)
            .frame(width: 100,height: 100)
            .animation(.spring(),value: model.isAnimate)
            .onTapGesture {
                model.isAnimate.toggle()
            }
    }
}

#Preview {
    ObservedAnimationView()
}
