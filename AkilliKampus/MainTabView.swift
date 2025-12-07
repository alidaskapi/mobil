//
//  MainTabView.swift
//  AkilliKampus
//
//  Created by Serdar on 7.12.2025.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            // 1. Sekme: Ana Sayfa (Akış)
            NavigationStack {
                Text("Bildirim Listesi Burada Olacak")
                    .navigationTitle("Kampüs Akışı")
            }
            .tabItem {
                Label("Akış", systemImage: "list.bullet.rectangle.portrait")
            }
            
            // 2. Sekme: Harita
            NavigationStack {
                Text("Harita Burada Olacak")
                    .navigationTitle("Kampüs Haritası")
            }
            .tabItem {
                Label("Harita", systemImage: "map")
            }
            
            // MainTabView.swift içinde 3. Sekmeyi bulun ve şöyle değiştirin:

            // 3. Sekme: Bildirim Ekle
            AddIncidentView() // Direkt yeni yaptığımız sayfayı buraya koyduk
                .tabItem {
                    Label("Ekle", systemImage: "plus.circle.fill")
                }
            
            // 4. Sekme: Profil
            NavigationStack {
                ProfileView() // Aşağıda tanımladığımız küçük yapı
            }
            .tabItem {
                Label("Profil", systemImage: "person.circle")
            }
        }
        .tint(.blue) // Seçili sekme rengi
    }
}

// Profil için geçici ekran (Çıkış butonunu denemek için)
struct ProfileView: View {
    var body: some View {
        VStack {
            Image(systemName: "person.crop.circle.fill")
                .resizable()
                .frame(width: 100, height: 100)
                .foregroundColor(.gray)
            
            Text("Kullanıcı Profili")
                .font(.title2)
                .padding()
            
            // Çıkış Yap Butonu (İşlevi sonra yazılacak)
            Button(action: {
                // Buraya çıkış kodu gelecek
                print("Çıkışa basıldı")
            }) {
                Text("Çıkış Yap")
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.red)
                    .cornerRadius(10)
            }
            .padding(.horizontal)
        }
        .navigationTitle("Profilim")
    }
}

#Preview {
    MainTabView()
}
