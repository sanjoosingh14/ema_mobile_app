//
//  UserModel.swift
//  User authentication model
//

import Foundation

struct User: Codable {
    let id: String
    let email: String
    let name: String
    let phone: String?
    let address: String?
    let createdAt: Date?
}

struct LoginRequest: Codable {
    let email: String
    let password: String
}

struct LoginResponse: Codable {
    let token: String
    let user: User
}
