//
//  MainViewController.swift
//  JokesApp
//
//  Created by Anton Kruglov on 01.12.2026.
//

import UIKit

class MainViewController: UIViewController {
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

    private lazy var downloadButton: UIButton = {
        let downloadButton = UIButton()
        downloadButton.translatesAutoresizingMaskIntoConstraints = false
        downloadButton.clipsToBounds = true
        downloadButton.setTitle("Get random joke!", for: .normal)
        downloadButton.setTitleColor(UIColor.white, for: .normal)
        downloadButton.backgroundColor = .systemPink
        downloadButton.layer.cornerRadius = 25

        return downloadButton
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        print("bg loaded: \(UIImage(named: "chuckBg1") != nil)")
          print("logo loaded: \(UIImage(named: "chuckLogo") != nil)")
        setupView()
        addSubviews()
        setupConstraints()
        // Do any additional setup after loading the view.
    }

    func setupView() {
        view.backgroundColor = .clear
    }

    func addSubviews() {
        view.addSubview(chuckBackground)
        view.addSubview(downloadButton)
        view.addSubview(chuckLogo)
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

            downloadButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            downloadButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -200),
            downloadButton.widthAnchor.constraint(equalToConstant: 200),
            downloadButton.heightAnchor.constraint(equalToConstant: 70),
        ])
    }
}
