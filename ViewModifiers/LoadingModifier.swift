//
//  LoadingModifier.swift
//  UsersSwiftUI
//
//  Created by Coder ACJHP on 22.02.2026.
//

import Foundation
import SwiftUI

struct LoadingModifier: ViewModifier {
    
    var isLoading: Bool
    
    func body(content: Content) -> some View {
        content
            .overlay(alignment: .center) {
                if isLoading {
                    ProgressView("Lütfen bekleyin...")
                        .padding()
                        .background(.ultraThinMaterial)
                        .cornerRadius(10)
                        .transition(.asymmetric(
                            insertion: .scale.combined(with: .opacity),
                            removal: .opacity.combined(with: .move(edge: .bottom))
                        ))
                        .allowsHitTesting(false)
                }
            }
            .allowsHitTesting(!isLoading)
    }
}

extension View {
    func loading(isPresented: Bool) -> some View {
        self.modifier(LoadingModifier(isLoading: isPresented))
    }
}
