//
//  WeatherTableViewController.swift
//  WeatherApp
//
//  Created by Anton Kruglov on 23.12.2026.
//

import UIKit

final class WeatherTableViewController: UITableViewController {
    var viewModel = WeatherViewModel()

    let headerView = WeatherHeaderView()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        registerCell()
    }

    func showAlert() {
        AlertHelper.shared.showAlert(message: "random text", from: self)
    }

    func setupView() {
        view.backgroundColor = .systemBackground
        headerView.frame = CGRect(x: 0, y: 0, width: tableView.bounds.width, height: 250)
        tableView.tableHeaderView = headerView

        viewModel.onWeatherUpdated = { [weak self] in
            guard let self else { return }
            if let weather = self.viewModel.weather.first, let city = self.viewModel.city {
                self.headerView.configure(with: weather, city: city)
            }
            self.tableView.reloadData()
        }

        viewModel.onError = { [weak self] in
            self?.showAlert()
        }

        if let city = CoreDataManager.shared.fetchCities().first {
            viewModel.loadWeather(for: city)
        }
        viewModel.addCity(text: "Харьков")
    }

    func registerCell() {
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "reuseIdentifier")
    }

    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return viewModel.numberOfDays()
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "reuseIdentifier", for: indexPath)
        if let weather = viewModel.weatherForDay(at: indexPath.row) {
            cell.textLabel?.text = "\(Int(weather.tempMin))° - \(Int(weather.tempMax))°"
            cell.detailTextLabel?.text = weather.weatherDescription
        }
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
