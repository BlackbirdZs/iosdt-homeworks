//
//  TextPicker.swift
//  WeatherApp
//
//  Created by Anton Kruglov on 25.12.2026.
//

import Foundation
import UIKit

class AlertHelper {
    static let shared = AlertHelper()
    
    func showAlert(message: String, from viewController: UIViewController) {
        let alert = UIAlertController(
            title: "Attention",
            message: message,
            preferredStyle: .alert
        )
        let doneAction = UIAlertAction(
            title: "Done",
            style: .default
        )
        alert.addAction(doneAction)
        viewController.present(alert, animated: true)
    }
}
