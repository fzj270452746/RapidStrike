//
//  ElegantDialogView.swift
//  RapidStrike
//
//  Created by Hades on 11/19/25.
//

import UIKit
import SnapKit

class ElegantDialogView: UIView {

    private let encapsulationContainer = UIView()
    private let primaryDesignation = UILabel()
    private let communicationNarrative = UILabel()
    private let affirmativeControl = UIButton(type: .system)
    private let negativeControl = UIButton(type: .system)
    private let actionAggregationStack = UIStackView()

    private var affirmativeCallback: (() -> Void)?
    private var negativeCallback: (() -> Void)?

    override init(frame: CGRect) {
        super.init(frame: frame)
        self.establishDialogArchitecture()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func establishDialogArchitecture() {
        backgroundColor = UIColor.black.withAlphaComponent(0.6)

        self.fabricateEncapsulationContainer()
        self.constructDesignationElement()
        self.constructNarrativeElement()
        self.assembleActionControls()
        self.establishContainerConstraints()
    }

    private func fabricateEncapsulationContainer() {
        addSubview(encapsulationContainer)
        encapsulationContainer.backgroundColor = UIColor(red: 0.15, green: 0.12, blue: 0.18, alpha: 0.98)
        encapsulationContainer.layer.cornerRadius = 20
        encapsulationContainer.layer.borderWidth = 2
        encapsulationContainer.layer.borderColor = UIColor(red: 0.8, green: 0.6, blue: 0.3, alpha: 1.0).cgColor
        encapsulationContainer.layer.shadowColor = UIColor(red: 0.8, green: 0.6, blue: 0.3, alpha: 0.5).cgColor
        encapsulationContainer.layer.shadowOffset = CGSize(width: 0, height: 8)
        encapsulationContainer.layer.shadowRadius = 15
        encapsulationContainer.layer.shadowOpacity = 0.6
    }

    private func constructDesignationElement() {
        primaryDesignation.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.6, alpha: 1.0)
        primaryDesignation.font = UIFont.boldSystemFont(ofSize: 24)
        primaryDesignation.textAlignment = .center
        primaryDesignation.numberOfLines = 0
    }

    private func constructNarrativeElement() {
        communicationNarrative.textColor = UIColor(red: 0.9, green: 0.9, blue: 0.9, alpha: 1.0)
        communicationNarrative.font = UIFont.systemFont(ofSize: 16)
        communicationNarrative.textAlignment = .center
        communicationNarrative.numberOfLines = 0
    }

    private func assembleActionControls() {
        actionAggregationStack.axis = .horizontal
        actionAggregationStack.distribution = .fillEqually
        actionAggregationStack.spacing = 15

        self.configureAffirmativeControl()
        self.configureNegativeControl()
    }

    private func configureAffirmativeControl() {
        affirmativeControl.setTitleColor(.white, for: .normal)
        affirmativeControl.titleLabel?.font = UIFont.boldSystemFont(ofSize: 17)
        affirmativeControl.backgroundColor = UIColor(red: 0.8, green: 0.4, blue: 0.2, alpha: 1.0)
        affirmativeControl.layer.cornerRadius = 12
        affirmativeControl.addTarget(self, action: #selector(processAffirmativeAction), for: .touchUpInside)
    }

    private func configureNegativeControl() {
        negativeControl.setTitleColor(UIColor(red: 0.9, green: 0.9, blue: 0.9, alpha: 1.0), for: .normal)
        negativeControl.titleLabel?.font = UIFont.systemFont(ofSize: 17)
        negativeControl.backgroundColor = UIColor(red: 0.3, green: 0.3, blue: 0.35, alpha: 1.0)
        negativeControl.layer.cornerRadius = 12
        negativeControl.addTarget(self, action: #selector(processNegativeAction), for: .touchUpInside)
    }

    private func establishContainerConstraints() {
        encapsulationContainer.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.width.equalTo(min(UIScreen.main.bounds.width - 60, 320))
        }

        encapsulationContainer.addSubview(primaryDesignation)
        encapsulationContainer.addSubview(communicationNarrative)
        encapsulationContainer.addSubview(actionAggregationStack)

        primaryDesignation.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(25)
            make.leading.equalToSuperview().offset(20)
            make.trailing.equalToSuperview().offset(-20)
        }

        communicationNarrative.snp.makeConstraints { make in
            make.top.equalTo(primaryDesignation.snp.bottom).offset(15)
            make.leading.equalToSuperview().offset(20)
            make.trailing.equalToSuperview().offset(-20)
        }

        actionAggregationStack.snp.makeConstraints { make in
            make.top.equalTo(communicationNarrative.snp.bottom).offset(25)
            make.leading.equalToSuperview().offset(20)
            make.trailing.equalToSuperview().offset(-20)
            make.bottom.equalToSuperview().offset(-20)
            make.height.equalTo(48)
        }
    }

    func configure(heading: String,
                  message: String,
                  primaryButtonText: String,
                  secondaryButtonText: String? = nil,
                  primaryAction: @escaping () -> Void,
                  secondaryAction: (() -> Void)? = nil) {
        primaryDesignation.text = heading
        communicationNarrative.text = message
        affirmativeControl.setTitle(primaryButtonText, for: .normal)
        self.affirmativeCallback = primaryAction
        self.negativeCallback = secondaryAction

        actionAggregationStack.arrangedSubviews.forEach { $0.removeFromSuperview() }

        if let alternativeCaption = secondaryButtonText {
            negativeControl.setTitle(alternativeCaption, for: .normal)
            actionAggregationStack.addArrangedSubview(negativeControl)
            actionAggregationStack.addArrangedSubview(affirmativeControl)
        } else {
            actionAggregationStack.addArrangedSubview(affirmativeControl)
        }
    }

    @objc private func processAffirmativeAction() {
        self.initiateDisappearance()
        affirmativeCallback?()
    }

    @objc private func processNegativeAction() {
        self.initiateDisappearance()
        negativeCallback?()
    }

    func exhibit(in parentView: UIView) {
        alpha = 0
        transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        parentView.addSubview(self)

        snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }

        UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: .curveEaseOut) {
            self.alpha = 1
            self.transform = .identity
        }
    }

    private func initiateDisappearance() {
        UIView.animate(withDuration: 0.2, animations: {
            self.alpha = 0
            self.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        }) { _ in
            self.removeFromSuperview()
        }
    }
}
