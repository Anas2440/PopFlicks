//
//  SceneDelegate.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//

import UIKit
import SwiftData

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?
    
    var container: ModelContainer!
    var context: ModelContext!


    func scene(_ scene: UIScene,
               willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {

        guard let windowScene = (scene as? UIWindowScene) else { return }

        do {
            container = try ModelContainer(for: WatchlistMovie.self)
            context = container.mainContext

            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let rootVC = storyboard.instantiateInitialViewController()!

            // Inject context into root VC
            injectContext(into: rootVC)

            window = UIWindow(windowScene: windowScene)
            window?.rootViewController = rootVC
            window?.makeKeyAndVisible()

        } catch {
            fatalError("SwiftData init failed: \(error)")
        }
    }
    
    private func injectContext(into root: UIViewController) {

        if let nav = root as? UINavigationController {
            nav.viewControllers.forEach { injectContext(into: $0) }
            return
        }

        if let detail = root as? DetailViewController {
            detail.modelContext = context
        }

        if let home = root as? HomeTableViewController {
            home.modelContext = context
        }

        if let search = root as? SearchViewController {
            search.modelContext = context
        }
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        // Called as the scene is being released by the system.
        // This occurs shortly after the scene enters the background, or when its session is discarded.
        // Release any resources associated with this scene that can be re-created the next time the scene connects.
        // The scene may re-connect later, as its session was not necessarily discarded (see `application:didDiscardSceneSessions` instead).
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // Called when the scene has moved from an inactive state to an active state.
        // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
    }

    func sceneWillResignActive(_ scene: UIScene) {
        // Called when the scene will move from an active state to an inactive state.
        // This may occur due to temporary interruptions (ex. an incoming phone call).
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        // Called as the scene transitions from the background to the foreground.
        // Use this method to undo the changes made on entering the background.
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        // Called as the scene transitions from the foreground to the background.
        // Use this method to save data, release shared resources, and store enough scene-specific state information
        // to restore the scene back to its current state.
    }


}

