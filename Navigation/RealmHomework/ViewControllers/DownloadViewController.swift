//
//  DownloadViewControllers.swift
//  Navigation
//

import UIKit
import SnapKit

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
        setupUI()
    }
    
    private func setupUI() {
        
        view.addSubview(quoteLabel)
        view.addSubview(downloadButton)
        view.addSubview(activityIndicator)
        
        quoteLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview().offset(-60)
            make.leading.trailing.equalToSuperview().inset(24)
        }
        
        downloadButton.snp.makeConstraints { make in
            make.top.equalTo(quoteLabel.snp.bottom).offset(24)
            make.leading.trailing.equalToSuperview().inset(24)
            make.height.equalTo(50)
        }
        
        activityIndicator.snp.makeConstraints { make in
            make.top.equalTo(downloadButton.snp.bottom).offset(24)
            make.centerX.equalToSuperview()
        }
        
        downloadButton.addTarget(
            self,
            action: #selector(downloadButtonTapped),
            for: .touchUpInside
        )
        
    } // setupUI()
    
    @objc private func downloadButtonTapped() {
        downloadButton.isEnabled = false
        activityIndicator.startAnimating()
        
        Task {
            defer {
                activityIndicator.stopAnimating()
                downloadButton.isEnabled = true
            }
            do {
                let quote = try await apiService.fetchRandomQuote()
                
                print("Received categories: \(quote.categories)")
                
                try realmService.saveQuote(quote)
                                
                quoteLabel.text = quote.value
                
            } catch {
                print("Failed to load or save quote: \(error)")
                quoteLabel.text = "Не удалось загрузить или сохранить цитату"
            }
        }
        
    }
    
} // DownloadViewController
