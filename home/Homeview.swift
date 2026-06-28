import SwiftUI

// 商品モデル
import SwiftUI

// MARK: - 商品モデル
struct Product: Identifiable, Codable {
    let id: UUID
    let title: String
    let price: Int
    let images: [String]
    var description: String
    var studentCategory: String
    var gender: String?
    var departmentCategory: String
    var condition: [String]
    var sellerName: String
    var sellerDepartment: String
    var sellerGrade: String
    var sellerGender: String
    var isLiked: Bool
    var isSoldOut: Bool
    
    func getUIImage(at index: Int) -> UIImage? {
        guard index < images.count else { return nil }
        if let imageData = Data(base64Encoded: images[index]),
           let image = UIImage(data: imageData) {
            return image
        }
        return UIImage(named: images[index])
    }
    
    init(id: UUID = UUID(),
         title: String,
         price: Int,
         images: [String],
         description: String,
         studentCategory: String,
         departmentCategory: String,
         condition: [String],
         sellerName: String,
         sellerDepartment: String,
         sellerGrade: String,
         sellerGender: String = "無回答",
         isLiked: Bool = false,
         isSoldOut: Bool = false) {
        self.id = id
        self.title = title
        self.price = price
        self.images = images
        self.description = description
        self.studentCategory = studentCategory
        self.departmentCategory = departmentCategory
        self.condition = condition
        self.sellerName = sellerName
        self.sellerDepartment = sellerDepartment
        self.sellerGrade = sellerGrade
        self.sellerGender = sellerGender
        self.isLiked = isLiked
        self.isSoldOut = isSoldOut
    }
}
private struct ProductInfoView: View {
    let product: Product
    @Binding var selectedImageIndex: Int
    @State private var isFullscreenPresented = false
    
    var body: some View {
        VStack(spacing: 0) {
            // 画像カルーセル部分
            GeometryReader { geometry in
                ZStack(alignment: .bottomTrailing) {
                    TabView(selection: $selectedImageIndex) {
                        ForEach(product.images.indices, id: \.self) { index in
                            if let image = product.getUIImage(at: index) {
                                Image(uiImage: image)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: geometry.size.width, height: geometry.size.width)
                                    .clipped()
                                    .tag(index)
                                    .contentShape(Rectangle())
                                    .onTapGesture {
                                        isFullscreenPresented = true
                                    }
                            }
                        }
                    }
                    .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                    
                    // 拡大アイコン
                    Button(action: { isFullscreenPresented = true }) {
                        Image(systemName: "plus.magnifyingglass")
                            .font(.system(size: 20))
                            .foregroundColor(.white)
                            .padding(8)
                            .background(Color.black.opacity(0.5))
                            .clipShape(Circle())
                    }
                    .padding([.bottom, .trailing], 16)
                }
            }
            .frame(height: UIScreen.main.bounds.width) // 画面の幅と同じ高さに設定
            
            // ページインジケーター
            if product.images.count > 1 {
                HStack(spacing: 6) {
                    ForEach(0..<product.images.count, id: \.self) { index in
                        Circle()
                            .fill(index == selectedImageIndex ?
                                Color(red: 0.29, green: 0.29, blue: 0.29) :
                                Color(red: 0.29, green: 0.29, blue: 0.29).opacity(0.2))
                            .frame(width: 6, height: 6)
                    }
                }
                .padding(.vertical, 16)
                .frame(maxWidth: .infinity, alignment: .center)
            }
            
            // 商品情報
            VStack(alignment: .leading, spacing: 8) {
                Text(product.title)
                    .font(.system(size: 17))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    .fontWeight(.medium)
                    .lineLimit(10)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                Text("¥\(product.price)")
                    .font(.system(size: 17))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    .fontWeight(.medium)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(.horizontal, 16)
            .padding(.top, 12)
            .padding(.bottom, 16)
        }
        .fullScreenCover(isPresented: $isFullscreenPresented) {
            FullscreenImageViewer(
                images: product.images.compactMap { product.getUIImage(at: product.images.firstIndex(of: $0) ?? 0) },
                initialIndex: selectedImageIndex,
                isPresented: $isFullscreenPresented
            )
        }
    }
}

