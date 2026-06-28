import SwiftUI
import AVFoundation

enum ProductListTab {
    case listed, purchased, liked
}

// 共通のカスタムBackButtonコンポーネント
struct CustomBackButton: View {
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
            }
        }
    }
}

//各セクション
struct ProductListView: View {
    let type: ProductListTab
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var productStateManager: ProductStateManager
    @EnvironmentObject private var userSettings: UserSettings
    @EnvironmentObject private var likeState: LikeStateManager
    
    var title: String {
        switch type {
        case .listed: return "出品した商品"
        case .purchased: return "購入した商品"
        case .liked: return "いいねした商品"
        }
    }
    
    var products: [Product] {
        switch type {
        case .listed:
            return productStateManager.getAllProducts().filter {
                $0.sellerName == userSettings.profile?.nickname
            }
        case .purchased:
            return productStateManager.getAllProducts().filter {
                productStateManager.soldProducts.contains($0.id)
            }
        case .liked:
            return productStateManager.getAllProducts().filter {
                likeState.isLiked(productId: $0.id)
            }
        }
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Header
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .font(.system(size: 17, weight: .bold))
                           
                    }
                    
                    Spacer()
                    
                    Text(title)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    
                    Spacer()
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 16)
                .frame(height: 60)
                .background(Color.white)
                
                if products.isEmpty {
                    EmptyStateView(for: type)
                        .frame(maxHeight: .infinity)
                } else {
                    ScrollView {
                        ProductsGridView(products: products)
                            .padding(.top, 16)
                    }
                }
            }
            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
            .navigationBarHidden(true)
        }
    }
}

struct ImagePickerOverlay: View {
    var onCameraTap: () -> Void
    var onLibraryTap: () -> Void
    @Binding var isShowing: Bool
    
    var body: some View {
        Group {
            if isShowing {
                Color.black.opacity(0.5)
                    .edgesIgnoringSafeArea(.all)
                    .onTapGesture {
                        isShowing = false
                    }
                
                VStack {
                    Spacer()
                    VStack(spacing: 0) {
                        Button(action: onCameraTap) {
                            HStack {
                                Image(systemName: "camera")
                                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                Text("写真を撮る")
                                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                Spacer()
                            }
                            .padding()
                            .background(Color.white)
                        }
                        
                        
                        
                        Button(action: onLibraryTap) {
                            HStack {
                                Image(systemName: "photo.on.rectangle")
                                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                Text("ライブラリから選択")
                                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                Spacer()
                            }
                            .padding()
                            .background(Color.white)
                        }
                    }
                    .cornerRadius(12)
                    .padding()
                }
                .transition(.opacity)
            }
        }
    }
}

struct MypageView: View {
    let isVisible: Bool
    @EnvironmentObject private var productStateManager: ProductStateManager
    @EnvironmentObject private var userSettings: UserSettings
    @StateObject private var likeState = LikeStateManager()
    @State private var showImagePicker = false
    @State private var showCamera = false
    @State private var showImagePickerOptions = false
    @State private var showScheduleEditor = false
    @State private var showPersonalInfoSettings = false
    @State private var selectedProfileImage: UIImage?
    @State private var showLogoutAlert = false
    @AppStorage("isLoggedIn") private var isLoggedIn: Bool = false
    @State private var selectedTab: ProductListTab = .listed
    @State private var showCameraAccessAlert = false
    @State private var showProductList = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Custom Header
                HStack {
                    Text("マイページ")
                        .font(.system(size: 21, weight: .semibold))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                }
                .frame(height: 60)
                .frame(maxWidth: .infinity)
                .background(Color.white)
                
