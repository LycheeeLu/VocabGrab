//
//  HotKeyManager.swift
//  VocabGrab
//
//  Created by Jie Lu on 6.1.2026.
//

import Carbon
import AppKit

final class HotKeyManager {
    static let shared = HotKeyManager()

    private var hotKeyRef: EventHotKeyRef?
    private var handlerRef: EventHandlerRef?

    func register() {
        // ⌥⌘L
        let keyCode: UInt32 = UInt32(kVK_ANSI_L)
        let modifiers: UInt32 = UInt32(optionKey | cmdKey)

        var hotKeyID = EventHotKeyID(signature: OSType("VGRB".fourCharCodeValue), id: 1)
        RegisterEventHotKey(keyCode, modifiers, hotKeyID, GetEventDispatcherTarget(), 0, &hotKeyRef)

        var eventType = EventTypeSpec(
            eventClass: OSType(kEventClassKeyboard),
            eventKind: UInt32(kEventHotKeyPressed)
        )

        InstallEventHandler(GetEventDispatcherTarget(), { _, event, _ in
            var hk = EventHotKeyID()
            GetEventParameter(
                event,
                EventParamName(kEventParamDirectObject),
                EventParamType(typeEventHotKeyID),
                nil,
                MemoryLayout<EventHotKeyID>.size,
                nil,
                &hk
            )

            if hk.signature == OSType("VGRB".fourCharCodeValue), hk.id == 1 {
                print("Hotkey pressed")
                print("BundleID:", Bundle.main.bundleIdentifier ?? "nil")
                print("Executable:", Bundle.main.executableURL?.path ?? "nil")

                
                DispatchQueue.main.async {
                    print("On main thread:", Thread.isMainThread)
                    if let raw = SelectedTextReader.readSelectedText(){
                        print("Selected text:", raw)
                        VocabStore.shared.append(word: raw)
                        NSSound.beep()
                    } else {
                        print(" SelectedTextReader returned nil (no selected text / no permission / unsupported app)")
                        
                        NSSound.beep()
                    }
                }
            }
            return noErr
        }, 1, &eventType, nil, &handlerRef)
    }
}

private extension String {
    var fourCharCodeValue: FourCharCode {
        var result: FourCharCode = 0
        for b in utf8 { result = (result << 8) + FourCharCode(b) }
        return result
    }
}

