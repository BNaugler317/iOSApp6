import Foundation

// Represents one video game returned by the RAWG API
struct Game: Identifiable, Codable {
    let id: Int
    let name: String
    let released: String?
    let backgroundImage: String?
    let rating: Double?
    var isFavorite = false
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case released
        case rating
        case backgroundImage = "background_image"
    }
}