                ScrollView {
                    VStack(spacing: 0) {
                        // Profile Section
                        VStack(spacing: 16) {
                            ProfileImageButton(
                                imageData: userSettings.profile?.profileImage,
                                action: {
                                    showImagePickerOptions = true
                                }
                            )
                            
                            VStack(spacing: 4) {
                                Text(userSettings.profile?.nickname ?? "ゲスト")
                                    .font(.system(size: 17, weight: .semibold))
                                if let university = userSettings.profile?.university,
                                   let faculty = userSettings.profile?.faculty {
                                    Text("\(university)/\(faculty)")
                                        .font(.system(size: 12))
                                        .foregroundColor(.gray)
                                }
                            }
                        }
                        .padding(.vertical, 24)
                        .frame(maxWidth: .infinity)
                        .background(Color.white)
                        
                        // Action Buttons
                        HStack(spacing: 0) {
                            ActionButton(
                                image: "camera",
                                title: "出品した商品",
                                action: {
                                    selectedTab = .listed
                                    showProductList = true
                                }
                            )
                            
                            Divider()
                            
                            ActionButton(
                                image: "cart",
                                title: "購入履歴",
                                action: {
                                    selectedTab = .purchased
                                    showProductList = true
                                }
                            )
                            
                            Divider()
                            
                            ActionButton(
                                image: "heart",
                                title: "いいねした商品",
                                action: {
                                    selectedTab = .liked
                                    showProductList = true
                                }
                            )
                            
                            Divider()
                            
                            ActionButton(
                                image: "calendar",
                                title: "授業時間設定",
                                action: { showScheduleEditor = true }
                            )
                        }
                        .background(Color.white)
                        

                        
                        // Settings Section
                        VStack(spacing: 0) {
                            SectionHeader(title: "設定")
                            
                            NavigationLink(destination: ProfileSettingsView()) {
                                SettingsRow(icon: "person.circle", title: "プロフィール設定")
                            }
                            
                            NavigationLink(destination: PersonalInfoSettingsView()) {
                                SettingsRow(icon: "gearshape", title: "個人情報設定")
                            }
                            
                            NavigationLink(destination: NotificationSettingsView()) {
                                SettingsRow(icon: "bell", title: "通知設定")
                            }
                        }
                        .padding(.top, 24)
                        
                        // Service Section
                        VStack(spacing: 0) {
                            SectionHeader(title: "サービス")
                            
                            NavigationLink(destination: HelpView()) {
                                SettingsRow(icon: "questionmark.circle", title: "ヘルプ・お問い合わせ")
                            }
                            
                            NavigationLink(destination: GuideView()) {
                                SettingsRow(icon: "book", title: "簡単ガイド")
                            }
                            
                            NavigationLink(destination: RulesView()) {
                                SettingsRow(icon: "exclamationmark.triangle", title: "出品禁止・出品ルール")
                            }
                            
                            NavigationLink(destination: TermsView()) {
                                SettingsRow(icon: "doc.text", title: "利用規約")
                            }
                            NavigationLink(destination: PrivacyView()) {
                                SettingsRow(icon: "doc.text", title: "プライバシーポリシー")
                            }
                            NavigationLink(destination: CookieView()) {
                                SettingsRow(icon: "doc.text", title: "Cookieポリシー")
                            }
                        }
                        .padding(.top, 24)
                        
                        // Logout Button
                        Button(action: { showLogoutAlert = true }) {
                            Text("ログアウト")
                                .foregroundColor(Color(red: 0.91, green: 0.25, blue: 0.25))
                                .frame(maxWidth: .infinity)
                                .frame(height: 44)
                                .background(Color.white)
                        }
                        .padding(.top, 24)
                    }
                }
                .background(Color(red: 0.96, green: 0.96, blue: 0.96))
            }
            .sheet(isPresented: $showProductList) {
                ProductListView(type: selectedTab)
                    .environmentObject(productStateManager)
                    .environmentObject(userSettings)
                    .environmentObject(likeState)
            }
            .sheet(isPresented: $showCamera) {
                ImagePicker(image: $selectedProfileImage, sourceType: .camera)
                    .environmentObject(userSettings)
            }
            .sheet(isPresented: $showImagePicker) {
                ImagePicker(image: $selectedProfileImage, sourceType: .photoLibrary)
                    .environmentObject(userSettings)
            }
            .sheet(isPresented: $showScheduleEditor) {
                NavigationView {
                    ScheduleEditorView(schedule: userSettings.profile?.scheduleData ?? [[Bool]]())
                        .environmentObject(userSettings)
                }
            }
            .alert(isPresented: $showCameraAccessAlert) {
                Alert(
                    title: Text("カメラへのアクセスが必要です"),
                    message: Text("設定アプリからカメラへのアクセスを許可してください。"),
                    primaryButton: .default(Text("設定を開く"), action: openSettings),
                    secondaryButton: .cancel()
                )
            }
            .alert(isPresented: $showLogoutAlert) {
                Alert(
                    title: Text("ログアウト"),
                    message: Text("本当にログアウトしますか？"),
                    primaryButton: .destructive(Text("ログアウト")) {
                        isLoggedIn = false
                        userSettings.clearProfile()
                    },
                    secondaryButton: .cancel(Text("キャンセル"))
                )
            }
            .overlay(
                ImagePickerOverlay(
                    onCameraTap: { checkCameraAccess() },
                    onLibraryTap: { showImagePicker = true },
                    isShowing: $showImagePickerOptions
                )
                .animation(.easeInOut)
            )
            .onChange(of: selectedProfileImage) { newImage in
                if let image = newImage,
                   let imageData = image.jpegData(compressionQuality: 0.8) {
                    userSettings.updateProfile(
                        nickname: userSettings.profile?.nickname ?? "",
                        gender: userSettings.profile?.gender,
                        image: imageData
                    )
                }
            }
        }
    }
    
    private func checkCameraAccess() {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            showCamera = true
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { granted in
                DispatchQueue.main.async {
                    if granted {
                        showCamera = true
                    } else {
                        showCameraAccessAlert = true
                    }
                }
            }
        default:
            showCameraAccessAlert = true
        }
    }
    
    private func openSettings() {
        if let settingsUrl = URL(string: UIApplication.openSettingsURLString) {
            UIApplication.shared.open(settingsUrl)
        }
    }
    
    private func getListedProductsCount() -> Int {
        productStateManager.getAllProducts().filter {
            $0.sellerName == userSettings.profile?.nickname
        }.count
    }
    
    private func getPurchasedProductsCount() -> Int {
        productStateManager.soldProducts.count
    }
    
    private func getLikedProductsCount() -> Int {
        likeState.likedProducts.count
    }
    
    private func getProductsForSelectedTab() -> [Product]? {
        switch selectedTab {
        case .listed:
            return productStateManager.getAllProducts().filter {
                $0.sellerName == userSettings.profile?.nickname
            }
        case .purchased:
            return productStateManager.getAllProducts().filter {
                productStateManager.soldProducts.contains($0.id)
            }
        case .liked:
            return productStateManager.getAllProducts().filter {
                likeState.likedProducts.contains($0.id)
            }
        }
    }
}

// Supporting Views
struct ProfileImageButton: View {
    let imageData: Data?
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            ZStack(alignment: .bottomTrailing) {
                if let imageData = imageData,
                   let uiImage = UIImage(data: imageData) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 80, height: 80)
                        .clipShape(Circle())
                        .overlay(
                            Circle()
                                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                        )
                } else {
                    Circle()
                        .fill(Color(red: 0.73, green: 0.73, blue: 0.73))
                        .frame(width: 80, height: 80)
                        .overlay(
                            Image("profile_icon")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 48)
                                .foregroundColor(.white)
                        )
                }
                
                Image(systemName: "camera.fill")
                    .foregroundColor(.white)
                    .padding(8)
                    .background(Color(red: 0.33, green: 0.64, blue: 0.79))
                    .clipShape(Circle())
                    .offset(x: 4, y: 4)
            }
        }
    }
}

