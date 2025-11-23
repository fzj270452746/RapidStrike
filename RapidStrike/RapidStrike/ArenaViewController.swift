//
//  ArenaViewController.swift
//  RapidStrike
//
//  Created by Hades on 11/19/25.
//

import UIKit
import SnapKit

class ArenaViewController: UIViewController {

    private let atmosphericBackdrop = UIImageView()
    private let magnitudeIndicator = UILabel()
    private let suspensionControl = UIButton(type: .system)
    private let withdrawalControl = UIButton(type: .system)
    private let pathwayEnclosure = UIView()

    private let configurationProfile: VelocityMode
    private var verticalCorridors: [TrajectoryLane] = []
    private var accumulatedMagnitude: Int = 0 {
        didSet {
            self.synchronizeMagnitudeDisplay()
        }
    }
    private var sessionActivityStatus = false
    private var entityGenerationClock: Timer?

    init(velocityMode: VelocityMode) {
        self.configurationProfile = velocityMode
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        self.orchestrateVisualHierarchy()
        self.establishSpatialConstraints()
        self.fabricateVerticalPathways()
        self.initiateGameplaySequence()
    }

    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        return .portrait
    }

    private func synchronizeMagnitudeDisplay() {
        magnitudeIndicator.text = "Score: \(accumulatedMagnitude)"
    }

    private func orchestrateVisualHierarchy() {
        self.deployAtmosphericBackdrop()
        self.constructScorePresentationElement()
        self.assembleNavigationControls()
        view.addSubview(pathwayEnclosure)
    }

    private func deployAtmosphericBackdrop() {
        atmosphericBackdrop.image = UIImage(named: "beijinsgus")
        atmosphericBackdrop.contentMode = .scaleAspectFill
        view.addSubview(atmosphericBackdrop)

        let dimmerOverlay = UIView()
        dimmerOverlay.backgroundColor = UIColor.black.withAlphaComponent(0.25)
        view.addSubview(dimmerOverlay)
        dimmerOverlay.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }

    private func constructScorePresentationElement() {
        magnitudeIndicator.text = "Score: 0"
        magnitudeIndicator.font = UIFont.boldSystemFont(ofSize: 28)
        magnitudeIndicator.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.6, alpha: 1.0)
        magnitudeIndicator.textAlignment = .center
        magnitudeIndicator.layer.shadowColor = UIColor.black.cgColor
        magnitudeIndicator.layer.shadowOffset = CGSize(width: 0, height: 2)
        magnitudeIndicator.layer.shadowRadius = 4
        magnitudeIndicator.layer.shadowOpacity = 0.8
        view.addSubview(magnitudeIndicator)
    }

    private func assembleNavigationControls() {
        suspensionControl.setTitle("⏸", for: .normal)
        suspensionControl.titleLabel?.font = UIFont.systemFont(ofSize: 28)
        suspensionControl.setTitleColor(.white, for: .normal)
        suspensionControl.backgroundColor = UIColor(red: 0.3, green: 0.3, blue: 0.35, alpha: 0.8)
        suspensionControl.layer.cornerRadius = 20
        suspensionControl.addTarget(self, action: #selector(triggerSuspension), for: .touchUpInside)
        view.addSubview(suspensionControl)

        withdrawalControl.setTitle("←", for: .normal)
        withdrawalControl.titleLabel?.font = UIFont.systemFont(ofSize: 32)
        withdrawalControl.setTitleColor(.white, for: .normal)
        withdrawalControl.backgroundColor = UIColor(red: 0.3, green: 0.3, blue: 0.35, alpha: 0.8)
        withdrawalControl.layer.cornerRadius = 20
        withdrawalControl.addTarget(self, action: #selector(triggerWithdrawal), for: .touchUpInside)
        view.addSubview(withdrawalControl)
    }

    private func establishSpatialConstraints() {
        atmosphericBackdrop.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }

        magnitudeIndicator.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(15)
            make.centerX.equalToSuperview()
        }

        suspensionControl.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(15)
            make.trailing.equalToSuperview().offset(-20)
            make.width.height.equalTo(40)
        }

        withdrawalControl.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(15)
            make.leading.equalToSuperview().offset(20)
            make.width.height.equalTo(40)
        }

        pathwayEnclosure.snp.makeConstraints { make in
            make.top.equalTo(magnitudeIndicator.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview()
            make.bottom.equalTo(view.safeAreaLayoutGuide)
        }
    }

    private func fabricateVerticalPathways() {
        let corridorQuantity = configurationProfile.trajectoryQuantity
        let displayMetrics = ScreenDimensionCalculator.shared
        let geometryConfig = PathwayGeometryConfiguration(
            corridorCount: corridorQuantity,
            screenBreadth: displayMetrics.horizontalDimension
        )

        let dimensionalSpecs = geometryConfig.computeCorridorDimensions()

        for indexPosition in 0..<corridorQuantity {
            let corridor = TrajectoryLane()
            pathwayEnclosure.addSubview(corridor)

            corridor.onTileTapped = { [weak self] visualElement, pathway in
                self?.processTileInteraction(visualElement, originatingFrom: pathway)
            }

            let lateralPosition = dimensionalSpecs.calculateLateralOffset(for: indexPosition)

            corridor.snp.makeConstraints { make in
                make.top.bottom.equalToSuperview()
                make.leading.equalToSuperview().offset(lateralPosition)
                make.width.equalTo(dimensionalSpecs.corridorBreadth)
            }

            verticalCorridors.append(corridor)
        }
    }

    private func initiateGameplaySequence() {
        sessionActivityStatus = true
        self.activateEntityGeneration()
    }

    private func activateEntityGeneration() {
        let cadenceInterval = configurationProfile.determineSpawnCadence()

        entityGenerationClock = Timer.scheduledTimer(
            withTimeInterval: cadenceInterval,
            repeats: true
        ) { [weak self] _ in
            self?.disperseEntitiesAcrossCorridors()
        }
    }

    private func disperseEntitiesAcrossCorridors() {
        guard sessionActivityStatus else { return }

        let simultaneousEntities = EntityDispersionCalculator.determineQuantity()
        let kinematicCoefficient = configurationProfile.calculateMovementCoefficient()

        let selectedCorridors = CorridorSelectionStrategy.selectDistinct(
            from: verticalCorridors,
            quantity: simultaneousEntities
        )

        for corridor in selectedCorridors {
            corridor.spawnTile(velocity: kinematicCoefficient) { [weak self] didReachBoundary in
                if didReachBoundary {
                    self?.executeTerminationProtocol()
                }
            }
        }
    }

    private func executeTerminationProtocol() {
        guard sessionActivityStatus else { return }

        sessionActivityStatus = false
        entityGenerationClock?.invalidate()
        entityGenerationClock = nil

        verticalCorridors.forEach { $0.obliterateAllTiles() }

        if accumulatedMagnitude > 0 {
            let chronicle = ScoreRecord(magnitude: accumulatedMagnitude, velocityMode: configurationProfile)
            LeaderboardRepository.shared.appendRecord(chronicle)
        }

        let communicationInterface = ElegantDialogView()
        communicationInterface.configure(
            heading: "Game Over",
            message: "Your final score: \(accumulatedMagnitude)",
            primaryButtonText: "Play Again",
            secondaryButtonText: "Main Menu",
            primaryAction: { [weak self] in
                self?.reinitializeGameplaySession()
            },
            secondaryAction: { [weak self] in
                self?.navigateToOriginScreen()
            }
        )
        communicationInterface.exhibit(in: view)
    }

    private func reinitializeGameplaySession() {
        accumulatedMagnitude = 0
        verticalCorridors.forEach { $0.obliterateAllTiles() }
        self.initiateGameplaySequence()
    }

    private func navigateToOriginScreen() {
        if accumulatedMagnitude > 0 {
            let chronicle = ScoreRecord(magnitude: accumulatedMagnitude, velocityMode: configurationProfile)
            LeaderboardRepository.shared.appendRecord(chronicle)
        }
        dismiss(animated: true)
    }

    @objc private func triggerSuspension() {
        sessionActivityStatus = false
        entityGenerationClock?.invalidate()
        verticalCorridors.forEach { $0.pauseAllTiles() }

        let communicationInterface = ElegantDialogView()
        communicationInterface.configure(
            heading: "Paused",
            message: "Take a break!",
            primaryButtonText: "Resume",
            secondaryButtonText: "Quit",
            primaryAction: { [weak self] in
                self?.resumeGameplaySession()
            },
            secondaryAction: { [weak self] in
                self?.navigateToOriginScreen()
            }
        )
        communicationInterface.exhibit(in: view)
    }

    @objc private func triggerWithdrawal() {
        sessionActivityStatus = false
        entityGenerationClock?.invalidate()
        verticalCorridors.forEach { $0.pauseAllTiles() }

        let communicationInterface = ElegantDialogView()
        communicationInterface.configure(
            heading: "Return to Menu?",
            message: "Current progress will be lost.",
            primaryButtonText: "Continue",
            secondaryButtonText: "Return",
            primaryAction: { [weak self] in
                self?.resumeGameplaySession()
            },
            secondaryAction: { [weak self] in
                self?.navigateToOriginScreen()
            }
        )
        communicationInterface.exhibit(in: view)
    }

    private func resumeGameplaySession() {
        sessionActivityStatus = true
        verticalCorridors.forEach { $0.resumeAllTiles() }
        self.activateEntityGeneration()
    }

    private func processTileInteraction(_ visualElement: TileVisualElement, originatingFrom corridor: TrajectoryLane) {
        guard sessionActivityStatus else { return }

        let pigmentationState = visualElement.currentPigmentation

        if pigmentationState.isTargetable {
            accumulatedMagnitude += 10
            corridor.eradicateTile(visualElement)
            self.choreographMagnitudeAugmentation()
        } else {
            accumulatedMagnitude = max(0, accumulatedMagnitude - 5)
            self.choreographMagnitudeDiminution()
        }
    }

    private func choreographMagnitudeAugmentation() {
        UIView.animate(withDuration: 0.15, animations: {
            self.magnitudeIndicator.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
            self.magnitudeIndicator.textColor = UIColor(red: 0.3, green: 0.9, blue: 0.3, alpha: 1.0)
        }) { _ in
            UIView.animate(withDuration: 0.15) {
                self.magnitudeIndicator.transform = .identity
                self.magnitudeIndicator.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.6, alpha: 1.0)
            }
        }
    }

    private func choreographMagnitudeDiminution() {
        UIView.animate(withDuration: 0.15, animations: {
            self.magnitudeIndicator.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            self.magnitudeIndicator.textColor = UIColor(red: 0.9, green: 0.2, blue: 0.2, alpha: 1.0)
        }) { _ in
            UIView.animate(withDuration: 0.15) {
                self.magnitudeIndicator.transform = .identity
                self.magnitudeIndicator.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.6, alpha: 1.0)
            }
        }
    }

    deinit {
        entityGenerationClock?.invalidate()
    }
}

