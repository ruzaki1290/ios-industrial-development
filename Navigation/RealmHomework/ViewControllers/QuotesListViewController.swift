//
//  QuotesListViewController.swift
//  Navigation
//

import UIKit
import SnapKit
import RealmSwift

final class QuotesListViewController: UIViewController {
    
    private let realmService: RealmService
    private let categoryName: String?
    private var quotes: Results<QuoteObject>?
    
    private let tableView: UITableView = {
        
        let tableView = UITableView()
        tableView.backgroundColor = .systemBackground
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 80
        tableView.register(
            UITableViewCell.self,
            forCellReuseIdentifier: "QuoteCell"
        )
        return tableView
    }()
    
    init(realmService: RealmService, categoryName: String? = nil) {
        self.realmService = realmService
        self.categoryName = categoryName
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        title = categoryName?.capitalized ?? "Сохранённые цитаты"
        view.backgroundColor = .systemBackground

        setupUI()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if let categoryName = categoryName {
            quotes = realmService.getQuotes(by: categoryName)
        } else {
            quotes = realmService.getQuotes()
        }
        
        tableView.reloadData()
    }

    private func setupUI() {
        view.addSubview(tableView)
        
        tableView.dataSource = self

        tableView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }
    }
    
} // QuotesListViewController

extension QuotesListViewController: UITableViewDataSource {

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        return quotes?.count ?? 0
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "QuoteCell",
            for: indexPath
        )

        let quote = quotes?[indexPath.row]

        var content = cell.defaultContentConfiguration()
        content.text = quote?.value
        content.textProperties.numberOfLines = 0

        cell.contentConfiguration = content
        cell.selectionStyle = .none

        return cell
    }
    
} // QuotesListViewController

