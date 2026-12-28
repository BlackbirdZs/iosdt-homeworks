//
//  WeatherTableViewCell.swift
//  WeatherApp
//
//  Created by Anton Kruglov on 25.12.2026.
//

import UIKit

class WeatherTableViewCell: UITableViewCell {
    
    
    override init(
        style: UITableViewCell.CellStyle,
        reuseIdentifier: String?
    ){
        super.init(
            style: .default,
            reuseIdentifier: reuseIdentifier
        )
        
        //tune methods
        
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

    func addSubviews() {}
    
    func setupConstraints() {}
    
    func tuneView() {}
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
