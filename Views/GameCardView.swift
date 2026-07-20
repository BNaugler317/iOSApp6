import SwiftUI

struct GameCardView: View {
    
    let game: Game
    
    var body: some View {
        HStack(spacing: 14) {
            
            AsyncImage(url: URL(string: game.backgroundImage ?? "")) { phase in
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
                            .font(.largeTitle)
                            .foregroundStyle(.secondary)
                    }
                
                @unknown default:
                    EmptyView()
                }
            }
            .frame(width: 120, height: 80)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            
            VStack(alignment: .leading, spacing: 6) {
                
                Text(game.name)
                    .font(.headline)
                    .lineLimit(2)
                
                if let released = game.released {
                    Text("Released: \(released)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                
                if let rating = game.rating {
                    Label(
                        String(format: "%.1f", rating),
                        systemImage: "star.fill"
                    )
                    .font(.caption)
                    .foregroundStyle(.secondary)
                }
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundStyle(.secondary)
        }
        .padding()
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        
    }
}

#Preview {
    GameCardView(
        game: Game(
            id: 1,
            name: "Chrono Trigger",
            released: "1995-03-11",
            backgroundImage: nil,
            rating: 4.8
            
        )
    )
    .padding()
}
