import SwiftUI

struct FeedView: View {
    @StateObject private var viewModel = FeedViewModel()

    var body: some View {
        NavigationView {
            List(viewModel.posts) { post in
                PostCellView(post: post)
                    .listRowInsets(EdgeInsets()) // removes default padding
                    .padding(.vertical, 8)
            }
            .listStyle(.plain)
            .navigationTitle("Home")
            .refreshable {
                viewModel.fetchFeed()
            }
        }
    }
}
