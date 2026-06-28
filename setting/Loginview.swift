import SwiftUI
import SafariServices

struct LoginView: View {
    // MARK: - Properties
    @Environment(\.presentationMode) var presentationMode
    @State private var email = ""
    @State private var password = ""
    @State private var showGoogleLogin = false
    @State private var showAlert = false
    @State private var errorMessage = ""
    @State private var navigateToHome = false
    @AppStorage("isLoggedIn") private var isLoggedIn: Bool = false
    
    private var userSettings = UserSettings.shared  // シングルトンインスタンスを使用
    
    // Validation
    private var isValidInput: Bool {
        isValidEmail(email) && isValidPassword(password)
    }
    
    // MARK: - Body
    var body: some View {
        ZStack {
            Color(UIColor.systemBackground)
                .edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 0) {
                // Navigation Bar
                HStack {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .font(.system(size: 17, weight: .semibold))
                    }
                    Spacer()
                    Text("ログイン")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    Spacer()
                }
                .padding(.horizontal, 16)
                .frame(height: 44)
                .background(Color.white)
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Logo
                        Image("logo_new")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(height: 55)
                            .padding(.bottom, 24)
                        
                        // Input Form
                        VStack(spacing: 32) {
                            // Email Field
                            VStack(alignment: .leading, spacing: 8) {
                                Text("メールアドレス")
                                    .font(.system(size: 17, weight: .semibold))
                                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                CustomTextField(
                                    placeholder: "sample@example.com",
                                    text: $email,
                                    placeholderColor: Color.gray.opacity(0.5)
                                )
                                .autocapitalization(.none)
                                .keyboardType(.emailAddress)
                                .disableAutocorrection(true)
                            }
                            
                            // Password Field
                            VStack(alignment: .leading, spacing: 8) {
                                Text("パスワード")
                                    .font(.system(size: 17, weight: .semibold))
                                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                Text("半角数字のみ・8文字以上")
                                    .font(.system(size: 14))
                                    .foregroundColor(Color.gray.opacity(0.5))
                                PasswordField(password: $password)
                            }
                        }
                        
                        // Login Buttons
                        VStack(spacing: 16) {
                            // Email Login Button
                            Button(action: handleLogin) {
                                Text("ログイン")
                                    .font(.system(size: 17, weight: .semibold))
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 50)
                                    .background(isValidInput ? Color(red: 0.29, green: 0.29, blue: 0.29) : Color.gray)
                                    .foregroundColor(.white)
                                    .cornerRadius(25)
                            }
                            .disabled(!isValidInput)
                            
                            DividerWithText(text: "または")
                            
                            // Google Login Button
                            Button(action: {
                                showGoogleLogin = true
                            }) {
                                HStack {
                                    Image("google_icon")
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 24, height: 24)
                                    
                                    Text("Googleでログイン")
                                        .font(.system(size: 17, weight: .semibold))
                                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                }
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                                .background(Color.white)
                                .cornerRadius(25)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 25)
                                        .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                                )
                            }
                            
                            Button(action: handlePasswordReset) {
                                Text("パスワードを忘れた場合")
                                    .font(.system(size: 15))
                                    .foregroundColor(.blue)
                            }
                            .padding(.top, 8)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 24)
                }
            }
        }
        .navigationBarHidden(true)
        .sheet(isPresented: $showGoogleLogin) {
            SafariView(url: URL(string: "https://accounts.google.com/signin")!)
        }
        .alert(isPresented: $showAlert) {
            Alert(
                title: Text("エラー"),
                message: Text(errorMessage),
                dismissButton: .default(Text("OK"))
            )
        }
        .background(
            NavigationLink(destination: MainTabView(), isActive: $navigateToHome) {
                EmptyView()
            }
        )
    }
    
    // MARK: - Methods
    private func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format:"SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
    
    private func isValidPassword(_ password: String) -> Bool {
        return password.count >= 8 && password.rangeOfCharacter(from: .decimalDigits) != nil
    }
    
    private func handleLogin() {
        guard isValidInput else {
            errorMessage = getErrorMessage()
            showAlert = true
            return
        }
        
        // 実際のログイン処理をここに実装
        userSettings.createNewProfile() // 新しいプロファイルを作成
        isLoggedIn = true
        navigateToHome = true
    }
    
    private func handlePasswordReset() {
        // パスワードリセット処理の実装
    }
    
    private func getErrorMessage() -> String {
        var messages: [String] = []
        
        if email.isEmpty {
            messages.append("メールアドレスを入力してください")
        } else if !isValidEmail(email) {
            messages.append("有効なメールアドレスを入力してください")
        }
        
        if password.isEmpty {
            messages.append("パスワードを入力してください")
        } else if !isValidPassword(password) {
            messages.append("パスワードは8文字以上で、数字を含める必要があります")
        }
        
        return messages.joined(separator: "\n")
    }
}

// カスタムコンポーネントはそのまま維持
struct SafariView: UIViewControllerRepresentable {
    let url: URL
    
    func makeUIViewController(context: Context) -> SFSafariViewController {
        return SFSafariViewController(url: url)
    }
    
    func updateUIViewController(_ uiViewController: SFSafariViewController, context: Context) {}
}

// MARK: - Custom Components
struct PasswordField: View {
    @Binding var password: String
    @State private var isSecured: Bool = true
    
    var body: some View {
        HStack {
            if isSecured {
                SecureField("パスワードを入力", text: $password)
            } else {
                TextField("パスワードを入力", text: $password)
            }
            
            Button(action: {
                isSecured.toggle()
            }) {
                Image(systemName: isSecured ? "eye.slash.fill" : "eye.fill")
                    .foregroundColor(Color.gray.opacity(0.5))
            }
        }
        .padding()
        //.frame(maxWidth: .infinity)
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        .cornerRadius(10)
        //.padding(.horizontal, 16)
    }
    
}

struct CustomTextField: View {
    let placeholder: String
    @Binding var text: String
    let placeholderColor: Color
    
    var body: some View {
        ZStack(alignment: .leading) {
            if text.isEmpty {
                Text(placeholder)
                    .foregroundColor(placeholderColor)
                    .padding(.leading, 8)
            }
            TextField("", text: $text)
                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                .padding(.leading, 8)
        }
        .font(.system(size: 17))
        .padding()
       // .frame(maxWidth: .infinity)
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        .cornerRadius(10)
       // .padding(.horizontal, 16)
    }
}

struct DividerWithText: View {
    let text: String
    
    var body: some View {
        HStack {
            Rectangle()
                .frame(height: 1)
                .foregroundColor(.gray.opacity(0.3))
            Text(text)
                .font(.system(size: 12))
                .foregroundColor(.gray)
            Rectangle()
                .frame(height: 1)
                .foregroundColor(.gray.opacity(0.3))
        }
    }
}
