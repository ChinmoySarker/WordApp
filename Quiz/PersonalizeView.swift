

import Foundation
import SwiftUI

struct PersonalizeView : View {
    
    @State private var selectedGender: String? = nil
    @State private var selectedTopics: Set<String> = []
    @State private var isNavigate = false
    var body: some View {
        
        ZStack{
            LinearGradient(
                colors: [Color.blue.opacity(0.8), Color.white.opacity(0.8)], startPoint: .topLeading, endPoint: .bottomTrailing
            ).ignoresSafeArea()
            VStack{
                VStack{
                    Text("Personalize your game").font(.system(size: 25)).foregroundColor(.black).font(.headline)
                    Spacer()
                }
                
                VStack{
                    VStack(alignment: .leading){
                        Text("Your gender:").padding(.horizontal)
                        HStack() {
                            RoundedOption(icon: "man", label: "Male", isSelected: Binding(
                                get: { selectedGender == "Male" },
                                set: { isSelected in
                                    if isSelected { selectedGender = "Male" }
                                }
                            ))
                            RoundedOption(icon: "woman", label: "Female",isSelected: Binding(
                                get: {selectedGender == "Female"},
                                set:{ isSelected in
                                    if isSelected { selectedGender = "Female" }
                                }
                            ))
                            RoundedOption(icon: "other", label: "other",isSelected: Binding(
                                get: {selectedGender == "other"},
                                set:{ isSelected in
                                    if isSelected { selectedGender = "other" }
                                }
                            ))
                        }
                        .padding(.horizontal)
                        .frame(maxWidth: .infinity,alignment: .leading)
                    }
                    Spacer()
                    VStack(alignment: .leading){
                        Text("Your favorate  topic (at least 3):").padding(.horizontal)
                        HStack() {
                            RoundedOption(
                                icon: "movie",
                                label: "Movie & TV",
                                isSelected: Binding(
                                    get: { selectedTopics.contains("Movie & TV") },
                                    set: { isSelected in
                                        if isSelected {
                                            selectedTopics.insert("Movie & TV")
                                        } else {
                                            selectedTopics.remove("Movie & TV")
                                        }
                                    }
                                )
                            )
                            
                            RoundedOption(icon: "people",label: "Society",isSelected: Binding(
                                get:{selectedTopics.contains("Socity")},
                                set:{isSelected in
                                    if isSelected{
                                        selectedTopics.insert("Socity")
                                    }else{
                                        selectedTopics.remove("Socity")
                                    }
                                }
                            ))
                            
                        }
                        .padding(.horizontal)
                        .frame(maxWidth: .infinity,alignment: .leading)
                        
                        HStack() {
                            
                            RoundedOption(
                                icon: "history",
                                label: "History",
                                isSelected: Binding(
                                    get: { selectedTopics.contains("History") },
                                    set: { isSelected in
                                        if isSelected {
                                            selectedTopics.insert("History")
                                        } else {
                                            selectedTopics.remove("History")
                                        }
                                    }
                                )
                            )
                            RoundedOption(
                                icon: "sports",
                                label: "Sports",
                                isSelected: Binding(
                                    get: { selectedTopics.contains("Sports") },
                                    set: { isSelected in
                                        if isSelected {
                                            selectedTopics.insert("Sports")
                                        } else {
                                            selectedTopics.remove("Sports")
                                        }
                                    }
                                )
                            )
                            
                            RoundedOption(
                                icon: "worldwide",
                                label: "Geography",
                                isSelected: Binding(
                                    get: { selectedTopics.contains("Geography") },
                                    set: { isSelected in
                                        if isSelected {
                                            selectedTopics.insert("Geography")
                                        } else {
                                            selectedTopics.remove("Geography")
                                        }
                                    }
                                )
                            )
                            
                        }
                        .padding(.horizontal)
                        .frame(maxWidth: .infinity,alignment: .leading)
                        
                        HStack() {
                            RoundedOption(
                                icon: "science",
                                label: "Science",
                                isSelected: Binding(
                                    get: { selectedTopics.contains("Science") },
                                    set: { isSelected in
                                        if isSelected {
                                            selectedTopics.insert("Science")
                                        } else {
                                            selectedTopics.remove("Science")
                                        }
                                    }
                                )
                            )
                            
                            RoundedOption(
                                icon: "nature",
                                label: "Nature",
                                isSelected: Binding(
                                    get: { selectedTopics.contains("Nature") },
                                    set: { isSelected in
                                        if isSelected {
                                            selectedTopics.insert("Nature")
                                        } else {
                                            selectedTopics.remove("Nature")
                                        }
                                    }
                                )
                            )
                            
                            RoundedOption(
                                icon: "theatre",
                                label: "Calture",
                                isSelected: Binding(
                                    get: { selectedTopics.contains("Calture") },
                                    set: { isSelected in
                                        if isSelected {
                                            selectedTopics.insert("Calture")
                                        } else {
                                            selectedTopics.remove("Calture")
                                        }
                                    }
                                )
                            )
                        }
                        .padding(.horizontal)
                        .frame(maxWidth: .infinity,alignment: .leading)
                    }
                    Spacer()
                    
                }
                Spacer()
                VStack{
                    Spacer()
                  
                    Button(action: {
                        isNavigate = true
                    }) {
                        Text("Continue")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 300, height: 50)
                            .background(Color.green.opacity(0.9))
                            .cornerRadius(8)
                    }
                    NavigationLink(destination: NameView(), isActive: $isNavigate){
                        EmptyView()
                    }
                   
                    Text("Skip")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.gray)
                        .frame(width: 300, height: 50)
                        .cornerRadius(4)
                
                }
               
            }
        }
        .navigationBarBackButtonHidden(true)
        .statusBar(hidden: true) 
    }
    
    func toggleTopic(_ topic: String) {
        if selectedTopics.contains(topic) {
            selectedTopics.remove(topic)
        } else {
            selectedTopics.insert(topic)
        }
    }
}
#Preview{
    PersonalizeView()
}
