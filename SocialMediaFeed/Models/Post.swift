//
//  Post.swift
//  SocialMediaFeed
//
import Foundation

struct Post: Identifiable, Equatable {
    let id = UUID()
    let username: String
    let content: String
    let imageName: String?
    let timestamp: Date
    var comments: [Comment]
    var initialLikes: Int = 0

    static func == (lhs: Post, rhs: Post) -> Bool {
        return lhs.id == rhs.id
    }
}

