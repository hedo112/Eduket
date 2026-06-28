import SwiftUI
import Combine

//コメントモデル
struct Comment: Identifiable {
    let id = UUID()
    let userId: String
    let userName: String
    let userDepartment: String
    let content: String
    let timestamp: Date
    let userImageColor: Color
    let profileImage: Data?  
}

struct CommentView: View {
    let productId: UUID
    @Environment(\.dismiss) var dismiss
    @StateObject private var commentState = CommentStateManager.shared
    @State private var commentText = ""
    @State private var isCommentValid = false
    @State private var textHeight: CGFloat = 44
    @EnvironmentObject private var userSettings: UserSettings
    
    struct PredefinedMessage: Identifiable, Hashable {
        let id = UUID()
        let buttonText: String
        let messageText: String
        
        func hash(into hasher: inout Hasher) {
            hasher.combine(id)
        }
        
        static func == (lhs: PredefinedMessage, rhs: PredefinedMessage) -> Bool {
            lhs.id == rhs.id
        }
    }
    
    private let messages = [
        PredefinedMessage(
            buttonText: "値下げの依頼",
            messageText: "コメント失礼します。こちらの商品の購入を検討しているのですが、値下げは可能でしょうか。"
        ),
        PredefinedMessage(
            buttonText: "購入可能か確認する",
            messageText: "こんにちは。こちらの商品はまだ購入可能でしょうか。"
        ),
        PredefinedMessage(
            buttonText: "写真の追加を依頼",
            messageText: "コメント失礼します。商品の写真を追加していただいでもよろしいでしょうか。"
        )
    ]
    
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
    
    private func getDepartmentAndGrade() -> String {
        guard let profile = userSettings.profile else { return "" }
        let faculty = profile.faculty.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ?
            "未設定" : profile.faculty
        
        if let grade = calculateGrade() {
            return "\(faculty)/\(grade)年生"
        }
        return faculty
    }
    
    var body: some View {
        VStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 16) {
                    ForEach(commentState.getComments(forProduct: productId)) { comment in
                        CommentCell(comment: comment)
                    }
                }
                .padding()
            }
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(messages) { message in
                        Button(action: {
                            commentText = message.messageText
                            isCommentValid = true
                        }) {
                            Text(message.buttonText)
                                .font(.system(size: 14))
                                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .background(Color.white)
                                .cornerRadius(20)
                                .shadow(color: Color.black.opacity(0.1), radius: 1)
                        }
                    }
                }
                .padding(.horizontal)
            }
            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
            
            HStack(spacing: 8) {
                HStack(spacing: 8) {
                    AdaptiveInputField(text: $commentText, height: $textHeight, isChat: false)
                }
                
                Button(action: {
                    if isCommentValid {
                        sendComment()
                    }
                }) {
                    Text("送信")
                        .foregroundColor(.white)
                        .font(.system(size: 17))
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(isCommentValid ? Color(red: 0.33, green: 0.64, blue: 0.79) : Color.gray)
                        .cornerRadius(8)
                }
                .disabled(!isCommentValid)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
        }
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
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
            ToolbarItem(placement: .principal) {
                Text("コメント")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
            }
        }
        .onChange(of: commentText) { newValue in
            isCommentValid = !newValue.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        }
    }
    
    private func sendComment() {
        guard let profile = userSettings.profile else {
            print("❌ Profile is nil")
            return
        }
        
        // ここで現在のニックネームをログ出力して確認
        print("🔵 Debugging nickname:")
        print("🔵 Raw nickname from profile: \(profile.nickname)")
        print("🔵 Nickname empty check: \(profile.nickname.isEmpty)")
        print("🔵 Nickname whitespace check: \(profile.nickname.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)")
        
        // displayNameの設定を修正
        let displayName = profile.nickname.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "ゲスト" : profile.nickname
        
        let newComment = Comment(
            userId: "current_user_id",
            userName: displayName,
            userDepartment: getDepartmentAndGrade(),
            content: commentText,
            timestamp: Date(),
            userImageColor: Color(red: 0.42, green: 0.73, blue: 0.40),
            profileImage: profile.profileImage
        )
        
        print("🔵 Comment created with name: \(displayName)")
        print("🔵 Username in comment: \(newComment.userName)")
        print("🔵 Has image: \(newComment.profileImage != nil)")
        
        commentState.addComment(newComment, forProduct: productId)
        commentText = ""
        isCommentValid = false
        textHeight = 44
    }
    
}
