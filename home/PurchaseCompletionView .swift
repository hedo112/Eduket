import SwiftUI

// 購入完了画面
struct PurchaseCompletionView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var navigateToChat = false
    @State private var isVisible = false
    let productId: UUID
    let product: Product
    @EnvironmentObject var productStateManager: ProductStateManager
    @StateObject private var chatState = ChatStateManager.shared
    @State private var selectedTab: Int = 1
    
    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
                Image("img9")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: geometry.size.width)
                    .opacity(isVisible ? 1 : 0)
                
                Spacer()
                
                Text("購入が完了しました！")
                    .font(.system(size: 34, weight: .bold, design: .default))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    .padding(24)
                
                VStack(spacing: 16) {
                    Button(action: {
                        createChatRoomAndNavigate()
                    }) {
                        Text("出品者にメッセージを送る")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: UIScreen.main.bounds.width * 0.9)
                            .frame(height: 50)
                            .background(Color(red: 0.33, green: 0.64, blue: 0.79))
                            .cornerRadius(25)
                    }
                    
                    Button(action: {
                        productStateManager.markAsSold(productId: productId)
                        dismiss()
                        dismiss()
                    }) {
                        Text("ホームに戻る")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: UIScreen.main.bounds.width * 0.9)
                            .frame(height: 50)
                            .background(Color(red: 0.73, green: 0.73, blue: 0.73))
                            .cornerRadius(25)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 50)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.white)
        }
        .edgesIgnoringSafeArea(.all)
        .navigationBarHidden(true)
        .fullScreenCover(isPresented: $navigateToChat) {
            if let room = chatState.chatRooms.first(where: { $0.productId == productId }) {
                NavigationView {
                    ChatRoomView(
                        room: room,
                        selectedTab: $selectedTab,
                        isFromPurchase: true
                    )
                }
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.5)) {
                isVisible = true
            }
        }
    }
    
    private func createChatRoomAndNavigate() {
        if chatState.getChatRoom(for: productId) == nil {
            let room = ChatRoom(
                productId: productId,
                productImage: product.images[0],
                productTitle: product.title,
                lastMessage: "",
                timestamp: Date()
            )
            
            chatState.chatRooms.append(room)
        }
        
        navigateToChat = true
    }
}

// TabViewのメッセージタブ用のビュー
// MessageTabIcon
struct MessageTabIcon: View {
    @StateObject private var chatState = ChatStateManager.shared
    @State private var showChatList = false
    @State private var selectedTab: Int = 1
    
    var body: some View {
        Button(action: {
            showChatList = true
        }) {
            VStack(spacing: 4) {
                Image(systemName: "bubble.left.and.bubble.right")
                    .font(.system(size: 24))
                    .foregroundColor(.gray)
                Text("メッセージ")
                    .font(.system(size: 10))
                    .foregroundColor(.gray)
            }
        }
        .sheet(isPresented: $showChatList) {
            NavigationView {
                ChatRoomListView(isVisible: true, selectedTab: $selectedTab)
            }
        }
    }
}

// プレビュー
struct ChatView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            // プレビュー用にダミーの値を設定
            ChatRoomListView(isVisible: true, selectedTab: .constant(1))
        }
    }
}
