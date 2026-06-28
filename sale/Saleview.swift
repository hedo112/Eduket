import SwiftUI
import AVFoundation
import PhotosUI
import Foundation

struct EnhancedSaleView: View {
    let isVisible: Bool
    let editingProduct: Product? // 編集時に使用
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var userSettings: UserSettings
    @EnvironmentObject private var productStateManager: ProductStateManager
    @State private var showConfirmationDialog = false
    @State private var showCompletionView = false
    @State private var showImagePicker = false
    @State private var showCamera = false
    @State private var showImagePickerOptions = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    
    // Form states
    @State private var title: String = ""
    @State private var description: String = ""
    @State private var price: String = "0"
    @State private var selectedGrade: String?
    @State private var selectedDepartment: String?
    @State private var selectedCondition: String?
    @State private var showGradeSelector = false
    @State private var showDepartmentSelector = false
    @State private var showConditionSelector = false
    @State private var showTemplateSheet = false
    @State private var showBarcodeScanner = false
    @State private var isEditMode: Bool = false
    @FocusState private var isFocused: Field?
    
    @State private var selectedImages: [UIImage] = [] {
        didSet {
            // メモリ警告時に画像をクリア
            NotificationCenter.default.addObserver(
                forName: UIApplication.didReceiveMemoryWarningNotification,
                object: nil,
                queue: .main
            ) { _ in
                selectedImages.removeAll()
            }
        }
    }
    
    
    // フォーカス管理用のenum
    private enum Field {
        case price
        case description
        case title
    }
    
    private var headerTitle: String {
        isEditMode ? "商品を編集" : "出品"
    }
    
    private var submitButtonTitle: String {
        isEditMode ? "編集を保存" : "出品する"
    }
    
    
    
    
    //編集
    init(isVisible: Bool, editingProduct: Product? = nil) {
        self.isVisible = isVisible
        self.editingProduct = editingProduct
        
        if let product = editingProduct {
            _isEditMode = State(initialValue: true)
            _title = State(initialValue: product.title)
            _description = State(initialValue: product.description)
            _price = State(initialValue: String(product.price))
            _selectedGrade = State(initialValue: product.studentCategory)
            _selectedDepartment = State(initialValue: product.departmentCategory)
            _selectedCondition = State(initialValue: product.condition.first)
            
            let images = product.images.compactMap { base64String -> UIImage? in
                guard let imageData = Data(base64Encoded: base64String),
                      let image = UIImage(data: imageData) else { return nil }
                return image
            }
            _selectedImages = State(initialValue: images)
        }
    }
    
    // Reset all form fields
    private func resetForm() {
        title = ""
        description = ""
        price = "0"
        selectedGrade = nil
        selectedDepartment = nil
        selectedCondition = nil
        selectedImages = []
        isFocused = nil
    }
    
    
    
    //バーコード
    private func handleScannedBarcode(_ barcode: String) {
        Task {
            do {
                if let product = try await RakutenAPIService.shared.searchByJAN(janCode: barcode) {
                    // メインスレッドでUIを更新
                    DispatchQueue.main.async {
                        self.title = product.name
                        self.price = "\(product.price)"
                        if let description = product.description {
                            self.description = description
                        }
                    }
                } else {
                    DispatchQueue.main.async {
                        alertMessage = "商品が見つかりませんでした"
                        showAlert = true
                    }
                }
            } catch {
                DispatchQueue.main.async {
                    alertMessage = "商品情報の取得に失敗しました"
                    showAlert = true
                }
            }
        }
    }
    
    //必須項目チェック
    private func validateSubmission() -> [String] {
        var missingFields: [String] = []
        
        if selectedImages.isEmpty {
            missingFields.append("商品画像")
        }
        if title.isEmpty {
            missingFields.append("商品名")
        }
        if selectedGrade == nil {
            missingFields.append("学年カテゴリー")
        }
        if selectedDepartment == nil {
            missingFields.append("学部カテゴリー")
        }
        
        return missingFields
    }
    
    
    
