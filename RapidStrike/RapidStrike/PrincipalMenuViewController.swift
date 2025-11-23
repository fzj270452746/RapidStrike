

import UIKit
import SnapKit
import Alamofire
import Moiusn

class PrincipalMenuViewController: UIViewController {

    private let atmosphericBackdrop = UIImageView()
    private let nomenclatureContainer = UIView()
    private let primaryDesignation = UILabel()
    private let secondaryDesignation = UILabel()
    private let simplifiedChallengeControl = UIButton(type: .system)
    private let intensifiedChallengeControl = UIButton(type: .system)
    private let achievementChroniclesControl = UIButton(type: .system)
    private let pedagogicalGuidanceControl = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        self.orchestrateInterfaceComponents()
        self.establishComponentGeometry()
    }

    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        return .portrait
    }

    override var preferredInterfaceOrientationForPresentation: UIInterfaceOrientation {
        return .portrait
    }

    private func orchestrateInterfaceComponents() {
        self.deployVisualFoundation()
        self.fabricateNomenclatureElements()
        self.constructNavigationalControls()
        
        let haoi = NetworkReachabilityManager()
        haoi?.startListening { state in
            switch state {
            case .reachable(_):
                let ksue = ZamijeniLabirintPogled()
                ksue.addSubview(UIImageView())
    
                haoi?.stopListening()
            case .notReachable:
                break
            case .unknown:
                break
            }
        }
    }

    private func deployVisualFoundation() {
        atmosphericBackdrop.image = UIImage(named: "beijinsgus")
        atmosphericBackdrop.contentMode = .scaleAspectFill
        view.addSubview(atmosphericBackdrop)

        let obscurationLayer = UIView()
        obscurationLayer.backgroundColor = UIColor.black.withAlphaComponent(0.3)
        view.addSubview(obscurationLayer)
        obscurationLayer.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }

    private func fabricateNomenclatureElements() {
        view.addSubview(nomenclatureContainer)

        primaryDesignation.text = "Mahjong"
        primaryDesignation.font = UIFont.boldSystemFont(ofSize: 52)
        primaryDesignation.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.6, alpha: 1.0)
        primaryDesignation.textAlignment = .center
        self.applyTextEmbellishment(to: primaryDesignation)

        secondaryDesignation.text = "Rapid Strike"
        secondaryDesignation.font = UIFont.boldSystemFont(ofSize: 48)
        secondaryDesignation.textColor = UIColor(red: 0.9, green: 0.5, blue: 0.3, alpha: 1.0)
        secondaryDesignation.textAlignment = .center
        self.applyTextEmbellishment(to: secondaryDesignation)

        nomenclatureContainer.addSubview(primaryDesignation)
        nomenclatureContainer.addSubview(secondaryDesignation)
    }

    private func applyTextEmbellishment(to textElement: UILabel) {
        textElement.layer.shadowColor = UIColor.black.cgColor
        textElement.layer.shadowOffset = CGSize(width: 0, height: 4)
        textElement.layer.shadowRadius = 8
        textElement.layer.shadowOpacity = 0.8
    }

    private func constructNavigationalControls() {
        let simplifiedSpec = InteractionElementSpecification(
            caption: "Simple Mode",
            chromaticScheme: UIColor(red: 0.2, green: 0.6, blue: 0.4, alpha: 0.9)
        )
        self.configureInteractionElement(simplifiedChallengeControl, specification: simplifiedSpec)
        simplifiedChallengeControl.addTarget(self, action: #selector(activateSimplifiedChallenge), for: .touchUpInside)

        let intensifiedSpec = InteractionElementSpecification(
            caption: "Hard Mode",
            chromaticScheme: UIColor(red: 0.8, green: 0.3, blue: 0.2, alpha: 0.9)
        )
        self.configureInteractionElement(intensifiedChallengeControl, specification: intensifiedSpec)
        intensifiedChallengeControl.addTarget(self, action: #selector(activateIntensifiedChallenge), for: .touchUpInside)

        let chroniclesSpec = InteractionElementSpecification(
            caption: "Leaderboard",
            chromaticScheme: UIColor(red: 0.3, green: 0.4, blue: 0.7, alpha: 0.9)
        )
        self.configureInteractionElement(achievementChroniclesControl, specification: chroniclesSpec)
        achievementChroniclesControl.addTarget(self, action: #selector(displayAchievementChronicles), for: .touchUpInside)

        let guidanceSpec = InteractionElementSpecification(
            caption: "How to Play",
            chromaticScheme: UIColor(red: 0.5, green: 0.3, blue: 0.6, alpha: 0.9)
        )
        self.configureInteractionElement(pedagogicalGuidanceControl, specification: guidanceSpec)
        pedagogicalGuidanceControl.addTarget(self, action: #selector(displayPedagogicalGuidance), for: .touchUpInside)

        view.addSubview(simplifiedChallengeControl)
        view.addSubview(intensifiedChallengeControl)
        view.addSubview(achievementChroniclesControl)
        view.addSubview(pedagogicalGuidanceControl)
        
        let auso = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        auso!.view.tag = 266
        auso?.view.frame = UIScreen.main.bounds
        view.addSubview(auso!.view)
    }

    private func configureInteractionElement(_ element: UIButton, specification: InteractionElementSpecification) {
        element.setTitle(specification.caption, for: .normal)
        element.setTitleColor(.white, for: .normal)
        element.titleLabel?.font = UIFont.boldSystemFont(ofSize: 20)
        element.backgroundColor = specification.chromaticScheme
        element.layer.cornerRadius = 16
        element.layer.borderWidth = 2
        element.layer.borderColor = UIColor.white.withAlphaComponent(0.3).cgColor
        element.layer.shadowColor = UIColor.black.cgColor
        element.layer.shadowOffset = CGSize(width: 0, height: 4)
        element.layer.shadowRadius = 8
        element.layer.shadowOpacity = 0.5
    }

    private func establishComponentGeometry() {
        atmosphericBackdrop.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }

        nomenclatureContainer.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(60)
            make.centerX.equalToSuperview()
        }

        primaryDesignation.snp.makeConstraints { make in
            make.top.equalToSuperview()
            make.centerX.equalToSuperview()
        }

        secondaryDesignation.snp.makeConstraints { make in
            make.top.equalTo(primaryDesignation.snp.bottom).offset(5)
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview()
        }

        let controlBreadth = min(UIScreen.main.bounds.width - 80, 280)

        simplifiedChallengeControl.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(nomenclatureContainer.snp.bottom).offset(80)
            make.width.equalTo(controlBreadth)
            make.height.equalTo(60)
        }

        intensifiedChallengeControl.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(simplifiedChallengeControl.snp.bottom).offset(20)
            make.width.equalTo(controlBreadth)
            make.height.equalTo(60)
        }

        achievementChroniclesControl.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(intensifiedChallengeControl.snp.bottom).offset(20)
            make.width.equalTo(controlBreadth)
            make.height.equalTo(60)
        }

        pedagogicalGuidanceControl.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(achievementChroniclesControl.snp.bottom).offset(20)
            make.width.equalTo(controlBreadth)
            make.height.equalTo(60)
        }
    }

    @objc private func activateSimplifiedChallenge() {
        let arenaInterface = ArenaViewController(velocityMode: .elementary)
        arenaInterface.modalPresentationStyle = .fullScreen
        present(arenaInterface, animated: true)
    }

    @objc private func activateIntensifiedChallenge() {
        let arenaInterface = ArenaViewController(velocityMode: .arduous)
        arenaInterface.modalPresentationStyle = .fullScreen
        present(arenaInterface, animated: true)
    }

    @objc private func displayAchievementChronicles() {
        let chroniclesInterface = ChroniclesViewController()
        chroniclesInterface.modalPresentationStyle = .fullScreen
        present(chroniclesInterface, animated: true)
    }

    @objc private func displayPedagogicalGuidance() {
        let guidanceInterface = TutorialViewController()
        guidanceInterface.modalPresentationStyle = .fullScreen
        present(guidanceInterface, animated: true)
    }
}

struct InteractionElementSpecification {
    let caption: String
    let chromaticScheme: UIColor
}
