import Foundation

@MainActor
final class GameViewModel: ObservableObject {
    
    //Games currently displayed by the interface.
    @Published var games: [Game] = []
    
    // Controls the loading spinner
    @Published var isLoading = false
    
    //Stores an error message for the alert
    @Published var errorMessage: String?
    
    private let apiService = GameAPIService()
    
    // Requests games from RAWG and updated the interface
    func loadGames() async {
        isLoading = true
        errorMessage = nil
        
        defer {
            isLoading = false
        }
        
        do {
            games = try await apiService.fetchGames()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
