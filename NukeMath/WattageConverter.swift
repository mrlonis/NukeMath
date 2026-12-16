//
//  WattageConverter.swift
//  NukeMath
//
//  Created by Matthew Lonis on 12/15/26.
//

/// Converts a cook time printed for one microwave wattage into the time for another.
nonisolated enum WattageConverter {
    /// The cook time, in seconds, for a `myWatts` microwave, given the box's time at `boxWatts`.
    ///
    /// `newSeconds = boxSeconds × (boxWatts ÷ myWatts)`, rounded to the nearest second.
    /// A zero or negative box time gives 0. A zero or negative wattage on either side
    /// can't be converted, so the box time comes back unchanged.
    static func convert(boxSeconds: Int, boxWatts: Int, myWatts: Int) -> Int {
        guard boxSeconds > 0 else { return 0 }
        guard boxWatts > 0, myWatts > 0 else { return boxSeconds }
        // Multiplying before dividing keeps the product exact, so a result that is exactly
        // half a second (3.5 s) rounds up instead of drifting to 3.4999… and rounding down.
        let seconds = Double(boxSeconds) * Double(boxWatts) / Double(myWatts)
        return Int(seconds.rounded())
    }
}
