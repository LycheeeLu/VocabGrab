//
//  AccessibilityAuth.swift
//  VocabGrab
//
//  Created by Jie Lu on 6.1.2026.
//

import ApplicationServices

final class AccessibilityAuth {
    static func ensurePermission(prompt: Bool = true) -> Bool {
        let key = kAXTrustedCheckOptionPrompt.takeRetainedValue() as NSString
        let options: NSDictionary = [key: prompt]
        return AXIsProcessTrustedWithOptions(options)
    }
}