// MARK: - フルスクリーン画像ビューア
struct FullscreenImageViewer: View {
    let images: [UIImage]
    let initialIndex: Int
    @Binding var isPresented: Bool
    @State private var currentIndex: Int
    @GestureState private var dragOffset: CGFloat = 0
    
    init(images: [UIImage], initialIndex: Int, isPresented: Binding<Bool>) {
        self.images = images
        self.initialIndex = initialIndex
        self._isPresented = isPresented
        self._currentIndex = State(initialValue: initialIndex)
    }
    
    var body: some View {
        ZStack {
            // 背景
            Color.black.edgesIgnoringSafeArea(.all)
            
            // メインコンテンツ
            GeometryReader { geometry in
                TabView(selection: $currentIndex) {
                    ForEach(0..<images.count, id: \.self) { index in
                        Image(uiImage: images[index])
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .tag(index)
                            .frame(width: geometry.size.width)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            }
            .gesture(
                DragGesture()
                    .updating($dragOffset) { value, state, _ in
                        state = value.translation.height
                    }
                    .onEnded { value in
                        if abs(value.translation.height) > 100 {
                            isPresented = false
                        }
                    }
            )
            
            // 閉じるボタン - サイズと余白を大きく
            VStack {
                HStack {
                    Spacer()
                    Button(action: { isPresented = false }) {
                        Image(systemName: "xmark") // アイコンを変更
                            .font(.system(size: 24)) // サイズを大きく
                            .foregroundColor(.white)
                           
                            .contentShape(Rectangle()) // タップ領域を確実に広げる
                    }
                    .padding(.top, 60) // 上部の余白を追加
                    .padding(.horizontal,16)
                   
                }
                Spacer()
                
                // ページ番号
                if images.count > 1 {
                    Text("\(currentIndex + 1) / \(images.count)")
                        .foregroundColor(.white)
                        .padding(.vertical, 8)
                        .padding(.horizontal, 16)
                        .background(Color.black.opacity(0.5))
                        .cornerRadius(20)
                        .padding(.bottom, 40)
                }
            }
        }
        .edgesIgnoringSafeArea(.all)
    }
}
// 商品詳細情報行コンポーネント
private struct ProductDetailRowView: View {
    let title: String
    let value: String
    let isLast: Bool
    
    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .top) {
                Text(title)
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                    .frame(width: 120, alignment: .leading)
                
                if title == "商品状態" {
                    VStack(alignment: .trailing, spacing: 4) {
                        ForEach(value.split(separator: " "), id: \.self) { tag in
                            Text(String(tag))
                                .font(.system(size: 14))
                                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .trailing)
                } else {
                    Text(value)
                        .font(.system(size: 14))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .frame(maxWidth: .infinity, alignment: .trailing)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            
            if !isLast {
                Divider()
            }
        }
    }
}

// 商品説明コンポーネント
private struct ProductDescriptionView: View {
    let description: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("商品説明")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                .padding(.top, 16)
                .padding(.horizontal, 16)
                .padding(.bottom, 8)
            
            Text(description)
                .font(.system(size: 14))
                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                .lineSpacing(4)
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

// 商品情報セクションコンポーネント
private struct ProductDetailsSection: View {
    let product: Product
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("商品情報")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                .padding(.top, 16)
                .padding(.horizontal, 16)
                .padding(.bottom, 8)
            
            VStack(spacing: 0) {
                ProductDetailRowView(title: "学年カテゴリー", value: product.studentCategory, isLast: false)
                ProductDetailRowView(title: "学部カテゴリー", value: product.departmentCategory, isLast: false)
                ProductDetailRowView(title: "商品状態", value: product.condition.joined(separator: " "), isLast: true)
            }
            .padding(.bottom, 16)
        }
    }
}

// MARK: - 出品者情報関連コンポーネント
private struct SellerInfoView: View {
    let product: Product
    let isCurrentUserProduct: Bool
    @EnvironmentObject private var userSettings: UserSettings
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("出品者")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                .padding(.top, 16)
                .padding(.horizontal, 16)
                .padding(.bottom, 8)
            
