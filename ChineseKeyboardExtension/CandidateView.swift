//
//  CandidateView.swift
//  ChineseKeyboardExtension
//
//  View for displaying candidate words
//

import UIKit

protocol CandidateViewDelegate: AnyObject {
    func candidateView(_ view: CandidateView, didSelectCandidate candidate: String)
}

class CandidateView: UIView {

    weak var delegate: CandidateViewDelegate?

    private let scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        return scrollView
    }()

    private let stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.spacing = 12
        stackView.distribution = .equalSpacing
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()

    private var candidateButtons: [UIButton] = []

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupView() {
        backgroundColor = .systemGray6

        addSubview(scrollView)
        scrollView.addSubview(stackView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 8),
            scrollView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -8),
            scrollView.bottomAnchor.constraint(equalTo: bottomAnchor),

            stackView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            stackView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            stackView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            stackView.heightAnchor.constraint(equalTo: scrollView.heightAnchor)
        ])
    }

    func setCandidates(_ candidates: [String]) {
        // Remove old buttons
        candidateButtons.forEach { $0.removeFromSuperview() }
        candidateButtons.removeAll()

        // Add new buttons
        for (index, candidate) in candidates.prefix(10).enumerated() {
            let button = UIButton(type: .system)
            button.setTitle("\(index + 1). \(candidate)", for: .normal)
            button.titleLabel?.font = .systemFont(ofSize: 16)
            button.setTitleColor(.black, for: .normal)
            button.contentEdgeInsets = UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8)
            button.tag = index
            button.addTarget(self, action: #selector(candidateTapped(_:)), for: .touchUpInside)

            stackView.addArrangedSubview(button)
            candidateButtons.append(button)
        }
    }

    @objc private func candidateTapped(_ sender: UIButton) {
        let index = sender.tag
        if index < candidateButtons.count,
           let title = candidateButtons[index].title(for: .normal) {
            // Extract candidate text (remove number prefix)
            let components = title.components(separatedBy: ". ")
            if components.count > 1 {
                let candidate = components[1]
                delegate?.candidateView(self, didSelectCandidate: candidate)
            }
        }
    }
}
