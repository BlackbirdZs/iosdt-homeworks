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

    private lazy var windLabel: UILabel = {
        let windLabel = UILabel()
        windLabel.translatesAutoresizingMaskIntoConstraints = false
        windLabel.textColor = .white
        windLabel.font = UIFont.systemFont(ofSize: 10, weight: .bold)

        return windLabel
    }()

    private lazy var humidityLabel: UILabel = {
        let humidityLabel = UILabel()
        humidityLabel.translatesAutoresizingMaskIntoConstraints = false
        humidityLabel.textColor = .white
        humidityLabel.font = UIFont.systemFont(ofSize: 10, weight: .bold)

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
    }

    func setupView() {
        backgroundColor = .systemBlue
    }

    func setupConstraints() {
        NSLayoutConstraint.activate([
            tempLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            tempLabel.centerYAnchor.constraint(equalTo: topAnchor,constant: 70),

            descriptionLabel.centerXAnchor.constraint(equalTo: tempLabel.centerXAnchor),
            descriptionLabel.topAnchor.constraint(equalTo: tempLabel.bottomAnchor, constant: 10),

            iconImageView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 35),
            iconImageView.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 15),
            iconImageView.widthAnchor.constraint(equalToConstant: 30),
            iconImageView.heightAnchor.constraint(equalTo: iconImageView.widthAnchor),

            windLabel.leadingAnchor.constraint(equalTo: iconImageView.trailingAnchor, constant: 10),
            windLabel.topAnchor.constraint(equalTo: iconImageView.topAnchor),

            humidityLabel.leadingAnchor.constraint(equalTo: windLabel.trailingAnchor, constant: 10),
            humidityLabel.topAnchor.constraint(equalTo: iconImageView.topAnchor),

            sunriseLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            sunriseLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -30),

            sunsetLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            sunsetLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -30),

            dateLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            dateLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -20),
        ])
    }

    func configure(with weather: Weather, city: City) {
        tempLabel.text = "\(Int(weather.temp))°"
        descriptionLabel.text = weather.weatherDescription
        windLabel.text = "\(Int(weather.windSpeed)) м/с"
        humidityLabel.text = "\(weather.humidity)%"
        sunriseLabel.text = formatTime(city.sunrise)
        sunsetLabel.text = formatTime(city.sunset)
        if let date = weather.date {
            dateLabel.text = formatDate(date)
        }
    }

    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm, EE d MMMM"
        formatter.locale = Locale(identifier: "ru_RU")
        return formatter.string(from: date)
    }

    private func formatTime(_ timeStamp: Int64) -> String {
        let date = Date(timeIntervalSince1970: TimeInterval(timeStamp))
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        formatter.locale = Locale(identifier: "ru_RU")
        return formatter.string(from: date)
    }
}
