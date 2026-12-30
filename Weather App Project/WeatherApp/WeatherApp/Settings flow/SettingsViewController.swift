//
//  SettingsViewController.swift
//  WeatherApp
//
//  Created by Anton Kruglov on 29.12.2026.
//

import UIKit

class SettingsViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        setupView()
        addSubviews()
        setupConstraints()
        // Do any additional setup after loading the view.
    }

    func setupView() {
        view.backgroundColor = .blue
    }

    private lazy var settingsCard: UIView = {
        let settingsCard = UIView()
        settingsCard.translatesAutoresizingMaskIntoConstraints = false
        settingsCard.backgroundColor = .systemBackground
        settingsCard.layer.cornerRadius = 10
        
        return settingsCard
    }()

    private lazy var settingsNameLabel: UILabel = {
        let settingsNameLabel = UILabel()
        settingsNameLabel.translatesAutoresizingMaskIntoConstraints = false
        settingsNameLabel.text = "Настройки"
        settingsNameLabel.font = .monospacedSystemFont(ofSize: 20, weight: .bold)

        return settingsNameLabel
    }()

    private lazy var tempLabel: UILabel = {
        let tempLabel = UILabel()
        tempLabel.translatesAutoresizingMaskIntoConstraints = false
        tempLabel.text = "Температура"
        
        return tempLabel
    }()
    
    private lazy var tempControl: UISegmentedControl = {
        let tempControl = UISegmentedControl(items: ["C", "F"])
        tempControl.translatesAutoresizingMaskIntoConstraints = false
        tempControl.selectedSegmentIndex = 0
        let temp = UserDefaults.standard.string(forKey: "temperatureUnit") ?? "C"
        tempControl.selectedSegmentIndex = (temp == "C") ? 0 : 1
        tempControl.addTarget(self, action: #selector(setTemp), for: .valueChanged)
        return tempControl
    }()
    
    @objc func setTemp() {
        let tempValue = tempControl.selectedSegmentIndex == 0 ? "C" : "F"
        UserDefaults.standard.set(tempValue, forKey: "temperatureUnit")
    }

    private lazy var windSpeedLabel: UILabel = {
        let windSpeedLabel = UILabel()
        windSpeedLabel.translatesAutoresizingMaskIntoConstraints = false
        windSpeedLabel.text = "Скорость ветра"
        
        
        return windSpeedLabel
    }()
    
    
    private lazy var windFormatControl: UISegmentedControl = {
        let windFormatControl = UISegmentedControl(items: ["Mi", "Km"])
        windFormatControl.translatesAutoresizingMaskIntoConstraints = false
        windFormatControl.selectedSegmentIndex = 0
        let wind = UserDefaults.standard.string(forKey: "windUnit") ?? "Mi"
        windFormatControl.selectedSegmentIndex = (wind == "Mi") ? 0 : 1
        windFormatControl.addTarget(self, action: #selector(setWind), for: .valueChanged)

        return windFormatControl
    }()
    
    @objc func setWind() {
        let windValue = windFormatControl.selectedSegmentIndex == 0 ? "Mi" : "Km"
        UserDefaults.standard.set(windValue, forKey: "windUnit")
    }

    private lazy var timeFormatLabel: UILabel = {
        let timeFormatLabel = UILabel()
        timeFormatLabel.translatesAutoresizingMaskIntoConstraints = false
        timeFormatLabel.text = "Формат времени"
        
        return timeFormatLabel
    }()
    
    private lazy var timeFormatControl: UISegmentedControl = {
        let timeFormatControl = UISegmentedControl(items: ["12", "24"])
        timeFormatControl.translatesAutoresizingMaskIntoConstraints = false
        timeFormatControl.selectedSegmentIndex = 0
        let timeFormat = UserDefaults.standard.string(forKey: "timeFormat") ?? "12"
        timeFormatControl.selectedSegmentIndex = (timeFormat == "12") ? 0 : 1
        timeFormatControl.addTarget(self, action: #selector(setTimeFormat), for: .valueChanged)
        
        return timeFormatControl
    }()
    
    @objc func setTimeFormat() {
        let timeValue = timeFormatControl.selectedSegmentIndex == 0 ? "12" : "24"
        UserDefaults.standard.set(timeValue, forKey: "timeFormat")
    }

    private lazy var notificationsLabel: UILabel = {
        let notificationsLabel = UILabel()
        notificationsLabel.translatesAutoresizingMaskIntoConstraints = false
        notificationsLabel.text = "Уведомления"
        
        return notificationsLabel
    }()
    
    private lazy var notificationsControl: UISegmentedControl = {
        let notificationsControl = UISegmentedControl(items: ["On", "Off"])
        notificationsControl.translatesAutoresizingMaskIntoConstraints = false
        notificationsControl.selectedSegmentIndex = 0
        let notification = UserDefaults.standard.string(forKey: "notification") ?? "On"
        notificationsControl.selectedSegmentIndex = (notification == "On") ? 0 : 1
        notificationsControl.addTarget(self, action: #selector(setNotifications), for: .valueChanged)
        
        return notificationsControl
    }()

    @objc func setNotifications() {
        let notificationValue = notificationsControl.selectedSegmentIndex == 0 ? "On" : "Off"
        UserDefaults.standard.set(notificationValue, forKey: "notification")
    }

    private lazy var setButton: UIButton = {
    let setButton = UIButton()
        setButton.translatesAutoresizingMaskIntoConstraints = false
        setButton.addTarget(self, action: #selector(setButtonTapped), for: .touchUpInside)
        setButton.setTitle("Установить", for: .normal)
        setButton.setTitleColor(UIColor.white, for: .normal)
        setButton.layer.cornerRadius = 10
        setButton.backgroundColor = .orange
        
        return setButton
    }()
    
    @objc func setButtonTapped() {
        navigationController?.popViewController(animated: true)
    }

    func addSubviews() {
        view.addSubview(settingsCard)
        settingsCard.addSubview(settingsNameLabel)
        settingsCard.addSubview(tempLabel)
        settingsCard.addSubview(windSpeedLabel)
        settingsCard.addSubview(timeFormatLabel)
        settingsCard.addSubview(notificationsLabel)
        settingsCard.addSubview(tempControl)
        settingsCard.addSubview(windFormatControl)
        settingsCard.addSubview(timeFormatControl)
        settingsCard.addSubview(notificationsControl)
        settingsCard.addSubview(setButton)
    }

    func setupConstraints() {
        NSLayoutConstraint.activate([

            settingsCard.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            settingsCard.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            settingsCard.heightAnchor.constraint(equalToConstant: 400),
            settingsCard.widthAnchor.constraint(equalToConstant: 350),

            settingsNameLabel.topAnchor.constraint(equalTo: settingsCard.topAnchor, constant: 25),
            settingsNameLabel.leadingAnchor.constraint(equalTo: settingsCard.leadingAnchor, constant: 20),
            
            tempLabel.topAnchor.constraint(equalTo: settingsNameLabel.bottomAnchor, constant: 20),
            tempLabel.leadingAnchor.constraint(equalTo: settingsNameLabel.leadingAnchor),
            
            tempControl.topAnchor.constraint(equalTo: tempLabel.topAnchor),
            tempControl.trailingAnchor.constraint(equalTo: settingsCard.trailingAnchor, constant: -15),
            
            windSpeedLabel.topAnchor.constraint(equalTo: tempLabel.bottomAnchor, constant: 40),
            windSpeedLabel.leadingAnchor.constraint(equalTo: settingsNameLabel.leadingAnchor),
            
            windFormatControl.topAnchor.constraint(equalTo: windSpeedLabel.topAnchor),
            windFormatControl.trailingAnchor.constraint(equalTo: tempControl.trailingAnchor),
            
            timeFormatLabel.topAnchor.constraint(equalTo: windSpeedLabel.bottomAnchor, constant: 40),
            timeFormatLabel.leadingAnchor.constraint(equalTo: settingsNameLabel.leadingAnchor),
            
            timeFormatControl.topAnchor.constraint(equalTo: timeFormatLabel.topAnchor),
            timeFormatControl.trailingAnchor.constraint(equalTo: tempControl.trailingAnchor),
            
            notificationsLabel.topAnchor.constraint(equalTo: timeFormatLabel.bottomAnchor, constant: 40),
            notificationsLabel.leadingAnchor.constraint(equalTo: settingsNameLabel.leadingAnchor),
            
            notificationsControl.topAnchor.constraint(equalTo: notificationsLabel.topAnchor),
            notificationsControl.trailingAnchor.constraint(equalTo: tempControl.leadingAnchor),
            
            setButton.centerXAnchor.constraint(equalTo: settingsCard.centerXAnchor),
            setButton.bottomAnchor.constraint(equalTo: settingsCard.bottomAnchor, constant: -20),
            setButton.heightAnchor.constraint(equalToConstant: 50),
            setButton.widthAnchor.constraint(equalToConstant: 300),
        ]
        )
    }
}
