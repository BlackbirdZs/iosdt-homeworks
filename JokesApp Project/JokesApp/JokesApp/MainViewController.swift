//
//  MainViewController.swift
//  JokesApp
//
//  Created by Anton Kruglov on 01.12.2026.
//

import UIKit

class MainViewController: UIViewController {
    private let service = JokeService()
    private let jokeManager = JokeManager()

    private lazy var chuckLogo: UIImageView = {
        let chuckLogo = UIImageView()
        chuckLogo.translatesAutoresizingMaskIntoConstraints = false
        chuckLogo.image = UIImage(named: "chuckLogo")

        return chuckLogo
    }()

    private lazy var chuckBackground: UIImageView = {
        let chuckBackground = UIImageView()
        chuckBackground.translatesAutoresizingMaskIntoConstraints = false
        chuckBackground.image = UIImage(named: "chuckBg1")
        chuckBackground.clipsToBounds = true
        chuckBackground.contentMode = .scaleAspectFill

        return chuckBackground
    }()

    private lazy var jokeLabel: UILabel = {
        let jokeLabel = UILabel()
        jokeLabel.translatesAutoresizingMaskIntoConstraints = false
        jokeLabel.clipsToBounds = true
        jokeLabel.backgroundColor = .systemPink
        jokeLabel.layer.cornerRadius = 30
        jokeLabel.layer.borderWidth = 1
        jokeLabel.layer.borderColor = UIColor.white.cgColor
        jokeLabel.numberOfLines = .max
        jokeLabel.textAlignment = .center
        jokeLabel.textColor = .white
        jokeLabel.text = "Time for some jokes! Press the button below to get them!"

        return jokeLabel
    }()

    private lazy var downloadButton: UIButton = {
        let downloadButton = UIButton()
        downloadButton.translatesAutoresizingMaskIntoConstraints = false
        downloadButton.clipsToBounds = true
        downloadButton.setTitle("Get random joke", for: .normal)
        downloadButton.titleLabel?.font = .systemFont(ofSize: 20, weight: .heavy)
        downloadButton.setTitleColor(UIColor.white, for: .normal)
        downloadButton.layer.cornerRadius = 25
        downloadButton.layer.borderWidth = 1
        downloadButton.backgroundColor = .black
        downloadButton.layer.borderColor = UIColor.white.cgColor
        downloadButton.addTarget(self, action: #selector(downloadButtonTapped), for: .touchUpInside)

        guard let pinkPixel = UIImage(named: "pinkPixel") else {
            return downloadButton
        }
        let dimmedPinkPixel = imageWithAlpha(pinkPixel, alpha: 0.8)
        downloadButton.setBackgroundImage(pinkPixel, for: .normal)
        downloadButton.setBackgroundImage(dimmedPinkPixel, for: .highlighted)
        downloadButton.setBackgroundImage(dimmedPinkPixel, for: .selected)
        downloadButton.setBackgroundImage(dimmedPinkPixel, for: .disabled)

        return downloadButton
    }()

    override func viewDidLoad() {
        super.viewDidLoad()

        setupView()
        addSubviews()
        setupConstraints()
        // Do any additional setup after loading the view.
    }

    func setupView() {
        view.backgroundColor = .clear
    }

    override func viewDidAppear(_ animated: Bool) {
        resetJokeLabel()
    }

    func resetJokeLabel() {
        jokeLabel.text = "Time for some jokes! Press the button below to get them!"
    }

    func addSubviews() {
        view.addSubview(chuckBackground)
        view.addSubview(chuckLogo)
        view.addSubview(jokeLabel)
        view.addSubview(downloadButton)
    }

    func setupConstraints() {
        NSLayoutConstraint.activate([
            chuckLogo.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            chuckLogo.topAnchor.constraint(equalTo: view.topAnchor, constant: 90),
            chuckLogo.widthAnchor.constraint(equalToConstant: 100),
            chuckLogo.heightAnchor.constraint(equalToConstant: 80),

            chuckBackground.topAnchor.constraint(equalTo: view.topAnchor),
            chuckBackground.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            chuckBackground.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            chuckBackground.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            jokeLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            jokeLabel.bottomAnchor.constraint(equalTo: downloadButton.topAnchor, constant: -30),
            jokeLabel.widthAnchor.constraint(equalToConstant: 400),
            jokeLabel.heightAnchor.constraint(equalToConstant: 150),

            downloadButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            downloadButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -200),
            downloadButton.widthAnchor.constraint(equalToConstant: 200),
            downloadButton.heightAnchor.constraint(equalToConstant: 70),
        ])
    }

    @objc func downloadButtonTapped() {
        jokeManager.fetchJokeData { [weak self] result in
            switch result {
            case let .success(text):
                self?.jokeLabel.text = text
            case let .failure(error):
                self?.jokeLabel.text = "Error no jokes here: \(error.localizedDescription)"
            }
        }
    }

    private func imageWithAlpha(_ image: UIImage, alpha: CGFloat) -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: image.size)

        return renderer.image { _ in image.draw(at: .zero, blendMode: .normal, alpha: alpha)
        }
    }
}
