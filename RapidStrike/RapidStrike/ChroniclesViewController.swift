//
//  ChroniclesViewController.swift
//  RapidStrike
//
//  Created by Hades on 11/19/25.
//

import UIKit
import SnapKit

class ChroniclesViewController: UIViewController {

    private let atmosphericBackdrop = UIImageView()
    private let primaryHeading = UILabel()
    private let configurationSegmentation = UISegmentedControl(items: ["Simple Mode", "Hard Mode"])
    private let recordPresentationMatrix = UITableView()
    private let dismissalControl = UIButton(type: .system)
    private let vacancyNotification = UILabel()

    private var activeConfiguration: VelocityMode = .elementary
    private var accumulatedRecords: [ScoreRecord] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        self.orchestrateVisualHierarchy()
        self.establishSpatialConstraints()
        self.excavateRecordArchive()
    }

    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        return .portrait
    }

    private func orchestrateVisualHierarchy() {
        self.deployAtmosphericFoundation()
        self.constructHeadingElement()
        self.fabricateSegmentationControl()
        self.assemblePresentationMatrix()
        self.constructDismissalMechanism()
    }

    private func deployAtmosphericFoundation() {
        atmosphericBackdrop.image = UIImage(named: "beijinsgus")
        atmosphericBackdrop.contentMode = .scaleAspectFill
        view.addSubview(atmosphericBackdrop)

        let obscurationLayer = UIView()
        obscurationLayer.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        view.addSubview(obscurationLayer)
        obscurationLayer.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }

    private func constructHeadingElement() {
        primaryHeading.text = "Leaderboard"
        primaryHeading.font = UIFont.boldSystemFont(ofSize: 36)
        primaryHeading.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.6, alpha: 1.0)
        primaryHeading.textAlignment = .center
        primaryHeading.layer.shadowColor = UIColor.black.cgColor
        primaryHeading.layer.shadowOffset = CGSize(width: 0, height: 3)
        primaryHeading.layer.shadowRadius = 6
        primaryHeading.layer.shadowOpacity = 0.8
        view.addSubview(primaryHeading)
    }

    private func fabricateSegmentationControl() {
        configurationSegmentation.selectedSegmentIndex = 0
        configurationSegmentation.backgroundColor = UIColor(red: 0.2, green: 0.2, blue: 0.25, alpha: 0.9)
        configurationSegmentation.selectedSegmentTintColor = UIColor(red: 0.8, green: 0.5, blue: 0.3, alpha: 1.0)
        configurationSegmentation.setTitleTextAttributes([.foregroundColor: UIColor.white], for: .normal)
        configurationSegmentation.setTitleTextAttributes([.foregroundColor: UIColor.white], for: .selected)
        configurationSegmentation.addTarget(self, action: #selector(transmuteActiveConfiguration), for: .valueChanged)
        view.addSubview(configurationSegmentation)
    }

    private func assemblePresentationMatrix() {
        recordPresentationMatrix.backgroundColor = .clear
        recordPresentationMatrix.separatorStyle = .none
        recordPresentationMatrix.delegate = self
        recordPresentationMatrix.dataSource = self
        recordPresentationMatrix.register(AchievementCellElement.self, forCellReuseIdentifier: "ScoreRecordCell")
        view.addSubview(recordPresentationMatrix)

        vacancyNotification.text = "No records yet.\nStart playing to see your scores!"
        vacancyNotification.font = UIFont.systemFont(ofSize: 18)
        vacancyNotification.textColor = UIColor(red: 0.9, green: 0.9, blue: 0.9, alpha: 0.8)
        vacancyNotification.textAlignment = .center
        vacancyNotification.numberOfLines = 0
        vacancyNotification.isHidden = true
        view.addSubview(vacancyNotification)
    }

    private func constructDismissalMechanism() {
        dismissalControl.setTitle("Back", for: .normal)
        dismissalControl.setTitleColor(.white, for: .normal)
        dismissalControl.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        dismissalControl.backgroundColor = UIColor(red: 0.3, green: 0.3, blue: 0.35, alpha: 0.9)
        dismissalControl.layer.cornerRadius = 12
        dismissalControl.addTarget(self, action: #selector(executeDismissal), for: .touchUpInside)
        view.addSubview(dismissalControl)
    }

    private func establishSpatialConstraints() {
        atmosphericBackdrop.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }

        primaryHeading.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(20)
            make.centerX.equalToSuperview()
        }

        configurationSegmentation.snp.makeConstraints { make in
            make.top.equalTo(primaryHeading.snp.bottom).offset(25)
            make.leading.equalToSuperview().offset(20)
            make.trailing.equalToSuperview().offset(-20)
            make.height.equalTo(40)
        }

        recordPresentationMatrix.snp.makeConstraints { make in
            make.top.equalTo(configurationSegmentation.snp.bottom).offset(20)
            make.leading.equalToSuperview().offset(20)
            make.trailing.equalToSuperview().offset(-20)
            make.bottom.equalTo(dismissalControl.snp.top).offset(-20)
        }

        vacancyNotification.snp.makeConstraints { make in
            make.center.equalTo(recordPresentationMatrix)
            make.leading.equalToSuperview().offset(40)
            make.trailing.equalToSuperview().offset(-40)
        }

        dismissalControl.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(20)
            make.trailing.equalToSuperview().offset(-20)
            make.bottom.equalTo(view.safeAreaLayoutGuide).offset(-20)
            make.height.equalTo(50)
        }
    }

    private func excavateRecordArchive() {
        accumulatedRecords = LeaderboardRepository.shared.retrieveRecords(forMode: activeConfiguration)
        vacancyNotification.isHidden = !accumulatedRecords.isEmpty
        recordPresentationMatrix.reloadData()
    }

    @objc private func transmuteActiveConfiguration() {
        activeConfiguration = configurationSegmentation.selectedSegmentIndex == 0 ? .elementary : .arduous
        self.excavateRecordArchive()
    }

    @objc private func executeDismissal() {
        dismiss(animated: true)
    }
}

