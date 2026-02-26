//
//  UserViewModel.swift
//  UsersSwiftUI
//
//  Created by Coder ACJHP on 20.02.2026.
//

import Foundation
import Combine

@MainActor
class UserViewModel: ObservableObject {
    
    @Published var users: [User] = []
    @Published var isLoading: Bool = false
    @Published var activeAlert: AlertItem?
    @Published var searchText: String = ""
    
    private var allUsers: [User] = []
    
    // Local search result
    var filteredUsers: [User] {
        searchText == "" ? allUsers : allUsers.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }
    
    // Online search
    private var searchTask: Task<Void, Never>?
    
    func performSearch() {
        searchTask?.cancel()
        searchTask = Task {
            // Debouncing
            try? await Task.sleep(nanoseconds: 300_000_000) // 0.3 saniye
            // Perform search (simulate api search)
            if !Task.isCancelled {
                users = filteredUsers
            }
        }
    }
    
    private let userUseCase: UserUseCaseProtocol
    
    init(userUseCase: UserUseCaseProtocol) {
        self.userUseCase = userUseCase
    }
    
    func fetchInitialUsers() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            self.users = try await userUseCase.fetchInitialUsers()
            self.allUsers = users
        } catch {
            activeAlert = AlertItem(
                title: "Api Error",
                message: error.localizedDescription
            )
        }
    }
    
    func addSingleUser(withLoading: Bool) async {
        if withLoading { isLoading = true }
        defer { isLoading = false }
        
        do {
            let user = try await userUseCase.fetchSingleUser()
            self.users.append(user)
        } catch {
            activeAlert = AlertItem(
                title: "Api Error",
                message: error.localizedDescription
            )
        }
    }
}

