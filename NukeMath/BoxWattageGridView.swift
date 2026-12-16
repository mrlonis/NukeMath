//
//  BoxWattageGridView.swift
//  NukeMath
//
//  Created by Matthew Lonis on 12/15/26.
//

import SwiftUI

/// Chips for the wattage printed on the food box.
struct BoxWattageGridView: View {
    let options: [Int]
    @Binding var selection: Int

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    /// Three columns, or two at accessibility text sizes so the labels stay readable.
    private var columns: [GridItem] {
        let count = dynamicTypeSize.isAccessibilitySize ? 2 : 3
        return Array(repeating: GridItem(.flexible(), spacing: 10), count: count)
    }

    var body: some View {
        LazyVGrid(columns: columns, spacing: 10) {
            ForEach(options, id: \.self) { watts in
                let isSelected = watts == selection
                Button {
                    selection = watts
                } label: {
                    Text(verbatim: "\(watts)W")
                        .font(.headline)
                        .monospacedDigit()
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                        .foregroundStyle(isSelected ? Color.white : Color.primary)
                        .frame(maxWidth: .infinity, minHeight: 44)
                        .padding(.vertical, 6)
                        .background(
                            isSelected ? Color.orange : Color(uiColor: .secondarySystemBackground),
                            in: .rect(cornerRadius: 12)
                        )
                        .contentShape(.rect)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("\(watts) watts")
                .accessibilityAddTraits(isSelected ? .isSelected : [])
                .accessibilityIdentifier("boxWatts-\(watts)")
            }
        }
        .sensoryFeedback(.selection, trigger: selection)
    }
}

#Preview {
    @Previewable @State var selection = 1100
    BoxWattageGridView(options: [700, 800, 900, 1000, 1100, 1200], selection: $selection)
        .padding()
}
