//
//  HabitDetailsTableViewCell.swift
//  MyHabits
//
//  Created by Dmitrii Varlakhanov on 9/19/25.
//

import UIKit

class HabitDetailsTableViewCell: UITableViewCell {

    // MARK: - Lifecycle

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: .default, reuseIdentifier: reuseIdentifier)

        setupCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Private

    private func setupCell() {
        self.accessoryView = nil
        self.accessoryType = .none
    }

    // MARK: - Public

    func update(model: Habit, indexPathRow: Int) {
        if HabitsStore.shared.habit(
            model,
            isTrackedIn: HabitsStore.shared.dates[indexPathRow]
        ) {
            self.accessoryType = .checkmark
        }

        var content = self.defaultContentConfiguration()

        content.text = HabitsStore.shared.trackDateString(forIndex: indexPathRow)
        content.textProperties.font = UIFont(name: "SFProText-Regular", size: 17)!

        self.contentConfiguration = content
    }
}
