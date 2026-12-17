//
//  CoreDataManager.swift
//  Navigation
//
//  Created by Anton Kruglov on 09.12.2026.
//

import CoreData
import Foundation
import UIKit

//Some optimization done to the data manager:
//1. Index in liked post model was added to Author attribute to filter by author faster
//2. Data save processs was moved to backgroundContexr (UI will not be blocked)
//3. automaticallyMergesChangesFromParent = true was implemented to refresh viewContext automatically
//4. Double post check implemented by checking postId before saving the post

final class CoreDataManager {
    static let shared = CoreDataManager()
    var doublePost: (() -> Void)?
    
    var viewContext: NSManagedObjectContext {
        return persistentContainer.viewContext
    }

    private lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "LikedPostModel")
        container.loadPersistentStores(completionHandler: { _, error in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        container.viewContext.automaticallyMergesChangesFromParent = true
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
        let context = persistentContainer.viewContext
        let request = LikedPost.fetchRequest()
        let postId = "\(post.author)_\(post.description)"
        request.predicate = NSPredicate(format: "postId == %@", postId)
        let existingPost = try? context.fetch(request)
        if existingPost?.isEmpty == false {
            self.doublePost?()
           return
        }
        let likedPost = LikedPost(context: context)
        likedPost.postId = postId
        likedPost.author = post.author
        likedPost.text = post.description
        likedPost.imageName = post.image
        likedPost.likes = Int64(post.likes)
        likedPost.views = Int64(post.views)
        try? context.save()
    }

    func deleteLikedPost(post: LikedPost) {
        let context = post.managedObjectContext
        context?.delete(post)
        try? context?.save()
    }
    
    func savePostInBackground(_ post: FeedPost, completion: @escaping () -> Void) {
        let postId = "\(post.author)_\(post.description)"
        persistentContainer.performBackgroundTask { context in
            let request = LikedPost.fetchRequest()
            request.predicate = NSPredicate(format: "postId == %@", postId)
            let existingPost = try? context.fetch(request)
            if existingPost?.isEmpty == false {
                DispatchQueue.main.async {
                    self.doublePost?()
                    completion()
                }
               return
            }
            let likedPost = LikedPost(context: context)
            likedPost.postId = postId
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
