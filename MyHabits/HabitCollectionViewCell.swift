//
//  HabitCollectionViewCell.swift
//  MyHabits
//
//  Created by Dmitrii Varlakhanov on 9/13/25.
//

import UIKit

class HabitCollectionViewCell: UICollectionViewCell {

    // MARK: - Properties

    private lazy var habitNameLabel: UILabel = {
        let habitNameLabel = UILabel()

        habitNameLabel.translatesAutoresizingMaskIntoConstraints = false

        habitNameLabel.text = ""
        habitNameLabel.font = UIFont(name: "SFProText-Semibold", size: 17)
        habitNameLabel.numberOfLines = 2

        return habitNameLabel
    }()

    private lazy var dateStringLabel: UILabel = {
        let dateStringLabel = UILabel()

        dateStringLabel.translatesAutoresizingMaskIntoConstraints = false

        dateStringLabel.text = ""
        dateStringLabel.font = UIFont(name: "SFProText-Regular", size: 12)
        dateStringLabel.textColor = .systemGray2

        return dateStringLabel
    }()

    private lazy var counterLabel: UILabel = {
        let counterLabel = UILabel()

        counterLabel.translatesAutoresizingMaskIntoConstraints = false

        counterLabel.text = ""
        counterLabel.font = UIFont(name: "SFProText-Regular", size: 13)
        counterLabel.textColor = .systemGray2

        return counterLabel
    }()

    private lazy var checkMark: UIImageView = {
        let checkMark = UIImageView(frame: .zero)

        checkMark.translatesAutoresizingMaskIntoConstraints = false

        checkMark.contentMode = .scaleAspectFit
        checkMark.clipsToBounds = true

        checkMark.layer.masksToBounds = true

        checkMark.layer.borderWidth = 3
        checkMark.layer.cornerRadius = 40 / 2
        checkMark.layer.borderColor = UIColor.RGB_161_22_204.cgColor

        let checkMarkGestureRecognizer = UITapGestureRecognizer(
            target: self,
            action: #selector(checkMarkTapped)
        )

        checkMark.isUserInteractionEnabled = true

        checkMark.addGestureRecognizer(checkMarkGestureRecognizer)

        return checkMark
    }()

    private var indexPathItem: Int = 0

    lazy var updateHabitsViewController: () -> Void = {}

    // MARK: - Lifecycle

    override init(frame: CGRect) {
        super.init(frame: .zero)

        setupView()
        addSubviews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Private

    private func setupView() {
        self.contentView.backgroundColor = .systemBackground

        self.contentView.layer.cornerRadius = 10
    }

    private func addSubviews() {
        self.contentView.addSubview(habitNameLabel)
        self.contentView.addSubview(dateStringLabel)
        self.contentView.addSubview(counterLabel)
        self.contentView.addSubview(checkMark)
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            habitNameLabel.topAnchor.constraint(equalTo: self.contentView.topAnchor, constant: 10),
            habitNameLabel.leadingAnchor.constraint(equalTo: self.contentView.leadingAnchor, constant: 10),
            habitNameLabel.trailingAnchor.constraint(equalTo: self.contentView.trailingAnchor, constant: -150),

            dateStringLabel.topAnchor.constraint(equalTo: habitNameLabel.bottomAnchor, constant: 5),
            dateStringLabel.leadingAnchor.constraint(equalTo: self.contentView.leadingAnchor, constant: 10),

            counterLabel.leadingAnchor.constraint(equalTo: self.contentView.leadingAnchor, constant: 10),
            counterLabel.bottomAnchor.constraint(equalTo: self.contentView.bottomAnchor, constant: -15),

            checkMark.trailingAnchor.constraint(equalTo: self.contentView.trailingAnchor, constant: -15),
            checkMark.centerYAnchor.constraint(equalTo: self.contentView.centerYAnchor),
            checkMark.widthAnchor.constraint(equalToConstant: 40),
            checkMark.heightAnchor.constraint(equalToConstant: 40)
        ])
    }

    // MARK: - Public

    func update(model: Habit, indexPathItem: Int) {
        self.indexPathItem = indexPathItem

        self.habitNameLabel.text = model.name
        self.habitNameLabel.textColor = model.color
        self.dateStringLabel.text = model.dateString
        self.counterLabel.text = "Счетчик: \(model.trackDates.count)"

        if HabitsStore.shared.habits[indexPathItem].isAlreadyTakenToday {
            checkMark.image = UIImage(systemName: "checkmark.circle.fill")?.withRenderingMode(.alwaysTemplate)

            checkMark.tintColor = HabitsStore.shared.habits[indexPathItem].color

            checkMark.layer.borderColor = HabitsStore.shared.habits[indexPathItem].color.cgColor
        } else {
            checkMark.image = nil

            checkMark.layer.borderColor = HabitsStore.shared.habits[indexPathItem].color.cgColor
        }
    }

    // MARK: - Actions

    @objc func checkMarkTapped() {
        guard HabitsStore.shared.habits[self.indexPathItem].isAlreadyTakenToday else {
            checkMark.image = UIImage(systemName: "checkmark.circle.fill")?.withRenderingMode(.alwaysTemplate)

            checkMark.tintColor = HabitsStore.shared.habits[self.indexPathItem].color

            HabitsStore.shared.track(HabitsStore.shared.habits[self.indexPathItem])

            self.updateHabitsViewController()

            return
        }
    }
}
