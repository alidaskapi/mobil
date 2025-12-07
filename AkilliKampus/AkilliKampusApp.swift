//
//  AkilliKampusApp.swift
//  AkilliKampus
//
//  Created by Serdar on 7.12.2025.
//

import SwiftUI
import FirebaseCore // 1. Firebase kütüphanesini ekliyoruz

// 2. AppDelegate sınıfı ile Firebase'i başlatıyoruz
class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure() // Başlatma komutu
    return true
  }
}

@main
struct AkilliKampusApp: App {
    // 3. AppDelegate'i SwiftUI yaşam döngüsüne bağlıyoruz
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate

    var body: some Scene {
        WindowGroup {
            LoginView()
        }
    }
}
