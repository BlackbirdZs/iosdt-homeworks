//
//  WeatherHeaderView.swift
//  WeatherApp
//
//  Created by Anton Kruglov on 25.12.2026.
//

import Foundation
import UIKit

class WeatherHeaderView: UIView {
    override init(frame: CGRect) {
        super.init(frame: frame)
        // here funcs ui
        setupView()
        addSubviews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private lazy var tempLabel: UILabel = {
        let tempLabel = UILabel()
        tempLabel.translatesAutoresizingMaskIntoConstraints = false
        tempLabel.textColor = .white
        tempLabel.font = UIFont.systemFont(ofSize: 35, weight: .bold)

        return tempLabel
    }()

    private lazy var descriptionLabel: UILabel = {
        let descriptionLabel = UILabel()
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        descriptionLabel.font = UIFont.systemFont(ofSize: 23, weight: .bold)
        descriptionLabel.textColor = .white

        return descriptionLabel
    }()

    private lazy var iconImageView: UIImageView = {
        let iconImageView = UIImageView()
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        iconImageView.contentMode = .scaleAspectFit
        iconImageView.image = UIImage(named: "iconCloud")

        return iconImageView
    }()
    
    private lazy var windIconImageView: UIImageView = {
        let windIconImageView = UIImageView()
        windIconImageView.translatesAutoresizingMaskIntoConstraints = false
        windIconImageView.contentMode = .scaleAspectFit
        windIconImageView.image = UIImage(named: "iconWind")

        return windIconImageView
    }()
    
    private lazy var humidityIconImageView: UIImageView = {
        let humidityIconImageView = UIImageView()
        humidityIconImageView.translatesAutoresizingMaskIntoConstraints = false
        humidityIconImageView.contentMode = .scaleAspectFit
        humidityIconImageView.image = UIImage(named: "iconHumidity")
        
        return humidityIconImageView
    }()
    
    private lazy var sunriseIconImageView: UIImageView = {
        let sunriseIconImageView = UIImageView()
        sunriseIconImageView.translatesAutoresizingMaskIntoConstraints = false
        sunriseIconImageView.contentMode = .scaleAspectFit
        sunriseIconImageView.image = UIImage(named: "iconSunrise")?.withRenderingMode(.alwaysTemplate)
        sunriseIconImageView.tintColor = .yellow
        
        return sunriseIconImageView
    }()
    
    private lazy var sunsetIconImageView: UIImageView = {
        let sunsetIconImageView = UIImageView()
        sunsetIconImageView.translatesAutoresizingMaskIntoConstraints = false
        sunsetIconImageView.contentMode = .scaleAspectFit
        sunsetIconImageView.image = UIImage(named: "iconSunset")?.withRenderingMode(.alwaysTemplate)
        sunsetIconImageView.tintColor = .yellow

        return sunsetIconImageView
    }()

    private lazy var windLabel: UILabel = {
        let windLabel = UILabel()
        windLabel.translatesAutoresizingMaskIntoConstraints = false
        windLabel.textColor = .white
        windLabel.font = UIFont.systemFont(ofSize: 15, weight: .bold)

        return windLabel
    }()

    private lazy var humidityLabel: UILabel = {
        let humidityLabel = UILabel()
        humidityLabel.translatesAutoresizingMaskIntoConstraints = false
        humidityLabel.textColor = .white
        humidityLabel.font = UIFont.systemFont(ofSize: 15, weight: .bold)

        return humidityLabel
    }()

    private lazy var sunriseLabel: UILabel = {
        let sunriseLabel = UILabel()
        sunriseLabel.translatesAutoresizingMaskIntoConstraints = false
        sunriseLabel.textColor = .white
        sunriseLabel.font = UIFont.systemFont(ofSize: 15, weight: .bold)

        return sunriseLabel
    }()

    private lazy var sunsetLabel: UILabel = {
        let sunsetLabel = UILabel()
        sunsetLabel.translatesAutoresizingMaskIntoConstraints = false
        sunsetLabel.textColor = .white
        sunsetLabel.font = UIFont.systemFont(ofSize: 15, weight: .bold)

        return sunsetLabel
    }()

    private lazy var dateLabel: UILabel = {
        let dateLabel = UILabel()
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        dateLabel.font = UIFont.systemFont(ofSize: 15, weight: .bold)
        dateLabel.textColor = .yellow

        return dateLabel
    }()

    func addSubviews() {
        addSubview(tempLabel)
        addSubview(descriptionLabel)
        addSubview(iconImageView)
        addSubview(windLabel)
        addSubview(humidityLabel)
        addSubview(sunriseLabel)
        addSubview(sunsetLabel)
        addSubview(dateLabel)
        addSubview(windIconImageView)
        addSubview(humidityIconImageView)
        addSubview(sunriseIconImageView)
        addSubview(sunsetIconImageView)
    }

    func setupView() {
        backgroundColor = .blue
    }

    func setupConstraints() {
        NSLayoutConstraint.activate([
            tempLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            tempLabel.centerYAnchor.constraint(equalTo: topAnchor, constant: 70),

            iconImageView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 100),
            iconImageView.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 15),
            iconImageView.widthAnchor.constraint(equalToConstant: 30),
            iconImageView.heightAnchor.constraint(equalTo: iconImageView.widthAnchor),
            
            windIconImageView.leadingAnchor.constraint(equalTo: iconImageView.trailingAnchor, constant: 30),
            windIconImageView.topAnchor.constraint(equalTo: iconImageView.topAnchor),
            windIconImageView.heightAnchor.constraint(equalTo: iconImageView.widthAnchor),
            windIconImageView.widthAnchor.constraint(equalTo: iconImageView.widthAnchor),
            
            windLabel.leadingAnchor.constraint(equalTo: windIconImageView.trailingAnchor, constant: 5),
            windLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 20),
            
            humidityIconImageView.leadingAnchor.constraint(equalTo: windLabel.trailingAnchor, constant: 20),
            humidityIconImageView.topAnchor.constraint(equalTo: iconImageView.topAnchor),
            humidityIconImageView.heightAnchor.constraint(equalTo: iconImageView.widthAnchor),
            humidityIconImageView.widthAnchor.constraint(equalTo: iconImageView.widthAnchor),
            
            humidityLabel.leadingAnchor.constraint(equalTo: humidityIconImageView.trailingAnchor, constant: 5),
            humidityLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 20),
            