struct ActionButton: View {
    let image: String
    let title: String
    var isSelected: Bool = false
    var action: (() -> Void)? = nil
    
    var body: some View {
        Button(action: { action?() }) {
            VStack(spacing: 4) {
                Image(systemName: image)
                    .font(.system(size: 24))
                    .foregroundColor(isSelected ? Color(red: 0.33, green: 0.64, blue: 0.79) : .gray)
                
                Text(title)
                    .font(.system(size: 12))
                    .foregroundColor(isSelected ? Color(red: 0.33, green: 0.64, blue: 0.79) : .gray)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.bottom, 16)
        .padding(.vertical,8)
        
    }
}

struct ProductsGridView: View {
    let products: [Product]
    let columns = [
        GridItem(.flexible(), spacing: 8),
        GridItem(.flexible(), spacing: 8)
    ]
    
    var body: some View {
        LazyVGrid(columns: columns, spacing: 8) {
            ForEach(products) { product in
                NavigationLink(
                    destination: ProductDetailView(
                        product: product,
                        isLiked: false
                    )
                ) {
                    ProductGridItem(product: product)
                }
            }
        }
        .padding(.horizontal, 16)
    }
}

struct ProductGridItem: View {
    let product: Product
    @EnvironmentObject var productStateManager: ProductStateManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .topLeading) {
                if let image = product.getUIImage(at: 0) {
                    Image(uiImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(height: 180)
                        .clipped()
                }
                
                if product.isSoldOut || productStateManager.isSold(productId: product.id) {
                    SoldBadgeView()
                }
            }
            .cornerRadius(8)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(product.title)
                    .font(.system(size: 14))
                    .foregroundColor(.primary)
                    .lineLimit(2)
                
                Text("¥\(product.price)")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.primary)
            }
            .padding(.horizontal, 8)
            .padding(.bottom, 8)
        }
        .background(Color.white)
        .cornerRadius(8)
        .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 2)
    }
}

struct EmptyStateView: View {
    let tab: ProductListTab
    
    init(for tab: ProductListTab) { 
            self.tab = tab
        }
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: tab == .listed ? "camera" : (tab == .purchased ? "cart" : "heart"))
                .font(.system(size: 80))
                .foregroundColor(.gray)
            
            Text(getMessage())
                .font(.system(size: 14))
                .foregroundColor(.gray)
        }
    }
  
    private func getMessage() -> String {
            switch tab {
            case .listed:
                return "出品した商品はありません"
            case .purchased:
                return "購入した商品はありません"
            case .liked:
                return "いいねした商品はありません"
            }
        }
    }

struct ScheduleEditorView: View {
    let schedule: [[Bool]]
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var userSettings: UserSettings
    @State private var currentSchedule: [[Bool]]
    @State private var selectedClassCount: Int = 0
    
    init(schedule: [[Bool]]) {
        self.schedule = schedule
        _currentSchedule = State(initialValue: schedule)
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .font(.system(size: 17, weight: .semibold))
                }
                Spacer()
                Text("授業時間設定")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(height: 60)
            .background(Color.white)
            
            ScrollView {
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
                            ForEach(["月", "火", "水", "木", "金"], id: \.self) { day in
                                Text(day)
                                    .font(.system(size: 14, weight: .bold))
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 10)
                                    .background(colorForDay(day))
                                    .foregroundColor(.white)
                            }
                        }
                        
                        // Schedule grid
                        ForEach(0..<6) { row in
                            HStack(spacing: 1) {
                                Text("\(row + 1)")
                                    .font(.system(size: 14, weight: .medium))
                                    .frame(maxWidth: 30)
                                    .foregroundColor(.secondary)
                                    .background(Color(.systemBackground))
                                
                                ForEach(0..<5) { col in
                                    Button(action: {
                                        currentSchedule[row][col].toggle()
                                        updateSelectedClassCount()
                                    }) {
                                        Rectangle()
                                            .fill(currentSchedule[row][col] ? Color(red: 0.73, green: 0.73, blue: 0.73) : Color(.systemBackground))
                                            .frame(height: 48)
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 0)
                                                    .stroke(Color.gray.opacity(0.3), lineWidth: currentSchedule[row][col] ? 2 : 0.5)
                                            )
                                    }
                                }
                            }
                        }
                    }
                    .background(Color(.systemGray5))
                    .cornerRadius(8)
                    .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 2)
                    .padding(.horizontal, 16)
                    
                    // 選択情報セクション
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
                    .padding(.horizontal, 16)
                }
            }
            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
            
            // 保存ボタン
            Button(action: {
                userSettings.updateSchedule(schedule: currentSchedule)
                dismiss()
            }) {
                Text("保存する")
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
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        .navigationBarHidden(true)
        .onAppear {
            updateSelectedClassCount()
        }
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
    
    private func clearSchedule() {
        currentSchedule = Array(repeating: Array(repeating: false, count: 5), count: 6)
        updateSelectedClassCount()
    }
    
    private func updateSelectedClassCount() {
        selectedClassCount = currentSchedule.flatMap { $0 }.filter { $0 }.count
    }
}

    struct ScheduleGrid: View {
        @Binding var schedule: [[Bool]]
        let daysOfWeek = ["月", "火", "水", "木", "金"]
        let periods = ["1", "2", "3", "4", "5", "6"]
        
        var body: some View {
            VStack(spacing: 1) {
                // Days header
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
                
                // Schedule grid
                ForEach(0..<6) { row in
                    HStack(spacing: 1) {
                        Text(periods[row])
                            .font(.system(size: 14, weight: .medium))
                            .frame(maxWidth: 30)
                            .foregroundColor(.secondary)
                            .background(Color(.systemBackground))
                        
                        ForEach(0..<5) { col in
                            Button(action: {
                                schedule[row][col].toggle()
                            }) {
                                Rectangle()
                                    .fill(schedule[row][col] ? Color(red: 0.73, green: 0.73, blue: 0.73) : Color(.systemBackground))
                                    .frame(height: 48)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 0)
                                            .stroke(Color.gray.opacity(0.3), lineWidth: schedule[row][col] ? 2 : 0.5)
                                    )
                            }
                        }
                    }
                }
            }
            .background(Color(.systemGray5))
            .cornerRadius(8)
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
    }

   

    struct SectionHeader: View {
        let title: String
        
        var body: some View {
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 16)
                .padding(.bottom, 8)
        }
    }

    struct SettingsRow: View {
        let icon: String
        let title: String
        
        var body: some View {
            HStack {
                Image(systemName: icon)
                    .font(.system(size: 21))
                    .foregroundColor(.gray)
                    .frame(width: 24, height: 24)
                
                Text(title)
                    .font(.system(size: 14))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14))
                    .foregroundColor(Color(red: 0.85, green: 0.85, blue: 0.85))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 16)
            .frame(height: 44)
            .background(Color.white)
        }
    }

