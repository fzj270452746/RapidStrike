//
//  TutorialViewController.swift
//  RapidStrike
//
//  Created by Hades on 11/19/25.
//

import UIKit
import SnapKit

class TutorialViewController: UIViewController {

    private let atmosphericBackdrop = UIImageView()
    private let verticalScrollMechanism = UIScrollView()
    private let contentRepository = UIView()
    private let primaryHeading = UILabel()
    private let comprehensionControl = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        self.orchestrateVisualHierarchy()
        self.establishSpatialConstraints()
        self.populatePedagogicalContent()
    }

    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        return .portrait
    }

    private func orchestrateVisualHierarchy() {
        self.deployAtmosphericFoundation()
        self.constructHeadingElement()
        self.assembleScrollingInfrastructure()
        self.fabricateComprehensionControl()
    }

    private func deployAtmosphericFoundation() {
        atmosphericBackdrop.image = UIImage(named: "beijinsgus")
        atmosphericBackdrop.contentMode = .scaleAspectFill
        view.addSubview(atmosphericBackdrop)

        let obscurationLayer = UIView()
        obscurationLayer.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        view.addSubview(obscurationLayer)
        obscurationLayer.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }

    private func constructHeadingElement() {
        primaryHeading.text = "How to Play"
        primaryHeading.font = UIFont.boldSystemFont(ofSize: 36)
        primaryHeading.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.6, alpha: 1.0)
        primaryHeading.textAlignment = .center
        primaryHeading.layer.shadowColor = UIColor.black.cgColor
        primaryHeading.layer.shadowOffset = CGSize(width: 0, height: 3)
        primaryHeading.layer.shadowRadius = 6
        primaryHeading.layer.shadowOpacity = 0.8
        view.addSubview(primaryHeading)
    }

    private func assembleScrollingInfrastructure() {
        verticalScrollMechanism.showsVerticalScrollIndicator = false
        view.addSubview(verticalScrollMechanism)
        verticalScrollMechanism.addSubview(contentRepository)
    }

    private func fabricateComprehensionControl() {
        comprehensionControl.setTitle("Got It!", for: .normal)
        comprehensionControl.setTitleColor(.white, for: .normal)
        comprehensionControl.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        comprehensionControl.backgroundColor = UIColor(red: 0.2, green: 0.6, blue: 0.4, alpha: 0.9)
        comprehensionControl.layer.cornerRadius = 12
        comprehensionControl.addTarget(self, action: #selector(acknowledgeComprehension), for: .touchUpInside)
        view.addSubview(comprehensionControl)
    }

    private func establishSpatialConstraints() {
        atmosphericBackdrop.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }

        primaryHeading.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(20)
            make.centerX.equalToSuperview()
        }

        verticalScrollMechanism.snp.makeConstraints { make in
            make.top.equalTo(primaryHeading.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview()
            make.bottom.equalTo(comprehensionControl.snp.top).offset(-20)
        }

        contentRepository.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.width.equalTo(verticalScrollMechanism)
        }

        comprehensionControl.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(20)
            make.trailing.equalToSuperview().offset(-20)
            make.bottom.equalTo(view.safeAreaLayoutGuide).offset(-20)
            make.height.equalTo(50)
        }
    }

    private func populatePedagogicalContent() {
        let instructionalSegments = InstructionalContentProvider.synthesizeGuidanceModules()

        var precedingElement: UIView = contentRepository
        var isInitialSegment = true

        for module in instructionalSegments {
            let segmentView = self.fabricateInstructionalSegment(
                designation: module.designation,
                narrative: module.narrative
            )
            contentRepository.addSubview(segmentView)

            segmentView.snp.makeConstraints { make in
                make.leading.equalToSuperview().offset(20)
                make.trailing.equalToSuperview().offset(-20)

                if isInitialSegment {
                    make.top.equalToSuperview().offset(20)
                    isInitialSegment = false
                } else {
                    make.top.equalTo(precedingElement.snp.bottom).offset(20)
                }
            }

            precedingElement = segmentView
        }

        precedingElement.snp.makeConstraints { make in
            make.bottom.equalToSuperview().offset(-20)
        }
    }

    private func fabricateInstructionalSegment(designation: String, narrative: String) -> UIView {
        let enclosureView = UIView()
        enclosureView.backgroundColor = UIColor(red: 0.15, green: 0.12, blue: 0.18, alpha: 0.9)
        enclosureView.layer.cornerRadius = 15
        enclosureView.layer.borderWidth = 1.5
        enclosureView.layer.borderColor = UIColor(red: 0.8, green: 0.6, blue: 0.3, alpha: 0.5).cgColor

        let designationLabel = UILabel()
        designationLabel.text = designation
        designationLabel.font = UIFont.boldSystemFont(ofSize: 22)
        designationLabel.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.6, alpha: 1.0)
        designationLabel.numberOfLines = 0
        enclosureView.addSubview(designationLabel)

        let narrativeLabel = UILabel()
        narrativeLabel.text = narrative
        narrativeLabel.font = UIFont.systemFont(ofSize: 16)
        narrativeLabel.textColor = UIColor(red: 0.9, green: 0.9, blue: 0.9, alpha: 1.0)
        narrativeLabel.numberOfLines = 0
        enclosureView.addSubview(narrativeLabel)

        designationLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(15)
            make.leading.equalToSuperview().offset(15)
            make.trailing.equalToSuperview().offset(-15)
        }

        narrativeLabel.snp.makeConstraints { make in
            make.top.equalTo(designationLabel.snp.bottom).offset(10)
            make.leading.equalToSuperview().offset(15)
            make.trailing.equalToSuperview().offset(-15)
            make.bottom.equalToSuperview().offset(-15)
        }

        return enclosureView
    }

    @objc private func acknowledgeComprehension() {
        dismiss(animated: true)
    }
}

struct InstructionalModule {
    let designation: String
    let narrative: String
}

struct InstructionalContentProvider {
    static func synthesizeGuidanceModules() -> [InstructionalModule] {
        return [
            InstructionalModule(
                designation: "Objective",
                narrative: "Tap on mahjong tiles with a common (normal) background to eliminate them before they reach the bottom of the screen."
            ),
            InstructionalModule(
                designation: "Game Modes",
                narrative: "• Simple Mode: 4 lanes, moderate speed\n• Hard Mode: 6 lanes, higher speed"
            ),
            InstructionalModule(
                designation: "Scoring",
                narrative: "• Tap common tile: +10 points\n• Tap red tile: -5 points"
            ),
            InstructionalModule(
                designation: "Tile Colors",
                narrative: "Tiles alternate between common (normal) and red backgrounds as they fall. Only tap common tiles!"
            ),
            InstructionalModule(
                designation: "Game Over",
                narrative: "When any tile reaches the bottom of a lane, the game ends. Your score will be saved to the leaderboard if it's greater than 0."
            ),
            InstructionalModule(
                designation: "Tips",
                narrative: "• Focus on one lane at a time\n• Watch the color changes carefully\n• Don't rush - accuracy is key!"
            )
        ]
    }
}