            descriptionLabel.centerXAnchor.constraint(equalTo: tempLabel.centerXAnchor),
            descriptionLabel.topAnchor.constraint(equalTo: tempLabel.bottomAnchor, constant: 10),
            
            sunriseIconImageView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 25),
            sunriseIconImageView.bottomAnchor.constraint(equalTo: sunriseLabel.topAnchor, constant: -5),
            sunriseIconImageView.heightAnchor.constraint(equalTo: iconImageView.widthAnchor),
            sunriseIconImageView.widthAnchor.constraint(equalTo: iconImageView.widthAnchor),

            sunriseLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            sunriseLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -30),
            
            sunsetIconImageView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -25),
            sunsetIconImageView.bottomAnchor.constraint(equalTo: sunsetLabel.topAnchor, constant: -5),
            sunsetIconImageView.heightAnchor.constraint(equalTo: iconImageView.widthAnchor),
            sunsetIconImageView.widthAnchor.constraint(equalTo: iconImageView.widthAnchor),

            sunsetLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            sunsetLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -30),

            dateLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            dateLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -20),
        ])
    }

    func configure(with weather: Weather, city: City) {
        let windUnit = UserDefaults.standard.string(forKey: "windUnit") ?? "Km"
        let wind = windUnit == "Mi" ? weather.windSpeed * 2.23694 : weather.windSpeed
        let tempUnit = UserDefaults.standard.string(forKey: "temperatureUnit") ?? "C"
        let isF = tempUnit == "F"
        let temp = isF ? weather.temp * 9/5 + 32 : weather.temp
        tempLabel.text = "\(Int(temp))°"
        descriptionLabel.text = weather.weatherDescription
        windLabel.text = "\(Int(wind)) \(windUnit == "Mi" ? "ми/ч" : "м/с")"
        humidityLabel.text = "\(weather.humidity)%"
        sunriseLabel.text = formatTime(city.sunrise)
        sunsetLabel.text = formatTime(city.sunset)
        if let date = weather.date {
            dateLabel.text = formatDate(date)
        }
    }

    private func formatDate(_ date: Date) -> String {
        let timeFormat = UserDefaults.standard.string(forKey: "timeFormat") ?? "12"
        let formatter = DateFormatter()
        formatter.dateFormat = timeFormat == "24" ? "HH:mm, EE d MMMM" : "hh:mm a, EE d MMMM"
        formatter.locale = Locale(identifier: "ru_RU")
        return formatter.string(from: date)
    }

    private func formatTime(_ timeStamp: Int64) -> String {
        let timeFormat = UserDefaults.standard.string(forKey: "timeFormat") ?? "12"
        let date = Date(timeIntervalSince1970: TimeInterval(timeStamp))
        let formatter = DateFormatter()
        formatter.dateFormat = timeFormat == "24" ? "HH:mm" : "hh:mm a"
        formatter.locale = Locale(identifier: "ru_RU")
        return formatter.string(from: date)
    }
}
