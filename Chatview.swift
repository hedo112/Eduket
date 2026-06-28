import SwiftUI

// モデル定義
struct ChatRoom: Identifiable {
    let id: UUID
    let productId: UUID
    let productImage: String
    let productTitle: String
    var lastMessage: String
    var timestamp: Date
    var messages: [ChatMessage]
    
    init(productId: UUID, productImage: String, productTitle: String, lastMessage: String = "", timestamp: Date = Date()) {
        self.id = UUID()
        self.productId = productId
        self.productImage = productImage
        self.productTitle = productTitle
        self.lastMessage = lastMessage
        self.timestamp = timestamp
        self.messages = []
    }
}

struct ChatMessage: Identifiable {
    let id = UUID()
    let content: String
    let isFromUser: Bool
    let timestamp: Date
}

//時間割ダミー
struct ScheduleView: View {
    let daysOfWeek = ["月", "火", "水", "木", "金"]
    let periods = ["1", "2", "3", "4", "5", "6"]
    let schedule: [[Bool]] = [
        [true, false, true, false, false],
        [false, true, false, true, false],
        [true, false, true, false, false],
        [false, true, false, true, false],
        [true, false, true, false, false],
        [false, true, false, true, false]
    ]
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 0) {
            // Navigation bar with close button
            HStack {
                Button(action: {
                    dismiss()
                }) {
                    Image(systemName: "xmark")
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .font(.system(size: 17))
                }
                .frame(width: 44, height: 44)
                
                Spacer()
                
                Text("授業時間確認")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                
                Spacer()
                
                // Empty view for symmetry
                Color.clear
                    .frame(width: 44, height: 44)
            }
            .padding(.horizontal, 16)
            .frame(height: 44)
            .background(Color.white)
            .overlay(
                Divider()
                    .background(Color(red: 0.96, green: 0.96, blue: 0.96)),
                alignment: .bottom
            )
            
            // Profile section
            HStack(spacing: 12) {
                Circle()
                    .fill(Color.pink)
                    .frame(width: 60, height: 60)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("ゆいかさんの授業時間")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    Text("デザイン学部/4年生")
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                }
                
                Spacer()
            }
            .padding(16)
            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
            
            Text("\(formattedDate())更新")
           .font(.system(size: 12))
           .foregroundColor(.gray)
           .padding(.vertical, 16)
            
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
            .background(Color(.systemGray5))
            .cornerRadius(8)
            .padding(.horizontal, 16)
            
            Spacer()
        }
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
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
    
    private func formattedDate() -> String {
            let date = Date()
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy年M月d日"
            return formatter.string(from: date)
        }
}



class ChatStateManager: ObservableObject {
    static let shared = ChatStateManager()
    @Published var chatRooms: [ChatRoom] = []
    
    func addMessage(_ content: String, to roomId: UUID, isFromUser: Bool) {
        guard let index = chatRooms.firstIndex(where: { $0.id == roomId }) else { return }
        
        let message = ChatMessage(
            content: content,
            isFromUser: isFromUser,
            timestamp: Date()
        )
        
        DispatchQueue.main.async {
            self.chatRooms[index].messages.append(message)
            self.chatRooms[index].lastMessage = content
            self.chatRooms[index].timestamp = message.timestamp
            self.objectWillChange.send()
            
            // ユーザーのメッセージの場合、自動返信を送信
            if isFromUser {
                self.sendAutoReply(to: roomId)
            }
        }
    }
    
    private func sendAutoReply(to roomId: UUID) {
        //自動返信デモ
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            let replies = [
                "商品購入ありがとうございます！\nこちらこそよろしくお願いします！",
                "13時頃でも大丈夫です。\nその時間帯で調整させていただきます。",
                "承知いたしました！\n当日はよろしくお願いいたします。",
                "また機会があればよろしくお願いします！😆",
                "今どこにいますか？🤔",
                "今日の服装とか教えて欲しいです！",
                "こんにちは！",
                "よろしくお願いします！！"
                
            ]
            
            // ランダムに返信を選択
            if let reply = replies.randomElement() {
                self.addMessage(reply, to: roomId, isFromUser: false)
            }
        }
    }
    
    func getChatRoom(for productId: UUID) -> ChatRoom? {
        return chatRooms.first { $0.productId == productId }
    }
}

