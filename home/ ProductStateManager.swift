import SwiftUI
import Combine

final class ProductStateManager: ObservableObject {
    public static let shared = ProductStateManager()
    @Published private(set) var soldProducts: Set<UUID> = []
    @Published private var products: [UUID: Product] = [:]
    private var newProductIds: Set<UUID> = [] // 新規追加商品のIDを保持
    private var filterCache: [String: [Product]] = [:]
    
    static var preview: ProductStateManager {
        let instance = ProductStateManager()
        return instance
    }
    
    private init() {}
    
    // 新規商品を追加
    public func addProduct(_ product: Product) {
        print("Adding product: \(product.title)")
        print("商品追加開始 - ID: \(product.id)")
        print("画像数: \(product.images.count)")
        
        DispatchQueue.main.async {
            self.objectWillChange.send()
            self.products[product.id] = product
            self.newProductIds.insert(product.id) // 新規商品として記録
            
            print("Product added. Total products: \(self.products.count)")
            
            if let addedProduct = self.products[product.id] {
                print("商品追加完了")
                print("- タイトル: \(addedProduct.title)")
                print("- 画像数: \(addedProduct.images.count)")
                print("- 出品者: \(addedProduct.sellerName)")
            }
            
            self.clearCache()
        }
    }
    
    // 商品を編集
    public func updateProduct(_ product: Product) {
        DispatchQueue.main.async {
            self.objectWillChange.send()
            self.products[product.id] = product
            
            // 既に新規商品として登録されている場合は維持
            if self.newProductIds.contains(product.id) {
                // 順序は変更しない
            }
            
            print("Product updated. ID: \(product.id)")
            print("- Title: \(product.title)")
            if let updatedProduct = self.products[product.id] {
                print("Update verified:")
                print("- New title: \(updatedProduct.title)")
                print("- Images count: \(updatedProduct.images.count)")
            }
            
            self.clearCache()
        }
    }
    
    // フィルタリング済み商品を取得（新規商品を先頭に表示）
    public func getFilteredProducts(searchText: String, grade: String?, faculty: String?) -> [Product] {
        let cacheKey = "\(searchText)-\(grade ?? "")-\(faculty ?? "")"
        
        if let cached = filterCache[cacheKey] {
            return cached
        }
        
        // すべての商品を取得
        var filteredProducts = Array(products.values)
        
        // 検索条件に応じてフィルタリング
        if !searchText.isEmpty {
            filteredProducts = filteredProducts.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
        } else {
            filteredProducts = filteredProducts.filter { !$0.isSoldOut && !isSold(productId: $0.id) }
        }
        
        if let grade = grade {
            filteredProducts = filteredProducts.filter { $0.studentCategory == grade }
        }
        
        if let faculty = faculty {
            filteredProducts = filteredProducts.filter { $0.departmentCategory == faculty }
        }
        
        // 新規商品とその他の商品を分離
        let newProducts = filteredProducts.filter { newProductIds.contains($0.id) }
        let existingProducts = filteredProducts.filter { !newProductIds.contains($0.id) }.shuffled()
        
        // 結果を組み合わせる（新規商品を先頭に）
        let result = newProducts + existingProducts
        filterCache[cacheKey] = result
        return result
    }
    
    // 商品を取得
    public func getProduct(by id: UUID) -> Product? {
        return products[id]
    }
    
    // 商品を売却済みにする
    public func markAsSold(productId: UUID) {
        DispatchQueue.main.async {
            self.objectWillChange.send()
            self.soldProducts.insert(productId)
            self.clearCache()
        }
    }
    
    // 商品が売却済みかチェック
    public func isSold(productId: UUID) -> Bool {
        soldProducts.contains(productId)
    }
    
    // キャッシュをクリア
    public func clearCache() {
        filterCache.removeAll()
    }
    
    // すべての商品を取得
    public func getAllProducts() -> [Product] {
        // 新規商品を先頭に、既存商品はランダムに表示
        let newProducts = products.values.filter { newProductIds.contains($0.id) }
        let existingProducts = products.values.filter { !newProductIds.contains($0.id) }.shuffled()
        return newProducts + existingProducts
    }
}

