//
//  MockUserUseCase.swift
//  UsersSwiftUI
//
//  Created by Coder ACJHP on 21.02.2026.
//

import Foundation
import Combine

class MockUserUseCase: UserUseCaseProtocol {

    var shouldReturnError = false
    
    func fetchInitialUsers() async throws -> [User] {
        try await Task.sleep(for: .seconds(0.1)) // Kısa gecikme
        if shouldReturnError { throw NSError(domain: "Test", code: 0) }
        return [User(id: 1, name: "Test User", username: "testuser")]
    }
    
    func fetchSingleUser() async throws -> User {
        return User(id: 2, name: "Single User", username: "single")
    }
    
    func fetchUserPosts(userId: Int) async throws -> [Post] {
        []
    }
    
    func fetchUserPostComments(userId: Int, postId: Int) async throws -> [Comment] {
        []
    }
    
    func fetchUserFullDetail(userId: Int, postId: Int) async throws -> (posts: [Post], comments: [Comment]) {
        ([], [])
    }
}