// AdaptiveInputField の実装
struct AdaptiveInputField: View {
    @Binding var text: String
    @Binding var height: CGFloat
    let isChat: Bool
    
    var body: some View {
        ZStack(alignment: .leading) {
            if text.isEmpty {
                HStack(spacing: 8) {
                    Image(systemName: "pencil")
                        .foregroundColor(.gray)
                        .font(.system(size: 17))
                    
                    Text(isChat ? "新規メッセージを作成" : "新規コメントを作成")
                        .foregroundColor(.gray)
                        .font(.system(size: 14))
                }
                .padding(.leading, 12)
            }
            
            UITextViewWrapper(text: $text, calculatedHeight: $height)
                .frame(minHeight: 44, maxHeight: height)
                .padding(.horizontal, 12)
        }
        .frame(height: height)
        .background(Color.white)
        .cornerRadius(10)
    }
}

struct UITextViewWrapper: UIViewRepresentable {
    @Binding var text: String
    @Binding var calculatedHeight: CGFloat
    
    func makeCoordinator() -> Coordinator {
        Coordinator(text: $text, height: $calculatedHeight)
    }
    
    func makeUIView(context: Context) -> UITextView {
        let textView = UITextView()
        textView.delegate = context.coordinator
        textView.font = .systemFont(ofSize: 14)
        textView.backgroundColor = .clear
        textView.isScrollEnabled = false
        textView.textContainerInset = UIEdgeInsets(top: 12, left: 24, bottom: 12, right: 0)
        textView.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        return textView
    }
    
    func updateUIView(_ uiView: UITextView, context: Context) {
        if uiView.text != text {
            uiView.text = text
        }
        
        let size = uiView.sizeThatFits(CGSize(width: uiView.bounds.width, height: .infinity))
        DispatchQueue.main.async {
            calculatedHeight = max(44, size.height)
        }
    }
    
    class Coordinator: NSObject, UITextViewDelegate {
        @Binding var text: String
        @Binding var calculatedHeight: CGFloat
        
        init(text: Binding<String>, height: Binding<CGFloat>) {
            _text = text
            _calculatedHeight = height
        }
        
        func textViewDidChange(_ textView: UITextView) {
            text = textView.text
            let size = textView.sizeThatFits(CGSize(width: textView.bounds.width, height: .infinity))
            calculatedHeight = max(44, size.height)
        }
    }
}

// メッセージセル
struct MessageCell: View {
    let message: ChatMessage
    @Binding var showSchedule: Bool
    
    var body: some View {
        if message.isFromUser {
            // 自分のメッセージ
            HStack(alignment: .bottom) {
                Spacer()
                VStack(alignment: .trailing, spacing: 4) {
                    Text(message.content)
                        .font(.system(size: 14))
                        .foregroundColor(.white)
                        .padding(12)
                        .background(Color(red: 0.33, green: 0.64, blue: 0.79))
                        .cornerRadius(16)
                    
                    Text(formatTime(message.timestamp))
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                }
            }
            .padding(.horizontal, 16)
        } else {
            // 相手のメッセージダミー
            VStack(alignment: .leading, spacing: 8) {
                HStack(spacing: 8) {
                    Button(action: {
                        showSchedule = true
                    }) {
                        Circle()
                            .fill(Color.pink)
                            .frame(width: 32, height: 32)
                    }
                    
                    HStack(spacing: 4) {
                        Text("ゆいか")
                            .font(.system(size: 14))
                        Text("デザイン学部/4年生")
                            .font(.system(size: 12))
                            .foregroundColor(.gray)
                    }
                }
                .padding(.horizontal, 16)
                
                HStack(alignment: .bottom) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(message.content)
                            .font(.system(size: 14))
                            .foregroundColor(.black)
                            .padding(12)
                            .background(Color(.systemGray5))
                            .cornerRadius(16)
                        
                        Text(formatTime(message.timestamp))
                            .font(.system(size: 12))
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                }
                .padding(.horizontal, 16)
            }
        }
    }
    
    private func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

// チャットルーム一覧画面
struct ChatRoomListView: View {
    let isVisible: Bool
    @StateObject private var chatState = ChatStateManager.shared
    @EnvironmentObject var userSettings: UserSettings
    @EnvironmentObject var productStateManager: ProductStateManager
    @Environment(\.dismiss) private var dismiss
    @State private var selectedRoomId: UUID?
    @Binding var selectedTab: Int
    
