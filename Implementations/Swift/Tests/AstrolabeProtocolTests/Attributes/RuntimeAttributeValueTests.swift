//
//  RuntimeAttributeValueTests.swift
//  astrolabe-protocol
//
//  Created by regulusleow on 2026/7/16.
//

import AstrolabeProtocol
import XCTest

final class RuntimeAttributeValueTests: XCTestCase {
    func testTypedAttributeValuesRoundTrip() throws {
        let values: [RuntimeAttributeValue] = [
            .null,
            .boolean(true),
            .integer(3),
            .number(8.5),
            .string("value"),
            .stringList(["UILabel", "UIView"]),
            .measurement(RuntimeMeasurement(value: 16, unit: .scaledLogical)),
            .point(RuntimeCoordinatePoint(x: 1, y: 2, coordinateSpace: .local, unit: .logical)),
            .size(RuntimeMeasuredSize(width: 3, height: 4, unit: .logical)),
            .vector(RuntimeVector(dx: -2, dy: 4, unit: .logical)),
            .rect(RuntimeCoordinateRect(x: 1, y: 2, width: 3, height: 4, coordinateSpace: .screen, unit: .logical)),
            .insets(RuntimeInsets(top: 1, left: 2, bottom: 3, right: 4, unit: .logical)),
            .color(RuntimeColor(colorSpace: "srgb", red: 1, green: 0, blue: 0, alpha: 0.5)),
            .array([.string("value")]),
            .object(["key": .boolean(true)]),
            .extensionValue(
                type: try RuntimeNamespacedIdentifier(rawValue: "ios.uikit.custom"),
                value: .object(["enabled": .boolean(true)])
            )
        ]
        let codec = RuntimeMessageCodec()

        for value in values {
            XCTAssertEqual(
                try codec.decode(RuntimeAttributeValue.self, from: codec.encode(value)),
                value
            )
        }
    }
}
