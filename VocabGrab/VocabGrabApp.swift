//
//  VocabGrabApp.swift
//  VocabGrab
//
//  Created by Jie Lu on 6.1.2026.
//

import SwiftUI


@main
struct VocabGrabApp: App {
//    var sharedModelContainer: ModelContainer = {
//        let schema = Schema([
//            Item.self,
//        ])
//        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
//
//        do {
//            return try ModelContainer(for: schema, configurations: [modelConfiguration])
//        } catch {
//            fatalError("Could not create ModelContainer: \(error)")
//        }
//    }()
    
  

//    var body: some Scene {
//        WindowGroup {
//            ContentView()
//        }
//        .modelContainer(sharedModelContainer)
//    }
    

    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    var body: some Scene {
        Settings {
            ContentView()
                .frame(width: 360, height: 180)
                .padding()
        }
    }
    
    
//    var body: some Scene {
//        MenuBarExtra("VocabGrab", systemImage: "book") {
//            Button("Test Beep") { NSSound.beep() }
//            Divider()
//            Button("Quit") { NSApp.terminate(nil) }
//        }
//        Settings { ContentView() }
//    }
}
