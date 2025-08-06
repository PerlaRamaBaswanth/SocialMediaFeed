//
//  Comment.swift
//  SocialMediaFeed
//
import Foundation

struct Comment: Identifiable {
    let id = UUID()
    let username: String
    let text: String
}
