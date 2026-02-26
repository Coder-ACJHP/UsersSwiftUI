//
//  AlertItem.swift
//  UsersSwiftUI
//
//  Created by Coder ACJHP on 22.02.2026.
//

import Foundation

struct AlertItem: Identifiable {
    let id = UUID()
    let title: String
    let message: String
    let buttonTitle: String = "Tamam"
}
