//
//  Post.swift
//  UsersSwiftUI
//
//  Created by Coder ACJHP on 23.02.2026.
//

import Foundation

struct Post: Codable, Identifiable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
}
