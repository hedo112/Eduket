//
//  Untitled.swift
//  EDUKET
//
//  Created by haruka on 2025/01/06.
//
import Foundation
import SwiftUI

// MARK: - Authentication Error Types
enum AuthError: Error {
    case invalidEmail
    case invalidPassword
    case passwordMismatch
    case userNotFound
    case emailAlreadyInUse
    case networkError
    case unknown
    
    var message: String {
        switch self {
        case .invalidEmail:
            return "無効なメールアドレスです"
        case .invalidPassword:
            return "パスワードは8文字以上で、数字を含める必要があります"
        case .passwordMismatch:
            return "パスワードが一致しません"
        case .userNotFound:
            return "ユーザーが見つかりません"
        case .emailAlreadyInUse:
            return "このメールアドレスは既に使用されています"
        case .networkError:
            return "ネットワークエラーが発生しました"
        case .unknown:
            return "予期せぬエラーが発生しました"
        }
    }
}

// MARK: - User Authentication Model
struct UserAuth: Codable {
    let id: UUID
    let email: String
    var passwordHash: String
    var createdAt: Date
    
    init(id: UUID = UUID(), email: String, passwordHash: String) {
        self.id = id
        self.email = email
        self.passwordHash = passwordHash
        self.createdAt = Date()
    }
}

// MARK: - Authentication Manager
final class AuthManager: ObservableObject {
    static let shared = AuthManager()
    
    @Published private(set) var currentUser: UserAuth?
    @Published var isAuthenticated = false
    
    private let userDefaults = UserDefaults.standard
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    
    private init() {
        // 保存された認証情報を読み込む
        loadSavedAuth()
    }
    
    // MARK: - Public Methods
    
    /// ユーザー登録
    func signUp(email: String, password: String, confirmPassword: String) async throws {
        // バリデーション
        guard isValidEmail(email) else {
            throw AuthError.invalidEmail
        }
        
        guard isValidPassword(password) else {
            throw AuthError.invalidPassword
        }
        
        guard password == confirmPassword else {
            throw AuthError.passwordMismatch
        }
        
        // メールアドレスの重複チェック
        if userExists(email) {
            throw AuthError.emailAlreadyInUse
        }
        
        // ユーザー作成
        let passwordHash = hashPassword(password)
        let user = UserAuth(email: email, passwordHash: passwordHash)
        
        // ユーザー情報を保存
        try saveUser(user)
        
        // 現在のユーザーとして設定
        await MainActor.run {
            self.currentUser = user
            self.isAuthenticated = true
        }
    }
    
    /// ログイン
    func signIn(email: String, password: String) async throws {
        guard let userData = userDefaults.data(forKey: userKey(email)),
              let user = try? decoder.decode(UserAuth.self, from: userData) else {
            throw AuthError.userNotFound
        }
        
        let passwordHash = hashPassword(password)
        guard user.passwordHash == passwordHash else {
            throw AuthError.invalidPassword
        }
        
        // ログイン成功
        await MainActor.run {
            self.currentUser = user
            self.isAuthenticated = true
            self.saveCurrentUser(user)
        }
    }
    
    /// ログアウト
    func signOut() {
        currentUser = nil
        isAuthenticated = false
        userDefaults.removeObject(forKey: "currentUser")
    }
    
    // MARK: - Private Methods
    
    private func loadSavedAuth() {
        if let userData = userDefaults.data(forKey: "currentUser"),
           let user = try? decoder.decode(UserAuth.self, from: userData) {
            self.currentUser = user
            self.isAuthenticated = true
        }
    }
    
    private func saveUser(_ user: UserAuth) throws {
        let userData = try encoder.encode(user)
        userDefaults.set(userData, forKey: userKey(user.email))
        saveCurrentUser(user)
    }
    
    private func saveCurrentUser(_ user: UserAuth) {
        if let userData = try? encoder.encode(user) {
            userDefaults.set(userData, forKey: "currentUser")
        }
    }
    
    private func userExists(_ email: String) -> Bool {
        return userDefaults.data(forKey: userKey(email)) != nil
    }
    
    private func userKey(_ email: String) -> String {
        return "user_\(email)"
    }
    
    private func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
    
    private func isValidPassword(_ password: String) -> Bool {
        return password.count >= 8 && password.rangeOfCharacter(from: .decimalDigits) != nil
    }
    
    private func hashPassword(_ password: String) -> String {
        // 注: 実際のアプリケーションではより安全なハッシュ方法を使用する
        return password.data(using: .utf8)?.base64EncodedString() ?? ""
    }
}

// MARK: - View Model Support
class AuthViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var confirmPassword = ""
    @Published var showError = false
    @Published var errorMessage = ""
    
    let authManager = AuthManager.shared
    
    func handleError(_ error: Error) {
        if let authError = error as? AuthError {
            errorMessage = authError.message
        } else {
            errorMessage = AuthError.unknown.message
        }
        showError = true
    }
}
