//
//  CoreDataManager.swift
//  Navigation
//
//  Created by Anton Kruglov on 09.12.2026.
//

import CoreData
import Foundation

final class CoreDataManager {
    static let shared = CoreDataManager()

    private lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "likedPostManager")
        container.loadPersistentStores(completionHandler: { _, error in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        return container
    }()

    func fetchLikedPost() -> [LikedPost] {
        let request = LikedPost.fetchRequest()
        return (try? persistentContainer.viewContext.fetch(request)) ?? []
    }

    func savePost(_ post: FeedPost) {
        let likedPost = LikedPost(context: persistentContainer.viewContext)
        let context = likedPost.managedObjectContext
        likedPost.postId = UUID().uuidString
        likedPost.author = post.author
        likedPost.imageName = post.image
        likedPost.text = post.description
        likedPost.imageName = post.image
        likedPost.likes = Int64(post.likes)
        likedPost.views = Int64(post.views)
        try? context?.save()
    }

    func deleteLikedPost(post: LikedPost) {
        let context = post.managedObjectContext
        context?.delete(post)
        try? context?.save()
    }
}
