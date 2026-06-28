import SwiftUI

//商品説明
struct DynamicHeightTextEditor: View {
    @Binding var text: String
    @State private var textHeight: CGFloat = 100
    @State private var showAlert = false
    let maxCharacterCount = 500
    
    let placeholder = "どんなものに使うか記入しましょう。\n\n(例) 1年生のスキル演習の授業で使う3冊です。定価は¥3200です。\n必要がなくなってしまったため出品させていただきます。"
    
    var body: some View {
        VStack(alignment: .leading) {
            ZStack(alignment: .topLeading) {
                TextEditor(text: $text)
                    .font(.system(size: 14))
                    .frame(height: max(100, textHeight))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                
                if text.isEmpty {
                    Text(placeholder)
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 16)
                }
            }
            
            // 文字数カウンター
            Text("\(text.count)/\(maxCharacterCount)")
                .font(.system(size: 12))
                .foregroundColor(.gray)
                .padding(.horizontal, 16)
                .padding(.vertical,12)
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
        .onChange(of: text) { newValue in
            if newValue.count > maxCharacterCount {
                text = String(newValue.prefix(maxCharacterCount))
                showAlert = true
            }
            
            let size = CGSize(width: UIScreen.main.bounds.width - 40, height: .infinity)
            let estimatedSize = newValue.boundingRect(
                with: size,
                options: [.usesLineFragmentOrigin, .usesFontLeading],
                attributes: [.font: UIFont.systemFont(ofSize: 14)],
                context: nil
            )
            textHeight = estimatedSize.height + 30
        }
        .alert(isPresented: $showAlert) {
            Alert(
                title: Text("文字数制限"),
                message: Text("商品説明は180文字までです"),
                dismissButton: .default(Text("OK"))
            )
        }
    }
}

// ProductTemplateモデル
struct ProductTemplate: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let shortDescription: String
    
    init(title: String, description: String) {
        self.title = title
        self.description = description
        // 説明文が長い場合は省略して表示
        if description.count > 50 {
            self.shortDescription = String(description.prefix(50)) + "..."
        } else {
            self.shortDescription = description
        }
    }
}

class TemplateManager: ObservableObject {
    static let templates: [ProductTemplate] = [
        ProductTemplate(
            title: "例）教科書",
            description: "定価○○円です。○○先生の○○の授業で使用します。\n\n\n\n●状態：〇〇年の時に購入し、カバーを外さずに使用しました。\n\n●カバー：あり・帯あり。\n\n●ヤケ：なし\n\n●ヨレ：なし\n\n●スレ：なし"
        ),
        ProductTemplate(
            title: "例）画材",
            description: "定価○○円です。\n\n\n\n●状態：〇〇年の時に購入し、〇〇に使用しました。\n\n●内容物：各色〇〇本含まれております。残量は〇〇ほどです。\n\n●その他、注意事項：こちらの商品は即購入していただいて構いません。\n\n中古品ということをご理解の上ご検討ください。"
        ),
        ProductTemplate(
            title: "例）雑貨",
            description: "○○(メーカー名)の○○で定価は○○円です。〇〇年の時に購入しました。かなり使用しましたが、美品です。保存袋付きです。\n\n\n\n●サイズ：縦 〇〇cm、横 〇〇cm\n\n●付属品：保存袋\n\n●その他、注意事項：なし"
        )
    ]
}

// TemplateItemView
struct TemplateSelectionSheet: View {
    @Environment(\.dismiss) private var dismiss
    let onTemplateSelected: (ProductTemplate) -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            // Custom Header
            HStack {
                Button(action: {
                    dismiss()
                }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                        .font(.system(size: 17, weight: .semibold))
                }
                
                Spacer()
                
                Text("テンプレート")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                
                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(height: 60)
            .background(Color.white)
            .overlay(
                Divider()
                    .background(Color(red: 0.96, green: 0.96, blue: 0.96)),
                alignment: .bottom
            )
            
            // Template Content
            ScrollView {
                VStack(spacing: 16) {
                    ForEach(TemplateManager.templates) { template in
                        VStack(alignment: .leading, spacing: 8) {
                            Text(template.title)
                                .font(.system(size: 17))
                                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                            
                            Text(template.description)
                                .font(.system(size: 14))
                                .foregroundColor(.gray)
                                .lineLimit(2)
                            
                            Button(action: {
                                onTemplateSelected(template)
                                dismiss()
                            }) {
                                Text("このテンプレートを使用する")
                                    .font(.system(size: 14))
                                    .foregroundColor(Color(red: 0.42, green: 0.73, blue: 0.40))
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 32)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(Color(red: 0.42, green: 0.73, blue: 0.40), lineWidth: 0.5)
                                    )
                            }
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(8)
                    }
                }
                .padding()
            }
            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        }
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        .navigationBarHidden(true)
    }
}