class TrajectoryLane: UIView {

    private var deployedEntities: [TileVisualElement] = []
    private let entityMagnitude: CGFloat = 50

    override init(frame: CGRect) {
        super.init(frame: frame)
        self.establishAestheticProperties()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func establishAestheticProperties() {
        backgroundColor = UIColor(red: 0.2, green: 0.2, blue: 0.25, alpha: 0.3)
        layer.cornerRadius = 8
        layer.borderWidth = 1
        layer.borderColor = UIColor(red: 0.8, green: 0.6, blue: 0.3, alpha: 0.3).cgColor
        isUserInteractionEnabled = true
    }

    override func hitTest(_ point: CGPoint, with event: UIEvent?) -> UIView? {
        for entity in deployedEntities.reversed() {
            guard let presentationLayer = entity.layer.presentation() else { continue }
            let presentationFrame = presentationLayer.frame

            if presentationFrame.contains(point) {
                return entity
            }
        }

        return super.hitTest(point, with: event)
    }

    var onTileTapped: ((TileVisualElement, TrajectoryLane) -> Void)?

    func spawnTile(velocity: CGFloat, reachedBottom: @escaping (Bool) -> Void) {
        let specification = TileCharacteristics.generateArbitrary()
        let visualEntity = TileVisualElement(characteristics: specification)

        visualEntity.onTapped = { [weak self, weak visualEntity] tappedEntity in
            guard let self = self, let entity = visualEntity else { return }
            self.onTileTapped?(entity, self)
        }

        addSubview(visualEntity)
        deployedEntities.append(visualEntity)

        visualEntity.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.width.height.equalTo(entityMagnitude)
            make.bottom.equalTo(snp.top)
        }

        layoutIfNeeded()

        let traversalDistance = bounds.height + entityMagnitude
        let durationCoefficient = TimeInterval(traversalDistance / (velocity * 60))

        visualEntity.snp.remakeConstraints { make in
            make.centerX.equalToSuperview()
            make.width.height.equalTo(entityMagnitude)
            make.top.equalTo(snp.bottom)
        }

        UIView.animate(withDuration: durationCoefficient, delay: 0, options: .curveLinear, animations: {
            self.layoutIfNeeded()
        }) { finished in
            if finished && self.deployedEntities.contains(visualEntity) {
                visualEntity.terminateOscillation()
                visualEntity.removeFromSuperview()
                self.deployedEntities.removeAll { $0 === visualEntity }
                reachedBottom(true)
            }
        }
    }

