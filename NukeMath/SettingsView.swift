//
//  SettingsView.swift
//  NukeMath
//
//  Created by Matthew Lonis on 12/15/26.
//

import SwiftUI

/// Sheet for setting the user's microwave wattage. Nothing is saved until they tap Save.
struct SettingsView: View {
    private static let defaultWatts = 1000

    @Environment(\.dismiss) private var dismiss
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @AppStorage(StorageKeys.microwaveWatts) private var savedWatts: Int?
    @State private var watts = SettingsView.defaultWatts

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Stepper(value: $watts, in: 500...1500, step: 50) {
                        // No thousands separator, to match the "1100W" style on boxes and the toolbar.
                        Text("\(watts, format: .number.grouping(.never)) watts")
                            .font(.title2.weight(.semibold))
                            .monospacedDigit()
                    }
                    .accessibilityIdentifier("wattageStepper")
                } header: {
                    Text("Your microwave")
                } footer: {
                    Text("Usually on a sticker inside the door or on the back.")
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        savedWatts = watts
                        dismiss()
                    }
                    .accessibilityIdentifier("saveButton")
                }
            }
        }
        // Medium height, with room to grow at accessibility text sizes.
        .presentationDetents(dynamicTypeSize.isAccessibilitySize ? [.medium, .large] : [.medium])
        // On first launch there's nothing to fall back to, so they have to save.
        .interactiveDismissDisabled(savedWatts == nil)
        .onAppear {
            watts = savedWatts ?? Self.defaultWatts
        }
    }
}

#Preview {
    Color.clear
        .sheet(isPresented: .constant(true)) {
            SettingsView()
        }
}
