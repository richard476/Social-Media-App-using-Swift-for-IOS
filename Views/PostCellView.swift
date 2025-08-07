import SwiftUI

struct PostCellView: View {
    let post: Post

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Avatar
            Image(systemName: post.avatar)
                .resizable()
                .scaledToFill()
                .frame(width: 40, height: 40)
                .clipShape(Circle())
                .foregroundColor(.blue)

            // Post Content
            VStack(alignment: .leading, spacing: 6) {
                // Name + Handle
                HStack {
                    Text(post.username)
                        .font(.headline)
                    Text(post.handle)
                        .foregroundColor(.secondary)
                        .font(.subheadline)
                }

                // Post Text
                Text(post.content)
                    .font(.body)
                    .fixedSize(horizontal: false, vertical: true)

                // Optional Image with top-only rounded corners
                if let imageName = post.image {
                    Image(imageName)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(maxHeight: 200)
                        .clipped()
                        .cornerRadius(16, corners: [.topLeft, .topRight]) // 👈 only top corners
                }

                // Timestamp
                Text(post.timestamp, style: .time)
                    .font(.caption)
                    .foregroundColor(.gray)

                // Action Buttons
                HStack(spacing: 24) {
                    Button {
                        // Like action
                    } label: {
                        Label("Like", systemImage: "heart")
                            .labelStyle(.iconOnly)
                            .foregroundColor(.gray)
                    }

                    Button {
                        // Retweet action
                    } label: {
                        Label("Retweet", systemImage: "arrow.2.squarepath")
                            .labelStyle(.iconOnly)
                            .foregroundColor(.gray)
                    }

                    Button {
                        // Share action
                    } label: {
                        Label("Share", systemImage: "square.and.arrow.up")
                            .labelStyle(.iconOnly)
                            .foregroundColor(.gray)
                    }
                }
                .padding(.top, 6)
                .font(.subheadline)
            }
        }
        .padding()
        .background(.ultraThinMaterial)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 4)
        .padding(.horizontal)
    }
}
