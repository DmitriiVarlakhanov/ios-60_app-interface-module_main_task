//
//  HabitEditViewController.swift
//  MyHabits
//
//  Created by Dmitrii Varlakhanov on 9/19/25.
//

import UIKit

class HabitEditViewController: UIViewController, UIColorPickerViewControllerDelegate {

    // MARK: - Properties

    private lazy var nameLabel: UILabel = {
        let nameLabel = UILabel()

        nameLabel.translatesAutoresizingMaskIntoConstraints = false

        nameLabel.text = "НАЗВАНИЕ"
        nameLabel.font = UIFont(name: "SFProText-Semibold", size: 13)
        nameLabel.textColor = .black

        return nameLabel
    }()

    private lazy var colorLabel: UILabel = {
        let colorLabel = UILabel()

        colorLabel.translatesAutoresizingMaskIntoConstraints = false

        colorLabel.text = "ЦВЕТ"
        colorLabel.font = UIFont(name: "SFProText-Semibold", size: 13)
        colorLabel.textColor = .black

        return colorLabel
    }()

    private lazy var timeLabel: UILabel = {
        let timeLabel = UILabel()

        timeLabel.translatesAutoresizingMaskIntoConstraints = false

        timeLabel.text = "ВРЕМЯ"
        timeLabel.font = UIFont(name: "SFProText-Semibold", size: 13)
        timeLabel.textColor = .black

        return timeLabel
    }()

    private lazy var timeLabel2: UILabel = {
        let timeLabel2 = UILabel()

        timeLabel2.translatesAutoresizingMaskIntoConstraints = false

        timeLabel2.text = "Каждый день в "
        timeLabel2.font = UIFont(name: "SFProText-Regular", size: 17)
        timeLabel2.textColor = .black

        return timeLabel2
    }()

    private lazy var timeLabel3: UILabel = {
        let timeLabel3 = UILabel()

        timeLabel3.translatesAutoresizingMaskIntoConstraints = false

        let time = datePicker.date

        let formatter = DateFormatter()

        formatter.timeStyle = .short

        timeLabel3.text = formatter.string(from: time)
        timeLabel3.font = UIFont(name: "SFProText-Regular", size: 17)
        timeLabel3.textColor = .RGB_161_22_204

        return timeLabel3
    }()

    private lazy var textField: UITextField = {
        let textField = UITextField()

        textField.translatesAutoresizingMaskIntoConstraints = false

        textField.placeholder = "Бегать по утрам, спать 8 часов и т.п."
        textField.font = UIFont(name: "SFProText-Semibold", size: 17)
        textField.textColor = .systemBlue

        textField.text = HabitsStore.shared.habits[self.indexPathItem!].name

        textField.addTarget(
            self,
            action: #selector(showDeleteButton),
            for: .editingDidBegin
        )

        return textField
    }()

    private lazy var colorView: UIView = {
        let colorView = UIView()

        colorView.translatesAutoresizingMaskIntoConstraints = false

        colorView.backgroundColor = HabitsStore.shared.habits[self.indexPathItem!].color
        colorView.layer.cornerRadius = 25

        let tapGestureRecognizer = UITapGestureRecognizer(
            target: self,
            action: #selector(showColorPickerViewController)
        )

        colorView.addGestureRecognizer(tapGestureRecognizer)

        return colorView
    }()

    private lazy var datePicker: UIDatePicker = {
        let datePicker = UIDatePicker()

        datePicker.translatesAutoresizingMaskIntoConstraints = false
        datePicker.datePickerMode = .time
        datePicker.preferredDatePickerStyle = .wheels

        let action = UIAction(handler: { _ in
            let formatter = DateFormatter()

            formatter.timeStyle = .short

            self.timeLabel3.text = formatter.string(from: datePicker.date)

            self.deleteButton.isEnabled = true
            self.deleteButton.isHidden = false
        })

        datePicker.addAction(action, for: .valueChanged)

        datePicker.date = HabitsStore.shared.habits[self.indexPathItem!].date

        return datePicker
    }()

    private lazy var deleteButton: UIButton = {
        let deleteButton = UIButton()

        deleteButton.translatesAutoresizingMaskIntoConstraints = false

        deleteButton.setTitle("Удалить привычку", for: .normal)
        deleteButton.setTitleColor(.systemRed, for: .normal)
        deleteButton.titleLabel?.font = UIFont(name: "SFProText-Regular", size: 17)

        deleteButton.isEnabled = false
        deleteButton.isHidden = true

        deleteButton.addTarget(
            self,
            action: #selector(showAlertController),
            for: .touchUpInside
        )

        return deleteButton
    }()

    lazy var updateHabitDetailsViewController: () -> Void = {}

    lazy var popToHabitsViewController: () -> Void = {}

    lazy var updateHabitsViewController: () -> Void = {}

    var indexPathItem: Int? = nil

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        self.view.backgroundColor = .white

