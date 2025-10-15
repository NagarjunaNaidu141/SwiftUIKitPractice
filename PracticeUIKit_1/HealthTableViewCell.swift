//
//  HealthTableViewCell.swift
//  PracticeUIKit_1
//
//  Created by Nagarjuna Naidu on 13/10/25.
//

import UIKit

class HealthTableViewCell: UITableViewCell {
    @IBOutlet weak var productTitle: UILabel!
    @IBOutlet weak var productCategory: UILabel!
    @IBOutlet weak var productPrice: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

//    override func setSelected(_ selected: Bool, animated: Bool) {
//        super.setSelected(selected, animated: animated)
//
//        // Configure the view for the selected state
//    }
    func configure(with data: ProductModel){
        productTitle.text = data.title
        productPrice.text = String(format: "%.2f", data.price)
        productCategory.text = data.category
    }
    
}