    var body: some View {
        VStack(spacing: 0) {
            // ヘッダー部分
            HStack {
                Text("トークルーム")
                    .font(.system(size: 21, weight: .semibold))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
            }
            .frame(height: 60)
            .frame(maxWidth: .infinity)
            .background(Color.white)
            
            // リスト部分
            ScrollView {
                LazyVStack(spacing: 0) {
                    if chatState.chatRooms.isEmpty {
                        GeometryReader { geometry in
                            VStack(spacing: 16) {
                                Image(systemName: "bubble.left.and.bubble.right")
                                    .font(.system(size: 80))
                                    .foregroundColor(Color.gray)
                                Text("トークルームはまだありません")
                                    .font(.system(size: 17))
                                    .foregroundColor(.gray)
                            }
                            .frame(
                                width: geometry.size.width,
                                height: geometry.size.height,
                                alignment: .center
                            )
                            .position(
                                x: geometry.size.width / 2,
                                y: geometry.size.height / 2
                            )
                        }
                        .frame(height: UIScreen.main.bounds.height - 200) // ヘッダーとタブバーの高さ
                    } else {
                        ForEach(chatState.chatRooms) { room in
                            NavigationLink(destination: ChatRoomView(room: room, selectedTab: $selectedTab, isFromPurchase: false)) {
                                ChatRoomRow(room: room)
                            }
                            
                            Divider()
                                .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                        }
                    }
                }
            }
            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        }
        .navigationBarHidden(true)
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
    }
}

// チャットルーム行の表示用のView
struct ChatRoomRow: View {
    let room: ChatRoom
    
    var body: some View {
        NavigationLink(destination: ChatRoomView(room: room, selectedTab: .constant(1), isFromPurchase: false)) {
            HStack(spacing: 12) {
                Image(room.productImage)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 48, height: 48)
                    .cornerRadius(4)
                
                VStack(alignment: .leading, spacing: 4) {
                    HStack(alignment: .top) {
                        Text(room.productTitle)
                            .font(.system(size: 14))
                            .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            .lineLimit(1)
                        
                        Spacer()
                        
                        Text(formatTime(room.timestamp))
                            .font(.system(size: 12))
                            .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                    }
                    
                    Text(room.lastMessage)
                        .font(.system(size: 12))
                        .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                        .lineLimit(1)
                }
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14))
                    .foregroundColor(Color(red: 0.85, green: 0.85, blue: 0.85))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color.white)
        }
    }
                        
                        private func formatTime(_ date: Date) -> String {
                            let formatter = DateFormatter()
                            formatter.timeStyle = .short
                            return formatter.string(from: date)
                        }
                    }

                    //購入内容確認ボタン
                    struct OrderButton: View {
                        let action: () -> Void
                        
                        var body: some View {
                            Button(action: action) {
                                ZStack {
                                    Circle()
                                        .fill(Color(red: 0.42, green: 0.73, blue: 0.40))
                                        .frame(width: 60, height: 60)
                                    
                                    VStack(spacing: 2) {
                                        Image(systemName: "chineseyuanrenminbisign.arrow.trianglehead.counterclockwise.rotate.90")
                                            .font(.system(size: 33, weight: .semibold))
                                            .foregroundColor(.white)
                                        
                                    }
                                }
                            }
                        }
                    }


//トークルームを2つ用意する
struct ChatRoomView: View {
    let room: ChatRoom
    @StateObject private var chatState = ChatStateManager.shared
    @EnvironmentObject var userSettings: UserSettings
    @EnvironmentObject var productStateManager: ProductStateManager
    @Environment(\.presentationMode) var presentationMode
    @State private var messageText: String
    @State private var textHeight: CGFloat = 44
    @Binding var selectedTab: Int
    let isFromPurchase: Bool
    @State private var showChatList = false
    @State private var showProductDetail = false
    @State private var showSchedule = false
    @State private var scrollToBottom = false
    
    private var product: Product? {
        productStateManager.getProduct(by: room.productId)
    }
    
