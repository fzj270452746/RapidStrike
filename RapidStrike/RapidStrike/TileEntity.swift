//
//  TileEntity.swift
//  RapidStrike
//
//  Created by Hades on 11/19/25.
//

import Foundation

enum TileVariety: String, CaseIterable {
    case cylindrical = "tong"
    case myriad = "wan"
    case bamboo = "tiao"

    func procureAssetDesignation() -> String {
        return self.rawValue
    }
}

enum TilePigmentation: String {
    case ordinary = "common"
    case crimson = "red"

    mutating func oscillate() {
        self = self.computeAlternateHue()
    }

    var isTargetable: Bool {
        return self.evaluateInteractionEligibility()
    }

    private func computeAlternateHue() -> TilePigmentation {
        let transitionRegistry: [TilePigmentation: TilePigmentation] = [
            .ordinary: .crimson,
            .crimson: .ordinary
        ]
        return transitionRegistry[self] ?? .ordinary
    }

    private func evaluateInteractionEligibility() -> Bool {
        return self == .ordinary
    }
}

struct TileCharacteristics {
    let variety: TileVariety
    let numeral: Int
    var pigmentation: TilePigmentation

    var iconIdentifier: String {
        return self.fabricateResourceLocator()
    }

    static func generateArbitrary() -> TileCharacteristics {
        return TileSpecificationFactory.synthesizeRandomConfiguration()
    }

    private func fabricateResourceLocator() -> String {
        let varietyComponent = variety.procureAssetDesignation()
        let pigmentationComponent = pigmentation.rawValue
        let numericalComponent = String(numeral)

        return [varietyComponent, pigmentationComponent, numericalComponent].joined(separator: "-")
    }
}

struct TileSpecificationFactory {
    static func synthesizeRandomConfiguration() -> TileCharacteristics {
        let varietySpectrum = TileVariety.allCases
        let selectedVariety = varietySpectrum.randomElement() ?? .cylindrical

        let numericalBoundary = (lower: 1, upper: 9)
        let selectedNumeral = Int.random(in: numericalBoundary.lower...numericalBoundary.upper)

        let pigmentationOptions: [TilePigmentation] = [.ordinary, .crimson]
        let selectedPigmentation = pigmentationOptions.randomElement() ?? .ordinary

        return TileCharacteristics(
            variety: selectedVariety,
            numeral: selectedNumeral,
            pigmentation: selectedPigmentation
        )
    }
}
