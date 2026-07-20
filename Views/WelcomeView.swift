import SwiftUI

struct WelcomeView: View {
    
    var body: some View {
        NavigationStack {
            
            ScrollView {
                VStack(spacing: 24) {
                    
                    Image("welcomeVault")
                        .resizable()
                        .scaledToFit()
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .shadow(radius: 8)
                    
                    NavigationLink {
                        GameListView()
                    } label: {
                        Text("Enter the Vault")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.blue)
                            .clipShape(
                                RoundedRectangle(cornerRadius: 14)
                            )
                    }
                }
                .padding()
            }
            .navigationBarBackButtonHidden(true)
        }
    }
}

#Preview {
    WelcomeView()
}
