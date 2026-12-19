//
//  CategoriesViewController.swift
//  Navigation
//

import UIKit
import SnapKit
import RealmSwift

final class CategoriesViewController: UIViewController {
    
    private let realmService: RealmService
    private var categories: Results<CategoryObject>?
    
    private let tableView: UITableView = {
        let tableView = UITableView()
        tableView.backgroundColor = .systemBackground
        tableView.register(
            UITableViewCell.self,
            forCellReuseIdentifier: "CategoryCell"
        )
        return tableView
    }()
    
    init(realmService: RealmService) {
        self.realmService = realmService
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        
        super.viewDidLoad()

        title = "Категории"
        view.backgroundColor = .systemBackground

        setupUI()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        categories = realmService.getCategories()
        
        print("Total saved categories: \(categories?.count ?? 0)")
        
        tableView.reloadData()
    }

    private func setupUI() {
        
        view.addSubview(tableView)

        tableView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }
        tableView.dataSource = self
        tableView.delegate = self
        
    }
    
} // CategoriesViewController

extension CategoriesViewController: UITableViewDataSource {

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        return categories?.count ?? 0
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "CategoryCell",
            for: indexPath
        )

        let category = categories?[indexPath.row]

        var content = cell.defaultContentConfiguration()
        content.text = category?.name.capitalized

        cell.contentConfiguration = content
        cell.accessoryType = .disclosureIndicator

        return cell
    }
    
} // CategoriesViewController

extension CategoriesViewController: UITableViewDelegate {

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        tableView.deselectRow(at: indexPath, animated: true)

        guard let category = categories?[indexPath.row] else {
            return
        }

        let quotesListVC = QuotesListViewController(
            realmService: realmService,
            categoryName: category.name
        )

        navigationController?.pushViewController(
            quotesListVC,
            animated: true
        )
    }
    
} // CategoriesViewController
