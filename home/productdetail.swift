import SwiftUI

struct HomeView: View {
    let isVisible: Bool
    @EnvironmentObject private var productStateManager: ProductStateManager
    @EnvironmentObject private var userSettings: UserSettings
    @State private var searchText = ""
    @State private var selectedGrade: String?
    @State private var selectedFaculty: String?
    @State private var lastUpdateTime: Date = Date()
    @State private var shouldDismiss = false
      
    //デバック
    private func debugPrintProducts() {
            let filteredProducts = productStateManager.getFilteredProducts(
                searchText: searchText,
                grade: selectedGrade,
                faculty: selectedFaculty
            )
            print("Debug - Total products: \(productStateManager.getAllProducts().count)")
            print("Debug - Filtered products: \(filteredProducts.count)")
            print("Debug - Search text: \(searchText)")
            print("Debug - Selected grade: \(String(describing: selectedGrade))")
            print("Debug - Selected faculty: \(String(describing: selectedFaculty))")
        }

    
    // MARK: - Static Data
    private static let initialProducts: [Product] = [
       
        Product(
                              title: "きちんと身につくillustrationの本",
                              price: 1000,
                              images: ["dummy4_1", "dummy4_2"], // 複数の画像を設定
                              description: "1年生のスキル演習の授業で使いました。定価は2200円です。\n\n何か質問がある場合、気軽にどうぞ！",
                              studentCategory: "1年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#未使用に近い",],
                              sellerName: "タイキ",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "3年生",
                              sellerGender: "男性"
                          ),
                          
                          Product(
                              title:"天文学事典",
                              price: 900,
                              images: ["dummy3_1bs"], // 複数の画像を設定
                              description: "天文の世界の授業で使いました。\n\n前期で使用しましたが状態は綺麗です。不要になってしまったため、無料で譲渡します。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "ゆき",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "3年生",
                              sellerGender: "女性"
                          ),
                          
                          Product(
                              title: "情報リテラシー",
                              price: 0,
                              images: ["dummy2_1bs"], // 複数の画像を設定
                              description: "情報リテラシーの授業で使いました。\n\n前期で使用しましたが状態は綺麗です。不要になってしまったため、無料で譲渡します。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "ゆき",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "3年生",
                              sellerGender: "女性"
                          ),
                          
                          Product(
                              title: "きちんと身につくillustrationの本",
                              price: 800,
                              images: ["dummy4_3"], // 複数の画像を設定
                              description: "1年生のスキル演習の授業で使いました。\n\n一度も使わなかったので新品・未使用です。",
                              studentCategory: "1年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "翼",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "4年生",
                              sellerGender: "無回答"
                          ),
                          
                          Product(
                              title: "きちんと身につくillustrationの本",
                              price: 1000,
                              images: ["dummy4_3"], // 複数の画像を設定
                              description: "1年生のスキル演習の授業で使いました。\n\n一度も使わなかったので新品・未使用です。",
                              studentCategory: "1年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "翼",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性" ,
                              isSoldOut: true
                          ),
                          
                          Product(
                              title: "きちんと身につくPhotoshopの本",
                              price: 800,
                              images: ["dummy3_1","dummy3_2"], // 複数の画像を設定
                              description: "1年生のスキル演習の授業で使いました。\n\n一度も使わなかったので新品・未使用です。",
                              studentCategory: "1年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "翼",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性"
                              //isSoldOut: true
                          ),
                          
                          Product(
                              title: "きちんと身につくPhotoshopの本",
                              price: 0,
                              images: ["dummy1","dummy3_1","dummy3_2"], // 複数の画像を設定
                              description: "1年生のスキル演習の授業で使いました。\n\n一度も使わなかったので新品・未使用です。",
                              studentCategory: "1年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "けんや",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性",
                              isSoldOut: true
                          ),
                          
                          Product(
                              title:"ベーシック創薬化学",
                              price: 550,
                              images: ["dummy6_2bs","dummy6_3bs","dummy6_1bs"], // 複数の画像を設定
                              description: "創薬学1の授業で利用しましたが、不要になってしまったため出品させていただきます。",
                              studentCategory: "2年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "やまだ",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "女性"
                          ),
                          
