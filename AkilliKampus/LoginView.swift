import SwiftUI
import FirebaseAuth // Firebase Yetkilendirme kütüphanesini ekledik

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var isLoginMode = true
    @State private var message = "" // Kullanıcıya hata/başarı mesajı göstermek için
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Image(systemName: "shield.checkerboard")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                    .foregroundColor(.blue)
                    .padding(.top, 50)
                
                Text(isLoginMode ? "Giriş Yap" : "Kayıt Ol")
                    .font(.largeTitle)
                    .bold()
                
                VStack(spacing: 15) {
                    TextField("E-posta Adresi", text: $email)
                        .textFieldStyle(.roundedBorder)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.emailAddress)
                    
                    SecureField("Şifre", text: $password)
                        .textFieldStyle(.roundedBorder)
                }
                .padding(.horizontal)
                
                // Hata veya Bilgi Mesajı Alanı
                if !message.isEmpty {
                    Text(message)
                        .foregroundColor(.red)
                        .font(.footnote)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                
                Button(action: {
                    handleAction() // Fonksiyonu aşağıda çağırdık
                }) {
                    Text(isLoginMode ? "Giriş Yap" : "Kayıt Ol")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                
                Button(action: {
                    isLoginMode.toggle()
                    message = "" // Mod değişince mesajı temizle
                }) {
                    Text(isLoginMode ? "Hesabın yok mu? Kayıt Ol" : "Zaten hesabın var mı? Giriş Yap")
                        .foregroundColor(.gray)
                }
                
                Spacer()
            }
            .navigationTitle("Akıllı Kampüs")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    // Firebase İşlemleri Burada Yapılıyor
    func handleAction() {
        if isLoginMode {
            // GİRİŞ YAPMA İŞLEMİ
            Auth.auth().signIn(withEmail: email, password: password) { result, error in
                if let error = error {
                    self.message = "Hata: \(error.localizedDescription)"
                    return
                }
                self.message = "Başarıyla giriş yapıldı!"
                // Buradan Ana Sayfaya yönlendireceğiz (Sonraki adım)
            }
        } else {
            // KAYIT OLMA İŞLEMİ
            Auth.auth().createUser(withEmail: email, password: password) { result, error in
                if let error = error {
                    self.message = "Hata: \(error.localizedDescription)"
                    return
                }
                self.message = "Kayıt başarılı! Şimdi giriş yapabilirsiniz."
                // İstersen otomatik giriş moduna alabiliriz
                self.isLoginMode = true
            }
        }
    }
}

#Preview {
    LoginView()
}
