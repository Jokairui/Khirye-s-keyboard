//
//  PinyinEngine.swift
//  ChineseKeyboardExtension
//
//  Engine for converting pinyin to Chinese characters
//

import Foundation

class PinyinEngine {

    private let dictionary = ChineseDictionary.shared

    func getCandidates(for pinyin: String) -> [String] {
        guard !pinyin.isEmpty else { return [] }

        let lowercasedPinyin = pinyin.lowercased()

        // Get exact matches first
        var candidates = dictionary.lookup(pinyin: lowercasedPinyin)

        // If no exact match, try prefix matching
        if candidates.isEmpty {
            candidates = dictionary.prefixLookup(pinyin: lowercasedPinyin)
        }

        return Array(candidates.prefix(10))
    }

    func isValidPinyinCharacter(_ char: Character) -> Bool {
        return char.isLetter && char.isASCII
    }
}
