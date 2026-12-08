//
//  AppCoordinator.swift
//  Navigation
//
//  Created by Anton Kruglov on 21.10.2026.
//

import Foundation
import UIKit

class AppCoordinator: Coordinator {
    var childCoordinators: [Coordinator] = []
    var navigationController: UINavigationController
    var profileNavigationController = UINavigationController()
    var loginNavigationController = UINavigationController()
    var likedPostsNavigationController = UINavigationController()
    var window: UIWindow
    var tabBarController = UITabBarController()

    init(window: UIWindow) {
        navigationController = UINavigationController()
        self.window = window
    }

    func start() {
        let feedCoordinator = FeedCoordinator(navigationController: navigationController)
        feedCoordinator.parentCoordinator = self
        childCoordinators.append(feedCoordinator)
        feedCoordinator.start()
        navigationController.tabBarItem.title = "Feed"
        navigationController.tabBarItem.tag = 0
        navigationController.tabBarItem.image = UIImage(systemName: "square.fill.text.grid.1x2")

        let profileCoordinator = ProfileCoordinator(navigationController: profileNavigationController)
        profileCoordinator.parentCoordinator = self
        childCoordinators.append(profileCoordinator)
        profileCoordinator.start()

        profileNavigationController.tabBarItem.title = "Profile"
        profileNavigationController.tabBarItem.tag = 1
        profileNavigationController.tabBarItem.image = UIImage(systemName: "figure")

        let loginCoordinator = LoginCoordinator(navigationController: loginNavigationController)
        loginCoordinator.parentCoordinator = self
        childCoordinators.append(loginCoordinator)
        loginCoordinator.start()
        loginNavigationController.tabBarItem.title = "Login"
        loginNavigationController.tabBarItem.tag = 2
        loginNavigationController.tabBarItem.image = UIImage(systemName: "person.crop.rectangle.stack")
        
        let likedPostsCoordinator = LikedPostsCoordinator(navigationController: likedPostsNavigationController)
        likedPostsCoordinator.parentCoordinator = self
        likedPostsCoordinator.start()
        likedPostsNavigationController.tabBarItem.title = "Liked Posts"
        likedPostsNavigationController.tabBarItem.tag = 3
        likedPostsNavigationController.tabBarItem.image = UIImage(systemName: "heart.fill")

        tabBarController.viewControllers = [navigationController, profileNavigationController, loginNavigationController, likedPostsNavigationController]
        tabBarController.selectedIndex = 2
        window.rootViewController = tabBarController
        window.makeKeyAndVisible()
    }

    func showUser(_ user: User) {
        tabBarController.selectedIndex = 1
        guard let profileNavController = tabBarController.viewControllers?[1] as? UINavigationController,
              let profileVC = profileNavController.viewControllers.first as? ProfileViewController else {
            return
        }
        profileVC.user = user
    }
}
