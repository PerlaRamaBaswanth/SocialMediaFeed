//
//  PostViewModel.swift
//  SocialMediaFeed
//
import Foundation

class PostViewModel: ObservableObject, Identifiable {
    let id = UUID()
    let post: Post

    @Published var isLiked: Bool = false
    @Published var likeCount: Int

    init(post: Post) {
        self.post = post
        self.likeCount = post.initialLikes
    }

    func toggleLike() {
        isLiked.toggle()
        likeCount += isLiked ? 1 : -1
    }
}


