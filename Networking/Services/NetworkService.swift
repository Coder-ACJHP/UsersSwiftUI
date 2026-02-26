//
//  NetworkService.swift
//  UsersSwiftUI
//
//  Created by Coder ACJHP on 21.02.2026.
//

import Foundation

class NetworkService {
    static let shared = NetworkService()
    
    private let baseURL = "https://jsonplaceholder.typicode.com"
    
    
    func fetchUserData() async throws -> User {
        let endPoint = "/users/\(Int.random(in: 1...10))"
        return try await request(endPoint: endPoint) as User
    }
    
    func fetchAllUsers() async throws -> [User] {
        let endPoint = "/users"
        return try await request(endPoint: endPoint) as [User]
    }
    
    func fetchUserPosts(forUserId id: Int) async throws -> [Post] {
        let endPoint = "/posts?userId=\(id)"
        return try await request(endPoint: endPoint) as [Post]
    }
    
    func fetchUserPostComments(forUserId id: Int, postId: Int) async throws -> [Comment] {
        let endPoint = "/comments?postId=\(postId)&userId=\(id)"
        return try await request(endPoint: endPoint) as [Comment]
    }
    
    func fetchUserFullDetail(forUserId id: Int, postId: Int) async throws -> ([Post], [Comment]) {
        async let posts = fetchUserPosts(forUserId: id)
        async let comments = fetchUserPostComments(forUserId: id, postId: postId)
        
        return try await (posts, comments)
    }
}

extension NetworkService {
    func request<T: Codable>(endPoint: String) async throws -> T {
        let urlString = baseURL + endPoint
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard (response as? HTTPURLResponse)?.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder().decode(T.self, from: data)
    }
}
