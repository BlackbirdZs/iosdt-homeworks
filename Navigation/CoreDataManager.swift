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
        let container = NSPersistentContainer(name: "LikedPostModel")
        container.loadPersistentStores(completionHandler: { _, error in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        return container
    }()

    func fetchLikedPost(author: String? = nil) -> [LikedPost] {
        let request = LikedPost.fetchRequest()
        if let author = author, !author.isEmpty {
            request.predicate = NSPredicate(format: "author == %@", author)
        }
        return (try? persistentContainer.viewContext.fetch(request)) ?? []
    }

    func savePost(_ post: FeedPost) {
        let likedPost = LikedPost(context: persistentContainer.viewContext)
        let context = likedPost.managedObjectContext
        likedPost.postId = "\(post.author)_\(post.description)"
        likedPost.author = post.author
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
    
    func savePostInBackground(_ post: FeedPost, completion: @escaping () -> Void) {
        persistentContainer.performBackgroundTask { context in
            let likedPost = LikedPost(context: context)
            likedPost.postId = "\(post.author)_\(post.description)"
            likedPost.author = post.author
            likedPost.text = post.description
            likedPost.imageName = post.image
            likedPost.likes = Int64(post.likes)
            likedPost.views = Int64(post.views)
            try? context.save()
            DispatchQueue.main.async {
                completion()
            }
        }
    }
}
