import SwiftUI

struct GameListView: View {
    
    @StateObject private var viewModel = GameViewModel()
    
    // stores the text entered into the search bar
    @State private var searchText = ""
    
    // Handles saving and removing favourites to firestore
    private var firebaseService = FirebaseService()
    
    // stores the IDs of games currently marked as favourites
    @State private var favoriteGameIDs: Set<Int> = []
    
    // Filters the downloaded games using the search text.
    var filteredGames: [Game] {
        if searchText.isEmpty {
            return viewModel.games
        } else {
            return viewModel.games.filter { game in
                game.name.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    // shows the top 20 games normally
    // while searching, shows up to 20 matches from all 100 games
    var displayedGames: ArraySlice<Game> {
        filteredGames.prefix(20)
    }
    
    // Adds or removes a game from the user's favourites.
    private func toggleFavorite(_ game: Game) {
        
        if favoriteGameIDs.contains(game.id) {
            
            favoriteGameIDs.remove(game.id)
            firebaseService.removeFavorite(game: game)
            
        } else {
            
            favoriteGameIDs.insert(game.id)
            firebaseService.saveFavorite(game: game)
        }
    }
    
    var body: some View {
        NavigationStack {
                Group {
                    if viewModel.isLoading {
                        ProgressView("Loading games...")
                    } else {
                        ScrollView {
                            LazyVStack(spacing: 14) {
                                
                                ForEach(Array(displayedGames)) { game in
                                    
                                    HStack(spacing: 10) {
                                        
                                        NavigationLink {
                                            GameDetailView(game: game)
                                        } label: {
                                            GameCardView(game: game)
                                        }
                                        .buttonStyle(.plain)
                                        
                                        Button {
                                            toggleFavorite(game)
                                        } label: {
                                            Image(
                                                systemName: favoriteGameIDs.contains(game.id)
                                                ? "star.fill"
                                                : "star"
                                            )
                                            .font(.title2)
                                            .foregroundStyle(
                                                favoriteGameIDs.contains(game.id)
                                                ? .yellow
                                                : .secondary
                                            )
                                            .frame(width: 44, height: 44)
                                            .background(.thinMaterial)
                                            .clipShape(Circle())
                                        }
                                        .buttonStyle(.plain)
                                        .accessibilityLabel(
                                            favoriteGameIDs.contains(game.id)
                                            ? "Remove from favorites"
                                            : "Add to favorites"
                                        )
                                    }
                                }
                            }
                            .padding()
                        }
                    }
                }
                .navigationTitle("Retro Game Vault")
                .searchable(
                    text: $searchText,
                    prompt: "Search Retro Games"
                )
                .task {
                    await viewModel.loadGames()
                    
                    firebaseService.loadFavoriteIDs { loadedIDs in
                        favoriteGameIDs = loadedIDs
                    }
                }
                .alert(
                    "Unable to Load Games",
                    isPresented: Binding(
                        get: {
                            viewModel.errorMessage != nil
                        },
                        set: { newValue in
                            if !newValue {
                                viewModel.errorMessage = nil
                            }
                        }
                    )
                ) {
                    Button("Try Again") {
                        Task {
                            await viewModel.loadGames()
                        }
                    }
                    
                    Button("Cancel", role: .cancel) {
                        viewModel.errorMessage = nil
                    }
                } message: {
                    Text(viewModel.errorMessage ?? "Unknown error")
                }
            }
        }
    }


#Preview {
    GameListView()
}
