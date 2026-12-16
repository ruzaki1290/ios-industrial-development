//
//  DownloadViewControllers.swift
//  Navigation
//

import UIKit

final class DownloadViewController: UIViewController {
    
    private let apiService: APIService
    private let realmService: RealmService
    
    private let quoteLabel: UILabel = {
        let label = UILabel()
        label.text = "Здесь появится случайная цитата"
        label.font = .systemFont(ofSize: 18)
        label.textColor = .label
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()
    
    private let downloadButton: UIButton = {
        
        let button = UIButton(type: .system)
        button.setTitle("Загрузить", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        button.titleLabel?.font = .boldSystemFont(ofSize: 18)
        button.layer.cornerRadius = 12
        return button
        
    }()
    
    private let activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.hidesWhenStopped = true
        return indicator
    }()
    
    init(apiService: APIService, realmService: RealmService) {
        self.apiService = apiService
        self.realmService = realmService
        
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBackground
    }
    
} // DownloadViewController
