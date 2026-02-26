//
//  User.swift
//  UsersSwiftUI
//
//  Created by Coder ACJHP on 20.02.2026.
//

import Foundation

struct User: Identifiable, Codable, Hashable {
    let id: Int 
    let name: String
    let username: String
    
    var job: String { username }
}
