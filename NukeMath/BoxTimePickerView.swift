//
//  BoxTimePickerView.swift
//  NukeMath
//
//  Created by Matthew Lonis on 12/15/26.
//

import SwiftUI

/// Minute and second wheels for the time printed on the food box.
struct BoxTimePickerView: View {
    private static let minuteOptions = Array(0...29)
    private static let secondOptions = Array(stride(from: 0, through: 55, by: 5))

    @Binding var minutes: Int
    @Binding var seconds: Int

    var body: some View {
        HStack(spacing: 0) {
            Picker("Minutes", selection: $minutes) {
                ForEach(Self.minuteOptions, id: \.self) { minute in
                    Text("\(minute) min")
                        .accessibilityLabel(CookTimeFormatter.spoken(minute * 60))
                        .tag(minute)
                }
            }
            .pickerStyle(.wheel)
            // Side-by-side wheels steal each other's touches unless each one gets
            // an equal, flexible share of the width and is clipped to it.
            .frame(maxWidth: .infinity)
            .clipped()
            .accessibilityIdentifier("boxMinutes")

            Picker("Seconds", selection: $seconds) {
                ForEach(Self.secondOptions, id: \.self) { second in
                    Text("\(second) sec")
                        .accessibilityLabel(CookTimeFormatter.spoken(second))
                        .tag(second)
                }
            }
            .pickerStyle(.wheel)
            .frame(maxWidth: .infinity)
            .clipped()
            .accessibilityIdentifier("boxSeconds")
        }
        .sensoryFeedback(.selection, trigger: minutes)
        .sensoryFeedback(.selection, trigger: seconds)
    }
}

#Preview {
    @Previewable @State var minutes = 4
    @Previewable @State var seconds = 0
    BoxTimePickerView(minutes: $minutes, seconds: $seconds)
        .padding()
}
