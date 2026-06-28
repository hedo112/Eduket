import SwiftUI

struct CompletionView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var isVisible = false
    @State private var showEditView = false
    let product: Product  // 出品した商品データ
    @EnvironmentObject var productStateManager: ProductStateManager
    
    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
                Image("img8")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: geometry.size.width)
                    .opacity(isVisible ? 1 : 0)
                
                Spacer()
                
                Text("出品が完了しました！")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    .padding(24)
                
                VStack(spacing: 16) {
                    Button(action: {
                        dismiss()
                        dismiss()
                    }) {
                        Text("商品出品を続ける")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: UIScreen.main.bounds.width * 0.9)
                            .frame(height: 50)
                            .background(Color(red: 0.33, green: 0.64, blue: 0.79))
                            .cornerRadius(25)
                    }
                    
                    Button(action: {
                        // すでにProductStateManagerに追加されているはずの商品情報を取得
                        if let currentProduct = productStateManager.getProduct(by: product.id) {
                            // 商品情報が見つかった場合は編集画面を表示
                            showEditView = true
                        }
                    }) {
                        Text("商品を編集する")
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
        .fullScreenCover(isPresented: $showEditView) {
            NavigationView {
                // roductStateManagerから最新の商品データを取得して渡す
                if let currentProduct = productStateManager.getProduct(by: product.id) {
                    EnhancedSaleView(isVisible: true, editingProduct: currentProduct)
                        .environmentObject(productStateManager)
                }
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.5)) {
                isVisible = true
            }
        }
    }
}
