//
//  AkilliKampusApp.swift
//  AkilliKampus
//
//  Created by Serdar on 7.12.2025.
//

import SwiftUI
import FirebaseCore
import FirebaseAuth // Auth kütüphanesini ekledik

class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()
    return true
  }
}

@main
struct AkilliKampusApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    
    // Kullanıcının giriş durumunu takip eden değişken
    @State private var isUserLoggedIn = false
    
    var body: some Scene {
        WindowGroup {
            if isUserLoggedIn {
                // Giriş yapıldıysa -> ANA SAYFA
                MainTabView()
            } else {
                // Giriş yapılmadıysa -> LOGIN EKRANI
                LoginView()
                    .onAppear {
                        // Uygulama açılınca Firebase'e soruyoruz: "İçeride kimse var mı?"
                        _ = Auth.auth().addStateDidChangeListener { auth, user in
                            if user != nil {
                                isUserLoggedIn = true // Evet, kullanıcı var
                            } else {
                                isUserLoggedIn = false // Hayır, kimse yok
                            }
                        }
                    }
            }
        }
    }
}
