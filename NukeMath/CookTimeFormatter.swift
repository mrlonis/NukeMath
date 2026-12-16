//
//  CookTimeFormatter.swift
//  NukeMath
//
//  Created by Matthew Lonis on 12/15/26.
//

/// Turns cook times in seconds into the text the app shows and VoiceOver speaks.
nonisolated enum CookTimeFormatter {
    /// Minutes and seconds as "M:SS", e.g. 278 → "4:38" and 695 → "11:35". Negative times show as "0:00".
    static func format(_ seconds: Int) -> String {
        let seconds = max(seconds, 0)
        let remainder = seconds % 60
        return "\(seconds / 60):" + (remainder < 10 ? "0" : "") + "\(remainder)"
    }

    /// The time in words for VoiceOver, e.g. 278 → "4 minutes 38 seconds". Negative times read as "0 seconds".
    static func spoken(_ seconds: Int) -> String {
        let seconds = max(seconds, 0)
        let minutes = seconds / 60
        let remainder = seconds % 60
        switch (minutes, remainder) {
        case (0, _): return count(remainder, "second")
        case (_, 0): return count(minutes, "minute")
        default: return "\(count(minutes, "minute")) \(count(remainder, "second"))"
        }
    }

    /// How the cook time compares to the box: "0:38 longer than the box",
    /// "0:20 shorter than the box" or "Same as the box".
    static func comparison(cookSeconds: Int, boxSeconds: Int) -> String {
        compare(cookSeconds, boxSeconds, using: format)
    }

    /// The comparison in words for VoiceOver, e.g. "38 seconds longer than the box".
    static func spokenComparison(cookSeconds: Int, boxSeconds: Int) -> String {
        compare(cookSeconds, boxSeconds, using: spoken)
    }

    private static func compare(_ cookSeconds: Int, _ boxSeconds: Int, using text: (Int) -> String) -> String {
        let difference = cookSeconds - boxSeconds
        if difference > 0 { return "\(text(difference)) longer than the box" }
        if difference < 0 { return "\(text(-difference)) shorter than the box" }
        return "Same as the box"
    }

    private static func count(_ value: Int, _ unit: String) -> String {
        "\(value) \(unit)\(value == 1 ? "" : "s")"
    }
}
