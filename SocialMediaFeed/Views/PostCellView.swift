//
//  PostCellView.swift
//  SocialMediaFeed
//
import SwiftUI

struct PostCellView: View {
    @ObservedObject var viewModel: PostViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(viewModel.post.username)
                    .font(.headline)
                Spacer()
                Text(viewModel.post.timestamp, style: .time)
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            if !viewModel.post.content.isEmpty {
                Text(viewModel.post.content)
                    .font(.body)
            }

            if let imageName = viewModel.post.imageName {
                Image(imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(maxWidth: .infinity)
                    .frame(height: 200)
                    .clipped()
                    .cornerRadius(10)
            }

            HStack(spacing: 30) {
                Button(action: {
                    viewModel.toggleLike()
                }) {
                    Image(systemName: viewModel.isLiked ? "heart.fill" : "heart")
                        .foregroundColor(viewModel.isLiked ? .red : .primary)
                }

                Text("\(viewModel.likeCount)")
                    .font(.footnote)
                    .foregroundColor(.gray)

                Button(action: {
                    print("Comment tapped on \(viewModel.post.username)")
                }) {
                    Image(systemName: "bubble.right")
                }

                Button(action: {
                    print("Share tapped on \(viewModel.post.username)")
                }) {
                    Image(systemName: "square.and.arrow.up")
                }
            }
            .padding(.top, 5)

            if !viewModel.post.comments.isEmpty {
                VStack(alignment: .leading, spacing: 4) {
                    ForEach(viewModel.post.comments) { comment in
                        HStack {
                            Text(comment.username).bold()
                            Text(comment.text)
                        }
                        .font(.footnote)
                    }
                }
                .padding(.top, 5)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(radius: 1)
    }
}
