import SwiftUI
import AVFoundation
import SafariServices



//top
struct NextView: View {
    @State private var isVisible = false
    @State private var navigateToLoginView = false

    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
                Image("img7")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: geometry.size.width)
                    .opacity(isVisible ? 1 : 0)
                
                Spacer()
                
                Text("ようこそEduKetへ!")
                    .font(.system(size: 34, weight: .bold, design: .default))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    .padding(24)
                
                VStack(spacing: 16) {
                    NavigationLink(destination: NextPageView()) {
                        Text("さっそく始める")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(Color(red: 0.33, green: 0.64, blue: 0.79))
                            .cornerRadius(25)
                    }
                    
                    NavigationLink(destination: LoginView()) {
                        Text("ログインする")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(Color(red: 0.73, green: 0.73, blue: 0.73))
                            .cornerRadius(25)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 50)
            }
        }
        .background(Color.white)
        .edgesIgnoringSafeArea(.all)
        .onAppear {
            withAnimation(.easeOut(duration: 0.5)) {
                isVisible = true
            }
        }
    }
}

//性別選択
enum GenderOption: String {
    case male = "male"
    case female = "female"
    case unspecified = "unspecified"
}


//プロフィール入力
import SwiftUI
import AVFoundation

struct NextPageView: View {
    @EnvironmentObject private var userSettings: UserSettings
    @Environment(\.presentationMode) var presentationMode
    @State private var currentStep: Int = 1
    