    // 大学設定
    private var availableDepartments: [Faculty] {
        guard let profile = userSettings.profile else { return [] }
        let universityData = UniversityData()
        return universityData.faculties.filter { faculty in
            if let university = universityData.universities.first(where: { $0.name == profile.university }) {
                return faculty.universityId == university.id
            }
            return false
        }
    }
    
    // 商品名チェック
    private var isValidTitle: Bool {
        !title.isEmpty && title.count <= 100
    }
    
    //価格設定
    private var isValidPrice: Bool {
        if let priceValue = Int(price) {
            return priceValue >= 0 && priceValue <= 999999
        }
        return false
    }
    
    
    private var hasInput: Bool {
        !selectedImages.isEmpty ||
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
        !description.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
        selectedGrade != nil ||
        selectedDepartment != nil ||
        !price.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // ヘッダー部分
            HStack {
                Text(headerTitle)
                    .font(.system(size: 21, weight: .semibold))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
            }
            .frame(height: 60)
            .frame(maxWidth: .infinity)
            .background(Color.white)
            .padding(.top, UIApplication.shared.windows.first?.safeAreaInsets.top ?? 0)
            
            ScrollView {
                VStack(spacing: 16) {
                    // Image Selection Area
                    VStack(spacing: 0) {
                        // 画像選択部分
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                // カメラボタン
                                Button(action: {
                                    if selectedImages.count < 5 {
                                        showImagePickerOptions = true
                                    } else {
                                        alertMessage = "画像は最大5枚までです"
                                        showAlert = true
                                    }
                                }) {
                                    ZStack {
                                        VStack {
                                            Image(systemName: "camera")
                                                .font(.system(size: 32, weight: .medium))
                                                .foregroundColor(.white)
                                        }
                                        .frame(width: 70, height: 70)
                                        .background(Color(red: 0.33, green: 0.64, blue: 0.79))
                                    }
                                    .frame(width: 80, height: 80)
                                    .background(.white)
                                    .overlay(
                                        Rectangle()
                                            .inset(by: 1.0)
                                            .stroke(Color(UIColor.systemGray4), lineWidth: 1.0)
                                    )
                                }
                                
                                // 選択された画像の表示
                                ForEach(selectedImages.indices, id: \.self) { index in
                                    ZStack(alignment: .topTrailing) {
                                        Image(uiImage: selectedImages[index])
                                            .resizable()
                                            .aspectRatio(contentMode: .fill)
                                            .frame(width: 80, height: 80)
                                            .clipped()
                                            .overlay(
                                                Rectangle()
                                                    .inset(by: 1.0)
                                                    .stroke(Color(UIColor.systemGray4), lineWidth: 1.0)
                                            )
                                        
                                        Button(action: {
                                            selectedImages.remove(at: index)
                                        }) {
                                            Image(systemName: "xmark.circle.fill")
                                                .foregroundColor(.white)
                                                .background(Color.black.opacity(0.6))
                                                .clipShape(Circle())
                                        }
                                        .padding(5)
                                    }
                                }
                                
                                // 残りのプレースホルダー
                                ForEach(0..<(5 - selectedImages.count), id: \.self) { _ in
                                    Rectangle()
                                        .fill(Color(UIColor.systemGray4)) // グレーの背景色を設定
                                        .frame(width: 80, height: 80)
                                        .overlay(
                                            Rectangle()
                                                .inset(by: 1.0)
                                                .stroke(Color(UIColor.systemGray4), lineWidth: 1.0)
                                        )
                                }
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 16)
                        }
                        .background(Color.white)
                        .padding(.top,16)
                    }
                    
                    // Quick Posting Options
                    VStack(alignment: .leading, spacing: 0) {
                        Text("らくらく出品")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .padding(.top, 16)
                            .padding(.horizontal, 16)
                            .padding(.bottom, 8)
                        
                        HStack(spacing: 8) {
                            QuickPostButton(icon: "barcode", text: "バーコード", action: {
                                showBarcodeScanner = true
                            })
                            QuickPostButton(icon: "doc.text", text: "テンプレート") {
                                showTemplateSheet = true
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.bottom, 16)
                    }
                    .background(Color.white)
                    .frame(maxWidth: .infinity)
                    
                    
                    // Product Information Section
                    VStack(alignment: .leading, spacing: 0) {
                        Text("商品情報")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .padding(.top, 16)
                            .padding(.horizontal, 16)
                            .padding(.bottom, 8)
                        
                        VStack(spacing: 0) {
                            CategoryRow(
                                title: "学年カテゴリー",
                                value: selectedGrade,
                                showRequired: true,
                                action: { showGradeSelector = true }
                            )
                            
                            Divider()
                            
                            CategoryRow(
                                title: "学部カテゴリー",
                                value: selectedDepartment,
                                showRequired: true,
                                action: { showDepartmentSelector = true }
                            )
                            
                            Divider()
                            
                            CategoryRow(
                                title: "商品状態",
                                value: selectedCondition,
                                showRequired: false,
                                action: { showConditionSelector = true }
                            )
                        }
                    }
                    .background(Color.white)
                    .frame(maxWidth: .infinity)
                    
                    
                    // 商品説明セクション
                    VStack(alignment: .leading, spacing: 0) {
                        Text("商品名と商品説明")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .padding(.top, 16)
                            .padding(.horizontal, 16)
                            .padding(.bottom, 8)
                        
                        VStack(spacing: 0) {
                            TextField("商品名（必須）", text: $title, axis: .vertical)
                                .font(.system(size: 17))
                                .lineLimit(1...10)
                                .padding(16)
                                .focused($isFocused, equals: .title)
                            
                            Divider()
                            
                            DynamicHeightTextEditor(text: $description)
                                .focused($isFocused, equals: .description)
                        }
                    }
                    .background(Color.white)
                    .frame(maxWidth: .infinity)
                    
                    // 価格セクション
                    VStack(alignment: .leading, spacing: 0) {
                        Text("価格設定")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .padding(.top, 16)
                            .padding(.horizontal, 16)
                            .padding(.bottom, 8)
                        
                        HStack {
                            Text("販売価格")
                                .font(.system(size: 17))
                                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            Spacer()
                            Text("¥")
                                .font(.system(size: 17))
                                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            TextField("0", text: $price)
                                .font(.system(size: 17))
                                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                .keyboardType(.numberPad)
                                .multilineTextAlignment(.trailing)
                                .frame(width: 80)
                                .focused($isFocused, equals: .price)
                        }
                        .padding(16)
                    }
                    .background(Color.white)
                    .frame(maxWidth: .infinity)
                    
                    Spacer(minLength: 30)
                }
                .toolbar {
                    ToolbarItemGroup(placement: .keyboard) {
                        Spacer()
                        Button("完了") {
                            isFocused = nil
                        }
                        .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                        .font(.system(size: 17, weight: .regular))
                    }
                }
            }
            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
            
