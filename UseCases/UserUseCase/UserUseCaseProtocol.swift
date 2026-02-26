//
//  UserUseCaseProtocol.swift
//  UsersSwiftUI
//
//  Created by Coder ACJHP on 21.02.2026.
//

import Foundation
import Combine

protocol UserUseCaseProtocol {
    func fetchSingleUser() async throws -> User
    func fetchInitialUsers() async throws -> [User]
    func fetchUserPosts(userId: Int) async throws -> [Post]
    func fetchUserPostComments(userId: Int, postId: Int) async throws -> [Comment]
    func fetchUserFullDetail(userId: Int, postId: Int) async throws -> (posts: [Post], comments: [Comment])
}