struct ProfileSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var userSettings: UserSettings
    @State private var showImagePicker = false
    @State private var showCamera = false
    @State private var showImagePickerOptions = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    
    // Profile states
    @State private var nickname: String = ""
    @State private var selectedGender: GenderOption?
    @State private var profileImage: UIImage?
    
    var body: some View {
        VStack(spacing: 0) {
            // カスタムナビゲーションバー
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .font(.system(size: 17))
                }
                Spacer()
                Text("プロフィール設定")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(height: 60)
            .background(Color.white)
            
            ScrollView {
                VStack(spacing: 24) {
                    // プロフィール画像セクション
                    Button(action: {
                        showImagePickerOptions = true
                    }) {
                        ZStack {
                            if let profileData = userSettings.profile?.profileImage,
                               let uiImage = UIImage(data: profileData) {
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 120, height: 120)
                                    .clipShape(Circle())
                                    .overlay(
                                        Circle()
                                            .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                                    )
                            } else {
                                Circle()
                                    .fill(Color(red: 0.85, green: 0.71, blue: 1.0))
                                    .frame(width: 120, height: 120)
                                    .overlay(
                                        Image("profile_icon")
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: 70)
                                            .foregroundColor(.white)
                                    )
                            }
                            
                            // カメラアイコン
                            Image(systemName: "camera.fill")
                                .foregroundColor(.white)
                                .padding(8)
                                .background(Color(red: 0.33, green: 0.64, blue: 0.79))
                                .clipShape(Circle())
                                .offset(x: 40, y: 40)
                        }
                    }
                    .padding(.top, 24)
                    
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
                    .padding(.horizontal, 16)
                    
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
                    .padding(.horizontal, 16)
                }
            }
            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
            
            // 保存ボタン
            Button(action: saveProfile) {
                Text("保存する")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .background(Color(red: 0.33, green: 0.64, blue: 0.79))
                    .cornerRadius(25)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 16)
            }
            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        }
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        .navigationBarHidden(true)
        .onAppear(perform: loadCurrentProfile)
        .overlay(
            ImagePickerOverlay(
                onCameraTap: {
                    checkCameraAccess()
                    showImagePickerOptions = false
                },
                onLibraryTap: {
                    showImagePicker = true
                    showImagePickerOptions = false
                },
                isShowing: $showImagePickerOptions
            )
        )
        .sheet(isPresented: $showCamera) {
            ImagePicker(image: $profileImage, sourceType: .camera)
                .environmentObject(userSettings)
        }
        .sheet(isPresented: $showImagePicker) {
            ImagePicker(image: $profileImage, sourceType: .photoLibrary)
                .environmentObject(userSettings)
        }
        .alert(isPresented: $showAlert) {
            Alert(title: Text("エラー"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
        }
    }
    
    private func loadCurrentProfile() {
        if let profile = userSettings.profile {
            nickname = profile.nickname
            selectedGender = GenderOption(rawValue: profile.gender ?? "unspecified")
            if let imageData = profile.profileImage,
               let image = UIImage(data: imageData) {
                profileImage = image
            }
        }
    }
    
    private func checkCameraAccess() {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            showCamera = true
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { granted in
                DispatchQueue.main.async {
                    if granted {
                        showCamera = true
                    } else {
                        alertMessage = "カメラへのアクセスが許可されていません"
                        showAlert = true
                    }
                }
            }
        default:
            alertMessage = "設定アプリからカメラへのアクセスを許可してください"
            showAlert = true
        }
    }
    
    private func saveProfile() {
        var imageData: Data?
        if let image = profileImage {
            imageData = image.jpegData(compressionQuality: 0.8)
        }
        
        userSettings.updateProfile(
            nickname: nickname,
            gender: selectedGender?.rawValue,
            image: imageData
        )
        
        dismiss()
    }
}

