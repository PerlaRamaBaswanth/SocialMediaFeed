//
//  MockData.swift
//  SocialMediaFeed
//
import Foundation

struct MockData {
    static let posts: [Post] = [
        Post(
            username: "@user1",
            content: "Hey everyone! Just setting up my new social feed app. 👋",
            imageName: nil,
            timestamp: Date().addingTimeInterval(-100),
            comments: []
        ),
        Post(
            username: "@user2",
            content: "",
            imageName: "user2Photo", //
            timestamp: Date().addingTimeInterval(-300),
            comments: []
        ),
        Post(
            username: "@user3",
            content: "Incredible spell from Md. Siraj 🔥 Dominated the pitch today!",
            imageName: "user3Photo", // 
            timestamp: Date().addingTimeInterval(-500),
            comments: [
                Comment(username: "@fan1", text: "Amazing performance!"),
                Comment(username: "@cricket", text: "Absolute 🔥 spell!"),
                Comment(username: "@friend", text: "Keep it up!")
            ]
        )
    ]
}
