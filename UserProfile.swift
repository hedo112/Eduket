import SwiftUI
import SafariServices

// MARK: - User Profile Model
struct UserProfile: Codable {
    var nickname: String
    var gender: String?
    var profileImage: Data?
    var university: String
    var faculty: String
    var department: String?
    var graduationYear: Int
    var graduationMonth: Int
    var scheduleData: [[Bool]]
    var email: String
    
    init(
        nickname: String = "",
        gender: String? = nil,
        profileImage: Data? = nil,
        university: String = "",
        faculty: String = "",
        department: String? = nil,
        graduationYear: Int = 0,
        graduationMonth: Int = 0,
        scheduleData: [[Bool]] = Array(repeating: Array(repeating: false, count: 5), count: 6),
        email: String = ""
    ) {
        self.nickname = nickname
        self.gender = gender
        self.profileImage = profileImage
        self.university = university
        self.faculty = faculty
        self.department = department
        self.graduationYear = graduationYear
        self.graduationMonth = graduationMonth
        self.scheduleData = scheduleData
        self.email = email
        
        print("🟣 UserProfile initialized:")
       print("🟣 - University: \(university)")
       print("🟣 - Faculty: \(faculty)")
       print("🟣 - Department: \(department ?? "none")")
        print("🟣 - Email: \(email)")
    }
}

// MARK: - User Settings Manager
final class UserSettings: ObservableObject {
    static let shared = UserSettings()
    
    @Published private(set) var profile: UserProfile? {
        didSet {
            print("Profile updated:")
            print("- Previous: \(oldValue?.university ?? "nil")")
            print("- New: \(profile?.university ?? "nil")")
            saveProfileToDefaults()
        }
    }
    
    private let defaults = UserDefaults.standard
    private let profileKey = "userProfile"
    private let passwordKey = "userPassword"
    
    private init() {
        print("UserSettings initialization started")
        if defaults.data(forKey: profileKey) == nil {
            print("No existing profile found - creating new profile")
            createNewProfile()
        } else {
            print("Found existing profile - loading from UserDefaults")
            loadProfile()
        }
        print("UserSettings initialization completed")
        print("Current profile state: \(String(describing: profile))")
    }
    
    // MARK: - Private Methods
    private func loadProfile() {
        print("Attempting to load profile from UserDefaults")
        guard let data = defaults.data(forKey: profileKey) else {
            print("No profile data found in UserDefaults")
            return
        }
        
        do {
            profile = try JSONDecoder().decode(UserProfile.self, from: data)
            print("Profile loaded successfully")
            print("- University: \(profile?.university ?? "none")")
            print("- Faculty: \(profile?.faculty ?? "none")")
            print("- Email: \(profile?.email ?? "none")")
        } catch {
            print("Error loading profile: \(error)")
            print("Error details: \(error.localizedDescription)")
        }
    }
    
    private func saveProfileToDefaults() {
        print("Attempting to save profile to UserDefaults")
        do {
            let encoded = try JSONEncoder().encode(profile)
            defaults.set(encoded, forKey: profileKey)
            print("Profile saved successfully:")
            print("- University: \(profile?.university ?? "none")")
            print("- Faculty: \(profile?.faculty ?? "none")")
            print("- Department: \(profile?.department ?? "none")")
            print("- Nickname: \(profile?.nickname ?? "none")")
            print("- Email: \(profile?.email ?? "none")")
            print("- Has Image: \(profile?.profileImage != nil)")
        } catch {
            print("Error saving profile: \(error)")
            print("Error details: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Public Methods
    func createNewProfile() {
        print("Creating new profile")
        profile = UserProfile()
        print("New profile created with default values")
    }
    
    func createNewProfile(withEmail email: String) {
        print("Creating new profile with email: \(email)")
        var newProfile = UserProfile()
        newProfile.email = email
        profile = newProfile
        print("New profile created with email")
    }
    
    func updateProfile(nickname: String, gender: String?, image: Data?) {
        print("🟣 Profile Update Started:")
        print("🟣 Input nickname: \(nickname)")
        
        var updatedProfile = profile ?? UserProfile()
        
        let trimmedNickname = nickname.trimmingCharacters(in: .whitespacesAndNewlines)
        updatedProfile.nickname = trimmedNickname.isEmpty ? "ゲスト" : trimmedNickname
        
        print("🟣 Set nickname to: \(updatedProfile.nickname)")
        
        updatedProfile.gender = gender
        if let imageData = image {
            updatedProfile.profileImage = imageData
        }
        
        profile = updatedProfile
        
        print("🟣 Profile Update Completed:")
        print("🟣 Final nickname: \(profile?.nickname ?? "nil")")
    }
    
    func updateSchoolInfo(university: String, faculty: String, department: String?) {
        print("🟡 UserSettings - Updating school info:")
        print("🟡 - Current profile before update: \(String(describing: profile))")
        var currentProfile = profile ?? UserProfile()
        currentProfile.university = university
        currentProfile.faculty = faculty
        currentProfile.department = department
        profile = currentProfile
    }
    
    func updateGraduation(year: Int, month: Int) {
        print("Updating graduation information:")
        var currentProfile = profile ?? UserProfile()
        currentProfile.graduationYear = year
        currentProfile.graduationMonth = month
        profile = currentProfile
    }
    
    func updateSchedule(schedule: [[Bool]]) {
        print("Updating schedule information")
        var currentProfile = profile ?? UserProfile()
        currentProfile.scheduleData = schedule
        profile = currentProfile
    }
    
    // MARK: - Authentication Methods
    func validateCurrentPassword(_ password: String) -> Bool {
        guard let savedPassword = defaults.string(forKey: passwordKey) else {
            return false
        }
        return savedPassword == password
    }
    
    func updatePassword(currentPassword: String, newPassword: String) -> Bool {
        guard validateCurrentPassword(currentPassword) else {
            return false
        }
        
        defaults.set(newPassword, forKey: passwordKey)
        return true
    }
    
    func setInitialPassword(_ password: String) {
        defaults.set(password, forKey: passwordKey)
    }
    
    func clearProfile() {
        print("Clearing profile")
        profile = nil
        defaults.removeObject(forKey: profileKey)
        defaults.removeObject(forKey: passwordKey)
        print("Profile and authentication data cleared")
    }
    
    // MARK: - Convenience Methods
    var isProfileComplete: Bool {
        guard let profile = profile else {
            print("Profile completeness check: false (profile is nil)")
            return false
        }
        let complete = !profile.nickname.isEmpty &&
            !profile.university.isEmpty &&
            !profile.faculty.isEmpty &&
            profile.graduationYear > 0 &&
            profile.graduationMonth > 0
        print("Profile completeness check: \(complete)")
        return complete
    }
}
