//
//  ImageViewController.swift
//  Practice_Nov15
//
//  Created by Koushik Reddy Kambham on 11/15/25.
//

import UIKit

class ImageViewController : UIViewController {
    let viewModel : ImageViewModel
    
    var button : UIButton = {
        let button = UIButton()
        button.setTitle("selct ijmage", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    var imageView : UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    init(viewModel : ImageViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI() {
        button.addTarget(self, action: #selector(buttonTap), for: .touchUpInside)
        view.addSubview(button)
        view.addSubview(imageView)
        
        NSLayoutConstraint.activate([
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
            imageView.topAnchor.constraint(equalTo: button.bottomAnchor, constant: 10)
        ])
    }
    
    @MainActor
    @objc func buttonTap() {
        Task{
            imageView.image = await viewModel.getImage()
        }
    }
}

