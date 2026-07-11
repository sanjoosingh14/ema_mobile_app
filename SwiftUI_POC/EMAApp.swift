//
//  EMAApp.swift
//  EMA - eCommerce Mobile Application
//
//  MVVM Architecture with Clean Separation of Concerns
//

import SwiftUI

@main
struct EMAApp: App {
    @StateObject private var appCoordinator = AppCoordinator()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $appCoordinator.navigationPath) {
                appCoordinator.getCurrentView()
                    .navigationDestinations(for: AppCoordinator.NavigationDestination.self) { destination in
                        appCoordinator.getDestinationView(for: destination)
                    }
            }
            .environmentObject(appCoordinator)
        }
    }
}
