//
//  BaseContainer.swift
//  UsersSwiftUI
//
//  Created by Coder ACJHP on 22.02.2026.
//

import Foundation
import SwiftUI

struct BaseContainerModifier: ViewModifier {
    @Binding var isLoading: Bool
    @Binding var alertItem: AlertItem?

    func body(content: Content) -> some View {
        content
            .loading(isPresented: isLoading)
            .alert(item: $alertItem) { item in
                Alert(
                    title: Text(item.title),
                    message: Text(item.message),
                    dismissButton: .default(Text(item.buttonTitle))
                )
            }
    }
}

extension View {
    func baseContainer(isLoading: Binding<Bool>, alertItem: Binding<AlertItem?>) -> some View {
        self.modifier(BaseContainerModifier(isLoading: isLoading, alertItem: alertItem))
    }
}
