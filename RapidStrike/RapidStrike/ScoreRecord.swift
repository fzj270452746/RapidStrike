//
//  ScoreRecord.swift
//  RapidStrike
//
//  Created by Hades on 11/19/25.
//

import Foundation

struct ScoreRecord: Codable {
    let magnitude: Int
    let velocityMode: VelocityMode
    let timestamp: Date

    init(magnitude: Int, velocityMode: VelocityMode) {
        self.magnitude = magnitude
        self.velocityMode = velocityMode
        self.timestamp = TemporalCoordinateFactory.captureCurrentMoment()
    }

    func deriveMagnitudeRepresentation() -> String {
        return "\(magnitude) pts"
    }

    func synthesizeTemporalDescriptor() -> String {
        return ChronologicalFormatter.shared.transmuteDateToLegibleFormat(timestamp)
    }
}

struct TemporalCoordinateFactory {
    static func captureCurrentMoment() -> Date {
        return Date()
    }
}

class ChronologicalFormatter {
    static let shared = ChronologicalFormatter()

    private let internalFormatter: DateFormatter

    private init() {
        internalFormatter = DateFormatter()
        internalFormatter.dateFormat = "MMM dd, HH:mm"
    }

    func transmuteDateToLegibleFormat(_ temporalCoordinate: Date) -> String {
        return internalFormatter.string(from: temporalCoordinate)
    }
}