struct PersonalInfoSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var userSettings: UserSettings
    @State private var showEmailPasswordSettings = false
    
    var body: some View {
        VStack(spacing: 0) {
            // カスタムナビゲーションバー
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .font(.system(size: 17))
                }
                Spacer()
                Text("個人情報設定")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(height: 60)
            .background(Color.white)
            
            ScrollView {
                VStack(spacing: 24) {
                    // 学校情報セクション
                    VStack(alignment: .leading, spacing: 0) {
                        Text("学校情報")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                        
                        NavigationLink(destination: Schoolinfoview2()) {
                            HStack {
                                Text(userSettings.profile?.university ?? "未設定")
                                    .font(.system(size: 17))
                                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                            }
                            .padding(.horizontal, 16)
                            .frame(height: 44)
                            .background(Color.white)
                        }
                    }
                    
                    // 本人情報セクション
                    VStack(alignment: .leading, spacing: 0) {
                        Text("本人情報")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                        
                        NavigationLink(destination: GraduationYearInputView2()) {
                            HStack {
                                Text("学年設定")
                                    .font(.system(size: 17))
                                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                            }
                            .padding(.horizontal, 16)
                            .frame(height: 44)
                            .background(Color.white)
                        }
                        
                        Divider()
                            .padding(.leading, 16)
                        
                        NavigationLink(destination: ScheduleEditorView(schedule: userSettings.profile?.scheduleData ?? [[Bool]]())) {
                            HStack {
                                Text("授業時間設定")
                                    .font(.system(size: 17))
                                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                            }
                            .padding(.horizontal, 16)
                            .frame(height: 44)
                            .background(Color.white)
                        }
                    }
                    
                    // アカウントセクション
                    VStack(alignment: .leading, spacing: 0) {
                        Text("アカウント")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                        
                        NavigationLink(destination: EmailPasswordSettingsView()) {
                            HStack {
                                Text("メール・パスワード")
                                    .font(.system(size: 17))
                                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                            }
                            .padding(.horizontal, 16)
                            .frame(height: 44)
                            .background(Color.white)
                        }
                    }
                }
            }
            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        }
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        .navigationBarHidden(true)
    }
}

struct Schoolinfoview2: View {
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
                
                // 更新ボタン（学部選択後のみ表示）
                if selectedFaculty != nil {
                    Button(action: {
                        saveSchoolInfo()
                        showingConfirmation = true
                    }) {
                        Text("更新する")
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
                Color.black.opacity(0.4)
                    .edgesIgnoringSafeArea(.all)
                    .onTapGesture {
                        showingConfirmation = false
                    }
                
                VStack(spacing: 0) {
                    VStack(spacing: 16) {
                        Image("students_icon")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 60, height: 60)
                        
                        Text("この内容で更新しますか？")
                            .font(.system(size: 17))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .fontWeight(.semibold)
                    }
                    .padding(.top, 24)
                    .padding(.bottom, 16)
                    
                    VStack(alignment: .leading, spacing: 16) {
                        InfoRow(label: "大学", value: selectedUniversity?.name ?? "")
                        InfoRow(label: "学部", value: selectedFaculty?.name ?? "")
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 24)
                    
                    Divider()
                    
                    HStack {
                        Button(action: {
                            showingConfirmation = false
                        }) {
                            Text("キャンセル")
                                .frame(maxWidth: .infinity, maxHeight: 44)
                                .foregroundColor(.gray)
                        }
                        
                        Button(action: {
                            saveSchoolInfo()
                            presentationMode.wrappedValue.dismiss()
                        }) {
                            Text("更新する")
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
                .transition(.opacity)
            }
        }
        .navigationBarHidden(true)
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
            return
        }
        
        userSettings.updateSchoolInfo(
            university: university,
            faculty: faculty,
            department: nil
        )
    }
}

struct GraduationYearInputView2: View {
    @EnvironmentObject private var userSettings: UserSettings
    @State private var selectedYear: Int = 2025
    @State private var selectedMonth: Int = 3
    @State private var showYearPicker = false
    @State private var showMonthPicker = false
    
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
            .frame(height: 60)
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
            
            // 更新ボタン
            Button(action: {
                saveGraduation()
                presentationMode.wrappedValue.dismiss()
            }) {
                Text("更新する")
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
        .navigationBarHidden(true)
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        .sheet(isPresented: $showYearPicker) {
            PickerView(selection: $selectedYear, data: years, label: "年")
        }
        .sheet(isPresented: $showMonthPicker) {
            PickerView(selection: $selectedMonth, data: months, label: "月")
        }
        .onAppear {
            if let profile = userSettings.profile {
                selectedYear = profile.graduationYear
                selectedMonth = profile.graduationMonth
            }
        }
    }
}



