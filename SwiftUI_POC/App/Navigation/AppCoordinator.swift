//
//  AppCoordinator.swift
//  Handles app-wide navigation and routing
//

import SwiftUI

class AppCoordinator: ObservableObject {
    @Published var navigationPath = NavigationPath()
    @Published var isLoggedIn = false
    
    enum NavigationDestination: Hashable {
        case home
        case productList
        case productDetail(String)
        case cart
        case login
        case checkout
    }
    
    func navigate(to destination: NavigationDestination) {
        navigationPath.append(destination)
    }
    
    func pop() {
        navigationPath.removeLast()
    }
    
    func popToRoot() {
        navigationPath.removeLast(navigationPath.count)
    }
    
    @ViewBuilder
    func getCurrentView() -> some View {
        if isLoggedIn {
            HomeView()
        } else {
            LoginView()
        }
    }
    
    @ViewBuilder
    func getDestinationView(for destination: NavigationDestination) -> some View {
        switch destination {
        case .home:
            HomeView()
        case .productList:
            ProductListView()
        case .productDetail(let productId):
            ProductDetailView(productId: productId)
        case .cart:
            CartView()
        case .login:
            LoginView()
        case .checkout:
            CheckoutView()
        }
    }
}
