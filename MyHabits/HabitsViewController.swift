//
//  HabitsViewController.swift
//  MyHabits
//
//  Created by Dmitrii Varlakhanov on 9/11/25.
//

import UIKit

class HabitsViewController: UIViewController, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    // MARK: - Properties

    private lazy var collectionView: UICollectionView = {
        let collectionViewLayout = UICollectionViewFlowLayout()

        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: collectionViewLayout)

        collectionView.translatesAutoresizingMaskIntoConstraints = false

        collectionView.backgroundColor = .RGB_242_242_247

        collectionView.register(
            ProgressCollectionViewCell.self,
            forCellWithReuseIdentifier: CellReuseID.progressCell.rawValue
        )

        collectionView.register(
            HabitCollectionViewCell.self,
            forCellWithReuseIdentifier: CellReuseID.habitCell.rawValue
        )

        collectionView.dataSource = self
        collectionView.delegate = self

        return collectionView
    }()

    private enum CellReuseID: String {
        case progressCell = "ProgressCell_ReuseID"
        case habitCell = "HabitCell_ReuseID"
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        self.view.backgroundColor = .systemBackground

        addSubviews()
        setupConstraints()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        setupViewController()
    }

    // MARK: - Private

    private func setupViewController() {
        self.navigationItem.rightBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "plus"),
            style: .done,
            target: self,
            action: #selector(showHabitCreateViewController)
        )

        self.navigationItem.backButtonTitle = "Сегодня"

        self.title = "Сегодня"
        self.navigationController?.tabBarItem.title = "Привычки"
        self.navigationController?.navigationBar.prefersLargeTitles = true
    }

    private func addSubviews() {
        self.view.addSubview(collectionView)
    }

    private func setupConstraints() {
        let safeAreaGuide = self.view.safeAreaLayoutGuide

        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: safeAreaGuide.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: safeAreaGuide.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: safeAreaGuide.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: safeAreaGuide.bottomAnchor),
            ])
    }

    // MARK: - Actions

    @objc func showHabitCreateViewController() {
        let habitCreateViewController = HabitCreateViewController()

        habitCreateViewController.updateHabitsViewController = {
            self.collectionView.reloadData()
        }

        let navigationHabitViewController = UINavigationController(rootViewController: habitCreateViewController)

        navigationHabitViewController.modalPresentationStyle = .fullScreen
        navigationHabitViewController.modalTransitionStyle = .coverVertical

        self.present(navigationHabitViewController, animated: true, completion: nil)
    }

    // MARK: - UICollectionViewDataSource Implementation

    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 2
    }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if section == 0 {
            return 1
        } else {
            return HabitsStore.shared.habits.count
        }
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if indexPath.section == 0 {
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: CellReuseID.progressCell.rawValue,
                for: indexPath) as! ProgressCollectionViewCell

            cell.updateProgress()

            return cell
        } else {
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: CellReuseID.habitCell.rawValue,
                for: indexPath) as! HabitCollectionViewCell

            cell.update(model: HabitsStore.shared.habits[indexPath.item], indexPathItem: indexPath.item)

            cell.updateHabitsViewController = {
                self.collectionView.reloadData()
            }

            return cell
        }
    }

    // MARK: - UICollectionViewDelegateFlowLayout Implementation

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = self.view.frame.width - 20 * 2

        if indexPath.section == 0 {
            return CGSize(width: width, height: 60)
        } else {
            return CGSize(width: width, height: 120)
        }
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        UIEdgeInsets(
            top: 20,
            left: 20,
            bottom: 20,
            right: 20
        )
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if indexPath.section == 1 {
            let habitDetailsViewController = HabitDetailsViewController()

            habitDetailsViewController.updateHabitsViewController = {
                self.collectionView.reloadData()
            }

            habitDetailsViewController.indexPathItem = indexPath.item

            self.navigationController?.pushViewController(habitDetailsViewController, animated: true)
        }
    }
}