                          Product(
                              title: "コンピュータ概論Ⅱ",
                              price: 1000,
                              images: ["dummy6_1ds"], // 複数の画像を設定
                              description: "2年生のコンピュータ概論の授業で使いました。\n\n書き込み等はなく、状態はとても綺麗です。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "りょうか",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "3年生",
                              sellerGender: "女性",
                              isSoldOut: true
                          ),
                          
                          
                          Product(
                              title: "PASSPORT　英語の教科書",
                              price: 300,
                              images: ["dummy5_1","dummy5_3"], // 複数の画像を設定
                              description: "2年生の英語の授業で使いました。\n\n書き込み等があります。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#書き込みあり",],
                              sellerName: "りょうか",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "4年生",
                              sellerGender: "女性"
                              //isSoldOut: true
                          ),
                          
                          Product(
                              title: "PASSPORT\n\n英語の教科書",
                              price: 500,
                              images: ["dummy5_1","dummy5_3"], // 複数の画像を設定
                              description: "2年生の英語の授業で使いました。\n\n書き込み等があります。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#書き込みあり",],
                              sellerName: "りょうか",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "4年生",
                              sellerGender: "女性"
                              //isSoldOut: true
                          ),
                          
                          Product(
                              title: "PASSPORT\n\n英語の教科書",
                              price: 200,
                              images: ["dummy5_1","dummy5_3"], // 複数の画像を設定
                              description: "2年生の英語の授業で使いました。\n\n書き込み等があります。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#書き込みあり",],
                              sellerName: "りょうか",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "4年生",
                              sellerGender: "無回答" ,
                              isSoldOut: true
                          ),
                          
                          Product(
                              title: "コンピュータ概論Ⅱ",
                              price: 1000,
                              images: ["dummy6_1ds"], // 複数の画像を設定
                              description: "2年生のコンピュータ概論の授業で使いました。\n\n書き込み等はなく、状態はとても綺麗です。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "りょうか",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "3年生",
                              sellerGender: "女性" ,
                              isSoldOut: true
                          ),
                          
                          Product(
                              title: "コンピュータ概論Ⅱ",
                              price: 900,
                              images: ["dummy6_1ds"], // 複数の画像を設定
                              description: "2年生のコンピュータ概論の授業で使いました。\n\n書き込み等はなく、状態はとても綺麗です。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "りょうか",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "3年生",
                              sellerGender: "無回答",
                              isSoldOut: true
                          ),
                          
                          Product(
                              title: "コンピュータ概論Ⅱ",
                              price: 1500,
                              images: ["dummy6_1ds"], // 複数の画像を設定
                              description: "2年生のコンピュータ概論の授業で使いました。\n\n書き込み等はなく、状態はとても綺麗です。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "りょうか",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "3年生",
                              sellerGender: "女性"
                              //isSoldOut: true
                          ),
                          
                          Product(
                              title: "コンピュータ概論Ⅱ",
                              price: 0,
                              images: ["dummy6_1ds"], // 複数の画像を設定
                              description: "2年生のコンピュータ概論の授業で使いました。\n\n書き込み等はなく、状態はとても綺麗です。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "あやふや",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "3年生",
                              sellerGender: "男性"
                              //isSoldOut: true
                          ),
                          
                          Product(
                              title: "コンピュータ概論Ⅰ",
                              price: 800,
                              images: ["dummy7_1ds"], // 複数の画像を設定
                              description: "1年生のコンピュータ概論の授業で使いました。\n\n書き込み等はなく、状態はとても綺麗です。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "櫂",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "3年生",
                              sellerGender: "男性"
                              //isSoldOut: true
                          ),
                          
                          Product(
                              title: "コンピュータ概論Ⅰ",
                              price: 400,
                              images: ["dummy7_1ds"], // 複数の画像を設定
                              description: "1年生のコンピュータ概論の授業で使いました。\n\n書き込み等はなく、状態はとても綺麗です。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "りち",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "3年生",
                              sellerGender: "無回答"
                              //isSoldOut: true
                          ),
                          
                          Product(
                              title: "戦略提携(アライアンス) グループ経営と連携戦略",
                              price: 1000,
                              images: ["dummy8_1ds"], // 複数の画像を設定
                              description: "2年生のマネジメントの授業で使いました。\n\n書き込み等はなく、状態はとても綺麗です。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "はるこ",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "4年生",
                              sellerGender: "女性"
                              //isSoldOut: true
                          ),
                          
                          Product(
                              title: "戦略提携(アライアンス) グループ経営と連携戦略",
                              price: 600,
                              images: ["dummy8_1ds"], // 複数の画像を設定
                              description: "2年生のマネジメントの授業で使いました。\n\n書き込み等はなく、状態はとても綺麗です。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "そうや",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "3年生",
                              sellerGender: "男性"
                              // isSoldOut: true
                          ),
                          
                          Product(
                              title: "水生絵の具パレット（画材）",
                              price: 0,
                              images: ["dummy10_1ds","dummy10_2ds"], // 複数の画像を設定
                              description: "3年生の専門演習で使う予定でしたが、必要なくなったため出品します。",
                              studentCategory: "すべての学年",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "隆聖",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性"
                              // isSoldOut: true
                          ),
                          
                          Product(
                              title: "水生絵の具パレット（画材）",
                              price: 0,
                              images: ["dummy9_1ds","dummy9_2ds"], // 複数の画像を設定
                              description: "3年生の専門演習で使う予定でしたが、必要なくなったため出品します。",
                              studentCategory: "すべての学年",
                              departmentCategory: "デザイン学部",
                              condition: ["#目立った傷や汚れなし",],
                              sellerName: "seina",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "4年生",
                              sellerGender: "女性"
                              // isSoldOut: true
                          ),
                          
                          Product(
                              title: "ラドール　プレミックス(画材)",
                              price: 0,
                              images: ["dummy9_1ds","dummy9_2ds"], // 複数の画像を設定
                              description: "3年生の専門演習で使う予定でしたが、必要なくなったため出品します。",
                              studentCategory: "すべての学年",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "隆聖",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性",
                              isSoldOut: true
                          ),
                          
                          Product(
                              title: "ラドール　プレミックス(画材)",
                              price: 0,
                              images: ["dummy9_1ds","dummy9_2ds"], // 複数の画像を設定
                              description: "3年生の専門演習で使う予定でしたが、必要なくなったため出品します。",
                              studentCategory: "すべての学年",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "nanase",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性"
                              //isSoldOut: true
                          ),
                          
                          Product(
                              title: "アクリル絵の具セット(画材)",
                              price: 200,
                              images: ["dummy11_1ds","dummy11_2ds","dummy11_3ds"], // 複数の画像を設定
                              description: "必要なくなったため出品します。",
                              studentCategory: "すべての学年",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "郁哉",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性"
                              //isSoldOut: true
                          ),
                          
                          Product(
                              title: "アクリル絵の具セット(画材)",
                              price: 100,
                              images: ["dummy11_1ds","dummy11_2ds","dummy11_3ds"], // 複数の画像を設定
                              description: "1年生の時使っていました。\n\n必要なくなったため出品します。",
                              studentCategory: "すべての学年",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "高坂貴樹",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性"
                              //isSoldOut: true
                          ),
                          
                          Product(
                              title: "アクリル絵の具セット(画材)",
                              price: 0,
                              images: ["dummy12_1ds"], // 複数の画像を設定
                              description: "3年生の専門演習で使う予定でしたが、必要なくなったため出品します。",
                              studentCategory: "すべての学年",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "ゲスト",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "4年生",
                              sellerGender: "無回答"
                              //isSoldOut: true
                          ),
                          
                          Product(
                              title: "アクリル絵の具セット(画材)",
                              price: 0,
                              images: ["dummy12_1ds"], // 複数の画像を設定
                              description: "3年生の専門演習で使う予定でしたが、必要なくなったため出品します。",
                              studentCategory: "すべての学年",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "めい",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "3年生",
                              sellerGender: "女性",
                              isSoldOut: true
                          ),
                          
                          Product(
                              title: "ガーゼ(画材)",
                              price: 0,
                              images: ["dummy13_1ds"], // 複数の画像を設定
                              description: "必要なくなったため出品します。新品未使用です。",
                              studentCategory: "すべての学年",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "隆聖",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性",
                              isSoldOut: true
                          ),
                          
                          Product(
                              title: "ガーゼ(画材)",
                              price: 0,
                              images: ["dummy13_1ds"], // 複数の画像を設定
                              description: "必要なくなったため出品します。新品未使用です。",
                              studentCategory: "すべての学年",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "みのりん",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性"
                              //isSoldOut: true
                          ),
                          
                          
                          Product(
                              title: "ガーゼ(画材)",
                              price: 0,
                              images: ["dummy13_1ds"], // 複数の画像を設定
                              description: "必要なくなったため出品します。新品未使用です。",
                              studentCategory: "すべての学年",
                              departmentCategory: "デザイン学部",
                              condition: ["#新品・未使用",],
                              sellerName: "ふうか",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "4年生",
                              sellerGender: "無回答"
                              //isSoldOut: true
                          ),
                          
                          
                          
                          
                          Product(
                              title: "教室からとび出せ物理",
                              price: 500,
                              images: ["dummy1_1bs"], // 複数の画像を設定
                              description: "物理の世界の授業で使いました。\n\n前期で使用しましたが状態は綺麗です。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "ゆうき",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性"
                          ),
                          Product(
                              title: "教室からとび出せ物理",
                              price: 500,
                              images: ["dummy1_1bs"], // 複数の画像を設定
                              description: "物理の世界の授業で使いました。\n\n前期で使用しましたが状態は綺麗です。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "ゆうき",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性",
                              isSoldOut: true
                          ),
                          Product(
                              title: "教室からとび出せ物理",
                              price: 500,
                              images: ["dummy1_1bs"], // 複数の画像を設定
                              description: "物理の世界の授業で使いました。\n\n前期で使用しましたが状態は綺麗です。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "奏",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "無回答"
                          ),
                          
                          Product(
                              title: "情報リテラシー",
                              price: 0,
                              images: ["dummy2_1bs"], // 複数の画像を設定
                              description: "情報リテラシーの授業で使いました。\n\n前期で使用しましたが状態は綺麗です。不要になってしまったため、無料で譲渡します。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "ゆき",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "3年生",
                              sellerGender: "男性"
                          ),
                          
                          Product(
                              title:"天文学事典",
                              price: 900,
                              images: ["dummy3_1bs"], // 複数の画像を設定
                              description: "天文の世界の授業で使いました。\n\n前期で使用しましたが状態は綺麗です。不要になってしまったため、無料で譲渡します。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "ゆき",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "3年生",
                              sellerGender: "女性"
                          ),
                          
                          Product(
                              title:"これでわかる化学演習",
                              price: 300,
                              images: ["dummy4_1bs"], // 複数の画像を設定
                              description: "化学演習の授業で使いました。\n\n前期で使用しました。書き込みが多少あります。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#書き込みあり",],
                              sellerName: "taku",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "3年生",
                              sellerGender: "無回答"
                          ),
                          
                          Product(
                              title:"生態学事典/生態学入門",
                              price: 1200,
                              images: ["dummy5_1bs"], // 複数の画像を設定
                              description: "生態学の授業で使用した教材2つです。",
                              studentCategory: "3年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "涼香",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "女性",
                              isSoldOut: true
                          ),
                          Product(
                              title:"生態学事典/生態学入門",
                              price: 1200,
                              images: ["dummy5_1bs"], // 複数の画像を設定
                              description: "生態学の授業で使用した教材2つです。",
                              studentCategory: "3年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "すず",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "女性",
                              isSoldOut: true
                          ),
                          
                          Product(
                              title:"ベーシック創薬化学",
                              price: 550,
                              images: ["dummy6_2bs","dummy6_3bs","dummy6_1bs"], // 複数の画像を設定
                              description: "創薬学1の授業で利用しましたが、不要になってしまったため出品させていただきます。",
                              studentCategory: "2年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "やまだ",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性"
                          ),
        
                          Product(
                              title:"ベーシック創薬化学",
                              price: 550,
                              images: ["dummy6_1bs"], // 複数の画像を設定
                              description: "創薬学1の授業で利用しましたが、不要になってしまったため出品させていただきます。",
                              studentCategory: "2年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "やまだ",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "3年生",
                              sellerGender: "男性"
                          ),
        
                          Product(
                              title:"ベーシック創薬化学",
                              price: 550,
                              images: ["dummy6_2bs","dummy6_3bs","dummy6_1bs"], // 複数の画像を設定
                              description: "創薬学1の授業で利用しましたが、不要になってしまったため出品させていただきます。",
                              studentCategory: "2年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "やまだ",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "無回答",
                              isSoldOut: true
                              
                          ),
                          
                          Product(
                              title:"化学の知識",
                              price: 1400,
                              images: ["dummy7_1bs","dummy7_2bs"], // 複数の画像を設定
                              description: "バイオ研究者が知っておきたい化学の知識。\n\n定価3200円+税です。化学の世界の授業で使用しました。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "晴人",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "2年生",
                              sellerGender: "男性"
                          ),
                          
                          Product(
                              title:"生物学・細胞生物学",
                              price: 1500,
                              images: ["dummy8_1bs","dummy8_2bs"], // 複数の画像を設定
                              description: "基礎から学ぶ生物学・細胞生物学。\n\n定価3200円+税です。生物の世界の授業で使用しました。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "たかはしすみれ",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "3年生",
                              sellerGender: "女性"
                          ),
                          
                          Product(
                              title:"数理論理学",
                              price: 400,
                              images: ["dummy9_2bs","dummy9_1bs"], // 複数の画像を設定
                              description: "数学概論の授業で使用しました。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "たかはしすみれ",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "女性"
                          ),
                          
                          Product(
                              title:"ZEROから生命科学",
                              price: 900,
                              images: ["dummy10_1bs","dummy10_2bs"], // 複数の画像を設定
                              description: "生命科学で使いました。不要なものなので出品させていただきます",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "wakana",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "女性"
                          ),
                          Product(
                              title:"数理論理学",
                              price: 400,
                              images: ["dummy9_2bs","dummy9_1bs"], // 複数の画像を設定
                              description: "数学概論の授業で使用しました。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "渡辺克樹",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性"
                          ),
                          
                          Product(
                              title:"ZEROから生命科学",
                              price: 900,
                              images: ["dummy10_1bs","dummy10_2bs"], // 複数の画像を設定
                              description: "生命科学で使いました。不要なものなので出品させていただきます",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "wakana",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性"
                          ),
        
                          Product(
                              title: "教室からとび出せ物理",
                              price: 500,
                              images: ["dummy1_1bs"], // 複数の画像を設定
                              description: "物理の世界の授業で使いました。\n\n前期で使用しましたが状態は綺麗です。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "ゆうき",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性"
                          ),
        
                          Product(
                              title: "教室からとび出せ物理",
                              price: 500,
                              images: ["dummy1_1bs"], // 複数の画像を設定
                              description: "物理の世界の授業で使いました。\n\n前期で使用しましたが状態は綺麗です。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "ゆうき",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性",
                              isSoldOut: true
                          ),
                          Product(
                              title: "教室からとび出せ物理",
                              price: 500,
                              images: ["dummy1_1bs"], // 複数の画像を設定
                              description: "物理の世界の授業で使いました。\n\n前期で使用しましたが状態は綺麗です。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "ゆうき",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性"
                          ),
                          
                          Product(
                              title: "情報リテラシー",
                              price: 0,
                              images: ["dummy2_1bs"], // 複数の画像を設定
                              description: "情報リテラシーの授業で使いました。\n\n前期で使用しましたが状態は綺麗です。不要になってしまったため、無料で譲渡します。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "ゆき",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "3年生",
                              sellerGender: "男性"
                          ),
                          
                          Product(
                              title:"天文学事典",
                              price: 900,
                              images: ["dummy3_1bs"], // 複数の画像を設定
                              description: "天文の世界の授業で使いました。\n\n前期で使用しましたが状態は綺麗です。不要になってしまったため、無料で譲渡します。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "ゆき",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "3年生",
                              sellerGender: "男性"
                          ),
                          
                          Product(
                              title:"これでわかる化学演習",
                              price: 300,
                              images: ["dummy4_1bs"], // 複数の画像を設定
                              description: "化学演習の授業で使いました。\n\n前期で使用しました。書き込みが多少あります。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#書き込みあり",],
                              sellerName: "taku",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "3年生",
                              sellerGender: "男性"
                          ),
                          
                          Product(
                              title:"生態学事典/生態学入門",
                              price: 1200,
                              images: ["dummy5_1bs"], // 複数の画像を設定
                              description: "生態学の授業で使用した教材2つです。",
                              studentCategory: "3年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "涼香",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "女性",
                              isSoldOut: true
                          ),
                          Product(
                              title:"生態学事典/生態学入門",
                              price: 1200,
                              images: ["dummy5_1bs"], // 複数の画像を設定
                              description: "生態学の授業で使用した教材2つです。",
                              studentCategory: "3年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "涼香",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性",
                              isSoldOut: true
                          ),
                          
                          Product(
                              title:"ベーシック創薬化学",
                              price: 550,
                              images: ["dummy6_2bs","dummy6_3bs","dummy6_1bs"], // 複数の画像を設定
                              description: "創薬学1の授業で利用しましたが、不要になってしまったため出品させていただきます。",
                              studentCategory: "2年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "やまだ",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "男性"
                          ),
                          Product(
                              title:"ベーシック創薬化学",
                              price: 550,
                              images: ["dummy6_1bs"], // 複数の画像を設定
                              description: "創薬学1の授業で利用しましたが、不要になってしまったため出品させていただきます。",
                              studentCategory: "2年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "やまだ",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "女性"
                          ),
                          Product(
                              title:"ベーシック創薬化学",
                              price: 550,
                              images: ["dummy6_2bs","dummy6_3bs","dummy6_1bs"], // 複数の画像を設定
                              description: "創薬学1の授業で利用しましたが、不要になってしまったため出品させていただきます。",
                              studentCategory: "2年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "AMI",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "女性",
                              isSoldOut: true
                              
                          ),
                          
                          Product(
                              title:"化学の知識",
                              price: 1400,
                              images: ["dummy7_1bs","dummy7_2bs"], // 複数の画像を設定
                              description: "バイオ研究者が知っておきたい化学の知識。\n\n定価3200円+税です。化学の世界の授業で使用しました。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "晴人",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "2年生",
                              sellerGender: "男性"
                          ),
                          
                          Product(
                              title:"生物学・細胞生物学",
                              price: 1500,
                              images: ["dummy8_1bs","dummy8_2bs"], // 複数の画像を設定
                              description: "基礎から学ぶ生物学・細胞生物学。\n\n定価3200円+税です。生物の世界の授業で使用しました。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "たかはしすみれ",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "3年生",
                              sellerGender: "女性"
                          ),
                          
                          Product(
                              title:"数理論理学",
                              price: 400,
                              images: ["dummy9_2bs","dummy9_1bs"], // 複数の画像を設定
                              description: "数学概論の授業で使用しました。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "たかはしすみれ",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "無回答"
                          ),
                          
                          Product(
                              title:"ZEROから生命科学",
                              price: 900,
                              images: ["dummy10_1bs","dummy10_2bs"], // 複数の画像を設定
                              description: "生命科学で使いました。不要なものなので出品させていただきます",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "wakana",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "無回答"
                          ),
                          Product(
                              title:"数理論理学",
                              price: 400,
                              images: ["dummy9_2bs","dummy9_1bs"], // 複数の画像を設定
                              description: "数学概論の授業で使用しました。",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "たかはしすみれ",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "無回答"
                          ),
                          
                          Product(
                              title:"ZEROから生命科学",
                              price: 900,
                              images: ["dummy10_1bs","dummy10_2bs"], // 複数の画像を設定
                              description: "生命科学で使いました。不要なものなので出品させていただきます",
                              studentCategory: "1年生",
                              departmentCategory: "応用生物学部",
                              condition: ["#未使用に近い",],
                              sellerName: "wakana",
                              sellerDepartment: "東京工科大学/応用生物学部",
                              sellerGrade: "4年生",
                              sellerGender: "無回答"
                          ),
                          
                          
                          Product(
                              title: "誰のためのデザイン？",
                              price: 1200,
                              images: ["dummy2"], // 複数の画像を設定
                              description: "デザインの基本を学ぶための必読書です。\n\n状態は良好で、書き込みもほとんどありません。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#美品", "#書き込みなし"],
                              sellerName: "ハルカ",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "2年生",
                              sellerGender: "無回答"
                          ),
                          
                          Product(
                              title: "誰のためのデザイン？",
                              price: 1200,
                              images: ["dumm2_2"], // 複数の画像を設定
                              description: "デザインの基本を学ぶための必読書です。\n\n状態は良好で、書き込みもほとんどありません。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#美品", "#書き込みなし"],
                              sellerName: "ハルカ",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "2年生",
                              sellerGender: "無回答"
                          ),
                          
                          Product(
                              title: "誰のためのデザイン？",
                              price: 1200,
                              images: ["dummy2_3"], // 複数の画像を設定
                              description: "デザインの基本を学ぶための必読書です。\n\n状態は良好で、書き込みもほとんどありません。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#美品", "#書き込みなし"],
                              sellerName: "ハルカ",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "2年生",
                              sellerGender: "無回答"
                          ),
                          
                          Product(
                              title: "誰のためのデザイン？",
                              price: 1200,
                              images: ["dumm2_2"], // 複数の画像を設定
                              description: "デザインの基本を学ぶための必読書です。\n\n状態は良好で、書き込みもほとんどありません。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#美品", "#書き込みなし"],
                              sellerName: "ハルカ",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "2年生",
                              sellerGender: "無回答"
                          ),
                          
                          Product(
                              title: "誰のためのデザイン？",
                              price: 1200,
                              images: ["dummy2"], // 複数の画像を設定
                              description: "デザインの基本を学ぶための必読書です。\n\n状態は良好で、書き込みもほとんどありません。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#美品", "#書き込みなし"],
                              sellerName: "ハルカ",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "2年生",
                              sellerGender: "無回答"
                          ),
                          
                          Product(
                              title: "誰のためのデザイン？",
                              price: 1200,
                              images: ["dumm2_2"], // 複数の画像を設定
                              description: "デザインの基本を学ぶための必読書です。\n\n状態は良好で、書き込みもほとんどありません。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#美品", "#書き込みなし"],
                              sellerName: "ハルカ",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "2年生",
                              sellerGender: "無回答"
                          ),
                          
                          Product(
                              title: "誰のためのデザイン？",
                              price: 1200,
                              images: ["dummy2_3"], // 複数の画像を設定
                              description: "デザインの基本を学ぶための必読書です。\n\n状態は良好で、書き込みもほとんどありません。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#美品", "#書き込みなし"],
                              sellerName: "ハルカ",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "2年生",
                              sellerGender: "無回答"
                          ),
                          
                          Product(
                              title: "誰のためのデザイン？",
                              price: 1200,
                              images: ["dummy2"], // 複数の画像を設定
                              description: "デザインの基本を学ぶための必読書です。\n\n状態は良好で、書き込みもほとんどありません。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#美品", "#書き込みなし"],
                              sellerName: "ハルカ",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "2年生",
                              sellerGender: "無回答",
                              isSoldOut: true
                          ),
                          
                          Product(
                              title: "誰のためのデザイン？",
                              price: 1200,
                              images: ["dumm2_2"], // 複数の画像を設定
                              description: "デザインの基本を学ぶための必読書です。\n\n状態は良好で、書き込みもほとんどありません。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#美品", "#書き込みなし"],
                              sellerName: "ハルカ",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "2年生",
                              sellerGender: "無回答",
                              isSoldOut: true
                          ),
                          
                          Product(
                              title: "誰のためのデザイン？",
                              price: 1200,
                              images: ["dummy2_3"], // 複数の画像を設定
                              description: "デザインの基本を学ぶための必読書です。\n\n状態は良好で、書き込みもほとんどありません。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#美品", "#書き込みなし"],
                              sellerName: "ハルカ",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "2年生",
                              sellerGender: "無回答",
                              isSoldOut: true
                          ),
                          
                          Product(
                              title: "誰のためのデザイン？",
                              price: 1200,
                              images: ["dummy2_3", "dummy2"], // 複数の画像を設定
                              description: "デザインの基本を学ぶための必読書です。\n\n状態は良好で、書き込みもほとんどありません。",
                              studentCategory: "2年生",
                              departmentCategory: "デザイン学部",
                              condition: ["#美品", "#書き込みなし"],
                              sellerName: "ハルカ",
                              sellerDepartment: "東京工科大学/デザイン学部",
                              sellerGrade: "2年生",
                              sellerGender: "無回答"
                          ),
        
                            Product(
                                title: "PASSPORT　英語の教科書",
                                price: 300,
                                images: ["dummy5_1","dummy5_3"], // 複数の画像を設定
                                description: "2年生の英語の授業で使いました。\n\n書き込み等があります。",
                                studentCategory: "2年生",
                                departmentCategory: "デザイン学部",
                                condition: ["#書き込みあり",],
                                sellerName: "りょうか",
                                sellerDepartment: "東京工科大学/デザイン学部",
                                sellerGrade: "4年生",
                                sellerGender: "無回答"
                                //isSoldOut: true
                            ),
        
                            Product(
                                title: "5日間で学ぶ医療安全超入門",
                                price: 700,
                                images: ["dummy1_1hs","dummy1_2hs"], // 複数の画像を設定
                                description: "臨床工学科。医療入門演習の授業で使いました。\n\n書き込み等がありません。\n\n値下げ交渉承ります。気軽にコメントどうぞ",
                                studentCategory: "2年生",
                                departmentCategory: "医療保健学部",
                                condition: ["#新品・未使用",],
                                sellerName: "minami",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "4年生",
                                sellerGender: "無回答"
                                //isSoldOut: true
                            ),
                            
                            Product(
                                title: "5日間で学ぶ医療安全超入門",
                                price: 700,
                                images: ["dummy1_1hs","dummy1_2hs"], // 複数の画像を設定
                                description: "臨床工学科。医療入門演習の授業で使いました。\n\n書き込み等がありません。\n\n値下げ交渉承ります。気軽にコメントどうぞ",
                                studentCategory: "2年生",
                                departmentCategory: "医療保健学部",
                                condition: ["#新品・未使用",],
                                sellerName: "minami",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "4年生",
                                sellerGender: "無回答",
                                isSoldOut: true
                            ),
                            
                            Product(
                                title: "5日間で学ぶ医療安全超入門",
                                price: 700,
                                images: ["dummy1_1hs","dummy1_2hs"], // 複数の画像を設定
                                description: "臨床工学科。医療入門演習の授業で使いました。\n\n書き込み等がありません。\n\n値下げ交渉承ります。気軽にコメントどうぞ",
                                studentCategory: "2年生",
                                departmentCategory: "医療保健学部",
                                condition: ["#新品・未使用",],
                                sellerName: "minami",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "4年生",
                                sellerGender: "無回答",
                                isSoldOut: true
                            ),
                            
                            Product(
                                title: "5日間で学ぶ医療安全超入門",
                                price: 700,
                                images: ["dummy1_1hs","dummy1_2hs"], // 複数の画像を設定
                                description: "臨床工学科。医療入門演習の授業で使いました。\n\n書き込み等がありません。\n\n値下げ交渉承ります。気軽にコメントどうぞ",
                                studentCategory: "2年生",
                                departmentCategory: "医療保健学部",
                                condition: ["#新品・未使用",],
                                sellerName: "minami",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "4年生",
                                sellerGender: "女性"
                                //isSoldOut: true
                            ),
                            
                            Product(
                                title: "看護学生専用ハサミ",
                                price: 100,
                                images: ["dummy2_1hs"], // 複数の画像を設定
                                description: "看護学生必需品の看護学生専用ハサミです。間違えて2つ購入してしまったため、出品させていただきます。",
                                studentCategory: "すべての学年",
                                departmentCategory: "医療保健学部",
                                condition: ["#新品・未使用",],
                                sellerName: "力也",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "1年生",
                                sellerGender: "男性"
                                //isSoldOut: true
                            ),
                            
                            Product(
                                title: "看護学生専用ハサミ",
                                price: 0,
                                images: ["dummy2_1hs"], // 複数の画像を設定
                                description: "看護学生必需品の看護学生専用ハサミです。間違えて2つ購入してしまったため、出品させていただきます。",
                                studentCategory: "すべての学年",
                                departmentCategory: "医療保健学部",
                                condition: ["#新品・未使用",],
                                sellerName: "ポンタ",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "2年生",
                                sellerGender: "無回答"
                                //isSoldOut: true
                            ),
                            
                            Product(
                                title: "看護学生専用ナースウォッチ",
                                price: 0,
                                images: ["dummy3_1hs"], // 複数の画像を設定
                                description: "看護学生必需品の看護学生専用ナースウォッチです。間違えて2つ購入してしまったため、出品させていただきます。",
                                studentCategory: "すべての学年",
                                departmentCategory: "医療保健学部",
                                condition: ["#新品・未使用",],
                                sellerName: "千葉裕子",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "4年生",
                                sellerGender: "無回答"
                                //isSoldOut: true
                            ),
                            
                            Product(
                                title: "ナースウォッチ",
                                price: 0,
                                images: ["dummy3_2hs","dummy3_3hs"], // 複数の画像を設定
                                description: "病院の実習で必要になるナースウォッチです。新しいものに買い替えるため出品します。問題なく動きます。",
                                studentCategory: "すべての学年",
                                departmentCategory: "医療保健学部",
                                condition: ["#未使用に近い",],
                                sellerName: "あむちゃん",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "3年生",
                                sellerGender: "無回答"
                                //isSoldOut: true
                            ),
                            
                            Product(
                                title: "ナースウォッチ",
                                price: 0,
                                images: ["dummy3_2hs","dummy3_3hs"], // 複数の画像を設定
                                description: "病院の実習で必要になるナースウォッチです。新しいものに買い替えるため出品します。問題なく動きます。",
                                studentCategory: "すべての学年",
                                departmentCategory: "医療保健学部",
                                condition: ["#未使用に近い",],
                                sellerName: "あむちゃん",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "3年生",
                                sellerGender: "無回答",
                                isSoldOut: true
                            ),
                            
                            Product(
                                title: "ナースウォッチ",
                                price: 0,
                                images: ["dummy3_2hs","dummy3_3hs"], // 複数の画像を設定
                                description: "病院の実習で必要になるナースウォッチです。新しいものに買い替えるため出品します。問題なく動きます。",
                                studentCategory: "すべての学年",
                                departmentCategory: "医療保健学部",
                                condition: ["#未使用に近い",],
                                sellerName: "あむちゃん",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "3年生",
                                sellerGender: "無回答",
                                isSoldOut: true
                            ),
                            
                            Product(
                                title: "ナースウォッチ",
                                price: 500,
                                images: ["dummy3_2hs","dummy3_3hs"], // 複数の画像を設定
                                description: "病院の実習で必要になるナースウォッチです。新しいものに買い替えるため出品します。問題なく動きます。",
                                studentCategory: "すべての学年",
                                departmentCategory: "医療保健学部",
                                condition: ["#未使用に近い",],
                                sellerName: "真理",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "3年生",
                                sellerGender: "無回答"
                                //isSoldOut: true
                            ),
                            
                            Product(
                                title: "ナースウォッチ",
                                price: 300,
                                images: ["dummy3_2hs","dummy3_3hs"], // 複数の画像を設定
                                description: "病院の実習で必要になるナースウォッチです。新しいものに買い替えるため出品します。問題なく動きます。",
                                studentCategory: "すべての学年",
                                departmentCategory: "医療保健学部",
                                condition: ["#未使用に近い",],
                                sellerName: "真理",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "3年生",
                                sellerGender: "無回答",
                                isSoldOut: true
                            ),
                            
                            Product(
                                title: "心理統計の技法",
                                price: 1500,
                                images: ["dummy4_1hs","dummy4_2hs"], // 複数の画像を設定
                                description: "医療保険学部言語聴覚学科の発達心理学にて使用する教材です。\n\n書き込みが多少あります。",
                                studentCategory: "すべての学年",
                                departmentCategory: "医療保健学部",
                                condition: ["#未使用に近い",],
                                sellerName: "真理",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "3年生",
                                sellerGender: "無回答",
                                isSoldOut: true
                            ),
                            
                            Product(
                                title: "心理統計の技法",
                                price: 1500,
                                images: ["dummy4_1hs","dummy4_2hs"], // 複数の画像を設定
                                description: "医療保険学部言語聴覚学科の発達心理学にて使用する教材です。\n\n書き込みが多少あります。",
                                studentCategory: "すべての学年",
                                departmentCategory: "医療保健学部",
                                condition: ["#未使用に近い",],
                                sellerName: "真理",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "3年生",
                                sellerGender: "無回答"
                                //isSoldOut: true
                            ),
                            
                            
                            Product(
                                title: "人体の正常構造と機能シリーズ８セット",
                                price: 4000,
                                images: ["dummy5_1hs","dummy5_2hs","dummy5_3hs"], // 複数の画像を設定
                                description: "医療保険学部の解剖学で使用する教材人体の正常構造と機能Ⅰ〜Ⅷまでです。\n\n3年間使用しましたが、状態は綺麗です。書き込み等はありません。",
                                studentCategory: "すべての学年",
                                departmentCategory: "医療保健学部",
                                condition: ["#未使用に近い",],
                                sellerName: "エマ",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "3年生",
                                sellerGender: "無回答"
                                //isSoldOut: true
                            ),
                            
                            Product(
                                title: "人体の正常構造と機能シリーズ８セット",
                                price: 4000,
                                images: ["dummy5_1hs","dummy5_2hs","dummy5_3hs"], // 複数の画像を設定
                                description: "医療保険学部の解剖学で使用する教材人体の正常構造と機能Ⅰ〜Ⅷまでです。\n\n3年間使用しましたが、状態は綺麗です。書き込み等はありません。",
                                studentCategory: "すべての学年",
                                departmentCategory: "医療保健学部",
                                condition: ["#未使用に近い",],
                                sellerName: "エマ",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "3年生",
                                sellerGender: "無回答",
                                isSoldOut: true
                            ),
                            
                            Product(
                                title: "食と健康の科学第3版",
                                price: 800,
                                images: ["dummy6_1hs","dummy6_2hs"], // 複数の画像を設定
                                description: "栄養と健康の授業で使用しました。\n\n書き込みが多少あります。",
                                studentCategory: "1年生",
                                departmentCategory: "医療保健学部",
                                condition: ["#書き込みあり",],
                                sellerName: "sui",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "2年生",
                                sellerGender: "無回答"
                                //isSoldOut: true
                            ),
                            
                            Product(
                                title: "病院感染防止指針日本環境感染学会編",
                                price: 2000,
                                images: ["dummy7_1hs","dummy7_2hs"], // 複数の画像を設定
                                description: "病理学の授業で使用しました。",
                                studentCategory: "3年生",
                                departmentCategory: "医療保健学部",
                                condition: ["#書き込みあり",],
                                sellerName: "ibuki",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "4年生",
                                sellerGender: "無回答"
                                //isSoldOut: true
                            ),
                            
                            Product(
                                title: "病院感染防止指針日本環境感染学会編",
                                price: 2000,
                                images: ["dummy7_1hs","dummy7_2hs"], // 複数の画像を設定
                                description: "病理学の授業で使用しました。",
                                studentCategory: "3年生",
                                departmentCategory: "医療保健学部",
                                condition: ["#書き込みあり",],
                                sellerName: "ibuki",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "4年生",
                                sellerGender: "無回答",
                                isSoldOut: true
                            ),
                            
                            Product(
                                title: "学生のための医療概論第3版増補版",
                                price: 1200,
                                images: ["dummy8_1hs","dummy8_2hs"], // 複数の画像を設定
                                description: "保健医療福祉論で使いました",
                                studentCategory: "3年生",
                                departmentCategory: "医療保健学部",
                                condition: ["#書き込みあり",],
                                sellerName: "炭治郎",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "3年生",
                                sellerGender: "無回答",
                                isSoldOut: true
                            ),
                            
                            Product(
                                title: "学生のための医療概論第3版増補版",
                                price: 1200,
                                images: ["dummy8_1hs","dummy8_2hs"], // 複数の画像を設定
                                description: "保健医療福祉論で使いました",
                                studentCategory: "3年生",
                                departmentCategory: "医療保健学部",
                                condition: ["#書き込みあり",],
                                sellerName: "あい",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "3年生",
                                sellerGender: "無回答"
                              //  isSoldOut: true
                            ),
                            
                            Product(
                                title: "保健師国家試験のためのレビューブック",
                                price: 1000,
                                images: ["dummy9_1hs","dummy9_2hs"], // 複数の画像を設定
                                description: "国家試験の対策として購入しました。\n\n無事合格できたので出品します。",
                                studentCategory: "すべての学年",
                                departmentCategory: "医療保健学部",
                                condition: ["#書き込みあり",],
                                sellerName: "あい",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "4年生",
                                sellerGender: "女性"
                              //  isSoldOut: true
                            ),
                            
                            Product(
                                title: "保健師国家試験のためのレビューブック",
                                price: 1000,
                                images: ["dummy9_1hs","dummy9_2hs","dummy9_3hs"], // 複数の画像を設定
                                description: "国家試験の対策として購入しました。\n\n無事合格できたので出品します。",
                                studentCategory: "すべての学年",
                                departmentCategory: "医療保健学部",
                                condition: ["#書き込みあり",],
                                sellerName: "あい",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "4年生",
                                sellerGender: "無回答"
                              //  isSoldOut: true
                            ),
                            
                            Product(
                                title: "保健師国家試験のためのレビューブック",
                                price: 1000,
                                images: ["dummy9_3hs","dummy9_2hs","dummy9_1hs"], // 複数の画像を設定
                                description: "国家試験の対策として購入しました。\n\n無事合格できたので出品します。",
                                studentCategory: "すべての学年",
                                departmentCategory: "医療保健学部",
                                condition: ["#書き込みあり",],
                                sellerName: "たなか",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "4年生",
                                sellerGender: "男性",
                                isSoldOut: true
                            ),
                            
                            Product(
                                title: "看護と法人権・看護実践・現代医療",
                                price: 1000,
                                images: ["dummy10_1hs","dummy10_2hs"], // 複数の画像を設定
                                description: "教材：看護と法人権・看護実践・現代医療です。看護学概論で使用しました。",
                                studentCategory: "2年生",
                                departmentCategory: "医療保健学部",
                                condition: ["#未使用に近い",],
                                sellerName: "鈴木寛太",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "3年生",
                                sellerGender: "無回答",
                                
                                isSoldOut: true
                            ),
                            
                            Product(
                                title: "看護と法人権・看護実践・現代医療",
                                price: 1000,
                                images: ["dummy10_1hs","dummy10_2hs"], // 複数の画像を設定
                                description: "教材：看護と法人権・看護実践・現代医療です。看護学概論で使用しました。",
                                studentCategory: "2年生",
                                departmentCategory: "医療保健学部",
                                condition: ["#未使用に近い",],
                                sellerName: "鈴木寛太",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "3年生",
                                sellerGender: "無回答"
                                //isSoldOut: true
                            ),
                            
                            Product(
                                title: "看護と法",
                                price: 800,
                                images: ["dummy10_1hs","dummy10_2hs"], // 複数の画像を設定
                                description: "教材：看護と法人権・看護実践・現代医療です。看護学概論で使用しました。",
                                studentCategory: "2年生",
                                departmentCategory: "医療保健学部",
                                condition: ["#未使用に近い",],
                                sellerName: "乃南",
                                sellerDepartment: "東京工科大学/医療保健学部",
                                sellerGrade: "3年生",
                                sellerGender: "女性"
                                //isSoldOut: true
                            )
                      ]
    
    // MARK: - Computed Properties
    private var filteredProducts: [Product] {
        productStateManager.getFilteredProducts(
            searchText: searchText,
            grade: selectedGrade,
            faculty: selectedFaculty
        )
    }
    
    
    // MARK: - Body
    var body: some View {
            NavigationView {
                ZStack(alignment: .top) {
                    if filteredProducts.isEmpty {
                        EmptySearchView()
                            .frame(maxHeight: .infinity)
                            .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                    } else {
                        ScrollView {
                            LazyVStack(spacing: 0) {
                                Spacer()
                                    .frame(height: 180)
                                
                                if !searchText.isEmpty {
                                    searchResultGrid
                                } else {
                                    normalGrid
                                }
                            }
                        }
                        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                    }
                    
                    // ヘッダービュー
                    UniversityHeaderView(
                        searchText: $searchText,
                        selectedGrade: $selectedGrade,
                        selectedFaculty: $selectedFaculty
                    )
                    .environmentObject(userSettings)
                    .background(
                        Color.white
                            .opacity(0.8)
                            .background(.ultraThinMaterial)
                    )
                    .ignoresSafeArea(.all, edges: .top)
                    .zIndex(1)
                }
                .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        }
        .onChange(of: searchText) { _ in
            handleSearchUpdate()
        }
        .onChange(of: selectedGrade) { _ in
            handleFilterUpdate()
        }
        .onChange(of: selectedFaculty) { _ in
            handleFilterUpdate()
        }
        .onAppear {
                   debugPrintProducts() // デバッグ情報を表示
               }
               .onChange(of: searchText) { _ in
                   debugPrintProducts() // 検索テキストが変更されたときにデバッグ情報を表示
                   
       }
    }
    
    // MARK: - Grid Views
    private var searchResultGrid: some View {
        LazyVGrid(columns: [
            GridItem(.flexible(), spacing: 8),
            GridItem(.flexible(), spacing: 8),
            GridItem(.flexible(), spacing: 8)
        ], spacing: 8) {
            ForEach(filteredProducts) { product in
                NavigationLink(destination: ProductDetailView(
                    product: product,
                    isLiked: false
                ).environmentObject(productStateManager)) {
                    SearchResultCard(
                        price: product.price,
                        image: product.images[0],
                        isSoldOut: product.isSoldOut || productStateManager.isSold(productId: product.id)
                    )
                }
            }
        }
        .padding(8)
    }
    
    private var normalGrid: some View {
            LazyVGrid(columns: [
                GridItem(.flexible(), spacing: 16),
                GridItem(.flexible(), spacing: 16)
            ], spacing: 16) {
                ForEach(filteredProducts) { product in
                    NavigationLink(destination: ProductDetailView(
                        product: product,
                        isLiked: false
                    ).environmentObject(productStateManager)) {
                        ProductCard(
                            product: product,
                            title: product.title,
                            price: product.price,
                            images: product.images,
                            isSoldOut: product.isSoldOut || productStateManager.isSold(productId: product.id)
                        )
                    }
                }
            }
            .padding(.top, -12)
            .padding(16)
    }
    
    // MARK: - Initialization
    init(isVisible: Bool) {
        self.isVisible = isVisible
        // 初期化は一度だけ行う
        if ProductStateManager.shared.getAllProducts().isEmpty {
            for product in Self.initialProducts {
                ProductStateManager.shared.addProduct(product)
            }
        }
    }
    
    // MARK: - Helper Methods
    private func handleSearchUpdate() {
        let now = Date()
        if now.timeIntervalSince(lastUpdateTime) > 0.3 {
            lastUpdateTime = now
            productStateManager.clearCache()
        }
    }
    
    private func handleFilterUpdate() {
        productStateManager.clearCache()
    }
}

