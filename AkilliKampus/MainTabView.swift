import SwiftUI

struct MainTabView: View {
    // Veri çekici sınıfı buraya bağlıyoruz
    @StateObject var viewModel = IncidentViewModel()
    
    var body: some View {
        TabView {
            // 1. Sekme: Ana Sayfa (Akış)
            NavigationStack {
                List(viewModel.incidents) { incident in
                    // Liste Satır Tasarımı
                    HStack(alignment: .top) {
                        // Sol Taraf: İkon
                        Image(systemName: viewModel.getIconName(for: incident.tur))
                            .resizable()
                            .frame(width: 30, height: 30)
                            .foregroundColor(.blue)
                            .padding(.trailing, 5)
                        
                        // Orta Kısım: Başlık ve Açıklama
                        VStack(alignment: .leading, spacing: 5) {
                            Text(incident.baslik)
                                .font(.headline)
                            
                            Text(incident.aciklama)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                                .lineLimit(2) // Çok uzunsa 2 satırda kes
                            
                            // Alt Bilgi: Tarih
                            Text(incident.tarih.formatted(date: .abbreviated, time: .shortened))
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        // Sağ Taraf: Durum Bilgisi
                        Text(incident.durum)
                            .font(.caption)
                            .bold()
                            .padding(6)
                            .background(Color(viewModel.getColor(for: incident.durum) == "red" ? .red : (viewModel.getColor(for: incident.durum) == "green" ? .green : .orange)).opacity(0.2))
                            .foregroundColor(Color(viewModel.getColor(for: incident.durum) == "red" ? .red : (viewModel.getColor(for: incident.durum) == "green" ? .green : .orange)))
                            .cornerRadius(5)
                    }
                    .padding(.vertical, 5)
                }
                .navigationTitle("Kampüs Akışı")
                .onAppear {
                    // Sayfa açılınca verileri çek
                    viewModel.fetchData()
                }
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
            
            // 3. Sekme: Bildirim Ekle
            AddIncidentView()
                .tabItem {
                    Label("Ekle", systemImage: "plus.circle.fill")
                }
            
            // 4. Sekme: Profil
            NavigationStack {
                ProfileView()
            }
            .tabItem {
                Label("Profil", systemImage: "person.circle")
            }
        }
        .tint(.blue)
    }
}

// Profil için geçici ekran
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
            
            Button(action: {
                // Çıkış kodu eklenecek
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
