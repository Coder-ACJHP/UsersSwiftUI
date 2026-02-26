//
//  UserUseCase.swift
//  UsersSwiftUI
//
//  Created by Coder ACJHP on 21.02.2026.
//

import Foundation
import Combine

class UserUseCase: UserUseCaseProtocol {

    private let networkService = NetworkService.shared

    func fetchSingleUser() async throws -> User {
        return try await networkService.fetchUserData()
    }
    
    func fetchInitialUsers() async throws -> [User] {
        return try await networkService.fetchAllUsers()
    }
    
    func fetchUserPosts(userId: Int) async throws -> [Post] {
        return try await networkService.fetchUserPosts(forUserId: userId)
    }
    
    func fetchUserPostComments(userId: Int, postId: Int) async throws -> [Comment] {
        return try await networkService.fetchUserPostComments(forUserId: userId, postId: postId)
    }

    func fetchUserFullDetail(userId: Int, postId: Int) async throws -> (posts: [Post], comments: [Comment]) {
        return try await networkService.fetchUserFullDetail(forUserId: userId, postId: postId)
    }
}
