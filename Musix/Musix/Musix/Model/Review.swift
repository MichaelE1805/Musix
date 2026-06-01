import Foundation

struct Review: Identifiable, Codable {
    let id = UUID()
    let date: Date
    let rating: Int
    let text: String
}

