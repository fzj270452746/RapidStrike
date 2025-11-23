//
//  TileVisualElement.swift
//  RapidStrike
//
//  Created by Hades on 11/19/25.
//

import UIKit
import SnapKit

class TileVisualElement: UIView {

    private let graphicalRepresentation = UIImageView()
    private var specificationBundle: TileCharacteristics
    private var chromaticTransitionMechanism: Timer?
    private let metamorphosisInterval: TimeInterval = 1.0
    var tileIdentifier: String = UUID().uuidString

    var currentPigmentation: TilePigmentation {
        return self.extractActivePigmentation()
    }

    var onTapped: ((TileVisualElement) -> Void)?

    init(characteristics: TileCharacteristics) {
        self.specificationBundle = characteristics
        super.init(frame: .zero)
        self.establishVisualArchitecture()
        self.commenceChromaticCycle()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func establishVisualArchitecture() {
        isUserInteractionEnabled = true

        addSubview(graphicalRepresentation)
        graphicalRepresentation.contentMode = .scaleAspectFit
        graphicalRepresentation.isUserInteractionEnabled = false
        graphicalRepresentation.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        self.synchronizeGraphicalAsset()

        self.applyDepthArtifacts()
    }

    private func applyDepthArtifacts() {
        let shadowConfiguration = ShadowConfiguration(
            tint: UIColor.black.cgColor,
            displacement: CGSize(width: 0, height: 2),
            diffusion: 4,
            density: 0.5
        )
        layer.shadowColor = shadowConfiguration.tint
        layer.shadowOffset = shadowConfiguration.displacement
        layer.shadowRadius = shadowConfiguration.diffusion
        layer.shadowOpacity = Float(shadowConfiguration.density)
    }

    private func synchronizeGraphicalAsset() {
        let assetLocator = specificationBundle.iconIdentifier
        graphicalRepresentation.image = UIImage(named: assetLocator)
    }

    private func commenceChromaticCycle() {
        chromaticTransitionMechanism = Timer.scheduledTimer(
            withTimeInterval: metamorphosisInterval,
            repeats: true
        ) { [weak self] _ in
            self?.executeHueMetamorphosis()
        }
    }

    private func executeHueMetamorphosis() {
        specificationBundle.pigmentation.oscillate()

        UIView.transition(
            with: graphicalRepresentation,
            duration: 0.3,
            options: .transitionCrossDissolve
        ) {
            self.synchronizeGraphicalAsset()
        }
    }

    private func extractActivePigmentation() -> TilePigmentation {
        return specificationBundle.pigmentation
    }

    func terminateOscillation() {
        self.dismantleChromaticMechanism()
    }

    func suspendOscillation() {
        self.dismantleChromaticMechanism()
    }

    func resumeOscillation() {
        guard chromaticTransitionMechanism == nil else { return }
        self.commenceChromaticCycle()
    }

    private func dismantleChromaticMechanism() {
        chromaticTransitionMechanism?.invalidate()
        chromaticTransitionMechanism = nil
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        self.broadcastInteractionEvent()
    }

    private func broadcastInteractionEvent() {
        onTapped?(self)
    }

    deinit {
        terminateOscillation()
    }
}

struct ShadowConfiguration {
    let tint: CGColor
    let displacement: CGSize
    let diffusion: CGFloat
    let density: Double
}
