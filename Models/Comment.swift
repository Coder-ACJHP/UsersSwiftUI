//
//  Comment.swift
//  UsersSwiftUI
//
//  Created by Coder ACJHP on 23.02.2026.
//

import Foundation

struct Comment: Codable, Identifiable {
    let postId: Int
    let id: Int
    let name: String
    let email: String
    let body: String
}
