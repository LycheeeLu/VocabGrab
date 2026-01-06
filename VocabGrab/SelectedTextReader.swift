//
//  SelectedTextReader.swift
//  VocabGrab
//
//  Created by Jie Lu on 6.1.2026.
//

import ApplicationServices

final class SelectedTextReader {
    static func readSelectedText() -> String? {
        
        print("AX trusted:", AXIsProcessTrusted())

        
        let systemWide = AXUIElementCreateSystemWide()

        var focusedObj: CFTypeRef?
        let focusedErr = AXUIElementCopyAttributeValue(
            systemWide,
            kAXFocusedUIElementAttribute as CFString,
            &focusedObj
        )
        print("focusedErr rawValue:", focusedErr.rawValue)

        guard focusedErr == .success,
                let focusedObj
        else {
            print("Selected text reader Failed to get focused element")
            return nil
        }
        
        // force cast
        let focusedElement = focusedObj as! AXUIElement


        var selectedObj: CFTypeRef?
        let selectedErr = AXUIElementCopyAttributeValue(
            focusedElement,
            kAXSelectedTextAttribute as CFString,
            &selectedObj
        )
        print("AX selectedErr:", selectedErr.rawValue)
        
        if selectedErr == .success, let s = selectedObj as? String, !s.isEmpty {
            return s
        } else {
            print("Failed to read kAXSelectedTextAttribute")
        }

        // no fallback yet from clipboard
        return nil
    }
}
