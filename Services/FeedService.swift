import Foundation
import Combine

class FeedService {
    
    func fetchPosts() -> AnyPublisher<[Post], Never> {
        // Simulate network delay
        let posts = [
            Post(
                username: "Elon Musk",
                handle: "@elonmusk",
                avatar: "person.circle.fill",
                content: "Just dropped a new feature on X 🚀",
                image: nil,
                timestamp: Date()
            ),
            Post(
                username: "Richard Abishekraj",
                handle: "@RichardAbishekraj073",
                avatar: "person.crop.circle",
                content: "Surprise album drop at midnight 💿✨",
                image: "post1",
                timestamp: Date().addingTimeInterval(-3600)
            ),
            Post(
                username: "Dev Tips",
                handle: "@iosdevtips",
                avatar: "person.circle.fill",
                content: "MVVM + Combine + SwiftUI = 💥",
                image: nil,
                timestamp: Date().addingTimeInterval(-7200)
            )
        ]
        
        return Just(posts)
            .delay(for: .seconds(1), scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
}
