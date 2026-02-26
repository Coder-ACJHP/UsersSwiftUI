//
//  UserDetailViewModel.swift
//  UsersSwiftUI
//
//  Created by Coder ACJHP on 20.02.2026.
//

import Foundation
import Combine

@MainActor
class UserDetailViewModel: ObservableObject {
    
    private let userUseCase: UserUseCaseProtocol
    let userId: Int
    
    @Published var posts: [Post] = []
    @Published var comments: [Comment] = []
    @Published var isLoading: Bool = false
    @Published var activeAlert: AlertItem?
    
    init(userId: Int, userUseCase: UserUseCaseProtocol) {
        self.userId = userId
        self.userUseCase = userUseCase
    }
    
    func fetchUserDetails() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let (posts, comments) = try await userUseCase.fetchUserFullDetail(userId: userId, postId: 1)
            
            self.posts = posts
            self.comments = comments
            
        } catch {
            activeAlert = AlertItem(
                title: "Api Error",
                message: error.localizedDescription
            )
        }
    }
}

