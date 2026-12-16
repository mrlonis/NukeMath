//
//  ContentView.swift
//  NukeMath
//
//  Created by Matthew Lonis on 12/15/26.
//

import SwiftUI

struct ContentView: View {
    private static let boxWattOptions = [700, 800, 900, 1000, 1100, 1200]

    @AppStorage(StorageKeys.microwaveWatts) private var myWatts: Int?
    @AppStorage(StorageKeys.boxWatts) private var boxWatts = 1100
    @State private var minutes = 4
    @State private var seconds = 0
    @State private var isShowingSettings = false

    private var boxSeconds: Int { minutes * 60 + seconds }

    /// The converted time, or nil until the user has saved their microwave's wattage.
    private var cookSeconds: Int? {
        myWatts.map { WattageConverter.convert(boxSeconds: boxSeconds, boxWatts: boxWatts, myWatts: $0) }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 28) {
                    ResultCardView(boxSeconds: boxSeconds, cookSeconds: cookSeconds)
                    section("Box says") {
                        BoxWattageGridView(options: Self.boxWattOptions, selection: $boxWatts)
                    }
                    section("Box time") {
                        BoxTimePickerView(minutes: $minutes, seconds: $seconds)
                    }
                }
                .padding()
                .frame(maxWidth: 640)
                .frame(maxWidth: .infinity)
            }
            .navigationTitle("Nuke Math")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isShowingSettings = true
                    } label: {
                        // Not a Label: iOS 26 and later toolbars show a Label's icon only,
                        // even with .labelStyle(.titleAndIcon).
                        HStack(spacing: 4) {
                            Image(systemName: "microwave")
                            wattageTitle
                        }
                    }
                    // Toolbar buttons don't pass an accessibility value through, so the wattage goes in the label.
                    .accessibilityLabel(myWatts.map { "Microwave wattage, \($0) watts" } ?? "Set microwave wattage")
                    .accessibilityIdentifier("wattageButton")
                }
            }
            .sheet(isPresented: $isShowingSettings) {
                SettingsView()
            }
            .onAppear {
                if myWatts == nil { isShowingSettings = true }
            }
        }
    }

    /// "950W", with no thousands separator ("1000W", not "1,000W"), to match how boxes print it.
    private var wattageTitle: Text {
        guard let myWatts else { return Text("Set wattage") }
        return Text("\(myWatts, format: .number.grouping(.never))W")
    }

    private func section<Content: View>(
        _ title: LocalizedStringKey,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .accessibilityAddTraits(.isHeader)
            content()
        }
    }
}

#Preview {
    ContentView()
}
