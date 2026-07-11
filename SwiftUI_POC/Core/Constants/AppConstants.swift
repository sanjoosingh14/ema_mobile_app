//
//  AppConstants.swift
//  Application-wide constants
//

import Foundation

struct AppConstants {
    // API Configuration
    static let baseURL = "https://api.ycompany.com/v1"
    static let connectTimeout: TimeInterval = 30
    static let readTimeout: TimeInterval = 30
    
    // Cache Duration
    static let cacheDurationInHours: TimeInterval = 24
    
    // Error Messages
    static let noInternetMessage = "No internet connection. Showing cached data."
    static let serverErrorMessage = "Server error. Please try again later."
    static let unknownErrorMessage = "Unknown error occurred."
    static let validationErrorMessage = "Please check your input."
}
