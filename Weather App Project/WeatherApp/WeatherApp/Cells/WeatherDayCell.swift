//
//  WeatherDayCell.swift
//  WeatherApp
//
//  Created by Anton Kruglov on 28.12.2026.
//

import UIKit

final class WeatherDayCell: UITableViewCell {
    override init(
        style: UITableViewCell.CellStyle,
        reuseIdentifier: String?
    ) {
        super.init(
            style: .default,
            reuseIdentifier: reuseIdentifier
        )

        // tune methods

        tuneView()
        addSubviews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()

        isHidden = false
        isSelected = false
        isHighlighted = false
    }

    private lazy var dateLabel: UILabel = {
        let dateLabel = UILabel()
        dateLabel.translatesAutoresizingMaskIntoConstraints = false

        return dateLabel
    }()

    private lazy var iconImageView: UIImageView = {
        let iconImageView = UIImageView()
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        iconImageView.image = UIImage(named: "iconCloud")

        return iconImageView
    }()

    private lazy var humidityPercentageLabel: UILabel = {
        let humidityPercentageLabel = UILabel()
        humidityPercentageLabel.translatesAutoresizingMaskIntoConstraints = false

        return humidityPercentageLabel
    }()

    private lazy var descriptionLabel: UILabel = {
        let descriptionLabel = UILabel()
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false

        return descriptionLabel
    }()

    private lazy var temperatureLabel: UILabel = {
        let temperatureLabel = UILabel()
        temperatureLabel.translatesAutoresizingMaskIntoConstraints = false

        return temperatureLabel
    }()

    private lazy var arrowImageView: UIImageView = {
        let arrowImageView = UIImageView()
        arrowImageView.translatesAutoresizingMaskIntoConstraints = false
        arrowImageView.image = UIImage(systemName: "arrow.right")
        arrowImageView.backgroundColor = .clear

        return arrowImageView
    }()

    func tuneView() {
        contentView.backgroundColor = .systemBackground
    }

    func addSubviews() {
        contentView.addSubview(dateLabel)
        contentView.addSubview(iconImageView)
        contentView.addSubview(temperatureLabel)
        contentView.addSubview(humidityPercentageLabel)
        contentView.addSubview(descriptionLabel)
        contentView.addSubview(arrowImageView)
    }

    func setupConstraints() {
        NSLayoutConstraint.activate([
            dateLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 5),
            dateLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 5),

            iconImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 5),
            iconImageView.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 5),
            iconImageView.widthAnchor.constraint(equalToConstant: 30),
            iconImageView.heightAnchor.constraint(equalTo: iconImageView.widthAnchor),

            humidityPercentageLabel.leadingAnchor.constraint(equalTo: iconImageView.trailingAnchor, constant: 5),
            humidityPercentageLabel.topAnchor.constraint(equalTo: iconImageView.topAnchor),

            descriptionLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            descriptionLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),

            temperatureLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            temperatureLabel.trailingAnchor.constraint(equalTo: arrowImageView.leadingAnchor, constant: -5),

            arrowImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            arrowImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
        ])
    }

    func configure(with weather: Weather) {
        if let date = weather.date {
            dateLabel.text = formatDate(date)
        }
        descriptionLabel.text = weather.weatherDescription
        humidityPercentageLabel.text = "\(weather.humidity)%"
        temperatureLabel.text = "\(Int(weather.temp))°"
    }

    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM"
        formatter.locale = Locale(identifier: "ru_RU")
        return formatter.string(from: date)
    }
}
