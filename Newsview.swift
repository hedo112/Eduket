import SwiftUI

struct NewsItem: Identifiable {
    let id = UUID()
    let type: NewsType
    let title: String
    let message: String
    let date: Date
    let productId: UUID?
    let product: Product?
}

enum NewsType {
    case purchase
    case maintenance
}

class NewsViewModel: ObservableObject {
    @Published var newsItems: [NewsItem] = []
    private let productStateManager: ProductStateManager

    init(productStateManager: ProductStateManager = .shared) {
        self.productStateManager = productStateManager
    }
    
    func fetchNewsItems() {
        let soldProductIds = Array(productStateManager.soldProducts)
        var items: [NewsItem] = []
        
        for productId in soldProductIds {
            if let product = productStateManager.getProduct(by: productId) {
                let purchaseNews = NewsItem(
                    type: .purchase,
                    title: "[購入ありがとうございました]",
                    message: "出品者と連絡を取りましょう。",
                    date: Date(),
                    productId: productId,
                    product: product
                )
                items.append(purchaseNews)
            }
        }
        
        let maintenanceNews = NewsItem(
            type: .maintenance,
            title: "[メンテナンス]",
            message: "「授業時間設定」について",
            date: Date(),
            productId: nil,
            product: nil
        )
        items.append(maintenanceNews)
        
        newsItems = items.sorted { $0.date > $1.date }
    }
}

struct NewsView: View {
    let isVisible: Bool
    @StateObject private var viewModel: NewsViewModel
    @EnvironmentObject private var productStateManager: ProductStateManager
    @EnvironmentObject private var userSettings: UserSettings
    @State private var selectedNews: NewsItem?
    @State private var showMaintenanceDetail = false
    @State private var navigateToChat = false
    @State private var selectedTab: Int = 1
    @StateObject private var chatState = ChatStateManager.shared
    
    init(isVisible: Bool) {
        self.isVisible = isVisible
        self._viewModel = StateObject(wrappedValue: NewsViewModel(productStateManager: .shared))
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Header
                HStack {
                    Text("お知らせ")
                        .font(.system(size: 21, weight: .semibold))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                }
                .frame(height: 60)
                .frame(maxWidth: .infinity)
                .background(Color.white)
                .overlay(
                    Divider().background(Color(red: 0.96, green: 0.96, blue: 0.96)),
                    alignment: .bottom
                )
                
                List {
                    ForEach(viewModel.newsItems) { item in
                        NewsItemRow(item: item)
                            .listRowInsets(EdgeInsets())
                            .onTapGesture {
                                handleNewsTap(item)
                            }
                    }
                    .listRowSeparator(.hidden)
                }
                .listStyle(PlainListStyle())
            }
            .modifier(TransitionModifier(isVisible: isVisible))
            .navigationBarHidden(true)
            .fullScreenCover(isPresented: $showMaintenanceDetail) {
                MaintenanceDetailView()
            }
            .fullScreenCover(item: $selectedNews) { news in
                if let product = news.product {
                    NavigationView {
                        if let room = ensureChatRoomExists(for: product) {
                            ChatRoomView(
                                room: room,
                                selectedTab: $selectedTab,
                                isFromPurchase: true
                            )
                        }
                    }
                }
            }
            .onAppear {
                viewModel.fetchNewsItems()
            }
        }
    }
    
    private func ensureChatRoomExists(for product: Product) -> ChatRoom? {
        if let existingRoom = chatState.getChatRoom(for: product.id) {
            return existingRoom
        }
        
        let newRoom = ChatRoom(
            productId: product.id,
            productImage: product.images[0],
            productTitle: product.title,
            lastMessage: "",
            timestamp: Date()
        )
        chatState.chatRooms.append(newRoom)
        return newRoom
    }
    
    private func handleNewsTap(_ item: NewsItem) {
        switch item.type {
        case .maintenance:
            showMaintenanceDetail = true
        case .purchase:
            selectedNews = item
        }
    }
}

struct MaintenanceDetailView: View {
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Safe areaの上部にパディングを追加
                Color.white
                    .frame(height: 0)
                    .frame(maxWidth: .infinity)
                    .safeAreaInset(edge: .top) {
                        // カスタムヘッダー
                        HStack {
                            Button(action: {
                                presentationMode.wrappedValue.dismiss()
                            }) {
                                Image(systemName: "chevron.left")
                                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                    .font(.system(size: 17, weight: .semibold))
                            }
                            
                            Spacer()
                            
                            Text("お知らせ")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            
                            Spacer()
                        }
                        .padding(.horizontal, 16)
                        .frame(height: 44)
                        .background(Color.white)
                        .overlay(
                            Divider().background(Color(red: 0.96, green: 0.96, blue: 0.96)),
                            alignment: .bottom
                        )
                    }
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        MaintenanceContent()
                    }
                    .padding()
                }
            }
            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
            .navigationBarHidden(true)
        }
    }
}

struct MaintenanceContent: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Group {
                Text("[メンテナンス]「授業時間設定」のシステムメンテナンスについて")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                
                Text("2024/12/15(日)02:00〜04:00")
                    .font(.system(size: 14))
                
                Text("2024/12/05 10:00")
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
            
            Group {
                Text("いつもご利用いただきありがとうございます。")
                    .padding(.top, 8)
                
                Text("授業時間設定のシステムメンテナンスについてお知らせします。")
            }
            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
            
            VStack(alignment: .leading, spacing: 12) {
                MaintenanceSection(
                    title: "●メンテナンス日時",
                    content: "2024/12/15(日)02:00〜2024/12/15(日)04:00"
                )
                
                MaintenanceSection(
                    title: "●メンテナンス内容",
                    content: "授業時間設定が利用できません。\n※既存の設定している授業時間設定についての閲覧はご利用可能です。"
                )
            }
            .padding(.vertical, 8)
            
            Group {
                Text("ご不便をおかけして申し訳ございません。")
                Text("今後とも、EduKetをよろしくお願いいたします。")
            }
            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
        }
    }
}

struct MaintenanceSection: View {
    let title: String
    let content: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
            
            Text(content)
                .font(.system(size: 14))
                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
        }
    }
}

struct NewsItemRow: View {
    let item: NewsItem
    
    var body: some View {
        HStack(spacing: 12) {
            if item.type == .purchase, let product = item.product {
                if let image = product.getUIImage(at: 0) {
                    Image(uiImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 48, height: 48)
                        .cornerRadius(4)
                }
            } else {
                Image("logo_top")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 48, height: 48)
                    .cornerRadius(0)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(item.title)
                        .font(.system(size: 14))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    
                    Spacer()
                    
                    Text(formatTime(item.date))
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                }
                
                Text(item.message)
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
            
            Image(systemName: "chevron.right")
                .foregroundColor(Color(red: 0.85, green: 0.85, blue: 0.85))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color.white)
    }
    
    private func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}
