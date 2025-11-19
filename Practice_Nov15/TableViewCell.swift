//
//  TableViewCell.swift
//  Practice_Nov15
//
//  Created by Koushik Reddy Kambham on 11/15/25.
//

import UIKit

class TableViewCell : UITableViewCell {
    var textLabel1 : UILabel = {
        let textLabel1 = UILabel()
        textLabel1.translatesAutoresizingMaskIntoConstraints = false
        return textLabel1
    }()
    
    public override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupCell() {
        contentView.addSubview(textLabel1)
        
        NSLayoutConstraint.activate([
            textLabel1.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            textLabel1.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])
    }
    
    func configure(text: String) {
        textLabel1.text = text
    }
}
