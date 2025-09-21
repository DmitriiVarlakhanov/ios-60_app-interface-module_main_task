//
//  ProgressCollectionViewCell.swift
//  MyHabits
//
//  Created by Dmitrii Varlakhanov on 9/13/25.
//

import UIKit

class ProgressCollectionViewCell: UICollectionViewCell {

    // MARK: - Properties

    private lazy var label: UILabel = {
        let label = UILabel()

        label.translatesAutoresizingMaskIntoConstraints = false

        label.text = "Все получится!"
        label.font = UIFont(name: "SFProText-Semibold", size: 13)
        label.textColor = .systemGray

        return label
    }()

    private lazy var percentLabel: UILabel = {
        let percentLabel = UILabel()

        percentLabel.translatesAutoresizingMaskIntoConstraints = false

        percentLabel.text = ""
        percentLabel.font = UIFont(name: "SFProText-Semibold", size: 13)
        percentLabel.textColor = .systemGray

        return percentLabel
    }()

    private lazy var progressView: UIProgressView = {
        let progressView = UIProgressView()
        
        progressView.translatesAutoresizingMaskIntoConstraints = false

        return progressView
    }()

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
        self.contentView.backgroundColor = .white

        self.contentView.layer.cornerRadius = 10
    }

    private func addSubviews() {
        self.contentView.addSubview(label)
        self.contentView.addSubview(percentLabel)
        self.contentView.addSubview(progressView)
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: self.contentView.topAnchor, constant: 5),
            label.leadingAnchor.constraint(equalTo: self.contentView.leadingAnchor, constant: 5),

            percentLabel.topAnchor.constraint(equalTo: self.contentView.topAnchor, constant: 5),
            percentLabel.trailingAnchor.constraint(equalTo: self.contentView.trailingAnchor, constant: -5),

            progressView.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 10),
            progressView.leadingAnchor.constraint(equalTo: self.contentView.leadingAnchor, constant: 5),
            progressView.trailingAnchor.constraint(equalTo: self.contentView.trailingAnchor, constant: -5),
            progressView.bottomAnchor.constraint(equalTo: self.bottomAnchor, constant: -15)
        ])
    }

    // MARK: - Public

    func updateProgress() {
        progressView.progress = HabitsStore.shared.todayProgress

        percentLabel.text = "\(Int(HabitsStore.shared.todayProgress * 100))%"
    }
}
