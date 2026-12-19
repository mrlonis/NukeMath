//
//  CookTimeFormatterTests.swift
//  NukeMathTests
//
//  Created by Matthew Lonis on 12/15/26.
//

import Testing
@testable import NukeMath

struct CookTimeFormatterTests {
    @Test(arguments: [
        (0, "0:00"), (5, "0:05"), (65, "1:05"), (278, "4:38"), (695, "11:35"), (3595, "59:55"),
        (10785, "179:45"), (-10, "0:00"),
    ])
    func formatsMinutesAndSeconds(seconds: Int, expected: String) {
        #expect(CookTimeFormatter.format(seconds) == expected)
    }

    @Test(arguments: [
        (0, "0 seconds"), (1, "1 second"), (5, "5 seconds"), (60, "1 minute"),
        (61, "1 minute 1 second"), (240, "4 minutes"), (278, "4 minutes 38 seconds"),
        (695, "11 minutes 35 seconds"), (3595, "59 minutes 55 seconds"),
        (10785, "179 minutes 45 seconds"), (-10, "0 seconds"),
    ])
    func speaksMinutesAndSeconds(seconds: Int, expected: String) {
        #expect(CookTimeFormatter.spoken(seconds) == expected)
    }

    @Test(arguments: [
        (278, 240, "0:38 longer than the box"),
        (220, 240, "0:20 shorter than the box"),
        (330, 240, "1:30 longer than the box"),
        (240, 240, "Same as the box"),
    ])
    func comparesToTheBox(cookSeconds: Int, boxSeconds: Int, expected: String) {
        #expect(CookTimeFormatter.comparison(cookSeconds: cookSeconds, boxSeconds: boxSeconds) == expected)
    }

    @Test(arguments: [
        (278, 240, "38 seconds longer than the box"),
        (220, 240, "20 seconds shorter than the box"),
        (330, 240, "1 minute 30 seconds longer than the box"),
        (240, 240, "Same as the box"),
    ])
    func speaksTheComparison(cookSeconds: Int, boxSeconds: Int, expected: String) {
        #expect(CookTimeFormatter.spokenComparison(cookSeconds: cookSeconds, boxSeconds: boxSeconds) == expected)
    }
}
