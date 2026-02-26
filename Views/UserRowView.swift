//
//  UserRowView.swift
//  UsersSwiftUI
//
//  Created by Coder ACJHP on 20.02.2026.
//

import Foundation
import SwiftUI

struct UserRowView: View {
    
    let user: User
    
    var body: some View {
        HStack(spacing: 15) {
            CachedAsyncImage(
                url: URL(string: "https://picsum.photos/seed/\(user.id)/1000/1000"),
                resizeTo: CGSize(width: 256, height: 256)
            ) { image in
                image
                    .resizable()
                    .clipShape(Circle())
            } placeHolder: {
                ProgressView()
            }
            .frame(width: 50, height: 50)
            .aspectRatio(1.0, contentMode: .fit)
            
            VStack(alignment: .leading, spacing: 5) {
                Text(user.name)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(Color.primary)
                Text(user.job)
                    .font(.system(size: 16, weight: .regular))
                    .foregroundStyle(Color.secondary)
            }
        }
        .padding(5)
    }
}
