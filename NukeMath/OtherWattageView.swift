//
//  OtherWattageView.swift
//  NukeMath
//
//  Created by Matthew Lonis on 12/15/26.
//

import SwiftUI

/// Sheet for a box wattage that has no chip, like 850 W. Nothing changes until they tap Save.
struct OtherWattageView: View {
    @Binding var selection: Int

    @Environment(\.dismiss) private var dismiss
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @State private var watts: Int

    init(selection: Binding<Int>) {
        _selection = selection
        _watts = State(initialValue: selection.wrappedValue)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    WattageStepperView(watts: $watts)
                        .accessibilityIdentifier("otherWattageStepper")
                } header: {
                    Text("Box says")
                } footer: {
                    Text("Use the wattage printed on the box.")
                }
            }
            .navigationTitle("Other Wattage")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        selection = watts
                        dismiss()
                    }
                    .accessibilityIdentifier("otherWattageSaveButton")
                }
            }
        }
        // Medium height, with room to grow at accessibility text sizes.
        .presentationDetents(dynamicTypeSize.isAccessibilitySize ? [.medium, .large] : [.medium])
    }
}

#Preview {
    @Previewable @State var selection = 850
    Color.clear
        .sheet(isPresented: .constant(true)) {
            OtherWattageView(selection: $selection)
        }
}
