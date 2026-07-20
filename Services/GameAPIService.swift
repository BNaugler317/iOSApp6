import Foundation

enum GameAPIError: LocalizedError {
    case invalidURL
    case invalidResponse
    case requestFailed(Int)
    case decodingFailed
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "The game requeset URL could not be created."
            
        case .invalidResponse:
            return "The server returned an invalid response."
            
        case .requestFailed(let statusCode):
            return "The request failed with status code \(statusCode)."
            
        case .decodingFailed:
            return "The game information could not be decoded."
        }
    }
}

final class GameAPIService {
    
    // Downloads a collection of games from the RAWG API.
    func fetchGames() async throws -> [Game] {
        
        var allGames: [Game] = []
        
        // five pages x 20 games = 100 searchable games.
        for page in 1...5 {
            let gamesFromPage = try await fetchGamesPage(page: page)
            allGames.append(contentsOf: gamesFromPage)
        }
        
        // Removes accidental duplicate games while preserving their order
        var gameIDs = Set<Int>()
        
        return allGames.filter { game in
            gameIDs.insert(game.id).inserted
        }
    }
    
    // downloads one page containing 20 retro games.
    private func fetchGamesPage(page: Int) async throws -> [Game] {
        
        var components = URLComponents(
            string: "https://api.rawg.io/api/games"
        )
        
        components?.queryItems = [
            URLQueryItem(
                name: "key",
                value: APIKeys.rawg
            ),
            URLQueryItem(
                name: "page_size",
                value: "20"
            ),
            URLQueryItem(
                name: "page",
                value: String(page)
            ),
            URLQueryItem(
                name: "dates",
                value: "1980-01-01,1999-12-31"
            ),
            URLQueryItem(
                name: "ordering",
                value: "-added"
            )
        ]
        
        guard let url = components?.url else {
            throw GameAPIError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(
            from: url
        )
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw GameAPIError.invalidResponse
        }
        
        guard 200...299 ~= httpResponse.statusCode else {
            throw GameAPIError.requestFailed(
                httpResponse.statusCode
            )
        }
        
        do {
            let decodedResponse = try JSONDecoder().decode(
                GameResponse.self,
                from: data
            )
            
            return decodedResponse.results
            
        } catch {
            print("Decoding error on page \(page):", error)
            throw GameAPIError.decodingFailed
        }
    }
}