    // UI States
    @State private var selectedGender: GenderOption? = nil
    @State private var nickname: String = ""
    @State private var showOverlay = false
    @State private var showImagePicker = false
    @State private var showCamera = false
    @State private var selectedImage: UIImage?
    @State private var navigateToSchoolInfo = false
    @State private var showCameraAccessAlert = false
    
    
    var body: some View {
        ZStack {
            Color(red: 0.96, green: 0.96, blue: 0.96)
                .edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 0) {
                // ナビゲーションバー
                HStack {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .font(.system(size: 17, weight: .bold))
                    }
                    Spacer()
                    Text("プロフィール入力")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    Spacer()
                }
                .padding(.horizontal, 16)
                .frame(height: 44)
                .background(Color.white)
                
                // ステップインジケーター
                HStack(spacing: 0) {
                    ForEach(0..<5) { index in
                        HStack(spacing: 0) {
                    // Circle with number
                    ZStack {
                    Circle()
                    .stroke(index <= currentStep - 1 ? Color(red: 0.42, green: 0.73, blue: 0.40) : Color.gray.opacity(0.3), lineWidth: 2)
                    .frame(width: 32, height: 32)
                        
                    Text("\(index + 1)")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(index <= currentStep - 1 ? Color(red: 0.42, green: 0.73, blue: 0.40) :Color(red: 0.29, green: 0.29, blue: 0.29))
                            }
                            
                            // Connecting line
                            if index < 4 {
                                if index < currentStep - 1 {
                                    // Solid line for completed steps
                                    Rectangle()
                                        .fill(Color(red: 0.42, green: 0.73, blue: 0.40))
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 1)
                                } else {
                                    // Dotted line for upcoming steps
                                    HStack(spacing: 3) {
                                        ForEach(0..<7) { _ in
                                            Circle()
                                                .fill(Color.gray.opacity(0.3))
                                                .frame(width: 3, height: 3)
                                        }
                                    }
                                    .frame(maxWidth: .infinity)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 16)
                .frame(height: 52)
                .frame(maxWidth: .infinity)
                .background(Color.white)
                
                ScrollView {
                    VStack(spacing: 24) {
                        // プロフィール画像
                        VStack(spacing: 16) {
                            Button(action: {
                                showOverlay = true
                            }) {
                                if let image = selectedImage {
                                    Image(uiImage: image)
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .frame(width: 120, height: 120)
                                        .clipShape(Circle())
                                        .overlay(
                                            Circle()
                                                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                                        )
                                        .overlay(
                                            Image(systemName: "camera.fill")
                                                .foregroundColor(.white)
                                                .padding(8)
                                                .background(Color(red: 0.33, green: 0.64, blue: 0.79))
                                                .clipShape(Circle())
                                                .offset(x: 40, y: 40)
                                        )
                                } else {
                                    Circle()
                                        .fill(Color(red: 0.73, green: 0.73, blue: 0.73))
                                        .frame(width: 120, height: 120)
                                        .overlay(
                                            Image("profile_icon")
                                                .resizable()
                                                .aspectRatio(contentMode: .fit)
                                                .frame(width: 70)
                                                .foregroundColor(.white)
                                        )
                                        .overlay(
                                            Image(systemName: "camera.fill")
                                                .foregroundColor(.white)
                                                .padding(8)
                                                .background(Color(red: 0.33, green: 0.64, blue: 0.79))
                                                .clipShape(Circle())
                                                .offset(x: 40, y: 40)
                                        )
                                }
                            }
                        }
                        .padding(.top, 20)
                        
                        // ニックネーム入力フィールド
                        VStack(alignment: .leading, spacing: 12) {
                            Text("ニックネーム")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            
                            TextField("ニックネームを入力しましょう", text: $nickname)
                                .frame(maxWidth: .infinity)
                                .font(.system(size: 17))
                                .padding()
                                .background(Color.white)
                                .cornerRadius(10)
                                .shadow(color: Color.black.opacity(0.075), radius: 2, x: 0, y: 2)
                        }
                        
                        // 性別選択
                        VStack(alignment: .leading, spacing: 8) {
                            Text("性別(任意)")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            HStack(spacing: 16) {
                                GenderButton(label: "女性", selectedGender: $selectedGender, currentOption: .female)
                                GenderButton(label: "男性", selectedGender: $selectedGender, currentOption: .male)
                                GenderButton(label: "無回答", selectedGender: $selectedGender, currentOption: .unspecified)
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                  
                }
                
                VStack(spacing: 16) {
                    // 次へボタン
                    NavigationLink(destination: Schoolinfoview(), isActive: $navigateToSchoolInfo) {
                        Button(action: {
                            saveProfile(isSkipped: false)
                            navigateToSchoolInfo = true
                        }) {
                            Text("次へ：学校情報の入力")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                                .background(Color(red: 0.33, green: 0.64, blue: 0.79))
                                .cornerRadius(25)
                        }
                    }
                    
                    // スキップボタン
                    Button(action: {
                        saveProfile(isSkipped: true)
                        navigateToSchoolInfo = true
                    }) {
                        Text("スキップ")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(Color.white)
                            .cornerRadius(25)
                            .overlay(
                                RoundedRectangle(cornerRadius: 25)
                                    .stroke(Color(red: 0.33, green: 0.64, blue: 0.79), lineWidth: 0.5)
                            )
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 24)
            }
            
            // 画像選択オーバーレイ
            if showOverlay {
                Color.black.opacity(0.2)
                    .edgesIgnoringSafeArea(.all)
                    .onTapGesture {
                        showOverlay = false
                    }
                
                VStack {
                    Spacer()
                    VStack(spacing: 16) {
                        Button(action: {
                            checkCameraAccess()
                        }) {
                            HStack {
                                Image(systemName: "camera")
                                Text("写真を撮る")
                            }
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        
                        Button(action: {
                            showImagePicker = true
                            showOverlay = false
                        }) {
                            HStack {
                                Image(systemName: "photo.on.rectangle")
                                Text("ライブラリから選択")
                            }
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                    .padding()
                    .background(Color(UIColor.systemBackground))
                    .cornerRadius(16)
                    .padding(.horizontal, 16)
                }
                .transition(.opacity)
            }
        }
        .sheet(isPresented: $showCamera) {
            ImagePicker(image: $selectedImage, sourceType: .camera)
                .environmentObject(userSettings)
        }
        .sheet(isPresented: $showImagePicker) {
            ImagePicker(image: $selectedImage, sourceType: .photoLibrary)
                .environmentObject(userSettings)
        }
        .navigationBarHidden(true)
        .alert(isPresented: $showCameraAccessAlert) {
            Alert(
                title: Text("カメラへのアクセスが必要です"),
                message: Text("設定アプリからカメラへのアクセスを許可してください。"),
                primaryButton: .default(Text("設定を開く"), action: openSettings),
                secondaryButton: .cancel()
            )
        }
    }
    
    // プロフィール保存処理
    private func saveProfile(isSkipped: Bool = false) {
        print("🔵 Starting profile save...")
        print("🔵 Current nickname: \(nickname)")

        var profileData: String
        var genderData: String?
        var imageData: Data?
        
        if isSkipped {
            profileData = "ゲスト"
            genderData = GenderOption.unspecified.rawValue
            imageData = nil
        } else {
            let trimmedNickname = nickname.trimmingCharacters(in: .whitespacesAndNewlines)
            profileData = trimmedNickname.isEmpty ? "ゲスト" : trimmedNickname
            genderData = selectedGender?.rawValue
            imageData = selectedImage?.jpegData(compressionQuality: 0.8)
        }
        
        print("🔵 Saving profile with nickname: \(profileData)")
        
        // UserSettingsの更新を待つ
        DispatchQueue.main.async {
            userSettings.updateProfile(
                nickname: profileData,
                gender: genderData,
                image: imageData
            )
            
            // 保存後の確認
            print("🔵 Profile saved. Current profile:")
            print("🔵 Nickname: \(self.userSettings.profile?.nickname ?? "nil")")
            print("🔵 Has image: \(self.userSettings.profile?.profileImage != nil)")
        }
    }
    
    private func checkCameraAccess() {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            showCamera = true
            showOverlay = false
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { granted in
                DispatchQueue.main.async {
                    if granted {
                        self.showCamera = true
                        self.showOverlay = false
                    } else {
                        self.showCameraAccessAlert = true
                    }
                }
            }
        case .denied, .restricted:
            showCameraAccessAlert = true
        @unknown default:
            break
        }
    }
    
    private func openSettings() {
        if let settingsUrl = URL(string: UIApplication.openSettingsURLString) {
            UIApplication.shared.open(settingsUrl)
        }
    }
}


struct ImagePicker: UIViewControllerRepresentable {
    @EnvironmentObject var userSettings: UserSettings
    @Binding var image: UIImage?
    var sourceType: UIImagePickerController.SourceType
    
    class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        let parent: ImagePicker
        
        init(_ parent: ImagePicker) {
            self.parent = parent
        }
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
            // トリミング済みの画像を使用
            if let editedImage = info[.editedImage] as? UIImage {
                // 画像のリサイズ
                let resizedImage = editedImage.resized(to: CGSize(width: 350, height: 350))  // 正方形にリサイズ
                parent.image = resizedImage
                
                // UserSettingsの更新
                if let imageData = resizedImage.jpegData(compressionQuality: 0.8) {
                    parent.userSettings.updateProfile(
                        nickname: parent.userSettings.profile?.nickname ?? "ゲスト",
                        gender: parent.userSettings.profile?.gender,
                        image: imageData
                    )
                }
            }
            picker.dismiss(animated: true)
        }
        
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            picker.dismiss(animated: true)
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.delegate = context.coordinator
        picker.sourceType = sourceType
        picker.allowsEditing = true  // トリミング機能を有効化
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
}

// UIImage拡張機能
extension UIImage {
    func resized(to size: CGSize) -> UIImage {
        return UIGraphicsImageRenderer(size: size).image { _ in
            draw(in: CGRect(origin: .zero, size: size))
        }
    }
    
    func compressedImage() -> UIImage? {
        let maxSize: CGFloat = 1024  // 最大サイズを1024pxに制限
        let scale: CGFloat = min(maxSize/size.width, maxSize/size.height, 1.0)
        let newSize = CGSize(width: size.width * scale, height: size.height * scale)
        
        UIGraphicsBeginImageContextWithOptions(newSize, false, 1.0)
        defer { UIGraphicsEndImageContext() }
        
        draw(in: CGRect(origin: .zero, size: newSize))
        return UIGraphicsGetImageFromCurrentImageContext()
    }
}


struct GenderButton: View {
    let label: String
    @EnvironmentObject private var userSettings: UserSettings
    @Binding var selectedGender: GenderOption?
    let currentOption: GenderOption
    
    var body: some View {
        Button(action: {
            selectedGender = (selectedGender == currentOption) ? nil : currentOption
        }) {
            Text(label)
                .font(.system(size: 17, weight: .semibold))
                .foregroundColor(selectedGender == currentOption ? .white : .white)
                .frame(maxWidth: .infinity)
                .frame(height: 44)
                .background(selectedGender == currentOption ? Color(red: 0.42, green: 0.73, blue: 0.40) : Color(red: 0.73, green: 0.73, blue: 0.73))
                .cornerRadius(25)
        }
    }
}
  

//大学情報登録
struct Schoolinfoview: View {
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject private var userSettings: UserSettings
    @StateObject private var data = UniversityData()
    
    @State private var searchText = ""
    @State private var selectedUniversityType: UniversityType?
    @State private var selectedUniversity: University?
    @State private var selectedFaculty: Faculty?
    @State private var currentStep = 0
    @State private var showingConfirmation = false
    @State private var navigateToGraduationYear = false
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                // ナビゲーションバー
                HStack {
                    Button(action: {
                        handleBackButton()
                    }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .font(.system(size: 17, weight: .semibold))
                    }
                    Spacer()
                    Text("学校情報入力")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    Spacer()
                }
                .padding(.horizontal, 16)
                .frame(height: 44)
                .background(Color.white)
                
                // ステップインジケーター
                HStack(spacing: 0) {
                    ForEach(0..<5) { index in
                        HStack(spacing: 0) {
                            ZStack {
                                if index < 1 {
                                    Circle()
                                        .fill(Color(red: 0.42, green: 0.73, blue: 0.40))
                                        .frame(width: 32, height: 32)
                                        .overlay(
                                            Image(systemName: "checkmark")
                                                .font(.system(size: 14, weight: .bold))
                                                .foregroundColor(.white)
                                        )
                                } else {
                                    Circle()
                                        .stroke(index == 1 ? Color(red: 0.42, green: 0.73, blue: 0.40) : Color.gray.opacity(0.3), lineWidth: 2)
                                        .frame(width: 32, height: 32)
                                        .overlay(
                                            Text("\(index + 1)")
                                                .font(.system(size: 14, weight: .medium))
                                                .foregroundColor(index == 1 ? Color(red: 0.42, green: 0.73, blue: 0.40) : Color(red: 0.29, green: 0.29, blue: 0.29))
                                        )
                                }
                            }
                            
                            if index < 4 {
                                if index < 1 {
                                    Rectangle()
                                        .fill(Color(red: 0.42, green: 0.73, blue: 0.40))
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 1)
                                } else {
                                    HStack(spacing: 3) {
                                        ForEach(0..<7) { _ in
                                            Circle()
                                                .fill(Color.gray.opacity(0.3))
                                                .frame(width: 3, height: 3)
                                        }
                                    }
                                    .frame(maxWidth: .infinity)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 16)
                .frame(height: 52)
                .frame(maxWidth: .infinity)
                .background(Color.white)
                
                // 検索バー
                SearchBar(text: $searchText, placeholder: "大学名を検索")
                    .padding(.horizontal, 16)
                    .padding(.vertical, 16)
                
                ScrollView {
                    VStack(spacing: 16) {
                        if currentStep == 0 && searchText.isEmpty {
                            // 大学タイプ選択
                            ForEach(UniversityType.allCases, id: \.self) { type in
                                UniversityTypeButton(
                                    type: type,
                                    isSelected: selectedUniversityType == type,
                                    action: {
                                        selectUniversityType(type)
                                    }
                                )
                            }
                        } else if currentStep == 1 || !searchText.isEmpty {
                            // 大学選択
                            ForEach(filteredUniversities, id: \.self) { university in
                                UniversityButton(
                                    university: university,
                                    isSelected: selectedUniversity == university,
                                    action: {
                                        selectUniversity(university)
                                    }
                                )
                            }
                        }
                        
                        if currentStep == 2, let selectedUniversity = selectedUniversity {
                            // 学部選択
                            ForEach(data.faculties.filter { $0.universityId == selectedUniversity.id }, id: \.self) { faculty in
                                FacultyButton(
                                    faculty: faculty,
                                    isSelected: selectedFaculty == faculty,
                                    action: {
                                        selectFaculty(faculty)
                                    }
                                )
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 16)
                }
                .animation(.easeInOut)
                .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                
                // 登録ボタン（学部選択後のみ表示）
                if selectedFaculty != nil {
                    Button(action: {
                        saveSchoolInfo()
                        showingConfirmation = true
                    }) {
                        Text("登録")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(Color(red: 0.33, green: 0.64, blue: 0.79))
                            .cornerRadius(25)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 24)
                    .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                }
            }
            
            // 確認オーバーレイ
            if showingConfirmation {
                ConfirmationOverlay(
                    university: selectedUniversity,
                    faculty: selectedFaculty,
                    isPresented: $showingConfirmation,
                    onConfirm: {
                        saveSchoolInfo()
                        navigateToGraduationYear = true
                    }
                )
                .transition(.opacity)
            }
        }
        .animation(.easeInOut, value: showingConfirmation)
        .navigationBarHidden(true)
        .background(
            NavigationLink(destination: GraduationYearInputView(), isActive: $navigateToGraduationYear) {
                EmptyView()
            }
        )
    }
    
    // Filtered Universities
    var filteredUniversities: [University] {
        if searchText.isEmpty && selectedUniversityType != nil {
            return data.universities.filter { $0.type == selectedUniversityType }
        } else if !searchText.isEmpty {
            return data.universities.filter { $0.name.lowercased().contains(searchText.lowercased()) }
        } else {
            return []
        }
    }
    
    private func handleBackButton() {
        if currentStep > 0 {
            currentStep -= 1
            if currentStep == 0 {
                selectedUniversityType = nil
                selectedUniversity = nil
            } else if currentStep == 1 {
                selectedUniversity = nil
            }
        } else {
            presentationMode.wrappedValue.dismiss()
        }
    }
    
    private func selectUniversityType(_ type: UniversityType) {
        selectedUniversityType = type
        currentStep = 1
    }
    
    private func selectUniversity(_ university: University) {
        selectedUniversity = university
        currentStep = 2
        searchText = ""
    }
    
    private func selectFaculty(_ faculty: Faculty) {
        selectedFaculty = faculty
    }
    
    private func saveSchoolInfo() {
        guard let university = selectedUniversity?.name,
              let faculty = selectedFaculty?.name else {
            print("🔴 Error: University or Faculty not selected")
            return
        }
        
        userSettings.updateSchoolInfo(
            university: university,
            faculty: faculty,
            department: nil
        )
    }
}

// 確認オーバーレイビュー
struct ConfirmationOverlay: View {
    let university: University?
    let faculty: Faculty?
    @Binding var isPresented: Bool
    var onConfirm: () -> Void
    
    var body: some View {
        ZStack {
            Color.black
                .opacity(0.4)
                .edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 0) {
                VStack(spacing: 16) {
                    Image("students_icon")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 60, height: 60)
                    
                    Text("この内容で登録しますか？")
                        .font(.system(size: 17))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .fontWeight(.semibold)
                }
                .padding(.top, 24)
                .padding(.bottom, 16)
                
                VStack(alignment: .leading, spacing: 16) {
                    InfoRow(label: "大学", value: university?.name ?? "")
                    InfoRow(label: "学部", value: faculty?.name ?? "")
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 24)
                
                Divider()
                
                HStack {
                    Button(action: {
                        isPresented = false
                    }) {
                        Text("キャンセル")
                            .frame(maxWidth: .infinity, maxHeight: 44)
                            .foregroundColor(.gray)
                    }
                    
                    Button(action: {
                        onConfirm()
                        isPresented = false
                    }) {
                        Text("登録する")
                            .frame(maxWidth: .infinity, maxHeight: 44)
                            .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                            .fontWeight(.semibold)
                    }
                }
                .padding(8)
            }
            .background(Color(.systemBackground))
            .cornerRadius(16)
            .padding(.horizontal, 40)
        }
        .transition(.opacity)
    }
}

struct UniversityTypeButton: View {
    let type: UniversityType
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(type.rawValue)
                .frame(maxWidth: .infinity)
                .padding()
                .background(isSelected ? Color(red: 0.33, green: 0.64, blue: 0.79).opacity(0.1) : Color.white)
                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                .fontWeight(.medium)
                .cornerRadius(10)
                .shadow(color: Color.black.opacity(0.075), radius: 2, x: 0, y: 2)
        }
    }
}

struct UniversityButton: View {
    let university: University
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(university.name)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(isSelected ? Color(red: 0.33, green: 0.64, blue: 0.79).opacity(0.1) : Color.white)
                .cornerRadius(10)
                .shadow(color: Color.black.opacity(0.075), radius: 2, x: 0, y: 2)
        }
        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
    }
}

struct FacultyButton: View {
    let faculty: Faculty
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(faculty.name)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(isSelected ? Color(red: 0.33, green: 0.64, blue: 0.79).opacity(0.1) : Color.white)
                .cornerRadius(10)
                .shadow(color: Color.black.opacity(0.075), radius: 2, x: 0, y: 2)
        }
        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
    }
}