struct EmailPasswordSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var userSettings: UserSettings
    @State private var currentPassword = ""
    @State private var newPassword = ""
    @State private var confirmPassword = ""
    @State private var showCurrentPassword = false
    @State private var showNewPassword = false
    @State private var showConfirmPassword = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    
    var body: some View {
        VStack(spacing: 0) {
            // ナビゲーションバー
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .font(.system(size: 17))
                }
                Spacer()
                Text("メール・パスワード")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(height: 44)
            .background(Color.white)
            
            ScrollView {
                VStack(spacing: 24) {
                    // メールアドレス
                    VStack(alignment: .leading, spacing: 8) {
                        Text("メールアドレス")
                            .font(.system(size: 14))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        
                        Text("sample@email.com")  // ここは実際のメールアドレスに置き換えてください
                            .font(.system(size: 17))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                            .cornerRadius(8)
                    }
                    .padding(.horizontal, 16)
                    
                    // 現在のパスワード
                    VStack(alignment: .leading, spacing: 8) {
                        Text("現在のパスワード")
                            .font(.system(size: 14))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        
                        HStack {
                            if showCurrentPassword {
                                TextField("パスワードを入力", text: $currentPassword)
                                    .font(.system(size: 17))
                                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            } else {
                                SecureField("パスワードを入力", text: $currentPassword)
                                    .font(.system(size: 17))
                                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            }
                            
                            Button(action: {
                                showCurrentPassword.toggle()
                            }) {
                                Image(systemName: showCurrentPassword ? "eye.fill" : "eye.slash.fill")
                                    .foregroundColor(.gray)
                            }
                        }
                        .padding()
                        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                        .cornerRadius(8)
                    }
                    .padding(.horizontal, 16)
                    
                    // 新しいパスワード
                    VStack(alignment: .leading, spacing: 8) {
                        Text("新しいパスワード")
                            .font(.system(size: 14))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        
                        Text("半角数字のみ・8文字以上")
                            .font(.system(size: 12))
                            .foregroundColor(.gray)
                        
                        HStack {
                            if showNewPassword {
                                TextField("パスワードを入力", text: $newPassword)
                                    .font(.system(size: 17))
                                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            } else {
                                SecureField("パスワードを入力", text: $newPassword)
                                    .font(.system(size: 17))
                                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            }
                            
                            Button(action: {
                                showNewPassword.toggle()
                            }) {
                                Image(systemName: showNewPassword ? "eye.fill" : "eye.slash.fill")
                                    .foregroundColor(.gray)
                            }
                        }
                        .padding()
                        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                        .cornerRadius(8)
                    }
                    .padding(.horizontal, 16)
                    
                    // パスワード確認
                    VStack(alignment: .leading, spacing: 8) {
                        Text("新しいパスワード（確認）")
                            .font(.system(size: 14))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        
                        Text("半角数字のみ・8文字以上")
                            .font(.system(size: 12))
                            .foregroundColor(.gray)
                        
                        HStack {
                            if showConfirmPassword {
                                TextField("パスワードを入力", text: $confirmPassword)
                                    .font(.system(size: 17))
                                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            } else {
                                SecureField("パスワードを入力", text: $confirmPassword)
                                    .font(.system(size: 17))
                                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            }
                            
                            Button(action: {
                                showConfirmPassword.toggle()
                            }) {
                                Image(systemName: showConfirmPassword ? "eye.fill" : "eye.slash.fill")
                                    .foregroundColor(.gray)
                            }
                        }
                        .padding()
                        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                        .cornerRadius(8)
                    }
                    .padding(.horizontal, 16)
                }
                .padding(.top, 24)
            }
            .background(Color.white)
            
            // 更新ボタン
            Button(action: updatePassword) {
                Text("更新する")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .background(Color(red: 0.33, green: 0.64, blue: 0.79))
                    .cornerRadius(25)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 24)
            }
            .background(Color.white)
        }
        .navigationBarHidden(true)
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        .alert(isPresented: $showAlert) {
            Alert(
                title: Text("確認"),
                message: Text(alertMessage),
                dismissButton: .default(Text("OK"))
            )
        }
    }
    
    private func updatePassword() {
        // バリデーション: 現在のパスワード
        if currentPassword.isEmpty {
            alertMessage = "現在のパスワードを入力してください"
            showAlert = true
            return
        }
        
        // バリデーション: 新しいパスワード
        if newPassword.isEmpty {
            alertMessage = "新しいパスワードを入力してください"
            showAlert = true
            return
        }
        
        // バリデーション: パスワードの形式
        if !isValidPassword(newPassword) {
            alertMessage = "パスワードは半角数字のみ・8文字以内で入力してください"
            showAlert = true
            return
        }
        
        // バリデーション: パスワード確認
        if newPassword != confirmPassword {
            alertMessage = "新しいパスワードと確認用パスワードが一致しません"
            showAlert = true
            return
        }
        
        // パスワード更新の成功を通知
        alertMessage = "パスワードを更新しました"
        showAlert = true
        
        // 更新成功後、画面を閉じる
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            dismiss()
        }
    }
    
    private func isValidPassword(_ password: String) -> Bool {
        // 半角数字のみ・8文字以内のチェック
        let numberOnly = CharacterSet.decimalDigits
        let passwordSet = CharacterSet(charactersIn: password)
        return !password.isEmpty && password.count >= 8 && passwordSet.isSubset(of: numberOnly)
    }
}

// プレビュー用
struct EmailPasswordSettingsView_Previews: PreviewProvider {
    static var previews: some View {
        EmailPasswordSettingsView()
            .environmentObject(UserSettings.shared)
    }
}

// メイン通知設定画面
struct NotificationSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 0) {
            // カスタムヘッダー
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .font(.system(size: 17))
                }
                Spacer()
                Text("通知設定")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(height: 60)
            .background(Color.white)
            
            Color(red: 0.96, green: 0.96, blue: 0.96)
                .frame(height: 16)
            
            // 通知設定メニュー
            VStack(spacing: 0) {
                // プッシュ通知
                NavigationLink(destination: PushNotificationSettingsView()) {
                    HStack {
                        Text("プッシュ通知")
                            .font(.system(size: 17))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundColor(Color(red: 0.85, green: 0.85, blue: 0.85))
                    }
                    .padding(.horizontal, 16)
                    .frame(height: 44)
                    .background(Color.white)
                }
                
                Divider()
                
                // メール通知
                NavigationLink(destination: EmailNotificationSettingsView()) {
                    HStack {
                        Text("メール通知")
                            .font(.system(size: 17))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundColor(Color(red: 0.85, green: 0.85, blue: 0.85))
                    }
                    .padding(.horizontal, 16)
                    .frame(height: 44)
                    .background(Color.white)
                }
            }
            
            Color(red: 0.96, green: 0.96, blue: 0.96) // 残りのスペースを背景色で埋める
        }
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        .navigationBarHidden(true)
    }
}