// MARK: - Supporting Views
struct EmptySearchView: View {
    @FocusState private var isKeyboardFocused: Bool
    @Environment(\.keyboardHeight) private var keyboardHeight
    
    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 16) {
                Image(systemName: "book")
                    .font(.system(size: 80))
                    .foregroundColor(Color.gray)
                Text("該当する商品が見つかりませんでした")
                    .font(.system(size: 17))
                    .foregroundColor(.gray)
            }
            .frame(maxWidth: .infinity)
            .frame(height: geometry.size.height - (isKeyboardFocused ? 350 : 0))
            .position(
                x: geometry.size.width / 2,
                y: isKeyboardFocused
                ? geometry.size.height * 0.5
                : geometry.size.height / 2
            )
        }
        .focused($isKeyboardFocused)
    }
}
    
    struct SoldBadgeView: View {
        var body: some View {
            Text("SOLD")
                .font(.system(size: 12, weight: .bold))
                .foregroundColor(.white)
                .padding(.horizontal, 32)
                .padding(.vertical, 4)
                .background(
                    Rectangle()
                        .fill(Color(red: 0.91, green: 0.25, blue: 0.25))
                        .clipShape(RoundedCorner(radius: 3, corners: .bottomRight))
                )
                .rotationEffect(.degrees(-45))
                .offset(x: -22, y: 10)
        }
    }
    
    struct RoundedCorner: Shape {
        var radius: CGFloat = .infinity
        var corners: UIRectCorner = .allCorners
        
        func path(in rect: CGRect) -> Path {
            let path = UIBezierPath(roundedRect: rect,
                                    byRoundingCorners: corners,
                                    cornerRadii: CGSize(width: radius, height: radius))
            return Path(path.cgPath)
        }
    }
    
    struct SearchResultCard: View {
        let price: Int
        let image: String
        let isSoldOut: Bool
        
        var body: some View {
            VStack(spacing: 0) {
                ZStack(alignment: .topLeading) {
                    Image(image)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(height: 120)
                        .clipped()
                    
                    if isSoldOut {
                        SoldBadgeView()
                    }
                }
                .clipped()
                
                Text("¥\(price)")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
            }
            .background(Color.white)
            .cornerRadius(8)
            .shadow(color: Color.black.opacity(0.1), radius: 2)
        }
    }
    