            VStack(alignment: .leading, spacing: 16) {
                HStack(alignment: .center, spacing: 12) {
                    if isCurrentUserProduct {
                        CurrentUserProfileView()
                    } else {
                        OtherUserProfileView(product: product)
                    }
                    Spacer()
                }
                .padding(.horizontal, 16)
            }
            .padding(.bottom, 16)
        }
        .background(.white)
    }
}

private struct CurrentUserProfileView: View {
    @EnvironmentObject private var userSettings: UserSettings
    
    var body: some View {
        HStack(spacing: 12) {
            ProfileImageView()
            
            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 8) {
                    Text(userSettings.profile?.nickname ?? "")
                        .font(.system(size: 14))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    
                    if let gender = userSettings.profile?.gender {
                        GenderTagView(gender: gender)
                    }
                }
                
                Text(getFullEducationInfo())
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
        }
    }
    
    private func getFullEducationInfo() -> String {
        guard let profile = userSettings.profile else { return "" }
        let university = profile.university.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ?
            "未設定" : profile.university
        let faculty = profile.faculty.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ?
            "未設定" : profile.faculty
        
        if let grade = calculateGrade() {
            return "\(university)/\(faculty)/\(grade)年生"
        }
        return "\(university)/\(faculty)"
    }
    
    private func calculateGrade() -> Int? {
        guard let profile = userSettings.profile else { return nil }
        let calendar = Calendar.current
        let currentYear = calendar.component(.year, from: Date())
        let currentMonth = calendar.component(.month, from: Date())
        
        var yearDifference = profile.graduationYear - currentYear
        if currentMonth >= 4 {
            yearDifference -= 1
        }
        
        let grade = 4 - yearDifference
        return grade >= 1 && grade <= 4 ? grade : nil
    }
}


private struct OtherUserProfileView: View {
    let product: Product
    
    var body: some View {
        HStack(spacing: 12) {
            // プロフィール画像を固定のデザインに
            Circle()
                .fill(Color(red: 0.73, green: 0.73, blue: 0.73))
                .frame(width: 40, height: 40)
                .overlay(
                    Image("profile_icon")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 24)
                        .foregroundColor(.white)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 8) {
                    Text(product.sellerName)
                        .font(.system(size: 14))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    
                    GenderTagView(gender: product.sellerGender)
                }
                
                Text("\(product.sellerDepartment) \(product.sellerGrade)")
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
        }
    }
}

private struct ProfileImageView: View {
    @EnvironmentObject private var userSettings: UserSettings
    
    var body: some View {
        if let profileImage = userSettings.profile?.profileImage,
           let uiImage = UIImage(data: profileImage) {
            Image(uiImage: uiImage)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 40, height: 40)
                .clipShape(Circle())
        } else {
            Circle()
                .fill(Color(red: 0.73, green: 0.73, blue: 0.73))
                .frame(width: 40, height: 40)
                .overlay(
                    Image("profile_icon")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 24)
                        .foregroundColor(.white)
                )
        }
    }
}

private struct GenderTagView: View {
    let gender: String
    
    var body: some View {
        Text(gender)
            .font(.system(size: 12))
            .foregroundColor(.gray)
            .padding(.horizontal, 8)
            .padding(.vertical, 2)
            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
            .cornerRadius(4)
    }
}

// MARK: - Purchase Confirmation Dialog
private struct PurchaseConfirmationDialog: View {
    let product: Product
    @Binding var isShowing: Bool
    let onPurchase: () -> Void
    
