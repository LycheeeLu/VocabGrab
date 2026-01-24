//
//  AppDelegate.swift
//  VocabGrab
//
//  Created by Jie Lu on 6.1.2026.
//

import AppKit

class AppDelegate: NSObject, NSApplicationDelegate{
    private var statusItem: NSStatusItem?


    func applicationDidFinishLaunching(_ notification: Notification) {
        
        // debug
        print("AppDelegate did FinishLaunching")

        // pop up system hint prompting the user to select in settings
        _ = AccessibilityAuth.ensurePermission(prompt: true)
        // register hotkey
        HotKeyManager.shared.register()
        
        
        // app bar icon and menu
        // hide Dock icon
        NSApp.setActivationPolicy(.accessory)
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        statusItem?.button?.title = "📖"
        
        let menu = NSMenu()
        
        // adding current privacy attribute
        let item = NSMenuItem(
            title: AXIsProcessTrusted() ? " Granted"
                                        : "Not Granted",
            action: nil,
            keyEquivalent: ""
        )
        item.isEnabled = false
        
        menu.addItem(NSMenuItem(title: "Open vocab folder", action: #selector(openFolder), keyEquivalent: "o"))
        menu.addItem(NSMenuItem(title: "Export to CSV", action: #selector(exportToCSV), keyEquivalent: "e"))  
        menu.addItem(NSMenuItem(title: "Open Settings", action: #selector(openSettings), keyEquivalent: ","))
        menu.addItem(item)
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Quit", action: #selector(quit), keyEquivalent: "q"))
        statusItem?.menu = menu
    }
    
    @objc private func openFolder(){
        NSWorkspace.shared.open(VocabStore.shared.folderURL)
    }
    
    @objc private func openSettings(){
        NSApp.sendAction(Selector(("showSettingsWindow:")), to: nil, from: nil)
        if let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility") {
            NSWorkspace.shared.open(url)
        }
        NSApp.activate(ignoringOtherApps: true)
    }
    
    @objc private func quit(){
        NSApp.terminate(nil)
    }
    
    
    @objc private func exportToCSV() {
        if let csvURL = VocabStore.shared.exportToCSV() {
            NSWorkspace.shared.activateFileViewerSelecting([csvURL])
            print("CSV exported to: \(csvURL.path)")
        }
    }
    
}
