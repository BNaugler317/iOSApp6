import SwiftUI

struct GameDetailView: View {
    
    let game: Game
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                // Displays the games remote artwork.
                AsyncImage(
                    url: URL(string: game.backgroundImage ?? "")
                ) { phase in
                    switch phase {
                    case .empty:
                        ZStack {
                            Color.gray.opacity(0.2)
                            ProgressView()
                        }
                        
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFit()
                        
                    case .failure:
                        ZStack {
                            Color.gray.opacity(0.2)
                            
                            Image(systemName: "gamecontroller.fill")
                                .font(.system(size: 60))
                                .foregroundStyle(.secondary)
                            
                        }
                        
                    @unknown default:
                        EmptyView()
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 240)
                .clipShape(RoundedRectangle(cornerRadius: 18))
                .clipped()
                
                // Displays the game's title
                Text(game.name)
                    .font(.largeTitle)
                    .bold()
                
                VStack(alignment: .leading, spacing: 12) {
                    
                    if let released = game.released {
                        Label(
                            "Released: \(released)",
                            systemImage: "calendar"
                        )
                    }
                    
                    if let rating = game.rating {
                        Label(
                            String(
                                format: "Rating: %.1f / 5",
                                rating
                            ),
                            systemImage: "star.fill"
                        )
                    }
                }
                .font(.headline)
                
                Divider()
                
                Text("Game Information")
                    .font(.title2)
                    .bold()
                
                Divider()
                
                Text("Gameplay")
                    .font(.title2)
                    .bold()
                
                YouTubePlayerView(videoID: "SGJDY4q8sSI")
                    .frame(height: 320)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }
            .padding()
        }
        .navigationTitle(game.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        GameDetailView(
            game: Game(
                id: 1,
                name: "Chrono Trigger",
                released: "1995-03-11",
                backgroundImage: nil,
                rating: 4.8
            )
        )
    }
}
