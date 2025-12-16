//
//  KeyboardView.swift
//  ChineseKeyboardExtension
//
//  Custom keyboard UI layout
//

import UIKit

protocol KeyboardViewDelegate: AnyObject {
    func keyboardView(_ view: KeyboardView, didTapKey key: String)
}

class KeyboardView: UIView {

    weak var delegate: KeyboardViewDelegate?

    private let rows: [[String]] = [
        ["q", "w", "e", "r", "t", "y", "u", "i", "o", "p"],
        ["a", "s", "d", "f", "g", "h", "j", "k", "l"],
        ["shift", "z", "x", "c", "v", "b", "n", "m", "delete"],
        ["switch", "space", "return"]
    ]

    private var buttonRows: [[UIButton]] = []

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupKeyboard()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupKeyboard() {
        backgroundColor = .systemGray5

        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.distribution = .fillEqually
        stackView.spacing = 8
        stackView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stackView)

        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: topAnchor, constant: 8),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 4),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -4),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -8)
        ])

        for (rowIndex, row) in rows.enumerated() {
            let rowStackView = UIStackView()
            rowStackView.axis = .horizontal
            rowStackView.distribution = .fillEqually
            rowStackView.spacing = 6

            var rowButtons: [UIButton] = []

            for key in row {
                let button = createButton(for: key, inRow: rowIndex)
                rowStackView.addArrangedSubview(button)
                rowButtons.append(button)
            }

            buttonRows.append(rowButtons)
            stackView.addArrangedSubview(rowStackView)
        }
    }

    private func createButton(for key: String, inRow row: Int) -> UIButton {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false

        switch key {
        case "shift":
            button.setTitle("⇧", for: .normal)
            button.backgroundColor = .systemGray3
        case "delete":
            button.setTitle("⌫", for: .normal)
            button.backgroundColor = .systemGray3
        case "switch":
            button.setTitle("🌐", for: .normal)
            button.backgroundColor = .systemGray3
        case "space":
            button.setTitle("空格", for: .normal)
            button.backgroundColor = .white
            if let widthConstraint = button.constraints.first(where: { $0.firstAttribute == .width }) {
                widthConstraint.isActive = false
            }
        case "return":
            button.setTitle("换行", for: .normal)
            button.backgroundColor = .systemBlue
            button.setTitleColor(.white, for: .normal)
        default:
            button.setTitle(key, for: .normal)
            button.backgroundColor = .white
        }

        button.titleLabel?.font = .systemFont(ofSize: 20, weight: .regular)
        button.setTitleColor(.black, for: .normal)
        button.layer.cornerRadius = 5
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 0, height: 1)
        button.layer.shadowOpacity = 0.2
        button.layer.shadowRadius = 0

        button.addTarget(self, action: #selector(keyTapped(_:)), for: .touchUpInside)
        button.accessibilityIdentifier = key

        return button
    }

    @objc private func keyTapped(_ sender: UIButton) {
        guard let key = sender.accessibilityIdentifier else { return }

        // Visual feedback
        UIView.animate(withDuration: 0.1, animations: {
            sender.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                sender.transform = .identity
            }
        }

        delegate?.keyboardView(self, didTapKey: key)
    }
}