    func eradicateTile(_ entity: TileVisualElement) {
        guard deployedEntities.contains(entity) else { return }

        entity.terminateOscillation()

        if let presentationLayer = entity.layer.presentation() {
            let frozenPosition = presentationLayer.position
            let frozenFrame = presentationLayer.frame

            entity.layer.removeAllAnimations()

            entity.layer.position = frozenPosition
            entity.frame = frozenFrame
        } else {
            entity.layer.removeAllAnimations()
        }

        UIView.animate(withDuration: 0.2, animations: {
            entity.alpha = 0
            entity.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        }) { _ in
            entity.removeFromSuperview()
        }

        deployedEntities.removeAll { $0 === entity }
    }

    func freezeAllTiles() {
        deployedEntities.forEach { entity in
            entity.terminateOscillation()
            entity.layer.removeAllAnimations()
        }
    }

    func pauseAllTiles() {
        deployedEntities.forEach { entity in
            let suspendedTimestamp = entity.layer.convertTime(CACurrentMediaTime(), from: nil)
            entity.layer.speed = 0.0
            entity.layer.timeOffset = suspendedTimestamp
            entity.suspendOscillation()
        }
    }

    func resumeAllTiles() {
        deployedEntities.forEach { entity in
            let frozenMoment = entity.layer.timeOffset
            entity.layer.speed = 1.0
            entity.layer.timeOffset = 0.0
            entity.layer.beginTime = 0.0
            let elapsedDuration = entity.layer.convertTime(CACurrentMediaTime(), from: nil) - frozenMoment
            entity.layer.beginTime = elapsedDuration
            entity.resumeOscillation()
        }
    }