            // Submit Button
            VStack {
                Button(action: {
                    // 必須項目のチェック
                    let missingFields = validateSubmission()
                    if !missingFields.isEmpty {
                        alertMessage = "以下の項目を入力してください：\n" + missingFields.joined(separator: "\n")
                        showAlert = true
                        return
                    }
                    
                    // 価格のチェック
                    if !isValidPrice {
                        alertMessage = "価格は0円から999,999円の間で設定してください"
                        showAlert = true
                        return
                    }
                    
                    // タイトルの文字数チェック
                    if !isValidTitle {
                        alertMessage = "商品名は100文字以内で入力してください"
                        showAlert = true
                        return
                    }
                    
                    // すべてのバリデーションをパスしたら確認ダイアログを表示
                    showConfirmationDialog = true
                }) {
                    Text(submitButtonTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(hasInput ?
                                    Color(red: 0.42, green: 0.73, blue: 0.40) :
                                        Color(red: 0.73, green: 0.73, blue: 0.73))
                        .cornerRadius(25)
                        .padding(.horizontal, 16)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 16)
                .background(Color.white)
            }
            
        }
        .edgesIgnoringSafeArea(.top)
        .overlay {
            if showConfirmationDialog {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                    .overlay {
                        VStack(spacing: 0) {
                            VStack(spacing: 8) {
                                Text("出品確認")
                                    .font(.system(size: 17, weight: .semibold))
                                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                
                                Text("この商品を出品しますか？")
                                    .font(.system(size: 14))
                                    .foregroundColor(.gray)
                            }
                            .padding(.top, 24)
                            .padding(.bottom, 16)
                            
                            Divider()
                            
                            HStack {
                                Button(action: {
                                    showConfirmationDialog = false
                                }) {
                                    Text("キャンセル")
                                        .frame(maxWidth: .infinity, maxHeight: 44)
                                        .foregroundColor(.gray)
                                }
                                
                                Button(action: {
                                    executeSubmit()
                                    showConfirmationDialog = false
                                }) {
                                    Text("出品する")
                                        .frame(maxWidth: .infinity, maxHeight: 44)
                                        .foregroundColor(Color(red: 0.42, green: 0.73, blue: 0.40))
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
        .fullScreenCover(isPresented: $showCompletionView) {
            CompletionView(product: Product(
                title: title,
                price: Int(price) ?? 0,
                images: selectedImages.map { image in
                    if let imageData = image.jpegData(compressionQuality: 0.8) {
                        return imageData.base64EncodedString()
                    }
                    return ""
                },
                description: description,
                studentCategory: selectedGrade ?? "",
                departmentCategory: selectedDepartment ?? "",
                condition: selectedCondition.map { [$0] } ?? [],
                sellerName: userSettings.profile?.nickname ?? "ゲスト",
                sellerDepartment: "\(userSettings.profile?.university ?? "")/\(userSettings.profile?.faculty ?? "")",
                sellerGrade: calculateGrade()
            ))
            .environmentObject(productStateManager)
        }
        .sheet(isPresented: $showCamera) {
            ProductImagePicker(
                onImagesSelected: { images in
                    handleSelectedImages(images)
                    showCamera = false
                },
                sourceType: .camera
            )
        }
        .sheet(isPresented: $showImagePicker) {
            ProductImagePicker(
                onImagesSelected: { images in
                    handleSelectedImages(images)
                    showImagePicker = false
                },
                sourceType: .photoLibrary
            )
        }
        .sheet(isPresented: $showGradeSelector) {
            SaleGradeSelectorView(selectedGrade: $selectedGrade)
        }
        .sheet(isPresented: $showDepartmentSelector) {
            DepartmentSelectorView(
                selectedDepartment: $selectedDepartment,
                faculties: availableDepartments
            )
        }
        .sheet(isPresented: $showConditionSelector) {
            ConditionSelectorView(selectedCondition: $selectedCondition)
        }
        .sheet(isPresented: $showTemplateSheet) {
            TemplateSelectionSheet { template in
                self.description = template.description
            }
        }
        
        .sheet(isPresented: $showBarcodeScanner) {
            BarcodeScannerView { barcode in
                handleScannedBarcode(barcode)
            }
        }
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
        .alert(isPresented: $showAlert) {
            Alert(title: Text("注意"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
        }
    }
    
    
    
    // EnhancedSaleViewのメソッド
    private func handleSelectedImages(_ images: [UIImage]) {
        let remainingSlots = 5 - selectedImages.count
        let newImages = Array(images.prefix(remainingSlots))
        selectedImages.append(contentsOf: newImages.compactMap { $0.compressedImage() })
        
        if images.count > remainingSlots {
            alertMessage = "最大5枚までしか選択できません。最初の\(remainingSlots)枚のみ追加されました。"
            showAlert = true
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
    
    private func calculateGrade() -> String {
        guard let profile = userSettings.profile else { return "" }
        
        let graduationYear = profile.graduationYear
        
        let calendar = Calendar.current
        let currentYear = calendar.component(.year, from: Date())
        let currentMonth = calendar.component(.month, from: Date())
        
        var yearDifference = graduationYear - currentYear
        if currentMonth >= 4 {
            yearDifference -= 1
        }
        
        let grade = 4 - yearDifference
        if grade >= 1 && grade <= 4 {
            return "\(grade)年生"
        }
        return ""
    }
    
    // 出品ボタンをタップした時の処理
    private func handleSubmit() {
        // バリデーションチェック
        let missingFields = validateSubmission()
        if !missingFields.isEmpty {
            alertMessage = "以下の必須項目が未入力です：\n" + missingFields.joined(separator: "\n")
            showAlert = true
            print("Missing fields: \(missingFields)")
            return
        }
        // バリデーション成功したら確認ダイアログを表示
        showConfirmationDialog = true
    }
    
    // 実際の出品処理を実行
    private func executeSubmit() {
        guard let profile = userSettings.profile else {
            print("No user profile")
            return
        }
        
        if isEditMode {
            // 編集モードの処理
            guard let editingProduct = editingProduct else { return }
            
            let updatedProduct = Product(
                id: editingProduct.id,
                title: title,
                price: Int(price) ?? 0,
                images: selectedImages.map { image in
                    if let imageData = image.jpegData(compressionQuality: 0.8) {
                        return imageData.base64EncodedString()
                    }
                    return ""
                },
                description: description,
                studentCategory: selectedGrade ?? "",
                departmentCategory: selectedDepartment ?? "",
                condition: selectedCondition.map { [$0] } ?? [],
                sellerName: editingProduct.sellerName,
                sellerDepartment: editingProduct.sellerDepartment,
                sellerGrade: editingProduct.sellerGrade,
                isLiked: editingProduct.isLiked,
                isSoldOut: editingProduct.isSoldOut
            )
            
            productStateManager.updateProduct(updatedProduct)
            dismiss()
        } else {
            // 新規出品の処理
            print("Creating new product...")
            let newProduct = Product(
                title: title,
                price: Int(price) ?? 0,
                images: selectedImages.map { image in
                    if let imageData = image.jpegData(compressionQuality: 0.8) {
                        return imageData.base64EncodedString()
                    }
                    return ""
                },
                description: description,
                studentCategory: selectedGrade ?? "",
                departmentCategory: selectedDepartment ?? "",
                condition: selectedCondition.map { [$0] } ?? [],
                sellerName: profile.nickname.isEmpty ? "ゲスト" : profile.nickname,
                sellerDepartment: "\(profile.university)/\(profile.faculty)",
                sellerGrade: calculateGrade()
            )
            
            print("Adding product to state manager...")
            productStateManager.addProduct(newProduct)
            resetForm() // フォームをリセット
            showCompletionView = true
        }
    }
    
    // 商品出品用のImagePicker
    struct ProductImagePicker: UIViewControllerRepresentable {
        var onImagesSelected: ([UIImage]) -> Void
        var sourceType: UIImagePickerController.SourceType
        @Environment(\.presentationMode) var presentationMode
        
        func makeUIViewController(context: Context) -> UIViewController {
            if sourceType == .camera {
                let picker = UIImagePickerController()
                picker.delegate = context.coordinator
                picker.sourceType = .camera
                picker.allowsEditing = true
                return picker
            } else {
                var config = PHPickerConfiguration()
                config.selectionLimit = 5
                config.filter = .images
                let picker = PHPickerViewController(configuration: config)
                picker.delegate = context.coordinator
                return picker
            }
        }
        
        func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
        
        func makeCoordinator() -> Coordinator {
            Coordinator(self)
        }
        
        class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate, PHPickerViewControllerDelegate {
            let parent: ProductImagePicker
            
            init(_ parent: ProductImagePicker) {
                self.parent = parent
            }
            
            // カメラで撮影した場合
            func imagePickerController(_ picker: UIImagePickerController,
                                       didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
                if let image = info[.editedImage] as? UIImage,
                   let compressedImage = image.compressedImage() {
                    parent.onImagesSelected([compressedImage])
                }
                picker.dismiss(animated: true)
            }
            
            func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
                picker.dismiss(animated: true)
            }
            
            // ライブラリから選択した場合
            func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
                picker.dismiss(animated: true)
                
                guard !results.isEmpty else { return }
                
                let dispatchGroup = DispatchGroup()
                var processedImages: [UIImage] = []
                
                for result in results {
                    dispatchGroup.enter()
                    result.itemProvider.loadObject(ofClass: UIImage.self) { [weak self] object, error in
                        defer { dispatchGroup.leave() }
                        
                        if let image = object as? UIImage,
                           let compressedImage = image.compressedImage() {
                            processedImages.append(compressedImage)
                        }
                    }
                }
                
                dispatchGroup.notify(queue: .main) { [weak self] in
                    self?.parent.onImagesSelected(Array(processedImages.prefix(5)))
                }
            }
        }
    }
    
    
    // 画像を正方形に自動トリミング
    private func cropToSquare(image: UIImage) -> UIImage {
        let originalWidth = image.size.width
        let originalHeight = image.size.height
        let minLength = min(originalWidth, originalHeight)
        let size = CGSize(width: minLength, height: minLength)
        
        UIGraphicsBeginImageContextWithOptions(size, false, 0.0)
        let context = UIGraphicsGetCurrentContext()!
        
        let drawRect = CGRect(x: -((originalWidth - minLength) / 2),
                              y: -((originalHeight - minLength) / 2),
                              width: originalWidth,
                              height: originalHeight)
        
        context.clip(to: CGRect(origin: .zero, size: size))
        image.draw(in: drawRect)
        
        let croppedImage = UIGraphicsGetImageFromCurrentImageContext()!
        UIGraphicsEndImageContext()
        
        return croppedImage
    }
    
    
    
    // 共通のオーバーレイView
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
    
    // Supporting Views
    struct QuickPostButton: View {
        let icon: String
        let text: String
        var action: (() -> Void)? = nil
        
        var body: some View {
            Button(action: {
                action?()
            }) {
                HStack {
                    Image(systemName: icon)
                    Text(text)
                        .font(.system(size: 14))
                }
                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                .frame(maxWidth: .infinity)
                .frame(height: 30)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color .gray, lineWidth: 0.5)
                )
            }
        }
    }
    
    struct CategoryRow: View {
        let title: String
        let value: String?
        let showRequired: Bool
        let action: () -> Void
        
        var body: some View {
            Button(action: action) {
                HStack {
                    Text(title)
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    Spacer()
                    if let value = value {
                        Text(value)
                            .foregroundColor(.gray)
                    }
                    if showRequired {
                        Text("(必須)")
                            .font(.system(size: 12))
                            .foregroundColor(Color(red: 0.91, green: 0.25, blue: 0.25))
                    }
                    Image(systemName: "chevron.right")
                        .foregroundColor(Color(red: 0.85, green: 0.85, blue: 0.85))
                }
                .padding(16)
            }
        }
    }
    
    // 学年カテゴリー選択View
    struct SaleGradeSelectorView: View {
        @Environment(\.presentationMode) var presentationMode
        @Binding var selectedGrade: String?
        
        let grades = ["すべての学年", "1年生", "2年生", "3年生", "4年生"]
        
        var body: some View {
            NavigationView {
                ZStack {
                    Color(red: 0.96, green: 0.96, blue: 0.96)
                        .ignoresSafeArea()
                    
                    VStack {
                        VStack(spacing: 0) {
                            ForEach(grades, id: \.self) { grade in
                                Button(action: {
                                    selectedGrade = grade
                                    presentationMode.wrappedValue.dismiss()
                                }) {
                                    HStack {
                                        Text(grade)
                                            .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                                        Spacer()
                                        if grade == selectedGrade {
                                            Image(systemName: "checkmark")
                                                .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                                        }
                                    }
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 12)
                                    .background(Color.white)
                                }
                                
                                if grade != grades.last {
                                    Divider()
                                }
                            }
                        }
                        .background(Color.white)
                        .cornerRadius(10)
                        .padding(.horizontal, 16)
                        .padding(.top, 16)
                        
                        Spacer()
                    }
                }
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        Text("学年カテゴリー")
                            .font(.system(size: 21, weight: .semibold))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    }
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("閉じる") {
                            presentationMode.wrappedValue.dismiss()
                        }
                        .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                    }
                }
            }
        }
    }
    
    
    //学部選択view
    struct DepartmentSelectorView: View {
        @Environment(\.presentationMode) var presentationMode
        @Binding var selectedDepartment: String?
        let faculties: [Faculty]
        
        var body: some View {
            NavigationView {
                ZStack {
                    Color(red: 0.96, green: 0.96, blue: 0.96)
                        .ignoresSafeArea()
                    
                    VStack {
                        // 学部リスト
                        VStack(spacing: 0) {
                            Button(action: {
                                selectedDepartment = "すべての学部"
                                presentationMode.wrappedValue.dismiss()
                            }) {
                                HStack {
                                    Text("すべての学部")
                                        .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                                    Spacer()
                                    if "すべての学部" == selectedDepartment {
                                        Image(systemName: "checkmark")
                                            .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                                    }
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 12)
                                .background(Color.white)
                            }
                            
                            // 区切り線
                            Divider()
                            
                            ForEach(faculties) { faculty in
                                Button(action: {
                                    selectedDepartment = faculty.name
                                    presentationMode.wrappedValue.dismiss()
                                }) {
                                    HStack {
                                        Text(faculty.name)
                                            .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                                        Spacer()
                                        if faculty.name == selectedDepartment {
                                            Image(systemName: "checkmark")
                                                .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                                        }
                                    }
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 12)
                                    .background(Color.white)
                                }
                                
                                if faculty.id != faculties.last?.id {
                                    Divider()
                                }
                            }
                        }
                        .background(Color.white)
                        .cornerRadius(10)
                        .padding(.horizontal, 16)
                        .padding(.top, 16)
                        
                        Spacer()
                    }
                }
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        Text("学部を選択")
                            .font(.system(size: 21, weight: .semibold))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    }
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("閉じる") {
                            presentationMode.wrappedValue.dismiss()
                        }
                        .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                    }
                }
            }
        }
    }
    
    // 商品状態選択View
    struct ConditionSelectorView: View {
        @Environment(\.presentationMode) var presentationMode
        @Binding var selectedCondition: String?
        
        let conditions = [
            "#新品・未使用",
            "#未使用に近い",
            "#目立った傷や汚れなし",
            "#やや傷や汚れあり",
            "#傷や汚れあり",
            "#書き込みあり"
        ]
        
        var body: some View {
            NavigationView {
                ZStack {
                    Color(red: 0.96, green: 0.96, blue: 0.96)
                        .ignoresSafeArea()
                    
                    VStack {
                        VStack(spacing: 0) {
                            ForEach(conditions, id: \.self) { condition in
                                Button(action: {
                                    selectedCondition = condition
                                    presentationMode.wrappedValue.dismiss()
                                }) {
                                    HStack {
                                        Text(condition)
                                            .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                                        Spacer()
                                        if condition == selectedCondition {
                                            Image(systemName: "checkmark")
                                                .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                                        }
                                    }
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 12)
                                    .background(Color.white)
                                }
                                
                                if condition != conditions.last {
                                    Divider()
                                }
                            }
                        }
                        .background(Color.white)
                        .cornerRadius(10)
                        .padding(.horizontal, 16)
                        .padding(.top, 16)
                        
                        Spacer()
                    }
                }
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        Text("商品の状態")
                            .font(.system(size: 21, weight: .semibold))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    }
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("閉じる") {
                            presentationMode.wrappedValue.dismiss()
                        }
                        .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                    }
                }
            }
        }
    }
    
    
    
}
