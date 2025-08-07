import Foundation

struct Post: Identifiable, Hashable {
    let id = UUID()
    let username: String
    let handle: String
    let avatar: String // Can be system image or asset name
    let content: String
    let image: String? // Optional post image
    let timestamp: Date
}
