//
//  VocabStore.swift
//  VocabGrab
//
//  Created by Jie Lu on 6.1.2026.
//

import Foundation
import AppKit

struct VocabEntry: Codable {
    let word: String
    let timestamp: Date
    let bundleID: String?
}

final class VocabStore {
    static let shared = VocabStore()

    let folderURL: URL
    private let fileURL: URL
    private let encoder = JSONEncoder()

    private init() {
        encoder.dateEncodingStrategy = .iso8601

        let fm = FileManager.default
        let appSupport = fm.urls(for: .applicationSupportDirectory, in: .userDomainMask).first!
        folderURL = appSupport.appendingPathComponent("VocabGrab", isDirectory: true)
        try? fm.createDirectory(at: folderURL, withIntermediateDirectories: true)
        fileURL = folderURL.appendingPathComponent("vocab.jsonl")
    }

    func append(word: String) {
        let entry = VocabEntry(
            word: word,
            timestamp: Date(),
            bundleID: NSWorkspace.shared.frontmostApplication?.bundleIdentifier
        )
        
        print("append called. word:", word.debugDescription)
        print("folderURL:", folderURL.path)

        guard let data = try? encoder.encode(entry) else { return }
        var line = String(decoding: data, as: UTF8.self)
        line.append("\n")

        if let handle = try? FileHandle(forWritingTo: fileURL) {
            try? handle.seekToEnd()
            try? handle.write(contentsOf: Data(line.utf8))
            try? handle.close()
            print(" appended to existing file:", fileURL.path)
        } else {
            try? line.write(to: fileURL, atomically: true, encoding: .utf8)
            print("created new file:", fileURL.path)
        }
    }
}