// プッシュ通知設定画面
struct PushNotificationSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var viewModel = NotificationSettingsViewModel()
    
    var body: some View {
        VStack(spacing: 0) {
            // カスタムヘッダー
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .font(.system(size: 17))
                }
                Spacer()
                Text("プッシュ通知")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(height: 60)
            .background(Color.white)
            
            ScrollView {
                VStack(spacing: 0) {
                    // いいね関連
                    NotificationSection(title: "いいね") {
                        NotificationToggleRow(title: "いいね", isEnabled: $viewModel.likesEnabled)
                        NotificationToggleRow(title: "いいねした商品の値下げ", isEnabled: $viewModel.likedItemPriceDropEnabled)
                        NotificationToggleRow(title: "いいねした商品へのコメント", isEnabled: $viewModel.likedItemCommentEnabled)
                    }
                    
                    // 出品関連
                    NotificationSection(title: "出品") {
                        NotificationToggleRow(title: "出品した商品の値下げ", isEnabled: $viewModel.listedItemPriceDropEnabled)
                        NotificationToggleRow(title: "出品した商品へのコメント", isEnabled: $viewModel.listedItemCommentEnabled)
                    }
                    
                    // 取引関連
                    NotificationSection(title: "取引") {
                        NotificationToggleRow(title: "新着メッセージ", isEnabled: $viewModel.newMessageEnabled)
                    }
                    
                    // EduKetからのお知らせ関連
                    NotificationSection(title: "EduKetからのお知らせ") {
                        NotificationToggleRow(title: "運営からのお知らせ", isEnabled: $viewModel.systemNotificationsEnabled)
                    }
                }
            }
        }
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        .navigationBarHidden(true)
    }
}

// メール通知設定画面
struct EmailNotificationSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var viewModel = NotificationSettingsViewModel()
    
    var body: some View {
        VStack(spacing: 0) {
            // カスタムヘッダー
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .font(.system(size: 17))
                }
                Spacer()
                Text("メール通知")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(height: 60)
            .background(Color.white)
            
            ScrollView {
                VStack(spacing: 0) {
                    // いいね関連
                    NotificationSection(title: "いいね") {
                        NotificationToggleRow(title: "いいね", isEnabled: $viewModel.likesEnabled)
                        NotificationToggleRow(title: "いいねした商品の値下げ", isEnabled: $viewModel.likedItemPriceDropEnabled)
                        NotificationToggleRow(title: "いいねした商品へのコメント", isEnabled: $viewModel.likedItemCommentEnabled)
                    }
                    
                    // 出品関連
                    NotificationSection(title: "出品") {
                        NotificationToggleRow(title: "出品した商品の値下げ", isEnabled: $viewModel.listedItemPriceDropEnabled)
                        NotificationToggleRow(title: "出品した商品へのコメント", isEnabled: $viewModel.listedItemCommentEnabled)
                    }
                    
                    // 取引関連
                    NotificationSection(title: "取引") {
                        NotificationToggleRow(title: "新着メッセージ", isEnabled: $viewModel.newMessageEnabled)
                    }
                    
                    // EduKetからのお知らせ関連
                    NotificationSection(title: "EduKetからのお知らせ") {
                        NotificationToggleRow(title: "運営からのお知らせ", isEnabled: $viewModel.systemNotificationsEnabled)
                    }
                }
            }
        }
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        .navigationBarHidden(true)
    }
}

// 共通の設定管理用ViewModel
class NotificationSettingsViewModel: ObservableObject {
    @Published var likesEnabled = true
    @Published var likedItemPriceDropEnabled = true
    @Published var likedItemCommentEnabled = true
    @Published var listedItemPriceDropEnabled = true
    @Published var listedItemCommentEnabled = true
    @Published var newMessageEnabled = true
    @Published var systemNotificationsEnabled = true
}

// 通知セクションコンポーネント
struct NotificationSection<Content: View>: View {
    let title: String
    let content: Content
    
    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(title)
                .font(.system(size: 17, weight: .medium))
                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                .padding(.horizontal, 16)
                .padding(.top, 16)
                .padding(.bottom, 12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(red: 0.96, green: 0.96, blue: 0.96))
            
            content
        }
    }
}

// トグルボタン行コンポーネント
struct NotificationToggleRow: View {
    let title: String
    @Binding var isEnabled: Bool
    
    var body: some View {
        HStack(spacing: 0) {  // spacing を 0 に設定
            Text(title)
                .font(.system(size: 17))
                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                .lineLimit(1)
            
            Spacer()  // タイトルとトグルの間の可変スペース
            
            Toggle("", isOn: $isEnabled)
                .frame(width: 51)
                .tint(Color(red: 0.42, green: 0.73, blue: 0.40))
        }
        .padding(.horizontal, 16)
        .frame(height: 44)
        .background(Color.white)
    }
}

//ヘルプ・問い合わせ
struct HelpView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 0) {
            // カスタムナビゲーションバー
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .font(.system(size: 17))
                }
                Spacer()
                Text("ヘルプ・お問い合わせ")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(height: 60)
            .background(Color.white)
            
            ScrollView {
                VStack(spacing: 16) {
                    // よくある質問セクション
                    VStack(alignment: .leading, spacing: 0) {
                        Text("よくある質問")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                        
                        VStack(spacing: 0) {
                            HelpRow(title: "商品の出品方法について")
                            
                            Divider()
                                .padding(.leading, 16)
                            
                            HelpRow(title: "取引の流れについて")
                            
                            Divider()
                                .padding(.leading, 16)
                            
                            HelpRow(title: "支払い方法について")
                        }
                        .background(Color.white)
                    }
                    
                    // お問い合わせセクション
                    VStack(alignment: .leading, spacing: 0) {
                        Text("お問い合わせ")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                        
                        VStack(spacing: 0) {
                            HelpRow(title: "お問い合わせフォーム")
                            
                            Divider()
                                .padding(.leading, 16)
                            
                            HelpRow(title: "運営へのご意見・ご要望")
                        }
                        .background(Color.white)
                    }
                }
            }
        }
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        .navigationBarHidden(true)
    }
}

