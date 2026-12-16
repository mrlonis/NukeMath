//
//  StorageKeys.swift
//  NukeMath
//
//  Created by Matthew Lonis on 12/15/26.
//

/// UserDefaults keys for what the app remembers between launches.
/// Use these with `@AppStorage` instead of retyping the strings.
nonisolated enum StorageKeys {
    /// The user's microwave wattage (Int). Missing until they save it the first time.
    static let microwaveWatts = "microwaveWatts"

    /// The box wattage chip the user picked last (Int).
    static let boxWatts = "boxWatts"
}
