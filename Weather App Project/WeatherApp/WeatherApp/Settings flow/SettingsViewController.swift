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

    private lazy var windSpeedLabel: UILabel = {
        let windSpeedLabel = UILabel()
        windSpeedLabel.translatesAutoresizingMaskIntoConstraints = false
        windSpeedLabel.text = "Скорость ветра"
        
        return windSpeedLabel
    }()

    private lazy var timeFormatLabel: UILabel = {
        let timeFormatLabel = UILabel()
        timeFormatLabel.translatesAutoresizingMaskIntoConstraints = false
        timeFormatLabel.text = "Формат времени"
        
        return timeFormatLabel
    }()

    private lazy var notificationsLabel: UILabel = {
        let notificationsLabel = UILabel()
        notificationsLabel.translatesAutoresizingMaskIntoConstraints = false
        notificationsLabel.text = "Уведомления"
        
        return notificationsLabel
    }()
    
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
        //some code here
    }

    func addSubviews() {
        view.addSubview(settingsCard)
        settingsCard.addSubview(settingsNameLabel)
        settingsCard.addSubview(tempLabel)
        settingsCard.addSubview(windSpeedLabel)
        settingsCard.addSubview(timeFormatLabel)
        settingsCard.addSubview(notificationsLabel)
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
            
            windSpeedLabel.topAnchor.constraint(equalTo: tempLabel.bottomAnchor, constant: 40),
            windSpeedLabel.leadingAnchor.constraint(equalTo: settingsNameLabel.leadingAnchor),
            
            timeFormatLabel.topAnchor.constraint(equalTo: windSpeedLabel.bottomAnchor, constant: 40),
            timeFormatLabel.leadingAnchor.constraint(equalTo: settingsNameLabel.leadingAnchor),
            
            notificationsLabel.topAnchor.constraint(equalTo: timeFormatLabel.bottomAnchor, constant: 40),
            notificationsLabel.leadingAnchor.constraint(equalTo: settingsNameLabel.leadingAnchor),
            
            setButton.centerXAnchor.constraint(equalTo: settingsCard.centerXAnchor),
            setButton.bottomAnchor.constraint(equalTo: settingsCard.bottomAnchor, constant: -20),
            setButton.heightAnchor.constraint(equalToConstant: 50),
            setButton.widthAnchor.constraint(equalToConstant: 300),
        ]
        )
    }
}