//コメント
final class CommentStateManager: ObservableObject {
    static let shared = CommentStateManager()
    
    @Published private var commentsByProduct: [UUID: [Comment]] = [:]
    
    private init() {
        // UserProfile更新の通知を監視
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleProfileUpdate),
            name: NSNotification.Name("ProfileUpdated"),
            object: nil
        )
    }
    
    func addComment(_ comment: Comment, forProduct productId: UUID) {
        if commentsByProduct[productId] == nil {
            commentsByProduct[productId] = []
        }
        commentsByProduct[productId]?.append(comment)
        objectWillChange.send()
    }
    
    func getComments(forProduct productId: UUID) -> [Comment] {
        return commentsByProduct[productId] ?? []
    }
    
    func commentCount(forProduct productId: UUID) -> Int {
        return commentsByProduct[productId]?.count ?? 0
    }
    
    // プロフィール更新時のコメント更新
    @objc private func handleProfileUpdate(_ notification: Notification) {
        guard let userProfile = notification.object as? UserProfile else { return }
        
        // 全商品のコメントを更新
        for productId in commentsByProduct.keys {
            if var comments = commentsByProduct[productId] {
                comments = comments.map { comment in
                    if comment.userId == "current_user_id" {
                        // 現在のユーザーのコメントのみ更新
                        return Comment(
                            userId: comment.userId,
                            userName: userProfile.nickname.isEmpty ? "ゲスト" : userProfile.nickname,
                            userDepartment: comment.userDepartment,
                            content: comment.content,
                            timestamp: comment.timestamp,
                            userImageColor: comment.userImageColor,
                            profileImage: userProfile.profileImage
                        )
                    }
                    return comment
                }
                commentsByProduct[productId] = comments
            }
        }
        objectWillChange.send()
    }
}

private struct ProfileImageView: View {
    let comment: Comment
    
    var body: some View {
        if let imageData = comment.profileImage,
           let uiImage = UIImage(data: imageData) {
            Image(uiImage: uiImage)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 32, height: 32)
                .clipShape(Circle())
                .overlay(
                    Circle()
                        .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                )
        } else {
            // Default Profile Icon
            Circle()
                .fill(Color(red: 0.73, green: 0.73, blue: 0.73))
                .frame(width: 32, height: 32)
                .overlay(
                    Image("profile_icon")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 20)
                        .foregroundColor(.white)
                )
        }
    }
}

struct CommentCell: View {
    let comment: Comment
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Profile Image/Icon Section - Fixed width to maintain alignment
            ProfileImageView(comment: comment)
                .frame(width: 32) // Fixed width for icon section
            
            // Comment Content Section
            VStack(alignment: .leading, spacing: 4) {
                // User Info
                HStack {
                    Text(comment.userName)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    Text(comment.userDepartment)
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                }
                
                // Comment Content
                Text(comment.content)
                    .font(.system(size: 14))
                    .padding(12)
                    .background(Color(.systemGray5))
                    .cornerRadius(8)
                
                // Timestamp
                Text(formatTimestamp(comment.timestamp))
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
                    .padding(.leading, 4)
            }
        }
       // .padding(.horizontal, 16)
    }
    
    private func formatTimestamp(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}


class LikeStateManager: ObservableObject {
    @Published private(set) var likedProducts: Set<UUID> = []
    
    // UserDefaultsのキー
    private let likedProductsKey = "likedProducts"
    
    init() {
        // 保存されたいいねを読み込む
        if let data = UserDefaults.standard.data(forKey: likedProductsKey),
           let uuids = try? JSONDecoder().decode([UUID].self, from: data) {
            likedProducts = Set(uuids)
        }
    }
    
    func toggleLike(productId: UUID) {
        if likedProducts.contains(productId) {
            likedProducts.remove(productId)
        } else {
            likedProducts.insert(productId)
        }
        // いいねの状態を保存
        if let data = try? JSONEncoder().encode(Array(likedProducts)) {
            UserDefaults.standard.set(data, forKey: likedProductsKey)
        }
    }
    
    func isLiked(productId: UUID) -> Bool {
        likedProducts.contains(productId)
    }
}
