//
//  WattageStepperView.swift
//  NukeMath
//
//  Created by Matthew Lonis on 12/15/26.
//

import SwiftUI

/// A wattage stepper, 500–1500 W in 50 W steps, showing the value large, e.g. "950 watts".
struct WattageStepperView: View {
    @Binding var watts: Int

    var body: some View {
        Stepper(value: $watts, in: 500...1500, step: 50) {
            // No thousands separator, to match the "1100W" style on boxes and the toolbar.
            Text("\(watts, format: .number.grouping(.never)) watts")
                .font(.title2.weight(.semibold))
                .monospacedDigit()
        }
    }
}

#Preview {
    @Previewable @State var watts = 950
    Form {
        WattageStepperView(watts: $watts)
    }
}
