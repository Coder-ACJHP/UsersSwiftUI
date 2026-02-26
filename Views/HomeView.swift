//
//  ContentView.swift
//  UsersSwiftUI
//
//  Created by Coder ACJHP on 20.02.2026.
//

import SwiftUI

struct HomeView: View {
    
    // MARK: - State object
    
    @StateObject var viewModel: UserViewModel
    
    // MARK: - Computed Properties
    
    private var addUserToolbarItem: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            Button(action: {
                Task { await viewModel.addSingleUser(withLoading: true) }
            }) {
                if viewModel.isLoading {
                    ProgressView()
                } else {
                    Image(systemName: "plus.circle.fill")
                        .font(.title3)
                }
            }
        }
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "person.3.sequence.fill")
                .font(.system(size: 80))
                .foregroundColor(.gray.opacity(0.5))
            
            Text("Henüz kimse yok!")
                .font(.title2.bold())
            
            Text("Yeni kullanıcılar eklemek için sağ üstteki butona dokunabilirsin.")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Button("Şimdi Yükle") {
                Task { await viewModel.fetchInitialUsers() }
            }
            .buttonStyle(.borderedProminent)
        }
    }
    
    private var addUsersList: some View {
        List(viewModel.users) { user in
            NavigationLink(value: user) {
                UserRowView(user: user)
            }
        }
        .refreshable {
            Task { await viewModel.fetchInitialUsers() }
        }
        // Navigate to DetailView
        .navigationDestination(for: User.self) { user in
            UserDetailView(user: user)
        }
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.users.isEmpty && !viewModel.isLoading {
                    emptyStateView
                } else {
                    addUsersList
                }
            }
            .navigationBarTitleDisplayMode(.automatic)
            .navigationTitle(Text("Users"))
            .toolbar { addUserToolbarItem }
            .searchable(
                text: $viewModel.searchText,
                placement: .navigationBarDrawer(displayMode: .automatic),
                prompt: "Search users..."
            )
            .onChange(of: viewModel.searchText) { _ in
                viewModel.performSearch()
            }

        }
        .baseContainer(isLoading: $viewModel.isLoading, alertItem: $viewModel.activeAlert)
        // Will be called at first launch
        .task { await viewModel.fetchInitialUsers() }
    }
}

#Preview {
    HomeView(
        viewModel: UserViewModel(userUseCase: UserUseCase())
    )
}