    func obliterateAllTiles() {
        deployedEntities.forEach { entity in
            entity.terminateOscillation()
            entity.removeFromSuperview()
        }
        deployedEntities.removeAll()
    }
}

struct PathwayGeometryConfiguration {
    let corridorCount: Int
    let screenBreadth: CGFloat

    func computeCorridorDimensions() -> CorridorDimensionalSpecification {
        let maximumBreadth: CGFloat = 80
        let minimumBreadth: CGFloat = 55
        let intercorridorGap: CGFloat = 8

        let allocatableSpace = screenBreadth - (intercorridorGap * CGFloat(corridorCount + 1))
        var derivedBreadth = allocatableSpace / CGFloat(corridorCount)
        derivedBreadth = min(maximumBreadth, max(minimumBreadth, derivedBreadth))

        let aggregateBreadth = (derivedBreadth * CGFloat(corridorCount)) + (intercorridorGap * CGFloat(corridorCount - 1))
        let lateralDisplacement = (screenBreadth - aggregateBreadth) / 2

        return CorridorDimensionalSpecification(
            corridorBreadth: derivedBreadth,
            intercorridorSpacing: intercorridorGap,
            initialLateralOffset: lateralDisplacement
        )
    }
}

struct CorridorDimensionalSpecification {
    let corridorBreadth: CGFloat
    let intercorridorSpacing: CGFloat
    let initialLateralOffset: CGFloat

    func calculateLateralOffset(for indexPosition: Int) -> CGFloat {
        return initialLateralOffset + (corridorBreadth + intercorridorSpacing) * CGFloat(indexPosition)
    }
}

struct EntityDispersionCalculator {
    static func determineQuantity() -> Int {
        let distributionBoundary = (lower: 1, upper: 4)
        return Int.random(in: distributionBoundary.lower...distributionBoundary.upper)
    }
}

struct CorridorSelectionStrategy {
    static func selectDistinct(from corridors: [TrajectoryLane], quantity: Int) -> [TrajectoryLane] {
        let shuffledSequence = corridors.shuffled()
        let boundedSelection = shuffledSequence.prefix(quantity)
        return Array(boundedSelection)
    }
}

class ScreenDimensionCalculator {
    static let shared = ScreenDimensionCalculator()

    private init() {}

    var horizontalDimension: CGFloat {
        return UIScreen.main.bounds.width
    }
}
