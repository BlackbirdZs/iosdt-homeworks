//
//  WeatherHeaderView.swift
//  WeatherApp
//
//  Created by Anton Kruglov on 25.12.2026.
//

import UIKit
import Foundation

class WeatherHeaderView: UIView {

    override init(frame: CGRect) {
        super.init(frame: frame)
        //here funcs ui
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
        tempLabel.font = UIFont.systemFont(ofSize: 25, weight: .bold)
        
        return tempLabel
    }()
    
    private lazy var descriptionLabel: UILabel = {
        let descriptionLabel = UILabel()
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        descriptionLabel.font = UIFont.systemFont(ofSize: 13, weight: .bold)
        descriptionLabel.textColor = .white
        
        return descriptionLabel
    }()
    
    private lazy var dateLabel: UILabel = {
        let dateLabel = UILabel()
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        dateLabel.font = UIFont.systemFont(ofSize: 10, weight: .bold)
        dateLabel.textColor = .yellow
        
        return dateLabel
    }()
    
     func addSubviews() {
         addSubview(tempLabel)
         addSubview(descriptionLabel)
         addSubview(dateLabel)
     }
    
    func setupView() {
        backgroundColor = .systemBlue
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            
            tempLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            tempLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
        
            descriptionLabel.centerXAnchor.constraint(equalTo: tempLabel.centerXAnchor),
            descriptionLabel.topAnchor.constraint(equalTo: tempLabel.bottomAnchor, constant: 10),
            
            dateLabel.centerXAnchor.constraint(equalTo: tempLabel.centerXAnchor),
            dateLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 10)
        ])
    }
    
    func configure(with weather: Weather) {
        tempLabel.text = "\(Int(weather.temp))°"
        descriptionLabel.text = weather.description
        //add some more
    }
}
