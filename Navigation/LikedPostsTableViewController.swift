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

    lazy var fetchResultController: NSFetchedResultsController<LikedPost> = {
        let request: NSFetchRequest<LikedPost> = LikedPost.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key: "author", ascending: true)]

        let fetchResultController = NSFetchedResultsController(
            fetchRequest: request,
            managedObjectContext: CoreDataManager.shared.viewContext,
            sectionNameKeyPath: nil,
            cacheName: nil
        )
        return fetchResultController
    }()

    override func viewDidLoad() {
        super.viewDidLoad()

        setupView()
        setupButtons()
        setupDelegate()
        fetchResult()
    }

    func setupDelegate() {
        fetchResultController.delegate = self
    }

    func fetchResult() {
        do {
            try fetchResultController.performFetch()
            tableView.reloadData()
        } catch {
            print("Error \(error.localizedDescription)")
        }
    }

    // MARK: - Table view data source

    func setupView() {
        view.backgroundColor = .systemBackground
        title = "Liked posts"
        tableView.register(PostTableViewCell.self, forCellReuseIdentifier: "likedCell")
    }

    func setupButtons() {
        let filterButton = UIBarButtonItem(image: UIImage(systemName: "line.3.horizontal.decrease"), style: .plain, target: self, action: #selector(filterTapped))

        let refreshFilterButton = UIBarButtonItem(image: UIImage(systemName: "arrow.trianglehead.clockwise.rotate.90"), style: .plain, target: self, action: #selector(refreshTapped))

        navigationItem.rightBarButtonItems = [filterButton, refreshFilterButton]
    }

    @objc func filterTapped() {
        let alert = UIAlertController(title: "Filter posts by author in the field below", message: nil, preferredStyle: .alert)
        alert.addTextField { textField in
            textField.placeholder = "Enter author name"
        }
        let applyFilterAction = UIAlertAction(title: "Apply", style: .default) { [weak self] _ in
            guard let author = alert.textFields?.first?.text, !author.isEmpty else { return }
            self?.updateFechRequest(author: author)
        }
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)

        alert.addAction(applyFilterAction)
        alert.addAction(cancelAction)
        present(alert, animated: true)
    }
    
    func updateFechRequest(author: String?) {
        let request: NSFetchRequest<LikedPost> = LikedPost.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key: "author", ascending: true)]
        if let author = author, !author.isEmpty {
            request.predicate = NSPredicate(format: "author == %@", author)
        }
        fetchResultController = NSFetchedResultsController(
            fetchRequest: request,
            managedObjectContext: CoreDataManager.shared.viewContext,
            sectionNameKeyPath: nil,
            cacheName: nil
        )
        fetchResultController.delegate = self
        fetchResult()
    }

    @objc func refreshTapped() {
        updateFechRequest(author: nil)
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return fetchResultController.sections?[section].numberOfObjects ?? 0
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "likedCell", for: indexPath) as? PostTableViewCell else {
            fatalError("Could not dequeue cell")
        }
        let likedPost = fetchResultController.object(at: indexPath)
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

    override func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let deleteAction = UIContextualAction(style: .destructive, title: "Delete post") { [weak self] _, _, completion in
            guard let self = self else { return }
            let postToDelete = self.fetchResultController.object(at: indexPath)
            CoreDataManager.shared.deleteLikedPost(post: postToDelete)
            completion(true)
        }
        return UISwipeActionsConfiguration(actions: [deleteAction])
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

extension LikedPostsTableViewController: NSFetchedResultsControllerDelegate {
    func controller(_ controller: NSFetchedResultsController<any NSFetchRequestResult>, didChange anObject: Any, at indexPath: IndexPath?, for type: NSFetchedResultsChangeType, newIndexPath: IndexPath?) {
        switch type {
        case .insert:
            tableView.insertRows(at: [newIndexPath!], with: .automatic)
        case .delete:
            tableView.deleteRows(at: [indexPath!], with: .automatic)
        case .move:
            tableView.deleteRows(at: [indexPath!], with: .automatic)
            tableView.insertRows(at: [newIndexPath!], with: .automatic)
        case .update:
            tableView.reloadRows(at: [indexPath!], with: .automatic)
        @unknown default:
            break
        }
    }
}