extension ChroniclesViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return accumulatedRecords.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellElement = tableView.dequeueReusableCell(withIdentifier: "ScoreRecordCell", for: indexPath) as! AchievementCellElement
        let recordEntity = accumulatedRecords[indexPath.row]
        cellElement.configure(with: recordEntity, rank: indexPath.row + 1)
        return cellElement
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 70
    }
}

class AchievementCellElement: UITableViewCell {
    private let enclosureView = UIView()
    private let hierarchyIndicator = UILabel()
    private let magnitudeIndicator = UILabel()
    private let temporalDescriptor = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        self.establishVisualArchitecture()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func establishVisualArchitecture() {
        backgroundColor = .clear
        selectionStyle = .none

        enclosureView.backgroundColor = UIColor(red: 0.15, green: 0.12, blue: 0.18, alpha: 0.85)
        enclosureView.layer.cornerRadius = 12
        enclosureView.layer.borderWidth = 1
        enclosureView.layer.borderColor = UIColor(red: 0.8, green: 0.6, blue: 0.3, alpha: 0.4).cgColor
        contentView.addSubview(enclosureView)

        hierarchyIndicator.font = UIFont.boldSystemFont(ofSize: 24)
        hierarchyIndicator.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.6, alpha: 1.0)
        hierarchyIndicator.textAlignment = .center
        enclosureView.addSubview(hierarchyIndicator)

        magnitudeIndicator.font = UIFont.boldSystemFont(ofSize: 20)
        magnitudeIndicator.textColor = UIColor(red: 0.9, green: 0.5, blue: 0.3, alpha: 1.0)
        enclosureView.addSubview(magnitudeIndicator)

        temporalDescriptor.font = UIFont.systemFont(ofSize: 14)
        temporalDescriptor.textColor = UIColor(red: 0.8, green: 0.8, blue: 0.8, alpha: 1.0)
        enclosureView.addSubview(temporalDescriptor)

        enclosureView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 5, left: 0, bottom: 5, right: 0))
        }

        hierarchyIndicator.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(15)
            make.centerY.equalToSuperview()
            make.width.equalTo(50)
        }

        magnitudeIndicator.snp.makeConstraints { make in
            make.leading.equalTo(hierarchyIndicator.snp.trailing).offset(15)
            make.top.equalToSuperview().offset(12)
        }

        temporalDescriptor.snp.makeConstraints { make in
            make.leading.equalTo(hierarchyIndicator.snp.trailing).offset(15)
            make.top.equalTo(magnitudeIndicator.snp.bottom).offset(4)
        }
    }

    func configure(with record: ScoreRecord, rank: Int) {
        hierarchyIndicator.text = "#\(rank)"
        magnitudeIndicator.text = record.deriveMagnitudeRepresentation()
        temporalDescriptor.text = record.synthesizeTemporalDescriptor()
    }
}