        setupNavigationBar()
        addSubviews()
        setupConstraints()
    }

    // MARK: - Private

    private func addSubviews() {
        self.view.addSubview(nameLabel)
        self.view.addSubview(colorLabel)
        self.view.addSubview(timeLabel)
        self.view.addSubview(textField)
        self.view.addSubview(colorView)
        self.view.addSubview(timeLabel2)
        self.view.addSubview(timeLabel3)
        self.view.addSubview(datePicker)
        self.view.addSubview(deleteButton)
    }

    private func setupConstraints() {
        let safeAreaGuide = self.view.safeAreaLayoutGuide

        NSLayoutConstraint.activate([
            nameLabel.topAnchor.constraint(equalTo: safeAreaGuide.topAnchor, constant: 10),
            nameLabel.leadingAnchor.constraint(equalTo: safeAreaGuide.leadingAnchor, constant: 10),

            textField.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 10),
            textField.leadingAnchor.constraint(equalTo: safeAreaGuide.leadingAnchor, constant: 10),
            textField.trailingAnchor.constraint(equalTo: safeAreaGuide.trailingAnchor, constant: -10),

            colorLabel.topAnchor.constraint(equalTo: textField.bottomAnchor, constant: 15),
            colorLabel.leadingAnchor.constraint(equalTo: safeAreaGuide.leadingAnchor, constant: 10),

            colorView.topAnchor.constraint(equalTo: colorLabel.bottomAnchor, constant: 10),
            colorView.leadingAnchor.constraint(equalTo: safeAreaGuide.leadingAnchor, constant: 10),
            colorView.widthAnchor.constraint(equalToConstant: 50),
            colorView.heightAnchor.constraint(equalToConstant: 50),

            timeLabel.topAnchor.constraint(equalTo: colorView.bottomAnchor, constant: 15),
            timeLabel.leadingAnchor.constraint(equalTo: safeAreaGuide.leadingAnchor, constant: 10),

            timeLabel2.topAnchor.constraint(equalTo: timeLabel.bottomAnchor, constant: 10),
            timeLabel2.leadingAnchor.constraint(equalTo: safeAreaGuide.leadingAnchor, constant: 10),

            timeLabel3.topAnchor.constraint(equalTo: timeLabel.bottomAnchor, constant: 10),
            timeLabel3.leadingAnchor.constraint(equalTo: timeLabel2.trailingAnchor),

            datePicker.topAnchor.constraint(equalTo: timeLabel2.bottomAnchor, constant: 10),
            datePicker.leadingAnchor.constraint(equalTo: safeAreaGuide.leadingAnchor, constant: 10),

            deleteButton.centerXAnchor.constraint(equalTo: safeAreaGuide.centerXAnchor),
            deleteButton.bottomAnchor.constraint(equalTo: safeAreaGuide.bottomAnchor, constant: -10)
        ])
    }

    private func setupNavigationBar() {
        self.title = "Править"

        self.navigationItem.leftBarButtonItem = UIBarButtonItem(
            title: "Отменить",
            style: .plain,
            target: self,
            action: #selector(dismissModalViewControllerWithoutChanges)
        )

        self.navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Сохранить",
            style: .plain,
            target: self,
            action: #selector(dismissModalViewControllerWithChanges)
        )
    }

    // MARK: - Actions

    @objc func showColorPickerViewController() {
        let colorPickerViewController = UIColorPickerViewController()

        colorPickerViewController.delegate = self

        colorPickerViewController.selectedColor = self.colorView.backgroundColor ?? .white

        colorPickerViewController.modalPresentationStyle = .popover
        colorPickerViewController.modalTransitionStyle = .coverVertical

        self.present(colorPickerViewController, animated: true, completion: nil)
    }

    @objc func dismissModalViewControllerWithoutChanges() {
        self.dismiss(animated: true, completion: nil)
    }

    @objc func dismissModalViewControllerWithChanges() {
        self.dismiss(animated: true, completion: nil)

        HabitsStore.shared.habits[self.indexPathItem!].name = self.textField.text ?? ""
        HabitsStore.shared.habits[self.indexPathItem!].color = self.colorView.backgroundColor ?? .RGB_161_22_204
        HabitsStore.shared.habits[self.indexPathItem!].date = self.datePicker.date

        HabitsStore.shared.save()

        self.updateHabitDetailsViewController()
    }

    @objc func showDeleteButton() {
        deleteButton.isEnabled = true
        deleteButton.isHidden = false
    }

    @objc func showAlertController() {
        let alertController = UIAlertController(
            title: "Удалить привычку",
            message: "Вы хотите удалить привычку \(HabitsStore.shared.habits[self.indexPathItem!].name)?",
            preferredStyle: .alert
        )

        alertController.view.tintColor = .systemBlue

        alertController.addAction(UIAlertAction(
            title: "Отмена",
            style: .cancel,
            handler: nil
        ))

        alertController.addAction(UIAlertAction(
            title: "Удалить",
            style: .destructive,
            handler: { _ in
                HabitsStore.shared.habits.remove(at: self.indexPathItem!)

                self.dismiss(animated: true, completion: nil)

                self.popToHabitsViewController()

                self.updateHabitsViewController()
            }
        ))

        self.present(alertController, animated: true, completion: nil)
    }

    // MARK: - UIColorPickerViewControllerDelegate Implementation

    func colorPickerViewControllerDidFinish(_ viewController: UIColorPickerViewController) {
        self.colorView.backgroundColor = viewController.selectedColor

        deleteButton.isEnabled = true
        deleteButton.isHidden = false
    }
}
