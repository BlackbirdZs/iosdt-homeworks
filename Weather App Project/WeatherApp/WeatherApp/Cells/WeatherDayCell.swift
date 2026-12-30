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
            iconImageView.widthAnchor.constraint(equalToConstant: 25),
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

    func configure(with day: DayForecast) {
        let tempUnit = UserDefaults.standard.string(forKey: "temperatureUnit") ?? "C"
        let isF = tempUnit == "F"
        let tempMin = isF ? day.tempMin * 9/5 + 32 : day.tempMin
        let tempMax = isF ? day.tempMax * 9/5 + 32 : day.tempMax
        dateLabel.text = formatDate(day.date)
        descriptionLabel.text = day.description
        humidityPercentageLabel.text = "\(Int(day.pop * 100))%"
        temperatureLabel.text = "\(Int(tempMin))° - \(Int(tempMax))°"
        iconImageView.image = icon(for: day.icon)
    }

    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM"
        formatter.locale = Locale(identifier: "ru_RU")
        return formatter.string(from: date)
    }

    private func icon(for code: String) -> UIImage? {
        switch code {
        case "01d": return UIImage(systemName: "sun.max.fill")
        case "01n": return UIImage(systemName: "moon.fill")
        case "02d": return UIImage(systemName: "cloud.sun.fill")
        case "02n": return UIImage(systemName: "cloud.moon.fill")
        case "03d", "03n", "04d", "04n": return UIImage(systemName: "cloud.fill")
        case "09d", "09n", "10d", "10n": return UIImage(systemName: "cloud.rain.fill")
        case "11d", "11n": return UIImage(systemName: "cloud.bolt.rain.fill")
        case "13d", "13n": return UIImage(systemName: "cloud.snow.fill")
        case "50d", "50n": return UIImage(systemName: "cloud.fog.fill")
        default: return UIImage(systemName: "cloud.fill")
        }
    }
}
