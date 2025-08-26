//
//  ADTabView.swift
//  Myapp
//
//  Created by Dey 2 on 29/7/25.
//

import SwiftUI

struct ADTabView: View {
    var body: some View {
//        TabView{
//            Tab("Received", systemImage: "tray.and.arrow.down.fill"){
//                   ReceivedView()
//               }
//            .badge(2)
//            Tab("Sent",systemImage: "tray.and.arrow.up.fill"){
//                SentView()
//            }
//            Tab("Account",systemImage: "person.crop.circle.fill"){
//                AccountView()
//            }
//            .badge(1)
//        
//        }
        
        TabView {
            Tab("Requests", systemImage: "paperplane") {
                RequestsView()
            }


            Tab("Account", systemImage: "person.crop.circle.fill") {
                AccountView()
            }


            TabSection("Messages") {
                Tab("Received", systemImage: "tray.and.arrow.down.fill") {
                    ReceivedView()
                }


                Tab("Sent", systemImage: "tray.and.arrow.up.fill") {
                    SentView()
                }


                Tab("Drafts", systemImage: "pencil") {
                    DraftsView()
                }
            }
        }
        .tabViewStyle(.sidebarAdaptable)
    }
}

#Preview {
    ADTabView()
}
