//
//  UserDetailView.swift
//  UsersSwiftUI
//
//  Created by Coder ACJHP on 20.02.2026.
//

import Foundation
import SwiftUI

struct UserDetailView: View {
    
    // MARK: - State object
    
    @Environment(\.dismiss) var dismiss
    @State private var isAppeared: Bool = false
    @StateObject private var viewModel: UserDetailViewModel
    let user: User
    
    // MARK: - Subviews
    private var userInfoSection: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(user.name).font(.title.bold())
            Text(user.job).foregroundColor(.secondary)
        }
    }
    
    private var postsList: some View {
        ForEach(viewModel.posts) { post in
            VStack(alignment: .leading, spacing: 8) {
                Text(post.title).font(.headline).lineLimit(1)
                Text(post.body).font(.subheadline).foregroundColor(.secondary).lineLimit(2)
                Divider()
            }
            .padding(.vertical, 5)
        }
    }
    
    init(user: User) {
        self.user = user
        self._viewModel = StateObject(wrappedValue: UserDetailViewModel(userId: user.id, userUseCase: UserUseCase()))
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // MARK: - Header (Parallax Image)
                GeometryReader { geometry in
                    let minY = geometry.frame(in: .global).minY
                    
                    CachedAsyncImage(
                        url: URL(string: "https://picsum.photos/seed/\(user.id)/1000/1000"),
                        resizeTo: nil
                    ) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: geometry.size.width, height: geometry.size.height + (minY > 0 ? minY : 0))
                            .clipped()
                            .offset(y: minY > 0 ? -minY : 0) // Aşağı çektikçe yukarı yapışık kalıp büyüsün
                    } placeHolder: {
                        ProgressView()
                    }
                }
                .frame(height: 300)
                
                // MARK: - User Info & Posts
                VStack(alignment: .leading, spacing: 15) {
                    userInfoSection
                        .padding(.top, 15)
                    
                    Text("User Posts")
                        .font(.title2.bold())
                        .padding(.top)
                    
                    if viewModel.isLoading {
                        ProgressView().frame(maxWidth: .infinity)
                    } else {
                        postsList
                    }
                }
                .padding(.horizontal)
                .background(Color(uiColor: .systemBackground)) // İçeriğin resmin üzerine çıkması için
                .cornerRadius(25) // Opsiyonel: Köşe yuvarlama
                .offset(y: -30) // Resmi hafiften kessin
            }
            
        }
        .coordinateSpace(name: "SCROLL")
        .ignoresSafeArea(.container, edges: .top) // Resim çentiğe kadar gitsin
        .opacity(isAppeared ? 1 : 0)
        .offset(y: isAppeared ? 0 : 20)
        .onAppear {
            withAnimation(.smooth) { isAppeared = true }
        }
        .baseContainer(isLoading: $viewModel.isLoading, alertItem: $viewModel.activeAlert)
        .task { await viewModel.fetchUserDetails() }
    }
}
