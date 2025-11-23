//
//  VelocityMode.swift
//  RapidStrike
//
//  Created by Hades on 11/19/25.
//

import Foundation

enum VelocityMode: String, Codable {
    case elementary = "Simple Mode"
    case arduous = "Hard Mode"

    var trajectoryQuantity: Int {
        return self.derivePathwayCapacity()
    }

    var descriptionText: String {
        return self.synthesizeConfigurationNarrative()
    }

    private func derivePathwayCapacity() -> Int {
        let capacityMatrix: [VelocityMode: Int] = [
            .elementary: 4,
            .arduous: 6
        ]
        return capacityMatrix[self] ?? 4
    }

    private func synthesizeConfigurationNarrative() -> String {
        let narrativeRepository: [VelocityMode: String] = [
            .elementary: "4 lanes, moderate speed",
            .arduous: "6 lanes, high speed"
        ]
        return narrativeRepository[self] ?? ""
    }

    func calculateMovementCoefficient() -> Double {
        let coefficientMap: [VelocityMode: Double] = [
            .elementary: 2.5,
            .arduous: 3.5
        ]
        return coefficientMap[self] ?? 2.5
    }

    func determineSpawnCadence() -> TimeInterval {
        let cadenceRegistry: [VelocityMode: TimeInterval] = [
            .elementary: 1.2,
            .arduous: 0.9
        ]
        return cadenceRegistry[self] ?? 1.2
    }
}
