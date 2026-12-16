//
//  ResultCardView.swift
//  NukeMath
//
//  Created by Matthew Lonis on 12/15/26.
//

import SwiftUI

/// The converted cook time, big, with how it compares to the box.
struct ResultCardView: View {
    let boxSeconds: Int
    /// The converted time, or nil while the user's wattage isn't set. The card then shows the box time.
    let cookSeconds: Int?

    /// Grows and shrinks with Dynamic Type, clamped below so the number stays on one line.
    @ScaledMetric(relativeTo: .largeTitle) private var timeSize: CGFloat = 80

    private var shownSeconds: Int { cookSeconds ?? boxSeconds }

    private var detail: String {
        guard let cookSeconds else { return "Set your microwave's wattage to convert" }
        return CookTimeFormatter.comparison(cookSeconds: cookSeconds, boxSeconds: boxSeconds)
    }

    private var spokenDetail: String {
        guard let cookSeconds else { return "Set your microwave's wattage to convert" }
        return CookTimeFormatter.spokenComparison(cookSeconds: cookSeconds, boxSeconds: boxSeconds)
    }

    var body: some View {
        VStack(spacing: 4) {
            Text("Cook for")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Text(CookTimeFormatter.format(shownSeconds))
                .font(.system(size: min(timeSize, 120), weight: .bold, design: .rounded))
                .monospacedDigit()
                .lineLimit(1)
                .minimumScaleFactor(0.5)
                .contentTransition(.numericText(value: Double(shownSeconds)))
                .animation(.snappy, value: shownSeconds)
            Text(detail)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .padding(.horizontal)
        .background(.orange.opacity(0.15), in: .rect(cornerRadius: 28))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Cook for \(CookTimeFormatter.spoken(shownSeconds))")
        .accessibilityValue(spokenDetail)
        .accessibilityIdentifier("result")
    }
}

#Preview("Converted") {
    ResultCardView(boxSeconds: 240, cookSeconds: 278)
        .padding()
}

#Preview("No wattage yet") {
    ResultCardView(boxSeconds: 240, cookSeconds: nil)
        .padding()
}
