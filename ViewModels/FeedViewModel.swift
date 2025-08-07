import Foundation
import Combine

class FeedViewModel: ObservableObject {
    @Published var posts: [Post] = []
    
    private let feedService = FeedService()
    private var cancellables = Set<AnyCancellable>()

    init() {
        fetchFeed()
    }

    func fetchFeed() {
        feedService.fetchPosts()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] fetchedPosts in
                self?.posts = fetchedPosts
            }
            .store(in: &cancellables)
    }
}
