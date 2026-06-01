import Foundation

struct Album : Identifiable, Codable {
    let id: Int
    let name : String
    let imageName : String
    let artistName : String
    var isFavorite : Bool = false
    var reviews: [Review] = []
}

let albumSamples = [
    Album(id: 1, name: "Astroworld", imageName: "astroworld", artistName: "Travis Scott"),
    Album(id: 2, name: "DAMN.", imageName: "damn", artistName: "Kendrick Lamar"),
]
