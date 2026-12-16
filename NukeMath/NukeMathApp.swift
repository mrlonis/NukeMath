//
//  NukeMathApp.swift
//  NukeMath
//
//  Created by Matthew Lonis on 12/15/26.
//

import Foundation
import SwiftUI

@main
struct NukeMathApp: App {
    init() {
        #if DEBUG
        // UI tests launch with this argument to start like a fresh install, with nothing saved.
        if ProcessInfo.processInfo.arguments.contains("--reset-settings"),
           let domain = Bundle.main.bundleIdentifier {
            UserDefaults.standard.removePersistentDomain(forName: domain)
        }
        #endif
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