    var body: some View {
        ZStack {
            Color.black
                .opacity(0.4)
                .ignoresSafeArea()
                .onTapGesture {
                    isShowing = false
                }
            
            VStack(spacing: 0) {
                VStack(spacing: 8) {
                    Text("購入確認")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    
                    Text("以下の商品を購入しますか？")
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                }
                .padding(.top, 24)
                .padding(.bottom, 16)
                
                VStack(spacing: 16) {
                    if let image = product.getUIImage(at: 0) {
                        Image(uiImage: image)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 100, height: 100)
                            .cornerRadius(8)
                            .clipped()
                    }
                    
                    VStack(spacing: 8) {
                        Text(product.title)
                            .font(.system(size: 15))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .multilineTextAlignment(.center)
                        
                        Text("¥\(product.price)")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 24)
                
                Divider()
                
                HStack {
                    Button(action: {
                        isShowing = false
                    }) {
                        Text("キャンセル")
                            .frame(maxWidth: .infinity, maxHeight: 44)
                            .foregroundColor(.gray)
                    }
                    
                    Button(action: {
                        isShowing = false
                        onPurchase()
                    }) {
                        Text("購入する")
                            .frame(maxWidth: .infinity, maxHeight: 44)
                            .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                            .fontWeight(.semibold)
                    }
                }
                .padding(.vertical, 8)
            }
            .background(Color(.systemBackground))
            .cornerRadius(13)
            .padding(.horizontal, 40)
        }
    }
}

// MARK: - Bottom Bar View
private struct BottomBarView: View {
    @Binding var isLiked: Bool
    let animationAmount: CGFloat
    let rotationAmount: Double
    let isCurrentUserProduct: Bool
    let isSoldOut: Bool
    let onLike: () -> Void
    let onComment: () -> Void
    let onEdit: () -> Void
    let onPurchase: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            Divider()
            HStack(spacing: 0) {
                HStack(spacing: 8) {
                    // いいねボタン
                    Button(action: onLike) {
                        VStack(spacing: 4) {
                            Image(systemName: isLiked ? "heart.fill" : "heart")
                                .font(.system(size: 24))
                                .foregroundColor(isLiked ? Color(red: 0.91, green: 0.25, blue: 0.25) : .gray)
                                .scaleEffect(animationAmount)
                                .rotationEffect(.degrees(rotationAmount))
                            Text("いいね")
                                .font(.system(size: 10))
                                .foregroundColor(.gray)
                        }
                        .frame(height: 24)
                    }
                    
                    // コメントボタン
                    Button(action: onComment) {
                        VStack(spacing: 4) {
                            Image(systemName: "bubble.right")
                                .font(.system(size: 24))
                                .foregroundColor(.gray)
                            Text("コメント")
                                .font(.system(size: 10))
                                .foregroundColor(.gray)
                        }
                        .frame(height: 44)
                    }
                }
                
                Spacer()
                
                if isCurrentUserProduct {
                    Button(action: onEdit) {
                        Text("商品を編集する")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 44)
                            .background(Color(red: 0.42, green: 0.73, blue: 0.40))
                            .cornerRadius(25)
                    }
                } else {
                    Button(action: onPurchase) {
                        Text(isSoldOut ? "完売しました" : "購入する")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 44)
                            .background(
                                isSoldOut
                                ? Color(red: 0.73, green: 0.73, blue: 0.73)
                                : Color(red: 0.33, green: 0.64, blue: 0.79)
                            )
                            .cornerRadius(25)
                    }
                    .disabled(isSoldOut)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 16)
            .background(Color.white)
        }
        .frame(maxHeight: .infinity, alignment: .bottom)
    }
}

// MARK: - Comment Section View
private struct CommentSectionView: View {
    let comments: [Comment]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("コメント(\(comments.count))")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                .padding(.top, 16)
                .padding(.horizontal, 16)
                .padding(.bottom, 8)
            
            VStack(spacing: 16) {
                ForEach(comments) { comment in
                    CommentCell(comment: comment)
                        .padding(.horizontal, 16)
                }
            }
            .padding(.bottom, 16)
        }
        .background(.white)
        .frame(maxWidth: .infinity)
    }
}

// MARK: - メインのProductDetailView
struct ProductDetailView: View {
    let product: Product
    @Environment(\.dismiss) private var dismiss
    @State var isLiked: Bool
    @State private var selectedImageIndex = 0
    @State private var animationAmount: CGFloat = 1.0
    @State private var rotationAmount: Double = 0.0
    @State private var showPurchaseConfirmation = false
    @State private var navigateToCompletion = false
    @State private var showCommentView = false
    @State private var showEditView = false
    @StateObject private var productStateManager = ProductStateManager.shared
    @StateObject private var commentState = CommentStateManager.shared
    @EnvironmentObject private var userSettings: UserSettings
    
