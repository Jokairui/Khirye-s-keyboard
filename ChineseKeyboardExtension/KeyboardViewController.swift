//
//  KeyboardViewController.swift
//  ChineseKeyboardExtension
//
//  Main controller for the custom keyboard
//

import UIKit

class KeyboardViewController: UIInputViewController {

    private var keyboardView: KeyboardView!
    private var candidateView: CandidateView!
    private let pinyinEngine = PinyinEngine()

    private var currentPinyin: String = ""

    override func viewDidLoad() {
        super.viewDidLoad()

        setupKeyboard()
        setupCandidateView()
    }

    private func setupKeyboard() {
        keyboardView = KeyboardView(frame: .zero)
        keyboardView.delegate = self
        keyboardView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(keyboardView)

        NSLayoutConstraint.activate([
            keyboardView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            keyboardView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            keyboardView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            keyboardView.heightAnchor.constraint(equalToConstant: 260)
        ])
    }

    private func setupCandidateView() {
        candidateView = CandidateView(frame: .zero)
        candidateView.delegate = self
        candidateView.translatesAutoresizingMaskIntoConstraints = false
        candidateView.isHidden = true
        view.addSubview(candidateView)

        NSLayoutConstraint.activate([
            candidateView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            candidateView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            candidateView.bottomAnchor.constraint(equalTo: keyboardView.topAnchor),
            candidateView.heightAnchor.constraint(equalToConstant: 44)
        ])
    }

    private func updateCandidates() {
        if currentPinyin.isEmpty {
            candidateView.isHidden = true
            candidateView.setCandidates([])
            return
        }

        let candidates = pinyinEngine.getCandidates(for: currentPinyin)
        candidateView.isHidden = false
        candidateView.setCandidates(candidates)
    }
}

// MARK: - KeyboardViewDelegate
extension KeyboardViewController: KeyboardViewDelegate {

    func keyboardView(_ view: KeyboardView, didTapKey key: String) {
        if key.count == 1 && key.first!.isLetter {
            currentPinyin.append(key.lowercased())
            updateCandidates()
        } else {
            handleSpecialKey(key)
        }
    }

    private func handleSpecialKey(_ key: String) {
        switch key {
        case "space":
            if !currentPinyin.isEmpty {
                // Insert first candidate
                let candidates = pinyinEngine.getCandidates(for: currentPinyin)
                if let first = candidates.first {
                    textDocumentProxy.insertText(first)
                    currentPinyin = ""
                    updateCandidates()
                }
            } else {
                textDocumentProxy.insertText(" ")
            }

        case "delete":
            if !currentPinyin.isEmpty {
                currentPinyin.removeLast()
                updateCandidates()
            } else {
                textDocumentProxy.deleteBackward()
            }

        case "return":
            if !currentPinyin.isEmpty {
                textDocumentProxy.insertText(currentPinyin)
                currentPinyin = ""
                updateCandidates()
            } else {
                textDocumentProxy.insertText("\n")
            }

        case "switch":
            advanceToNextInputMode()

        default:
            textDocumentProxy.insertText(key)
        }
    }
}

// MARK: - CandidateViewDelegate
extension KeyboardViewController: CandidateViewDelegate {

    func candidateView(_ view: CandidateView, didSelectCandidate candidate: String) {
        textDocumentProxy.insertText(candidate)
        currentPinyin = ""
        updateCandidates()
    }
}
