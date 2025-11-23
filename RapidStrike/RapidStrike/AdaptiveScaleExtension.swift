//
//  AdaptiveScaleExtension.swift
//  RapidStrike
//
//  Created by Hades on 11/19/25.
//

import UIKit

extension UIScreen {
    static var isCompactDevice: Bool {
        return self.evaluatePhysicalConstraints()
    }

    static var adaptiveMultiplier: CGFloat {
        return self.deriveProportionalCoefficient()
    }

    private static func evaluatePhysicalConstraints() -> Bool {
        let compactnessThreshold: CGFloat = 375
        let actualDimension = main.bounds.width
        return actualDimension <= compactnessThreshold
    }

    private static func deriveProportionalCoefficient() -> CGFloat {
        let referentialBreadth: CGFloat = 375
        let observedBreadth = main.bounds.width
        let calculatedRatio = observedBreadth / referentialBreadth
        let maximumPermissibleRatio: CGFloat = 1.3
        return min(calculatedRatio, maximumPermissibleRatio)
    }
}