struct InfoRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack(spacing: 8) {
            Text(label + ":")
                .foregroundColor(Color(red: 0.91, green: 0.25, blue: 0.25))
            Text(value)
                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
        }
        .font(.system(size: 15))
    }
}

struct SearchBar: View {
    @Binding var text: String
    var placeholder: String
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)
            
            TextField(placeholder, text: $text)
                .foregroundColor(.primary)
            
            if !text.isEmpty {
                Button(action: {
                    self.text = ""
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.gray)
                }
            }
        }
        .padding(EdgeInsets(top: 8, leading: 6, bottom: 8, trailing: 6))
        .background(Color(.systemGray6))
        .cornerRadius(10)
    }
}
    struct Schoolinfoview_Previews: PreviewProvider {
        static var previews: some View {
            Schoolinfoview()
        }
    }
    
    
    struct CustomSecureField: View {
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
                SecureField("", text: $text)
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    .padding(.leading, 8)
            }
            .font(.system(size: 17))
            .padding()
            .frame(maxWidth: UIScreen.main.bounds.width * 0.9)
            .background(Color(UIColor.systemGray6))
            .cornerRadius(10)
        }
    }
    
    //卒業年度入力
    struct GraduationYearInputView: View {
        @EnvironmentObject private var userSettings: UserSettings
        @State private var selectedYear: Int = 2025
        @State private var selectedMonth: Int = 3
        @State private var navigateToNextView = false
        @State private var showYearPicker = false
        @State private var showMonthPicker = false
        @State private var currentStep = 1
        @State private var navigateToConfirmation = false
        
        @Environment(\.presentationMode) var presentationMode
        
        private func saveGraduation() {
            userSettings.updateGraduation(year: selectedYear, month: selectedMonth)
        }
        
        let years = Array(2025...2032)
        let months = Array(1...12)
        
        var body: some View {
            VStack(spacing: 0) {
                
                // ナビゲーションバー
                HStack {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .font(.system(size: 17, weight: .semibold))
                    }
                    Spacer()
                    Text("卒業予定年月入力")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    Spacer()
                }
                .padding(.horizontal, 16)
                .frame(height: 44)
                .background(Color.white)
                
                // ステップインジケーター
                HStack(spacing: 0) {
                    ForEach(0..<5) { index in
                        HStack(spacing: 0) {
                            // Circle with number or checkmark
                            ZStack {
                                if index < 2 {
                                    // Completed step: Filled circle with checkmark
                                    Circle()
                                        .fill(Color(red: 0.42, green: 0.73, blue: 0.40))
                                        .frame(width: 32, height: 32)
                                        .overlay(
                                            Image(systemName: "checkmark")
                                                .font(.system(size: 14, weight: .bold))
                                                .foregroundColor(.white)
                                        )
                                } else {
                                    // Current or upcoming step: Outlined circle with number
                                    Circle()
                                        .stroke(index == 2 ? Color(red: 0.42, green: 0.73, blue: 0.40) : Color.gray.opacity(0.3), lineWidth: 2)
                                        .frame(width: 32, height: 32)
                                        .overlay(
                                            Text("\(index + 1)")
                                                .font(.system(size: 14, weight: .medium))
                                                .foregroundColor(index == 2 ? Color(red: 0.42, green: 0.73, blue: 0.40) : Color(red: 0.29, green: 0.29, blue: 0.29))
                                        )
                                }
                            }
                            
                            // Connecting line
                            if index < 4 {
                                if index < 2 {
                                    // Solid line for completed steps
                                    Rectangle()
                                        .fill(Color(red: 0.42, green: 0.73, blue: 0.40))
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 1)
                                } else {
                                    // Dotted line for upcoming steps
                                    HStack(spacing: 3) {
                                        ForEach(0..<7) { _ in
                                            Circle()
                                                .fill(Color.gray.opacity(0.3))
                                                .frame(width: 3, height: 3)
                                        }
                                    }
                                    .frame(maxWidth: .infinity)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 16)
                .frame(height: 52)
                .frame(maxWidth: .infinity)
                .background(Color.white)
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("卒業予定年月を教えてください")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .padding(.top, 24)
                        
                        VStack(spacing: 16) {
                            Button(action: {
                                showYearPicker = true
                            }) {
                                HStack {
                                    Text(verbatim: "\(selectedYear)年")
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                    Image(systemName: "chevron.down")
                                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                }
                                .padding()
                                .background(Color.white)
                                .cornerRadius(10)
                                .shadow(color: Color.black.opacity(0.075), radius: 2, x: 0, y: 2)
                            }
                            
                            Button(action: {
                                showMonthPicker = true
                            }) {
                                HStack {
                                    Text(verbatim: "\(selectedMonth)月")
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                    Image(systemName: "chevron.down")
                                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                }
                                .padding()
                                .background(Color.white)
                                .cornerRadius(10)
                                .shadow(color: Color.black.opacity(0.075), radius: 2, x: 0, y: 2)
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                }
                .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                
                //Spacer()
                
                // 次へボタン
                NavigationLink(destination: ClassScheduleConfirmationView(graduationYear: selectedYear, graduationMonth: selectedMonth), isActive: $navigateToConfirmation) {
                    Button(action: {
                        saveGraduation()
                        navigateToConfirmation = true
                    }) {
                        Text("次へ：授業時間登録")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(Color(red: 0.33, green: 0.64, blue: 0.79))
                            .cornerRadius(25)
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 24)
                }
                .background(Color(red: 0.96, green: 0.96, blue: 0.96))
            }
            .navigationBarHidden(true)
            .background(Color(red: 0.97, green: 0.99, blue: 1).edgesIgnoringSafeArea(.all))
            .sheet(isPresented: $showYearPicker) {
                PickerView(selection: $selectedYear, data: years, label: "年")
            }
            .sheet(isPresented: $showMonthPicker) {
                PickerView(selection: $selectedMonth, data: months, label: "月")
            }
        }
    }
    
    struct PickerView: View {
        @Binding var selection: Int
        let data: [Int]
        let label: String
        @Environment(\.presentationMode) var presentationMode
        
        
        var body: some View {
            VStack {
                HStack {
                    Spacer()
                    Button("完了") {
                        presentationMode.wrappedValue.dismiss()
                    }
                    .padding()
                }
                Picker(label, selection: $selection) {
                    ForEach(data, id: \.self) { item in
                        Text(verbatim: "\(item)\(label)")
                            .tag(item)
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    }
                }
                .pickerStyle(WheelPickerStyle())
            }
            .presentationDetents([.height(250)])
        }
    }
    
    //時間割登録
    struct ClassScheduleConfirmationView: View {
        let graduationYear: Int
        let graduationMonth: Int
        @State private var navigateToScheduleRegistration = false
        @State private var navigateToAccountCreation = false
        @Environment(\.presentationMode) var presentationMode
        
        var body: some View {
            VStack(spacing: 0) {
                
                // ナビゲーションバー
                HStack {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .font(.system(size: 17, weight: .semibold))
                    }
                    Spacer()
                    Text("授業時間登録")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    Spacer()
                }
                .padding(.horizontal, 16)
                .frame(height: 44)
                .background(Color.white)
                
                // ステップインジケーター
                HStack(spacing: 0) {
                    ForEach(0..<5) { index in
                        HStack(spacing: 0) {
                            // Circle with number or checkmark
                            ZStack {
                                if index < 3 {
                                    // Completed step: Filled circle with checkmark
                                    Circle()
                                        .fill(Color(red: 0.42, green: 0.73, blue: 0.40))
                                        .frame(width: 32, height: 32)
                                        .overlay(
                                            Image(systemName: "checkmark")
                                                .font(.system(size: 14, weight: .bold))
                                                .foregroundColor(.white)
                                        )
                                } else {
                                    // Current or upcoming step: Outlined circle with number
                                    Circle()
                                        .stroke(index == 3 ? Color(red: 0.42, green: 0.73, blue: 0.40) : Color.gray.opacity(0.3), lineWidth: 2)
                                        .frame(width: 32, height: 32)
                                        .overlay(
                                            Text("\(index + 1)")
                                                .font(.system(size: 14, weight: .medium))
                                                .foregroundColor(index == 3 ? Color(red: 0.42, green: 0.73, blue: 0.40) : Color(red: 0.29, green: 0.29, blue: 0.29))
                                        )
                                }
                            }
                            
                            // Connecting line
                            if index < 4 {
                                if index < 3 {
                                    // Solid line for completed steps
                                    Rectangle()
                                        .fill(Color(red: 0.42, green: 0.73, blue: 0.40))
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 1)
                                } else {
                                    // Dotted line for upcoming steps
                                    HStack(spacing: 3) {
                                        ForEach(0..<7) { _ in
                                            Circle()
                                                .fill(Color.gray.opacity(0.3))
                                                .frame(width: 3, height: 3)
                                        }
                                    }
                                    .frame(maxWidth: .infinity)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 16)
                .frame(height: 52)
                .frame(maxWidth: .infinity)
                .background(Color.white)
                
                ScrollView {
                    ZStack {
                        Color(red: 0.96, green: 0.96, blue: 0.96)
                            .edgesIgnoringSafeArea(.all)
                        VStack(spacing: 24) {
                            Image("schedule")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(maxWidth: UIScreen.main.bounds.width * 0.7)
                                .padding(.top, 24)
                            
                            Text("あなたの授業時間\n登録しませんか")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                .multilineTextAlignment(.center)
                            
                            Text("商品の受け渡し日時を\nスムーズに決められます")
                                .font(.system(size: 17))
                                .foregroundColor(.gray)
                                .multilineTextAlignment(.center)
                        }
                        .padding(.horizontal, 16)
                    }
                }
                
                VStack(spacing: 16) {
                    NavigationLink(destination: ClassScheduleRegistrationView(), isActive: $navigateToScheduleRegistration) {
                        Button(action: {
                            navigateToScheduleRegistration = true
                        }) {
                            Text("学校にいる時間を登録する")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                                .background(Color(red: 0.33, green: 0.64, blue: 0.79))
                                .cornerRadius(25)
                        }
                    }
                    
                    NavigationLink(destination: AccountCreationView(), isActive: $navigateToAccountCreation) {
                        Button(action: {
                            navigateToAccountCreation = true
                        }) {
                            Text("今は登録しない")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                                .background(Color.white)
                                .cornerRadius(25)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 25)
                                        .stroke(Color(red: 0.33, green: 0.64, blue: 0.79), lineWidth: 0.5)
                                )
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
            }
            .navigationBarHidden(true)
            .background(Color(red: 0.96, green: 0.96, blue: 0.96).edgesIgnoringSafeArea(.all))
        }
    }
    
    //コアタイム登録
    struct ClassScheduleRegistrationView: View {
        @Environment(\.presentationMode) var presentationMode
        @EnvironmentObject private var userSettings: UserSettings
        
        @State private var schedule: [[Bool]] = Array(repeating: Array(repeating: false, count: 5), count: 6)
        @State private var selectedClassCount: Int = 0
        @State private var navigateToAccountCreation = false
        @State private var showAlert = false
        
        let daysOfWeek = ["月", "火", "水", "木", "金"]
        let periods = ["1", "2", "3", "4", "5", "6"]
        
        var body: some View {
            VStack(spacing: 0) {
                // ナビゲーションバー
                HStack {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .font(.system(size: 17, weight: .semibold))
                    }
                    Spacer()
                    Text("授業時間登録")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    Spacer()
                }
                .padding(.horizontal, 16)
                .frame(height: 44)
                .background(Color.white)
                
                // ステップインジケーター
                HStack(spacing: 0) {
                    ForEach(0..<5) { index in
                        HStack(spacing: 0) {
                            // Circle with number or checkmark
                            ZStack {
                                if index < 3 {
                                    // Completed step: Filled circle with checkmark
                                    Circle()
                                        .fill(Color(red: 0.42, green: 0.73, blue: 0.40))
                                        .frame(width: 32, height: 32)
                                        .overlay(
                                            Image(systemName: "checkmark")
                                                .font(.system(size: 14, weight: .bold))
                                                .foregroundColor(.white)
                                        )
                                } else {
                                    // Current or upcoming step: Outlined circle with number
                                    Circle()
                                        .stroke(index == 3 ? Color(red: 0.42, green: 0.73, blue: 0.40) : Color.gray.opacity(0.3), lineWidth: 2)
                                        .frame(width: 32, height: 32)
                                        .overlay(
                                            Text("\(index + 1)")
                                                .font(.system(size: 14, weight: .medium))
                                                .foregroundColor(index == 3 ? Color(red: 0.42, green: 0.73, blue: 0.40) : Color(red: 0.29, green: 0.29, blue: 0.29))
                                        )
                                }
                            }
                            
                            // Connecting line
                            if index < 4 {
                                if index < 3 {
                                    // Solid line for completed steps
                                    Rectangle()
                                        .fill(Color(red: 0.42, green: 0.73, blue: 0.40))
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 1)
                                } else {
                                    // Dotted line for upcoming steps
                                    HStack(spacing: 3) {
                                        ForEach(0..<7) { _ in
                                            Circle()
                                                .fill(Color.gray.opacity(0.3))
                                                .frame(width: 3, height: 3)
                                        }
                                    }
                                    .frame(maxWidth: .infinity)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 16)
                .frame(height: 52)
                .frame(maxWidth: .infinity)
                .background(Color.white)
                
                // メインコンテンツ
                VStack(spacing: 24) {
                    Text("授業がある時間帯をタップしてください")
                        .font(.system(size: 15))
                        .foregroundColor(.secondary)
                        .padding(.top, 20)
                    
                    // 時間割グリッド
                    VStack(spacing: 1) {
                        // 曜日ヘッダー
                        HStack(spacing: 1) {
                            Text("")
                                .frame(maxWidth: 30)
                                .background(Color(.systemBackground))
                            ForEach(daysOfWeek, id: \.self) { day in
                                Text(day)
                                    .font(.system(size: 14, weight: .bold))
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 10)
                                    .background(colorForDay(day))
                                    .foregroundColor(.white)
                            }
                        }
                        
                        // 時限と選択セル
                        ForEach(0..<6) { row in
                            HStack(spacing: 1) {
                                Text(periods[row])
                                    .font(.system(size: 14, weight: .medium))
                                    .frame(maxWidth: 30)
                                    .foregroundColor(.secondary)
                                    .background(Color(.systemBackground))
                                ForEach(0..<5) { col in
                                    ScheduleCell(
                                        isSelected: $schedule[row][col],
                                        onToggle: {
                                            updateSelectedClassCount()
                                        }
                                    )
                                }
                            }
                        }
                    }
                    .background(Color(.systemGray5))
                    .cornerRadius(8)
                    .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 1)
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 16)
                    
                    // 追加情報セクション
                    VStack(spacing: 12) {
                        HStack {
                            Text("選択した授業数:")
                                .font(.system(size: 16, weight: .medium))
                                .padding()
                                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            Spacer()
                            Text("\(selectedClassCount)")
                                .font(.system(size: 17, weight: .bold))
                                .padding()
                                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        }
                        
                        Button(action: clearSchedule) {
                            Text("選択をクリア")
                                .font(.system(size: 17, weight: .medium))
                                .foregroundColor(Color(red: 0.91, green: 0.25, blue: 0.25))
                        }
                    }
                    .padding(.vertical, 12)
                    .background(Color(.systemBackground))
                    .cornerRadius(10)
                    .shadow(color: Color.black.opacity(0.075), radius: 5, x: 0, y: 2)
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 16)
                    
                    Spacer()
                    
                    // 次へボタン
                    Button(action: handleNextButton) {
                        Text("次へ：アカウントの作成")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(Color(red: 0.33, green: 0.64, blue: 0.79))
                            .cornerRadius(25)
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 24)
                }
            }
            .navigationBarHidden(true)
            .background(Color(red: 0.96, green: 0.96, blue: 0.96).edgesIgnoringSafeArea(.all))
            .onChange(of: schedule) { _ in
                updateSelectedClassCount()
            }
            .alert(isPresented: $showAlert) {
                Alert(
                    title: Text("確認"),
                    message: Text("授業時間が選択されていません。このまま進みますか？"),
                    primaryButton: .default(Text("進む")) {
                        saveScheduleAndProceed()
                    },
                    secondaryButton: .cancel(Text("戻る"))
                )
            }
            .background(
                NavigationLink(destination: AccountCreationView(), isActive: $navigateToAccountCreation) {
                    EmptyView()
                }
            )
        }
        
        
        
        private func colorForDay(_ day: String) -> Color {
            switch day {
            case "月": return Color(red: 0.6, green: 0.4, blue: 0.7)
            case "火": return Color(red: 0.9, green: 0.3, blue: 0.3)
            case "水": return Color(red: 0.3, green: 0.7, blue: 0.9)
            case "木": return Color(red: 0.4, green: 0.8, blue: 0.4)
            case "金": return Color(red: 1.0, green: 0.7, blue: 0.0)
            default: return Color.gray
            }
        }
        
        private func updateSelectedClassCount() {
            selectedClassCount = schedule.flatMap { $0 }.filter { $0 }.count
        }
        
        private func clearSchedule() {
            schedule = Array(repeating: Array(repeating: false, count: 5), count: 6)
            updateSelectedClassCount()
        }
        
        private func handleNextButton() {
            if selectedClassCount == 0 {
                showAlert = true
            } else {
                saveScheduleAndProceed()
            }
        }
        
        private func saveScheduleAndProceed() {
            userSettings.updateSchedule(schedule: schedule)
            navigateToAccountCreation = true
        }
    }
    
    struct ScheduleCell: View {
        @Binding var isSelected: Bool
        let onToggle: () -> Void
        
        var body: some View {
            Button(action: {
                isSelected.toggle()
                onToggle()
            }) {
                Rectangle()
                    .fill(isSelected ? Color(red: 0.73, green: 0.73, blue: 0.73) : Color(.systemBackground))
                    .frame(height: 48)
                    .overlay(
                        RoundedRectangle(cornerRadius: 0)
                            .stroke(Color.gray.opacity(0.3), lineWidth: isSelected ? 2 : 0.5)
                    )
            }
        }
    }
    
    
  //アカウント制作
struct AccountCreationView: View {
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject private var userSettings: UserSettings
    @AppStorage("isLoggedIn") private var isLoggedIn: Bool = false
    
    // Form States
    @State private var email = ""
    @State private var password = ""
    @State private var isAgreedToTerms = false
    
    // UI States
    @State private var showTermsOverlay = false
    @State private var showPrivacyOverlay = false
    @State private var showCookieOverlay = false
    @State private var showGoogleLogin = false
    @State private var navigateToCompleatview = false
    @State private var showAlert = false
    @State private var errorMessage = ""
    
    private var hasInput: Bool {
        return !email.isEmpty || !password.isEmpty
    }
    
    // MARK: - Private Methods
    private func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format:"SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
    
    private func isValidPassword(_ password: String) -> Bool {
        return password.count >= 8 && password.rangeOfCharacter(from: .decimalDigits) != nil
    }
    
    private func handleRegistration() {
        isLoggedIn = true
        navigateToCompleatview = true
    }
    
    private func handleGoogleLogin() {
        if isAgreedToTerms {
            showGoogleLogin = true
        } else {
            errorMessage = "利用規約等への同意が必要です"
            showAlert = true
        }
    }
    
    @ViewBuilder
    private var policyOverlay: some View {
        Group {
            if showTermsOverlay {
                PolicyOverlayView(
                    isPresented: $showTermsOverlay,
                    title: "利用規約",
                    content: PolicyContent.termsOfService
                )
            } else if showPrivacyOverlay {
                PolicyOverlayView(
                    isPresented: $showPrivacyOverlay,
                    title: "プライバシーポリシー",
                    content: PolicyContent.privacyPolicy
                )
            } else if showCookieOverlay {
                PolicyOverlayView(
                    isPresented: $showCookieOverlay,
                    title: "Cookieポリシー",
                    content: PolicyContent.cookiePolicy
                )
            }
        }
        .transition(.move(edge: .bottom))
        .animation(.spring())
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // ナビゲーションバー
            HStack {
                Button(action: {
                    presentationMode.wrappedValue.dismiss()
                }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .font(.system(size: 17, weight: .semibold))
                }
                Spacer()
                Text("アカウント作成")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(height: 44)
            .background(Color.white)
            
            // ステップインジケーター
            HStack(spacing: 0) {
                ForEach(0..<5) { index in
                    HStack(spacing: 0) {
                        // Circle with number or checkmark
                        ZStack {
                            if index < 4 {
                                // Completed step: Filled circle with checkmark
                                Circle()
                                    .fill(Color(red: 0.42, green: 0.73, blue: 0.40))
                                    .frame(width: 32, height: 32)
                                    .overlay(
                                        Image(systemName: "checkmark")
                                            .font(.system(size: 14, weight: .bold))
                                            .foregroundColor(.white)
                                    )
                            } else {
                                // Current or upcoming step: Outlined circle with number
                                Circle()
                                    .stroke(index == 4 ? Color(red: 0.42, green: 0.73, blue: 0.40) : Color.gray.opacity(0.3), lineWidth: 2)
                                    .frame(width: 32, height: 32)
                                    .overlay(
                                        Text("\(index + 1)")
                                            .font(.system(size: 14, weight: .medium))
                                            .foregroundColor(index == 4 ? Color(red: 0.42, green: 0.73, blue: 0.40) : Color(red: 0.29, green: 0.29, blue: 0.29))
                                    )
                            }
                        }
                        
                        // Connecting line
                        if index < 4 {
                            if index < 4 {
                                // Solid line for completed steps
                                Rectangle()
                                    .fill(Color(red: 0.42, green: 0.73, blue: 0.40))
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 1)
                            } else {
                                // Dotted line for upcoming steps
                                HStack(spacing: 3) {
                                    ForEach(0..<7) { _ in
                                        Circle()
                                            .fill(Color.gray.opacity(0.3))
                                            .frame(width: 3, height: 3)
                                    }
                                }
                                .frame(maxWidth: .infinity)
                            }
                        }
                    }
                }
            }
            .padding(.horizontal, 16)
            .frame(height: 52)
            .frame(maxWidth: .infinity)
            .background(Color.white)
            
            ScrollView {
                VStack(spacing: 24) {
                    // ロゴ
                    Image("logo_new")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 55)
                        .padding(.bottom, 24)
                    
                    // メールアドレス入力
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
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 16)
                    
                    // パスワード入力
                    VStack(alignment: .leading, spacing: 8) {
                        Text("パスワード")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        Text("半角数字のみ・8文字以上")
                            .font(.system(size: 14))
                            .foregroundColor(Color.gray.opacity(0.5))
                        PasswordField(password: $password)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 16)
                    
                    // 利用規約同意
                    HStack(alignment: .center, spacing: 8) {
                        Image(systemName: isAgreedToTerms ? "checkmark.square.fill" : "square")
                            .foregroundColor(isAgreedToTerms ? Color(red: 0.33, green: 0.64, blue: 0.79) : .gray)
                            .onTapGesture {
                                isAgreedToTerms.toggle()
                            }
                        
                        PolicyLinksView(
                            showTerms: $showTermsOverlay,
                            showPrivacy: $showPrivacyOverlay,
                            showCookie: $showCookieOverlay
                        )
                    }
                    .padding(.horizontal, 16)
                    
                    // 登録ボタン群
                    VStack(spacing: 16) {
                        Button(action: {
                            if !isAgreedToTerms {
                                errorMessage = "利用規約等への同意が必要です"
                                showAlert = true
                                return
                            }
                            
                            if email.isEmpty {
                                errorMessage = "メールアドレスを入力してください"
                                showAlert = true
                                return
                            }
                            
                            if !isValidEmail(email) {
                                errorMessage = "有効なメールアドレスを入力してください"
                                showAlert = true
                                return
                            }
                            
                            if password.isEmpty {
                                errorMessage = "パスワードを入力してください"
                                showAlert = true
                                return
                            }
                            
                            if !isValidPassword(password) {
                                errorMessage = "パスワードは8文字以上で、数字を含める必要があります"
                                showAlert = true
                                return
                            }
                            
                            handleRegistration()
                        }) {
                            HStack {
                                Image(systemName: "envelope")
                                Text("メールアドレスで登録")
                                    .font(.system(size: 17, weight: .semibold))
                            }
                            .frame(maxWidth: .infinity)
                            .frame(height: 44)
                            .background(hasInput ?
                                Color(red: 0.29, green: 0.29, blue: 0.29) :
                                Color(red: 0.73, green: 0.73, blue: 0.73))
                            .foregroundColor(.white)
                            .cornerRadius(25)
                        }
                        
                        DividerWithText(text: "または")
                        
                        Button(action: handleGoogleLogin) {
                            HStack {
                                Image("google_icon")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 24, height: 24)
                                
                                Text("Googleで登録")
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
                    }
                    .padding(.horizontal, 16)
                }
                .padding(.vertical, 24)
            }
        }
        .background(Color.white)
        .navigationBarHidden(true)
        .sheet(isPresented: $showGoogleLogin) {
            SafariView(url: URL(string: "https://accounts.google.com/signin")!)
        }
        .overlay(policyOverlay)
        .alert(isPresented: $showAlert) {
            Alert(
                title: Text("入力エラー"),
                message: Text(errorMessage),
                dismissButton: .default(Text("OK"))
            )
        }
        .background(
            NavigationLink(destination: CompleatView(), isActive: $navigateToCompleatview) {
                EmptyView()
            }
        )
    }
}

struct PolicyLinksView: View {
    @Binding var showTerms: Bool
    @Binding var showPrivacy: Bool
    @Binding var showCookie: Bool
    
    var body: some View {
        HStack(spacing: 0) {
            PolicyLinkText(text: "利用規約", action: { showTerms = true })
            Text("、")
                .font(.system(size: 12))
            PolicyLinkText(text: "プライバシーポリシー", action: { showPrivacy = true })
            Text("、")
                .font(.system(size: 12))
            PolicyLinkText(text: "cookieポリシー", action: { showCookie = true })
            Text("に同意する")
                .font(.system(size: 12))
        }
    }
}

struct PolicyOverlayView: View {
    @Binding var isPresented: Bool
    let title: String
    let content: String
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.4)
                .edgesIgnoringSafeArea(.all)
                .onTapGesture {
                    isPresented = false
                }
            
            VStack(spacing: 0) {
                HStack {
                    Text(title)
                        .font(.system(size: 17, weight: .semibold))
                    Spacer()
                    Button(action: {
                        isPresented = false
                    }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.gray)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                
                ScrollView {
                    Text(content)
                        .padding(16)
                }
            }
            .background(Color.white)
            .cornerRadius(10)
            .padding(20)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

struct PolicyLinkText: View {
    let text: String
    let action: () -> Void
    
    var body: some View {
        Text(text)
            .font(.system(size: 12).weight(.semibold))
            .foregroundColor(Color(red: 0.91, green: 0.25, blue: 0.25))
            .underline()
            .onTapGesture(perform: action)
    }
}
    
    //登録完了画面
struct CompleatView: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage("isLoggedIn") private var isLoggedIn: Bool = false
    @State private var opacity: Double = 0.0  // 初期値を0に変更
    @State private var scale: CGFloat = 0.8   // スケールアニメーション用
    @EnvironmentObject private var userSettings: UserSettings
    @EnvironmentObject private var productStateManager: ProductStateManager
    
    var body: some View {
        ZStack {
            Color.white
                .edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 24) {
                Spacer()
                
                Image("compleat")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(maxWidth: UIScreen.main.bounds.width * 0.7)
                
                Text("登録が完了しました！")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                
                ZStack {
                    Circle()
                        .fill(Color(red: 0.33, green: 0.64, blue: 0.79))
                        .frame(width: 60, height: 60)
                    
                    Image(systemName: "checkmark")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundColor(.white)
                }
                
                Spacer()
            }
            .opacity(opacity)
            .scaleEffect(scale)
        }
        .navigationBarHidden(true)
        .onAppear {
            // 表示アニメーション
            withAnimation(.easeOut(duration: 0.5)) {
                opacity = 1.0
                scale = 1.0
            }
            
            // メイン画面への遷移を遅延
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                // フェードアウトアニメーション
                withAnimation(.easeIn(duration: 0.3)) {
                    opacity = 0.0
                    scale = 0.8
                }
                
                // フェードアウト後にメイン画面へ遷移
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                    if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                       let window = windowScene.windows.first {
                        isLoggedIn = true
                        let mainTabView = MainTabView()
                            .environmentObject(userSettings)
                            .environmentObject(productStateManager)
                        
                        withAnimation(.easeOut(duration: 0.3)) {
                            window.rootViewController = UIHostingController(rootView: mainTabView)
                        }
                    }
                }
            }
        }
    }
}
