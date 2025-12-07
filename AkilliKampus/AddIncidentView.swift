//
//  AddIncidentView.swift
//  AkilliKampus
//
//  Created by Serdar on 7.12.2025.
//

import SwiftUI
import FirebaseFirestore // Veritabanı kütüphanesi
import FirebaseAuth // Kullanıcı kimliği için

struct AddIncidentView: View {
    // Form alanları için değişkenler
    @State private var title = ""
    @State private var description = ""
    @State private var selectedType = "Seçiniz"
    @State private var isLoading = false // Yükleniyor animasyonu için
    @State private var alertMessage = "" // Kullanıcıya mesaj göstermek için
    @State private var showAlert = false
    
    // Bildirim Türleri
    let incidentTypes = ["Seçiniz", "Sağlık", "Güvenlik", "Çevre", "Kayıp-Buluntu", "Teknik Arıza"]
    
    // Sayfayı kapatmak için gerekli
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            Form {
                // 1. Bölüm: Detaylar
                Section(header: Text("Bildirim Detayları")) {
                    Picker("Bildirim Türü", selection: $selectedType) {
                        ForEach(incidentTypes, id: \.self) { type in
                            Text(type)
                        }
                    }
                    
                    TextField("Başlık (Örn: Laboratuvar Kilidi Bozuk)", text: $title)
                    
                    TextField("Açıklama", text: $description, axis: .vertical)
                        .lineLimit(3...6) // Çok satırlı alan
                }
                
                // 2. Bölüm: Konum ve Fotoğraf (Şimdilik Taslak)
                Section(header: Text("Ek Bilgiler")) {
                    Button(action: {
                        // Sonraki adımda buraya konum alma kodu gelecek
                    }) {
                        Label("Konum Ekle (Yakında)", systemImage: "location")
                            .foregroundColor(.gray)
                    }
                    
                    Button(action: {
                        // Sonraki adımda fotoğraf seçme kodu gelecek
                    }) {
                        Label("Fotoğraf Ekle (Yakında)", systemImage: "camera")
                            .foregroundColor(.gray)
                    }
                }
                
                // 3. Bölüm: Kaydet Butonu
                Section {
                    Button(action: saveIncident) {
                        if isLoading {
                            ProgressView() // Dönme efekti
                        } else {
                            Text("Bildirimi Gönder")
                                .frame(maxWidth: .infinity)
                                .bold()
                                .foregroundColor(.white)
                        }
                    }
                    .listRowBackground(Color.blue) // Mavi buton
                    .disabled(isLoading || title.isEmpty || selectedType == "Seçiniz") // Boşsa tıklanmasın
                }
            }
            .navigationTitle("Yeni Bildirim")
            .alert(alertMessage, isPresented: $showAlert) {
                Button("Tamam", role: .cancel) {
                    // Başarılıysa formu kapat ve ana sayfaya dön
                    if alertMessage.contains("Başarılı") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    // VERİTABANINA KAYIT FONKSİYONU
    func saveIncident() {
        // 1. Basit doğrulama
        guard let user = Auth.auth().currentUser else { return }
        
        isLoading = true
        
        // 2. Veritabanı referansı
        let db = Firestore.firestore()
        
        // 3. Kaydedilecek veriler
        let data: [String: Any] = [
            "baslik": title,
            "aciklama": description,
            "tur": selectedType,
            "durum": "Açık", // Varsayılan durum
            "kullanici_id": user.uid,
            "kullanici_email": user.email ?? "",
            "tarih": FieldValue.serverTimestamp() // Sunucu saati
            // Konum ve Fotoğraf sonra eklenecek
        ]
        
        // 4. Firestore'a "incidents" koleksiyonuna ekle
        db.collection("incidents").addDocument(data: data) { error in
            isLoading = false
            if let error = error {
                alertMessage = "Hata oluştu: \(error.localizedDescription)"
                showAlert = true
            } else {
                alertMessage = "Bildiriminiz Başarıyla Gönderildi!"
                showAlert = true
                // Formu temizle
                title = ""
                description = ""
                selectedType = "Seçiniz"
            }
        }
    }
}

#Preview {
    AddIncidentView()
}
