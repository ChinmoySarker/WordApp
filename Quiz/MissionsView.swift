//
//  MissionsView.swift
//  Myapp
//
//  Created by Dey 2 on 12/8/25.
//

import Foundation
import SwiftUI
import SwiftUI

struct MissionsView: View {
    var body: some View {
        ZStack {
            Color(.systemIndigo)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    VStack(spacing: 10) {
                        VStack{
                            Text("Daily Challenge")
                                .font(.callout)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 5)
                                .background(
                                    RoundedRectangle(cornerRadius: 10).fill(Color.gray)
                                        .shadow(radius:5))
                                .padding(.horizontal,20)
                                .zIndex(1)
                        }
                        
                        VStack(spacing: 12) {
                            Text("Solve today's challenge")
                                .foregroundColor(.yellow)
                                .font(.title3)
                                .bold()
                            
                            Button(action: {}) {
                                Text("▶ Card 1")
                                    .bold()
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(Color.orange)
                                    .foregroundColor(.white)
                                    .cornerRadius(12)
                            }
                            
                            Text("Expires in 13:22:57")
                                .foregroundColor(.white)
                                .font(.caption)
                        }
                        .padding()
                        .background(Color.purple)
                        .cornerRadius(20)
                        .offset(y:-15)
                    }
                    .padding(.horizontal)
                    
                    // Daily Streak
                    // Daily Streak
                    VStack(spacing: 10) {
                        Text("Daily Streak")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        HStack(spacing: 8) {
                            ForEach(1...7, id: \.self) { day in
                                VStack {
                                    Text("Day")
                                        .font(.caption)
                                        .foregroundColor(.white)
                                    Text("\(day)")
                                        .bold()
                                        .foregroundColor(day == 7 ? .orange : .white)
                                        .padding(10)
                                        .clipShape(RoundedRectangle(cornerRadius: 8))
                                }
                                .frame(maxWidth: .infinity)
                                .background(
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color.gray)
                                        .shadow(radius: 5)
                                )
                            }
                        }
                        
                        HStack {
                            Text("7 days to go until next prize")
                                .foregroundColor(.yellow)
                                .font(.caption)
                                .padding(.vertical, 8)
                                .frame(maxWidth: .infinity)
                                .background(Color.blue)
                                .clipShape(
                                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                                )
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .padding(.horizontal, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.purple)
                    )
                    .padding(.horizontal, 20)

                    // Achievements
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Achievements")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        AchievementRow(title: "Save your progress", icon: "reload", iconColor: .blue,rightIcon: "facebook_icon")
                        
                        AchievementRow(title: "Social Butterfly", icon: "socail", iconColor: .orange,rightIcon: "right_arrow")
                        AchievementRow(title: "Public Relation", icon: "vip", iconColor: .green,rightIcon: "")
                        AchievementRow(title: "Space Explorer", icon: "galaxy 1", iconColor: .green,rightIcon: "")
                        AchievementRow(title: "Conqueror of planets", icon: "education", iconColor: .green,rightIcon: "")
                        AchievementRow(title: "Space genius", icon: "brain", iconColor: .green,rightIcon: "")
                        AchievementRow(title: "Ocean life", icon: "ocean", iconColor: .green,rightIcon: "")
                    }
                    .padding(.horizontal)
                    
                    Spacer()
                }
            }
        }
    }
}

struct AchievementRow: View {
    var title: String
    var icon: String
    var iconColor: Color
    var rightIcon:String
    
    var body: some View {
        HStack {
            Image(icon)
                .font(.title)
                .foregroundColor(iconColor)
                .padding(10)
                .clipShape(Circle())
            
            Text(title)
                .foregroundColor(.black)
                .font(.body)
            
            Spacer()
            VStack{
                Spacer()
                Image(rightIcon)
                    .foregroundColor(.gray).frame(width: 20,height: 20).scaledToFit()
                Spacer()
                Text("0/10").font(.caption).foregroundStyle(Color.black)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
    }
}

struct MissionsView_Previews: PreviewProvider {
    static var previews: some View {
        MissionsView()
            .preferredColorScheme(.dark)
    }
}

#Preview {
    MissionsView()
}