struct ProductCard: View {
    let product: Product
    let title: String
    let price: Int
    let images: [String]
    let isSoldOut: Bool
    @State private var isLiked: Bool = false
    @State private var animationAmount: CGFloat = 1.0
    @State private var rotationAmount: Double = 0.0
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack(alignment: .topLeading) {
                if let image = product.getUIImage(at: 0) {
                    Image(uiImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(height: 140)
                        .clipped()
                        .cornerRadius(8)
                    
                    if isSoldOut {
                        SoldBadgeView()
                    }
                }
            }
            .clipped()
            .padding(.bottom, 16)
            .padding(.top, 16)
            
            Text(title)
                .font(.system(size: 14))
                .lineLimit(2)
                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                .frame(height: 40, alignment: .top)
            
            Text("¥\(price)")
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                .padding(.bottom, 4)
            
            HStack {
                Spacer()
                Button(action: {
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
                }) {
                    Image(systemName: isLiked ? "heart.fill" : "heart")
                        .foregroundColor(isLiked ? Color(red: 0.91, green: 0.25, blue: 0.25) : .gray)
                        .font(.system(size: 24))
                        .scaleEffect(animationAmount)
                        .rotationEffect(.degrees(rotationAmount))
                }
            }
            .padding(.bottom, 16)
        }
        .frame(maxHeight: 250)
        .padding(16)
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.1), radius: 4)
    }
}

       
