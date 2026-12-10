//
//  LikedPostsTableViewController.swift
//  Navigation
//
//  Created by Anton Kruglov on 08.12.2026.
//

import CoreData
import UIKit

class LikedPostsTableViewController: UITableViewController {
    weak var coordinator: LikedPostsCoordinator?
    var likedPosts: [LikedPost] = []

    override func viewDidLoad() {
        super.viewDidLoad()

        setupView()
    }

    // MARK: - Table view data source

    func setupView() {
        view.backgroundColor = .systemBackground
        title = "Liked posts"
        tableView.register(PostTableViewCell.self, forCellReuseIdentifier: "likedCell")
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        likedPosts = CoreDataManager.shared.fetchLikedPost()
        tableView.reloadData()
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return likedPosts.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "likedCell", for: indexPath) as? PostTableViewCell else {
            fatalError("Could not dequeue cell")
        }
        let likedPost = likedPosts[indexPath.row]
        let feedPost = FeedPost(
            author: likedPost.author ?? "",
            description: likedPost.text ?? "",
            image: likedPost.imageName ?? "",
            likes: Int(likedPost.likes),
            views: Int(likedPost.views)
        )
        // Configure the cell...
        cell.configure(with: feedPost)
        return cell
    }

    // Override to support conditional editing of the table view.
    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the specified item to be editable.
        return true
    }

    // Override to support editing the table view.
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            let post = likedPosts[indexPath.row]
            CoreDataManager.shared.deleteLikedPost(post: post)
            likedPosts.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .fade)
        } else if editingStyle == .insert {
            // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
        }
    }

    /*
     // Override to support rearranging the table view.
     override func tableView(_ tableView: UITableView, moveRowAt fromIndexPath: IndexPath, to: IndexPath) {

     }
     */

    /*
     // Override to support conditional rearranging of the table view.
     override func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
         // Return false if you do not want the item to be re-orderable.
         return true
     }
     */

    /*
     // MARK: - Navigation

     // In a storyboard-based application, you will often want to do a little preparation before navigation
     override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
         // Get the new view controller using segue.destination.
         // Pass the selected object to the new view controller.
     }
     */
}