    var isSoldOut: Bool {
        product.isSoldOut || productStateManager.isSold(productId: product.id)
    }
    
    private var isCurrentUserProduct: Bool {
        guard let profile = userSettings.profile else { return false }
        return product.sellerName == profile.nickname
    }
    
    // MARK: - Body
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // 商品情報
                ProductInfoView(
                    product: product,
                    selectedImageIndex: $selectedImageIndex
                )
                    .background(.white)
                
                // 商品詳細セクション
                ProductDetailsSection(product: product)
                    .background(.white)
                
                // 商品説明
                ProductDescriptionView(description: product.description)
                    .background(.white)
                
                // 出品者情報
                SellerInfoView(
                    product: product,
                    isCurrentUserProduct: isCurrentUserProduct
                )
                
                if !commentState.getComments(forProduct: product.id).isEmpty {
                    CommentSectionView(
                        comments: commentState.getComments(forProduct: product.id)
                    )
                }
            }
            .padding(.bottom, 80)
        }
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        .overlay(purchaseConfirmationOverlay)
        .overlay(bottomBar)
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .font(.system(size: 17, weight: .semibold))
                }
            }
        }
        .fullScreenCover(isPresented: $navigateToCompletion) {
            NavigationView {
                PurchaseCompletionView(productId: product.id, product: product)
                    .environmentObject(productStateManager)
            }
        }
        .sheet(isPresented: $showCommentView) {
            NavigationView {
                CommentView(productId: product.id)
            }
        }
        .fullScreenCover(isPresented: $showEditView) {
            EnhancedSaleView(isVisible: true, editingProduct: product) // productは既にOptionalなので直接渡せます
                .environmentObject(userSettings)
                .environmentObject(productStateManager)
        }
    }
    
    // MARK: - Overlay Views
    private var purchaseConfirmationOverlay: some View {
        Group {
            if showPurchaseConfirmation {
                PurchaseConfirmationDialog(
                    product: product,
                    isShowing: $showPurchaseConfirmation,
                    onPurchase: { navigateToCompletion = true }
                )
            }
        }
    }
    
    private var bottomBar: some View {
        BottomBarView(
            isLiked: $isLiked,
            animationAmount: animationAmount,
            rotationAmount: rotationAmount,
            isCurrentUserProduct: isCurrentUserProduct,
            isSoldOut: isSoldOut,
            onLike: handleLike,
            onComment: { showCommentView = true },
            onEdit: { showEditView = true },
            onPurchase: handlePurchase
        )
    }
    
    // MARK: - Action Handlers
    private func handleLike() {
        withAnimation(.easeInOut(duration: 0.3)) {
            isLiked.toggle()
            rotationAmount += 360
            animationAmount = 0.8
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) {
                animationAmount = 1.3
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            withAnimation(.spring(response: 0.15, dampingFraction: 0.5)) {
                animationAmount = 1.0
            }
        }
    }
    
    private func handlePurchase() {
        if !isSoldOut {
            withAnimation {
                showPurchaseConfirmation = true
            }
        }
    }
}

// MARK: - Preview Provider
struct ProductDetailView_Previews: PreviewProvider {
    static var previews: some View {
        let previewProduct = Product(
            title: "サンプル商品",
            price: 1000,
            images: ["dummy1"],
            description: "商品説明",
            studentCategory: "1年生",
            departmentCategory: "デザイン学部",
            condition: ["未使用に近い"],
            sellerName: "出品者名",
            sellerDepartment: "東京工科大学/デザイン学部",
            sellerGrade: "3年生",
            sellerGender: "無回答"
        )
        
        ProductDetailView(product: previewProduct, isLiked: false)
            .environmentObject(ProductStateManager.preview)
            .environmentObject(UserSettings.shared)
    }
}
