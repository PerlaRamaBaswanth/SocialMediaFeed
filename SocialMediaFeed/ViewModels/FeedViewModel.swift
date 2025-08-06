//
//  FeedViewModel.swift
//  SocialMediaFeed
//
import Foundation

class FeedViewModel: ObservableObject {
    @Published var postVMs: [PostViewModel] = []
    @Published var isLoading = false

    func loadInitialPosts() {
        postVMs = MockData.posts.map { PostViewModel(post: $0) }
    }

    func refresh() {
        loadInitialPosts()
    }
}