// 共通の行コンポーネント
struct HelpRow: View {
    @Environment(\.presentationMode) var presentationMode
    let title: String
    
    var body: some View {
        NavigationLink(destination: HelpDetailView(title: title)
            .navigationBarBackButtonHidden(true)) {
            HStack {
                Text(title)
                    .font(.system(size: 17))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(Color(red: 0.85, green: 0.85, blue: 0.85))
            }
            .padding(.horizontal, 16)
            .frame(height: 44)
        }
    }
}

// 詳細画面用の新しいView
struct HelpDetailView: View {
    @Environment(\.presentationMode) var presentationMode
    let title: String
    
    var body: some View {
        VStack(spacing: 0) {
            // カスタムナビゲーションバー
            HStack {
                Button(action: {
                    presentationMode.wrappedValue.dismiss()
                }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .font(.system(size: 17, weight: .semibold))
                }
                Spacer()
                Text(title)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(height: 60)
            .background(Color.white)
            
            ScrollView {
                // ここに各詳細コンテンツを追加

            }
        }
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
    }
}



//出品ガイド
struct GuideView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 0) {
            // カスタムナビゲーションバー
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .font(.system(size: 17))
                }
                Spacer()
                Text("簡単ガイド")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(height: 60)
            .background(Color.white)
            
            ScrollView {
                VStack(spacing: 16) {
                    // 出品ガイドセクション
                    VStack(alignment: .leading, spacing: 0) {
                        Text("出品ガイド")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                        
                        VStack(spacing: 0) {
                            HelpRow(title: "写真の撮り方について")
                            
                            Divider()
                                .padding(.leading, 16)
                            
                            HelpRow(title: "商品の説明の書き方について")
                            
                            Divider()
                                .padding(.leading, 16)
                            
                            HelpRow(title: "適切な価格設定について")
                        }
                        .background(Color.white)
                    }
                    
                    // 購入ガイドセクション
                    VStack(alignment: .leading, spacing: 0) {
                        Text("購入ガイド")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                        
                        VStack(spacing: 0) {
                            HelpRow(title: "商品の探し方について")
                            
                            Divider()
                                .padding(.leading, 16)
                            
                            HelpRow(title: "取引の始め方について")
                            
                            Divider()
                                .padding(.leading, 16)
                            
                            HelpRow(title: "受け取り時の注意点")
                        }
                        .background(Color.white)
                    }
                }
            }
        }
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        .navigationBarHidden(true)
    }
}

//出品ルール
struct RulesView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 0) {
            // カスタムナビゲーションバー
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .font(.system(size: 17))
                }
                Spacer()
                Text("出品禁止・出品ルール")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(height: 60)
            .background(Color.white)
            
            ScrollView {
                VStack(spacing: 16) {
                    // 出品禁止物セクション
                    VStack(alignment: .leading, spacing: 0) {
                        Text("出品禁止物")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                        
                        VStack(spacing: 0) {
                            HelpRow(title: "危険物")
                            
                            Divider()
                                .padding(.leading, 16)
                            
                            HelpRow(title: "医薬品")
                            
                            Divider()
                                .padding(.leading, 16)
                            
                            HelpRow(title: "盗品")
                        }
                        .background(Color.white)
                    }
                    
                    // 出品ルールセクション
                    VStack(alignment: .leading, spacing: 0) {
                        Text("出品ルール")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                        
                        VStack(spacing: 0) {
                            HelpRow(title: "写真撮影のルール")
                            
                            Divider()
                                .padding(.leading, 16)
                            
                            HelpRow(title: "商品説明のルール")
                            
                            Divider()
                                .padding(.leading, 16)
                            
                            HelpRow(title: "価格設定のルール")
                        }
                        .background(Color.white)
                    }
                }
            }
        }
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        .navigationBarHidden(true)
    }
}
    
    struct TermsView: View {
        @Environment(\.dismiss) private var dismiss
        
        var body: some View {
            VStack(spacing: 0) {
                // カスタムナビゲーションバー
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .font(.system(size: 17))
                    }
                    Spacer()
                    Text("利用規約")
                        .font(.system(size: 17, weight: .medium))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    Spacer()
                }
                .padding(.horizontal, 16)
                .frame(height: 60)
                .background(Color.white)
                
                
                ScrollView {
                    Text(PolicyContent.termsOfService)
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .padding()
                }
               // .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                .navigationBarHidden(true)
            }
        }
    }
    

struct PrivacyView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 0) {
            // カスタムナビゲーションバー
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .font(.system(size: 17))
                }
                Spacer()
                Text("プライバシーポリシー")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(height: 60)
            .background(Color.white)
            
        ScrollView {
            Text(PolicyContent.privacyPolicy)
                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                .padding()
        }
       // .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        .navigationBarHidden(true)
        }
    }
}
    
    struct CookieView: View {
        @Environment(\.dismiss) private var dismiss
        
        var body: some View {
            VStack(spacing: 0) {
                // カスタムナビゲーションバー
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .font(.system(size: 17))
                    }
                    Spacer()
                    Text("Cookieポリシー")
                        .font(.system(size: 17, weight: .medium))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    Spacer()
                }
                .padding(.horizontal, 16)
                .frame(height: 60)
                .background(Color.white)
                
            ScrollView {
                Text(PolicyContent.cookiePolicy)
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    .padding()
            }
            //.background(Color(red: 0.96, green: 0.96, blue: 0.96))
            .navigationBarHidden(true)
        }
    }
}
    