    init(room: ChatRoom, selectedTab: Binding<Int>, isFromPurchase: Bool) {
        self.room = room
        self._selectedTab = selectedTab
        self.isFromPurchase = isFromPurchase
        let initialMessage = isFromPurchase ? "商品購入させていただきました！\n取引終了までよろしくお願いします！" : ""
        self._messageText = State(initialValue: initialMessage)
    }
    
    private var messages: [ChatMessage] {
        if let updatedRoom = chatState.chatRooms.first(where: { $0.id == room.id }) {
            return updatedRoom.messages
        }
        return room.messages
    }
    
    private var messagesByDate: [(Date, [ChatMessage])] {
        let calendar = Calendar.current
        let grouped = Dictionary(grouping: messages) { message in
            calendar.startOfDay(for: message.timestamp)
        }
        return grouped.sorted { $0.key < $1.key }
    }
    
    private let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy年M月d日(E)"
        formatter.locale = Locale(identifier: "ja_JP")
        return formatter
    }()
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            VStack(spacing: 0) {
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
                    
                    Text("メッセージ")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    
                    Spacer()
                }
                .frame(height: 60)
                .padding(.horizontal, 16)
                .background(Color.white)
                .overlay(
                    Divider().background(Color(red: 0.96, green: 0.96, blue: 0.96)),
                    alignment: .bottom
                )
                
                HStack {
                    Image(systemName: "lightbulb.max")
                        .foregroundColor(Color(red: 0.42, green: 0.73, blue: 0.40))
                        .font(.system(size: 14, weight: .semibold))
                    
                    Spacer()
                    
                    Text("アイコンをタップしてトーク相手の授業時間を確認しましょう")
                        .font(.system(size: 12, weight: .regular))
                        .foregroundColor(Color(red: 0.42, green: 0.73, blue: 0.40))
                    
                    Spacer()
                }
                .frame(height: 44)
                .padding(.vertical, 4)
                .padding(.horizontal, 16)
                .background(Color.white)
                
                ScrollViewReader { proxy in
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(messagesByDate, id: \.0) { date, messagesForDate in
                                Text(dateFormatter.string(from: date))
                                    .font(.system(size: 12))
                                    .foregroundColor(.gray)
                                    .padding(.vertical, 8)
                                
                                ForEach(messagesForDate) { message in
                                    MessageCell(message: message, showSchedule: $showSchedule)
                                        .id(message.id) // メッセージにIDを設定
                                }
                            }
                            
                            // 空のビューを追加して最下部のアンカーポイントとする
                            Color.clear
                                .frame(height: 1)
                                .id("bottom")
                        }
                        .padding(.vertical)
                    }
                    .onChange(of: messages.count) { _ in
                        // メッセージが追加されたら最下部にスクロール
                        withAnimation {
                            proxy.scrollTo("bottom", anchor: .bottom)
                        }
                    }
                    .onAppear {
                        // 画面表示時に最下部にスクロール
                        proxy.scrollTo("bottom", anchor: .bottom)
                    }
                }
                
                VStack(spacing: 0) {
                    HStack(spacing: 8) {
                        AdaptiveInputField(
                            text: $messageText,
                            height: $textHeight,
                            isChat: true
                        )
                        
                        Button(action: {
                            if !messageText.isEmpty {
                                sendMessage()
                            }
                        }) {
                            Text("送信")
                                .foregroundColor(.white)
                                .font(.system(size: 17))
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(!messageText.isEmpty ? Color(red: 0.33, green: 0.64, blue: 0.79) : Color.gray)
                                .cornerRadius(8)
                        }
                        .disabled(messageText.isEmpty)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                }
            }
            
            OrderButton(action: { showProductDetail = true })
                .padding(.trailing, 16)
                .padding(.bottom, 80)
        }
        .navigationBarHidden(true)
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        .sheet(isPresented: $showProductDetail) {
            if let product = product {
                NavigationView {
                    ProductDetailView(product: product, isLiked: false)
                        .environmentObject(productStateManager)
                        .onAppear {
                            productStateManager.markAsSold(productId: product.id)
                        }
                }
            }
        }
        .sheet(isPresented: $showSchedule) {
            ScheduleView()
        }
    }
    
    private func sendMessage() {
        guard !messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        
        chatState.addMessage(
            messageText.trimmingCharacters(in: .whitespacesAndNewlines),
            to: room.id,
            isFromUser: true
        )
        
        withAnimation {
            messageText = ""
            textHeight = 44
        }
    }
}
