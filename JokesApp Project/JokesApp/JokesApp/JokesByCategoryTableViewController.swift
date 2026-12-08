//
//  JokesByCategoryTableViewController.swift
//  JokesApp
//
//  Created by Anton Kruglov on 03.12.2026.
//

import RealmSwift
import UIKit

class JokesByCategoryTableViewController: UITableViewController {
    private let realm = try? Realm()
    private var jokes: [Joke] = []
    let categoryId: String

    init(categoryId: String) {
        self.categoryId = categoryId
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        setupBackground()
        setupView()
        setupTableView()
    }

    func setupBackground() {
        let backGroungImageView = UIImageView(image: UIImage(named: "chuckBg3"))
        backGroungImageView.clipsToBounds = true
        backGroungImageView.contentMode = .scaleAspectFill
        tableView.backgroundView = backGroungImageView
    }

    func setupTableView() {
        tableView.backgroundColor = .clear
        tableView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 100, right: 0)
    }

    func setupView() {
        title = categoryId
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)

        if let allJokes = realm?.objects(Joke.self) {
            let filtered = allJokes.filter("category.id == %@", categoryId)
            jokes = Array(filtered)
        }
        tableView.reloadData()
    }

    // MARK: - Table view data source

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return jokes.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        var config = UIListContentConfiguration.cell()
        let joke = jokes[indexPath.row]
        config.image = UIImage(systemName: "quote.bubble.fill")
        config.text = joke.text
        config.textProperties.numberOfLines = .max
        // Configure the cell...
        config.textProperties.font = .boldSystemFont(ofSize: 20)
        config.textProperties.color = .systemPink
        config.imageToTextPadding = 10
        cell.backgroundColor = UIColor.white.withAlphaComponent(0.5)
        cell.accessoryType = .none
        cell.selectionStyle = .none
        cell.contentConfiguration = config
        return cell
    }

    /*
     // Override to support conditional editing of the table view.
     override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
         // Return false if you do not want the specified item to be editable.
         return true
     }
     */

    /*
     // Override to support editing the table view.
     override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
         if editingStyle == .delete {
             // Delete the row from the data source
             tableView.deleteRows(at: [indexPath], with: .fade)
         } else if editingStyle == .insert {
             // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
         }
     }
     */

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
