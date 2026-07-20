import Foundation
import FirebaseFirestore

class FirebaseService {
    
    private let db = Firestore.firestore()
    
    func saveFavorite(game: Game) {
        
        db.collection("favorites")
            .document("\(game.id)")
            .setData([
                "id": game.id,
                "name": game.name,
                "released": game.released ?? "",
                "backgroundImage": game.backgroundImage ?? "",
                "rating": game.rating ?? 0.0
            ]) { error in
                
                if let error = error {
                    print("Error saving favorite:", error.localizedDescription)
                } else {
                    print("Favorite saved!")
                }
                
            }
    }
    
    func removeFavorite(game: Game) {
        
        db.collection("favorites")
            .document("\(game.id)")
            .delete { error in
                
                if let error = error {
                    print("Error removing favorite:", error.localizedDescription)
                } else {
                    print("Favorite removed!")
                }
            }
    }
    
    func loadFavoriteIDs(completion: @escaping (Set<Int>) -> Void) {
        
        db.collection("favorites").getDocuments { snapshot, error in
            
            if let error = error {
                print(
                    "Error loading favorites:",
                    error.localizedDescription
                )
                
                DispatchQueue.main.async {
                    completion([])
                }
                
                return
            }
            
            let favoriteIDs: Set<Int> = Set(
                snapshot?.documents.compactMap { document in
                    Int(document.documentID)
                } ?? []
            )
            
            DispatchQueue.main.async {
                completion(favoriteIDs)
            }
        }
    }
}
