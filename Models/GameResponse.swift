import Foundation

// Represents the top-level JSON response returned by RAWG
struct GameResponse: Codable {
    let results: [Game]
}
