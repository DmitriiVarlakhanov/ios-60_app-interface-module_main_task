//
//  HabitDetailsViewController.swift
//  MyHabits
//
//  Created by Dmitrii Varlakhanov on 9/17/25.
//

import UIKit

class HabitDetailsViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    // MARK: - Properties

    private lazy var habitDetailsTableView: UITableView = {
        let habitDetailsTableView = UITableView(frame: .zero, style: .grouped)

        habitDetailsTableView.translatesAutoresizingMaskIntoConstraints = false

        return habitDetailsTableView
    }()

    private enum CellReuseID: String {
        case habitDetailsCell = "habitDetailsCell_ReuseID"
    }

    lazy var updateHabitsViewController: () -> Void = {}

    lazy var popToHabitsViewController: () -> Void = {
        self.navigationController?.popToRootViewController(animated: true)
    }

    var indexPathItem: Int? = nil

    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()

        addSubviews()
        setupRootView()
        setupNavigationBar()
        setupConstraints()
        setupHabitDetailsTableView()
    }

    // MARK: - Private

    private func setupRootView() {
        self.view.backgroundColor = .white
    }

    private func setupNavigationBar() {
        self.title = HabitsStore.shared.habits[indexPathItem!].name

        self.navigationController?.navigationBar.prefersLargeTitles = false

        self.navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Править",
            style: .plain,
            target: self,
            action: #selector(showHabitEditViewController)
        )
    }

    private func addSubviews() {
        self.view.addSubview(habitDetailsTableView)
    }

    private func setupHabitDetailsTableView() {
        self.habitDetailsTableView.allowsSelection = false

        self.habitDetailsTableView.rowHeight = UITableView.automaticDimension

        self.habitDetailsTableView.register(
            HabitDetailsTableViewCell.self,
            forCellReuseIdentifier: CellReuseID.habitDetailsCell.rawValue
        )

        self.habitDetailsTableView.dataSource = self
        self.habitDetailsTableView.delegate = self
    }

    private func setupConstraints() {
        let safeAreaGuide = self.view.safeAreaLayoutGuide

        NSLayoutConstraint.activate([
            habitDetailsTableView.topAnchor.constraint(equalTo: safeAreaGuide.topAnchor),
            habitDetailsTableView.leadingAnchor.constraint(equalTo: safeAreaGuide.leadingAnchor),
            habitDetailsTableView.trailingAnchor.constraint(equalTo: safeAreaGuide.trailingAnchor),
            habitDetailsTableView.bottomAnchor.constraint(equalTo: safeAreaGuide.bottomAnchor)
        ])
    }

    // MARK: - Actions

    @objc func showHabitEditViewController() {
        let habitEditViewController = HabitEditViewController()

        habitEditViewController.indexPathItem = self.indexPathItem

        habitEditViewController.updateHabitDetailsViewController = {
            self.title = HabitsStore.shared.habits[self.indexPathItem!].name
            self.updateHabitsViewController()
        }

        habitEditViewController.updateHabitsViewController = self.updateHabitsViewController

        habitEditViewController.popToHabitsViewController = self.popToHabitsViewController

        let navigationHabitEditViewController = UINavigationController(rootViewController: habitEditViewController)

        navigationHabitEditViewController.modalPresentationStyle = .fullScreen
        navigationHabitEditViewController.modalTransitionStyle = .coverVertical

        self.present(navigationHabitEditViewController, animated: true, completion: nil)
    }

    // MARK: - UITableViewDataSource Implementation

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        HabitsStore.shared.dates.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: CellReuseID.habitDetailsCell.rawValue,
            for: indexPath
        ) as! HabitDetailsTableViewCell

        cell.update(model: HabitsStore.shared.habits[self.indexPathItem!], indexPathRow: indexPath.row)

        return cell
    }

    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        "Активность"
    }

    // MARK: - UITableViewDelegate Implementation
}
