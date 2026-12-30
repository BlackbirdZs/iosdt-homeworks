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
        addSubviews()
        registerCell()
        setupConstraints()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if let weather = viewModel.weather.first, let city = viewModel.city {
            headerView.configure(with: weather, city: city)
        }
        tableView.reloadData()
    }

    func showAlert() {
        AlertHelper.shared.showAlert(message: "random text", from: self)
    }
    
    private lazy var settingsButton: UIButton = {
        let settingsButton = UIButton()
        settingsButton.translatesAutoresizingMaskIntoConstraints = false
        settingsButton.setImage(UIImage(systemName: "gearshape.fill"), for: .normal)
        settingsButton.addTarget(self, action: #selector(settingsButtonTapped), for: .touchUpInside)
        
        return settingsButton
    }()
    
    @objc func settingsButtonTapped() {
        let settingsVc = SettingsViewController()
        navigationController?.pushViewController(settingsVc, animated: true)
    }
    
    private lazy var locationButton: UIButton = {
        let locationButton = UIButton()
        locationButton.translatesAutoresizingMaskIntoConstraints = false
        locationButton.setImage(UIImage(systemName: "location.fill"), for: .normal)
        locationButton.addTarget(self, action: #selector(locationButtonTapped), for: .touchUpInside)
        
        return locationButton
    }()
    
    @objc func locationButtonTapped() {
        let locationVc = GeoLocationViewController()
        navigationController?.pushViewController(locationVc, animated: true)
    }
    
    private lazy var weatherDeatilsButton: UIButton = {
        let weatherDeatilsButton = UIButton()
        weatherDeatilsButton.translatesAutoresizingMaskIntoConstraints = false
        weatherDeatilsButton.setTitle("Подробнее на 24 часа", for: .normal)
        weatherDeatilsButton.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .regular)
        weatherDeatilsButton.setTitleColor(UIColor.white, for: .normal)
        weatherDeatilsButton.backgroundColor = .clear
        weatherDeatilsButton.addTarget(self, action: #selector(weatherDetailsButtonTapped), for: .touchUpInside)
        return weatherDeatilsButton
    }()
    
    @objc func weatherDetailsButtonTapped() {
        let weatherDetailsVc = WeatherDetailsTableViewController()
        navigationController?.pushViewController(weatherDetailsVc, animated: true)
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
        } else {
            viewModel.addCity(text: "Москва")
        }
    }

    func addSubviews() {
        view.addSubview(settingsButton)
        view.addSubview(locationButton)
        view.addSubview(weatherDeatilsButton)
    }

    func setupConstraints() {
        let safeArea = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            settingsButton.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 15),
            settingsButton.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 10),
            
            locationButton.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -15),
            locationButton.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 10),
    
            weatherDeatilsButton.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 5),
            weatherDeatilsButton.centerXAnchor.constraint(equalTo: safeArea.centerXAnchor),
            weatherDeatilsButton.heightAnchor.constraint(equalToConstant: 50),
            weatherDeatilsButton.widthAnchor.constraint(equalToConstant: 200),
        ]
        )
    }

    func registerCell() {
        tableView.register(WeatherDayCell.self, forCellReuseIdentifier: "reuseIdentifier")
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
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "reuseIdentifier", for: indexPath) as? WeatherDayCell else { fatalError("Could not dequeue cell") }
        if let weather = viewModel.weatherForDay(at: indexPath.row) {
            cell.configure(with: weather)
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
