//
//  SortedCategoryJokesTableViewController.swift
//  JokesApp
//
//  Created by Anton Kruglov on 01.12.2026.
//

import RealmSwift
import UIKit

class SortedCategoryJokesTableViewController: UITableViewController {
    private var categories: [Category] = []
    private let realm = try? Realm()
    let manager = JokeManager()

    override func viewDidLoad() {
        super.viewDidLoad()

        setupBackground()
        setupTableView()
    }

    func setupBackground() {
        let backGroungImageView = UIImageView(image: UIImage(named: "chuckBg"))
        backGroungImageView.clipsToBounds = true
        backGroungImageView.contentMode = .scaleAspectFill
        tableView.backgroundView = backGroungImageView
    }

    func setupTableView() {
        tableView.backgroundColor = .clear
        tableView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 100, right: 0)
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard let realm = realm else { return }
        categories = Array(realm.objects(Category.self).sorted(byKeyPath: "id"))
        tableView.reloadData()
    }

    // MARK: - Table view data source

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return categories.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        var config = UIListContentConfiguration.cell()
        config.image = UIImage(systemName: "folder.fill")
        config.text = categories[indexPath.row].id
        // Configure the cell...
        config.textProperties.font = .boldSystemFont(ofSize: 20)
        config.textProperties.color = .systemPink
        config.imageToTextPadding = 10
        cell.backgroundColor = UIColor.white.withAlphaComponent(0.5)
        cell.accessoryType = .disclosureIndicator
        cell.contentConfiguration = config
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let category = categories[indexPath.row]
        let vc = JokesByCategoryTableViewController(categoryId: category.id)
        navigationController?.pushViewController(vc, animated: true)
    }

//    // Override to support conditional editing of the table view.
//    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
//        // Return false if you do not want the specified item to be editable.
//        return true

//        // Override to support editing the table view.
//        func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
//            if editingStyle == .delete {
//                manager.deleteJoke(index: indexPath.row)
//                tableView.deleteRows(at: [indexPath], with: .fade)
//            } else if editingStyle == .insert {
//                // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
//            }
//        }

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
