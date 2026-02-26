//
//  UsersSwiftUIApp.swift
//  UsersSwiftUI
//
//  Created by Coder ACJHP on 20.02.2026.
//

import SwiftUI

@main
struct UsersSwiftUIApp: App {
    
    var body: some Scene {
        WindowGroup {
            HomeView(viewModel: UserViewModel(userUseCase: UserUseCase()))
        }
    }
}
