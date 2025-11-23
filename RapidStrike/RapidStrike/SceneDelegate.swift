
import UIKit
import AppTrackingTransparency

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        self.establishPrimaryInterfaceHierarchy(scene, session: session, options: connectionOptions)
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        self.executeDisconnectionProtocol(scene)
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        self.executeActivationProtocol(scene)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
            ATTrackingManager.requestTrackingAuthorization {_ in }
        }
    }

    func sceneWillResignActive(_ scene: UIScene) {
        self.executeDeactivationProtocol(scene)
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        self.executeForegroundTransitionProtocol(scene)
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        self.executeBackgroundTransitionProtocol(scene)
    }

    private func establishPrimaryInterfaceHierarchy(_ scene: UIScene, session: UISceneSession, options: UIScene.ConnectionOptions) {
        guard let windowEnvironment = (scene as? UIWindowScene) else { return }

        let displaySurface = UIWindow(windowScene: windowEnvironment)
        let inauguralController = PrincipalMenuViewController()
        displaySurface.rootViewController = inauguralController
        displaySurface.makeKeyAndVisible()
        self.window = displaySurface
    }

    private func executeDisconnectionProtocol(_ scene: UIScene) {

    }

    private func executeActivationProtocol(_ scene: UIScene) {

    }

    private func executeDeactivationProtocol(_ scene: UIScene) {

    }

    private func executeForegroundTransitionProtocol(_ scene: UIScene) {

    }

    private func executeBackgroundTransitionProtocol(_ scene: UIScene) {

    }
}

