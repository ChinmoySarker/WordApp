import SwiftUI

struct AgeView: View {
    @State var age: Double = 36
    @State private var isNavigate = false

    var body: some View {
        NavigationStack {
            VStack {
                VStack {
                    Text("Enter your age")
                        .font(.system(size: 30, weight: .semibold))
                        .foregroundColor(.black)
                        .frame(width: 200, height: 50)

                    Text("To set optimal difficulty")
                        .font(.system(size: 20))
                        .foregroundStyle(.gray)
                }

                Spacer()

                VStack {
                    Text("Your age")
                        .font(.system(size: 25))
                        .foregroundColor(.black)
                        .frame(width: 200, height: 50)

                    Text("\(Int(age))")
                        .font(.system(size: 30, weight: .semibold))
                        .foregroundStyle(.black)
                        .frame(width: 200, height: 50)

                    Text("For your knowing....")
                        .font(.system(size: 20))
                        .foregroundStyle(.gray)

                    Slider(value: $age, in: 1...100, step: 1)
                        .tint(.green)
                        .padding()
                }

                Spacer()

                VStack {
                    Button(action: {
                        isNavigate = true
                    }) {
                        Text("Continue")
                            .font(.system(size: 25, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 300, height: 50)
                            .background(Color.green.opacity(0.9))
                            .cornerRadius(8)
                    }
                    NavigationLink(
                        destination: PersonalizeView(),
                        isActive: $isNavigate
                    ){
                        EmptyView()
                    }
                    Link(destination: URL(string: "https://en.wikipedia.org/wiki/Privacy_policy#:~:text=A%20privacy%20policy%20is%20a,a%20customer%20or%20client's%20data.")!) {
                        Text("Privacy policy")
                            .font(.system(size: 20))
                            .foregroundStyle(.gray)
                    }
                }
            }
            .padding()
        }
    }
}


#Preview {
    AgeView()
}
