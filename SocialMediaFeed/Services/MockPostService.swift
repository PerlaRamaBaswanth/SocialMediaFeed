//
//  MockPostService.swift
//  SocialMediaFeed
//

import Foundation

class MockPostService {
    static func fetchMockPosts(page: Int, limit: Int) -> [Post] {
        var posts = [Post]()

        for i in 1...limit {
            let hasImage = i % 2 == 0
            let image = hasImage ? "sampleImage" : nil
            let commentTexts = hasImage ? ["🔥🔥", "Love this", "Epic!"] : []

            let comments = commentTexts.map {
                Comment(username: "commenter_\(page)_\(i)", text: $0)
            }

            let post = Post(
                username: "user_\(page)_\(i)",
                content: "This is post number \(i + page * limit)",
                imageName: image,
                timestamp: Date(),
                comments: comments
            )

            posts.append(post)
        }

        return posts
    }
}
