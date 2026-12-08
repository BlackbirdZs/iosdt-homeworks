//
//  LikedPostsCoordinator.swift
//  Navigation
//
//  Created by Anton Kruglov on 08.12.2026.
//

import Foundation
import UIKit

class LikedPostsCoordinator: Coordinator {
    var childCoordinators: [Coordinator] = []
    var navigationController: UINavigationController

    weak var parentCoordinator: AppCoordinator?

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    func start() {
        let likedVc = LikedPostsTableViewController()
        likedVc.coordinator = self
        navigationController.pushViewController(likedVc, animated: false)
    }
    
//
//    func openPost(_ post: Post) {
//        let postVc = PostViewController()
//        postVc.post = post
//        navigationController.pushViewController(postVc, animated: true)
//    }
}
