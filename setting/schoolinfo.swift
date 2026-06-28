//
//  schoolinfo.swift
//  EDUKET
//
//  Created by haruka on 2024/11/13.
//
import SwiftUI
//学校情報入力
struct University: Identifiable, Hashable {
    let id: Int
    let name: String
    let type: UniversityType
    
    static func == (lhs: University, rhs: University) -> Bool {
        return lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

struct Faculty: Identifiable, Hashable {
    let id: Int
    let name: String
    let universityId: Int
    
    static func == (lhs: Faculty, rhs: Faculty) -> Bool {
        return lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

struct Department: Identifiable, Hashable {
    let id: Int
    let name: String
    let facultyId: Int
    
    static func == (lhs: Department, rhs: Department) -> Bool {
        return lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

enum UniversityType: String, CaseIterable {
    case national = "国立大学"
    case publicUniversity = "公立大学"
    case privateUniversity = "私立大学"
}

class UniversityData: ObservableObject {
    @Published var universities: [University] = []
    @Published var faculties: [Faculty] = []
    @Published var departments: [Department] = []
    
    init() {
       
        //国立大学データ
        universities = [
            // 北海道地方
            University(id: 1, name: "北海道大学", type: .national),
            University(id: 2, name: "北海道教育大学", type: .national),
            University(id: 3, name: "室蘭工業大学", type: .national),
            University(id: 4, name: "小樽商科大学", type: .national),
            University(id: 5, name: "帯広畜産大学", type: .national),
            University(id: 6, name: "北見工業大学", type: .national),
            
            // 東北地方
            University(id: 7, name: "弘前大学", type: .national),
            University(id: 8, name: "岩手大学", type: .national),
            University(id: 9, name: "東北大学", type: .national),
            University(id: 10, name: "宮城教育大学", type: .national),
            University(id: 11, name: "秋田大学", type: .national),
            University(id: 12, name: "山形大学", type: .national),
            University(id: 13, name: "福島大学", type: .national),
            
            // 関東地方
            University(id: 14, name: "茨城大学", type: .national),
            University(id: 15, name: "筑波大学", type: .national),
            University(id: 16, name: "筑波技術大学", type: .national),
            University(id: 17, name: "宇都宮大学", type: .national),
            University(id: 18, name: "群馬大学", type: .national),
            University(id: 19, name: "埼玉大学", type: .national),
            University(id: 20, name: "千葉大学", type: .national),
            University(id: 21, name: "東京大学", type: .national),
            University(id: 22, name: "東京医科歯科大学", type: .national),
            University(id: 23, name: "東京外国語大学", type: .national),
            University(id: 24, name: "東京学芸大学", type: .national),
            University(id: 25, name: "東京農工大学", type: .national),
            University(id: 26, name: "東京藝術大学", type: .national),
            University(id: 27, name: "東京工業大学", type: .national),
            University(id: 28, name: "東京海洋大学", type: .national),
            University(id: 29, name: "お茶の水女子大学", type: .national),
            University(id: 30, name: "電気通信大学", type: .national),
            University(id: 31, name: "一橋大学", type: .national),
            University(id: 32, name: "横浜国立大学", type: .national),

            // 中部地方
            University(id: 33, name: "新潟大学", type: .national),
            University(id: 34, name: "長岡技術科学大学", type: .national),
            University(id: 35, name: "上越教育大学", type: .national),
            University(id: 36, name: "富山大学", type: .national),
            University(id: 37, name: "金沢大学", type: .national),
            University(id: 38, name: "北陸先端科学技術大学院大学", type: .national),
            University(id: 39, name: "福井大学", type: .national),
            University(id: 40, name: "山梨大学", type: .national),
            University(id: 41, name: "信州大学", type: .national),
            University(id: 42, name: "総合研究大学院大学", type: .national),
            University(id: 43, name: "岐阜大学", type: .national),
            University(id: 44, name: "静岡大学", type: .national),
            University(id: 45, name: "浜松医科大学", type: .national),
            University(id: 46, name: "名古屋大学", type: .national),
            University(id: 47, name: "愛知教育大学", type: .national),
            University(id: 48, name: "名古屋工業大学", type: .national),
            University(id: 49, name: "豊橋技術科学大学", type: .national),
            
            // 近畿地方
            University(id: 50, name: "滋賀大学", type: .national),
            University(id: 51, name: "滋賀医科大学", type: .national),
            University(id: 52, name: "京都大学", type: .national),
            University(id: 53, name: "京都教育大学", type: .national),
            University(id: 54, name: "京都工芸繊維大学", type: .national),
            University(id: 55, name: "大阪大学", type: .national),
            University(id: 56, name: "大阪教育大学", type: .national),
            University(id: 57, name: "神戸大学", type: .national),
            University(id: 58, name: "兵庫教育大学", type: .national),
            University(id: 59, name: "奈良教育大学", type: .national),
            University(id: 60, name: "奈良女子大学", type: .national),
            University(id: 61, name: "和歌山大学", type: .national),

            // 中国・四国地方
            University(id: 62, name: "鳥取大学", type: .national),
            University(id: 63, name: "島根大学", type: .national),
            University(id: 64, name: "岡山大学", type: .national),
            University(id: 65, name: "広島大学", type: .national),
            University(id: 66, name: "山口大学", type: .national),
            University(id: 67, name: "徳島大学", type: .national),
            University(id: 68, name: "鳴門教育大学", type: .national),
            University(id: 69, name: "香川大学", type: .national),
            University(id: 70, name: "愛媛大学", type: .national),
            University(id: 71, name: "高知大学", type: .national),
            
            // 九州・沖縄地方
            University(id: 72, name: "福岡教育大学", type: .national),
            University(id: 73, name: "九州大学", type: .national),
            University(id: 74, name: "九州工業大学", type: .national),
            University(id: 75, name: "佐賀大学", type: .national),
            University(id: 76, name: "長崎大学", type: .national),
            University(id: 77, name: "熊本大学", type: .national),
            University(id: 78, name: "大分大学", type: .national),
            University(id: 79, name: "宮崎大学", type: .national),
            University(id: 80, name: "鹿児島大学", type: .national),
            University(id: 81, name: "鹿屋体育大学", type: .national),
            University(id: 82, name: "琉球大学", type: .national),
            University(id: 83, name: "政策研究大学院大学", type: .national),
        
            //公立大学データ
            // 北海道・東北地方
            University(id: 100, name: "札幌医科大学", type: .publicUniversity),
            University(id: 101, name: "公立はこだて未来大学", type: .publicUniversity),
            University(id: 102, name: "札幌市立大学", type: .publicUniversity),
            University(id: 103, name: "名寄市立大学", type: .publicUniversity),
            University(id: 104, name: "青森県立保健大学", type: .publicUniversity),
            University(id: 105, name: "青森公立大学", type: .publicUniversity),
            University(id: 106, name: "青森県立田子高等看護学院", type: .publicUniversity),
            University(id: 107, name: "岩手県立大学", type: .publicUniversity),
            University(id: 108, name: "岩手県立産業技術短期大学校", type: .publicUniversity),
            University(id: 109, name: "宮城大学", type: .publicUniversity),
            University(id: 110, name: "秋田県立大学", type: .publicUniversity),
            University(id: 111, name: "秋田公立美術大学", type: .publicUniversity),
            University(id: 112, name: "国際教養大学", type: .publicUniversity),
            University(id: 113, name: "山形県立保健医療大学", type: .publicUniversity),
            University(id: 114, name: "山形県立米沢栄養大学", type: .publicUniversity),
            University(id: 115, name: "福島県立医科大学", type: .publicUniversity),
            University(id: 116, name: "会津大学", type: .publicUniversity),
            
            // 関東地方
            University(id: 117, name: "茨城県立医療大学", type: .publicUniversity),
            University(id: 118, name: "高崎経済大学", type: .publicUniversity),
            University(id: 119, name: "前橋工科大学", type: .publicUniversity),
            University(id: 120, name: "群馬県立女子大学", type: .publicUniversity),
            University(id: 121, name: "群馬県立県民健康科学大学", type: .publicUniversity),
            University(id: 122, name: "埼玉県立大学", type: .publicUniversity),
            University(id: 123, name: "千葉県立保健医療大学", type: .publicUniversity),
            University(id: 124, name: "東京都立大学", type: .publicUniversity),
            University(id: 125, name: "産業技術大学院大学", type: .publicUniversity),
            University(id: 126, name: "神奈川県立保健福祉大学", type: .publicUniversity),
            University(id: 127, name: "横浜市立大学", type: .publicUniversity),
            University(id: 128, name: "神奈川県立産業技術総合研究所", type: .publicUniversity),

            // 中部地方
            University(id: 129, name: "新潟県立大学", type: .publicUniversity),
            University(id: 130, name: "新潟県立看護大学", type: .publicUniversity),
            University(id: 131, name: "富山県立大学", type: .publicUniversity),
            University(id: 132, name: "石川県立大学", type: .publicUniversity),
            University(id: 133, name: "石川県立看護大学", type: .publicUniversity),
            University(id: 134, name: "金沢美術工芸大学", type: .publicUniversity),
            University(id: 135, name: "福井県立大学", type: .publicUniversity),
            University(id: 136, name: "敦賀市立看護大学", type: .publicUniversity),
            University(id: 137, name: "都留文科大学", type: .publicUniversity),
            University(id: 138, name: "山梨県立大学", type: .publicUniversity),
            University(id: 139, name: "長野県立大学", type: .publicUniversity),
            University(id: 140, name: "長野県看護大学", type: .publicUniversity),
            University(id: 141, name: "岐阜県立看護大学", type: .publicUniversity),
            University(id: 142, name: "情報科学芸術大学院大学", type: .publicUniversity),
            University(id: 143, name: "静岡県立大学", type: .publicUniversity),
            University(id: 144, name: "静岡文化芸術大学", type: .publicUniversity),
            University(id: 145, name: "愛知県立大学", type: .publicUniversity),
            University(id: 146, name: "愛知県立芸術大学", type: .publicUniversity),
            University(id: 147, name: "名古屋市立大学", type: .publicUniversity),
            
            // 近畿地方
            University(id: 148, name: "滋賀県立大学", type: .publicUniversity),
            University(id: 149, name: "京都市立芸術大学", type: .publicUniversity),
            University(id: 150, name: "京都府立大学", type: .publicUniversity),
            University(id: 151, name: "京都府立医科大学", type: .publicUniversity),
            University(id: 152, name: "大阪公立大学", type: .publicUniversity),
            University(id: 153, name: "兵庫県立大学", type: .publicUniversity),
            University(id: 154, name: "神戸市外国語大学", type: .publicUniversity),
            University(id: 155, name: "奈良県立医科大学", type: .publicUniversity),
            University(id: 156, name: "奈良県立大学", type: .publicUniversity),
            University(id: 157, name: "和歌山県立医科大学", type: .publicUniversity),

            // 中国・四国地方
            University(id: 158, name: "県立広島大学", type: .publicUniversity),
            University(id: 159, name: "広島市立大学", type: .publicUniversity),
            University(id: 160, name: "尾道市立大学", type: .publicUniversity),
            University(id: 161, name: "福山市立大学", type: .publicUniversity),
            University(id: 162, name: "山口県立大学", type: .publicUniversity),
            University(id: 163, name: "下関市立大学", type: .publicUniversity),
            University(id: 164, name: "岡山県立大学", type: .publicUniversity),
            University(id: 165, name: "新見公立大学", type: .publicUniversity),
            University(id: 166, name: "愛媛県立医療技術大学", type: .publicUniversity),
            University(id: 167, name: "香川県立保健医療大学", type: .publicUniversity),
            University(id: 168, name: "高知県立大学", type: .publicUniversity),
            University(id: 169, name: "高知工科大学", type: .publicUniversity),

            // 九州・沖縄地方
            University(id: 170, name: "北九州市立大学", type: .publicUniversity),
            University(id: 171, name: "福岡県立大学", type: .publicUniversity),
            University(id: 172, name: "福岡女子大学", type: .publicUniversity),
            University(id: 173, name: "長崎県立大学", type: .publicUniversity),
            University(id: 174, name: "熊本県立大学", type: .publicUniversity),
            University(id: 175, name: "大分県立看護科学大学", type: .publicUniversity),
            University(id: 176, name: "宮崎県立看護大学", type: .publicUniversity),
            University(id: 177, name: "宮崎公立大学", type: .publicUniversity),
            University(id: 178, name: "沖縄県立芸術大学", type: .publicUniversity),
            University(id: 179, name: "沖縄県立看護大学", type: .publicUniversity),

            //私立大学データ
            University(id: 1000, name: "札幌大学", type: .privateUniversity),
            University(id: 1001, name: "北星学園大学", type: .privateUniversity),
            University(id: 1002, name: "北海学園大学", type: .privateUniversity),
            University(id: 1003, name: "北海道医療大学", type: .privateUniversity),
            University(id: 1004, name: "北海道科学大学", type: .privateUniversity),
            University(id: 1005, name: "酪農学園大学", type: .privateUniversity),
            University(id: 1006, name: "札幌学院大学", type: .privateUniversity),
            University(id: 1007, name: "北海道情報大学", type: .privateUniversity),
            University(id: 1008, name: "藤女子大学", type: .privateUniversity),
            University(id: 1009, name: "天使大学", type: .privateUniversity),
            University(id: 1010, name: "苫小牧駒澤大学", type: .privateUniversity),
            University(id: 1011, name: "道都大学", type: .privateUniversity),
            University(id: 1012, name: "北海道千歳リハビリテーション大学", type: .privateUniversity),
            University(id: 1013, name: "北海道文教大学", type: .privateUniversity),
            University(id: 1014, name: "札幌大谷大学", type: .privateUniversity),
            University(id: 1015, name: "日本医療大学", type: .privateUniversity),
            University(id: 1016, name: "星槎道都大学", type: .privateUniversity),
            University(id: 1017, name: "旭川大学", type: .privateUniversity),
            University(id: 1018, name: "札幌国際大学", type: .privateUniversity),
            University(id: 1019, name: "千歳科学技術大学", type: .privateUniversity),
            University(id: 1020, name: "函館大学", type: .privateUniversity),
            University(id: 1021, name: "北翔大学", type: .privateUniversity),
            University(id: 1022, name: "北海商科大学", type: .privateUniversity),
            University(id: 1023, name: "稚内北星学園大学", type: .privateUniversity),
            
            University(id: 1024, name: "東北学院大学", type: .privateUniversity),
            University(id: 1025, name: "東北福祉大学", type: .privateUniversity),
            University(id: 1026, name: "東北工業大学", type: .privateUniversity),
            University(id: 1027, name: "石巻専修大学", type: .privateUniversity),
            University(id: 1028, name: "仙台大学", type: .privateUniversity),
            University(id: 1029, name: "宮城学院女子大学", type: .privateUniversity),
            University(id: 1030, name: "東北医科薬科大学", type: .privateUniversity),
            University(id: 1031, name: "岩手医科大学", type: .privateUniversity),
            University(id: 1032, name: "青森大学", type: .privateUniversity),
            University(id: 1033, name: "八戸工業大学", type: .privateUniversity),
            University(id: 1034, name: "郡山女子大学", type: .privateUniversity),
            University(id: 1035, name: "ノースアジア大学", type: .privateUniversity),
            University(id: 1036, name: "東北芸術工科大学", type: .privateUniversity),
            University(id: 1037, name: "東北公益文科大学", type: .privateUniversity),
            University(id: 1038, name: "青森中央学院大学", type: .privateUniversity),
            University(id: 1039, name: "八戸学院大学", type: .privateUniversity),
            University(id: 1040, name: "弘前医療福祉大学", type: .privateUniversity),
            University(id: 1041, name: "盛岡大学", type: .privateUniversity),
            University(id: 1042, name: "富士大学", type: .privateUniversity),
            University(id: 1043, name: "仙台白百合女子大学", type: .privateUniversity),
            University(id: 1044, name: "尚絅学院大学", type: .privateUniversity),
            University(id: 1045, name: "東北文化学園大学", type: .privateUniversity),
            University(id: 1046, name: "東北生活文化大学", type: .privateUniversity),
            University(id: 1047, name: "秋田看護福祉大学", type: .privateUniversity),
            University(id: 1048, name: "日本赤十字秋田看護大学", type: .privateUniversity),
            University(id: 1049, name: "奥羽大学", type: .privateUniversity),
            University(id: 1050, name: "福島学院大学", type: .privateUniversity),
            
            // 主要私立大学（MARCH + α）
            University(id: 1100, name: "早稲田大学", type: .privateUniversity),
            University(id: 1101, name: "慶應義塾大学", type: .privateUniversity),
            University(id: 1102, name: "上智大学", type: .privateUniversity),
            University(id: 1103, name: "東京理科大学", type: .privateUniversity),
            University(id: 1104, name: "明治大学", type: .privateUniversity),
            University(id: 1105, name: "青山学院大学", type: .privateUniversity),
            University(id: 1106, name: "立教大学", type: .privateUniversity),
            University(id: 1107, name: "中央大学", type: .privateUniversity),
            University(id: 1108, name: "法政大学", type: .privateUniversity),
            University(id: 6000, name: "法政大学", type: .privateUniversity),
            University(id: 1109, name: "学習院大学", type: .privateUniversity),
            University(id: 1110, name: "成蹊大学", type: .privateUniversity),
            University(id: 1111, name: "成城大学", type: .privateUniversity),
            University(id: 1112, name: "國學院大學", type: .privateUniversity),
            University(id: 6001, name: "明治学院大学", type: .privateUniversity),

            // 主要私立大学（準大規模）
            University(id: 1113, name: "東洋大学", type: .privateUniversity),
            University(id: 1114, name: "駒澤大学", type: .privateUniversity),
            University(id: 1115, name: "専修大学", type: .privateUniversity),
            University(id: 1116, name: "日本大学", type: .privateUniversity),
            University(id: 1117, name: "大東文化大学", type: .privateUniversity),
            University(id: 1118, name: "獨協大学", type: .privateUniversity),
            University(id: 1119, name: "東京農業大学", type: .privateUniversity),

            // 医療系
            University(id: 1120, name: "昭和大学", type: .privateUniversity),
            University(id: 1121, name: "帝京大学", type: .privateUniversity),
            University(id: 1122, name: "東京医科大学", type: .privateUniversity),
            University(id: 1123, name: "順天堂大学", type: .privateUniversity),

            // 工業系・理工系私立大学
            University(id: 1124, name: "芝浦工業大学", type: .privateUniversity),
            University(id: 1125, name: "東京電機大学", type: .privateUniversity),
            University(id: 1126, name: "東京工科大学", type: .privateUniversity),
            University(id: 1127, name: "工学院大学", type: .privateUniversity),
            University(id: 1128, name: "千葉工業大学", type: .privateUniversity),
            University(id: 1129, name: "東京都市大学", type: .privateUniversity),
            University(id: 1130, name: "神奈川工科大学", type: .privateUniversity),
            University(id: 1131, name: "関東学院大学", type: .privateUniversity),
            University(id: 1132, name: "東海大学", type: .privateUniversity),
            University(id: 1133, name: "日本工業大学", type: .privateUniversity),
            University(id: 1134, name: "足利大学", type: .privateUniversity),
            University(id: 1135, name: "ものつくり大学", type: .privateUniversity),
            University(id: 6002, name: "武蔵大学", type: .privateUniversity),
            University(id: 6003, name: "明星大学", type: .privateUniversity),
            University(id: 6004, name: "創価大学", type: .privateUniversity),
            University(id: 6005, name: "亜細亜大学", type: .privateUniversity),
            University(id: 6006, name: "神奈川大学", type: .privateUniversity),
            University(id: 6007, name: "玉川大学", type: .privateUniversity),
            University(id: 6008, name: "武蔵野大学", type: .privateUniversity),

            // 芸術系・美術系私立大学
            University(id: 1136, name: "多摩美術大学", type: .privateUniversity),
            University(id: 1137, name: "武蔵野美術大学", type: .privateUniversity),
            University(id: 1138, name: "東京造形大学", type: .privateUniversity),
            University(id: 1139, name: "女子美術大学", type: .privateUniversity),
            University(id: 1140, name: "東京工芸大学", type: .privateUniversity),
            University(id: 1141, name: "文化学園大学", type: .privateUniversity),
            University(id: 1144, name: "尚美学園大学", type: .privateUniversity),
            University(id: 1145, name: "洗足学園音楽大学", type: .privateUniversity),
            University(id: 1146, name: "昭和音楽大学", type: .privateUniversity),
            
            //その他
            University(id: 6009, name: "東京国際大学", type: .privateUniversity),
            University(id: 6010, name: "日本女子大学", type: .privateUniversity),
            University(id: 6011, name: "文教大学", type: .privateUniversity),
            
            //中部地方
            // 主要私立大学
           University(id: 2000, name: "南山大学", type: .privateUniversity),
           University(id: 2001, name: "愛知大学", type: .privateUniversity),
           University(id: 2002, name: "中京大学", type: .privateUniversity),
           University(id: 2003, name: "愛知学院大学", type: .privateUniversity),
           University(id: 2004, name: "金城学院大学", type: .privateUniversity),
           University(id: 2005, name: "椙山女学園大学", type: .privateUniversity),
           University(id: 2006, name: "名古屋学院大学", type: .privateUniversity),
           University(id: 2007, name: "同朋大学", type: .privateUniversity),
           University(id: 2008, name: "名城大学", type: .privateUniversity),
           University(id: 2009, name: "常葉大学", type: .privateUniversity),
           University(id: 2010, name: "静岡産業大学", type: .privateUniversity),
           University(id: 2011, name: "新潟国際情報大学", type: .privateUniversity),
           University(id: 2012, name: "金沢工業大学", type: .privateUniversity),

           // 工業系・理工系私立大学
           University(id: 2020, name: "豊田工業大学", type: .privateUniversity),
           University(id: 2021, name: "中部大学", type: .privateUniversity),
           University(id: 2022, name: "愛知工業大学", type: .privateUniversity),
           University(id: 2023, name: "大同大学", type: .privateUniversity),
           University(id: 2024, name: "静岡理工科大学", type: .privateUniversity),
           University(id: 2025, name: "愛知工科大学", type: .privateUniversity),

           // 芸術系私立大学
           University(id: 2030, name: "名古屋芸術大学", type: .privateUniversity),
           University(id: 2031, name: "名古屋音楽大学", type: .privateUniversity),
           University(id: 2032, name: "愛知淑徳大学", type: .privateUniversity),
            
            //近畿地方
            University(id: 3000, name: "同志社大学", type: .privateUniversity),
            University(id: 3001, name: "立命館大学", type: .privateUniversity),
            University(id: 3002, name: "関西大学", type: .privateUniversity),
            University(id: 3003, name: "関西学院大学", type: .privateUniversity),
            University(id: 3004, name: "近畿大学", type: .privateUniversity),
            University(id: 3005, name: "甲南大学", type: .privateUniversity),
            University(id: 3006, name: "龍谷大学", type: .privateUniversity),
            University(id: 3007, name: "京都産業大学", type: .privateUniversity),
            University(id: 3008, name: "関西外国語大学", type: .privateUniversity),
            University(id: 3009, name: "桃山学院大学", type: .privateUniversity),
            University(id: 3010, name: "京都女子大学", type: .privateUniversity),
            University(id: 3011, name: "同志社女子大学", type: .privateUniversity),
            University(id: 3012, name: "大阪工業大学", type: .privateUniversity),
            University(id: 3013, name: "京都橘大学", type: .privateUniversity),
            University(id: 3014, name: "大阪経済大学", type: .privateUniversity),
            University(id: 3015, name: "追手門学院大学", type: .privateUniversity),
            University(id: 3016, name: "大阪産業大学", type: .privateUniversity),
            University(id: 3017, name: "阪南大学", type: .privateUniversity),
            University(id: 3018, name: "大阪電気通信大学", type: .privateUniversity),
            University(id: 3019, name: "摂南大学", type: .privateUniversity),
            University(id: 3020, name: "関西外国語大学", type: .privateUniversity),
            University(id: 3021, name: "大阪商業大学", type: .privateUniversity),
            University(id: 3022, name: "大阪学院大学", type: .privateUniversity),
            University(id: 3023, name: "帝塚山大学", type: .privateUniversity),
            University(id: 3024, name: "神戸学院大学", type: .privateUniversity),
            University(id: 3025, name: "大阪国際大学", type: .privateUniversity),
            
            // 美術系私立大学
            University(id: 3030, name: "京都芸術大学", type: .privateUniversity),
            University(id: 3031, name: "大阪芸術大学", type: .privateUniversity),
            University(id: 3032, name: "神戸芸術工科大学", type: .privateUniversity),
            University(id: 3033, name: "京都嵯峨芸術大学", type: .privateUniversity),
            University(id: 3034, name: "大阪成蹊大学", type: .privateUniversity),
            University(id: 3035, name: "宝塚大学", type: .privateUniversity),
            University(id: 3036, name: "京都美術工芸大学", type: .privateUniversity),
            
            // 中国地方の私立大学
            University(id: 3500, name: "広島修道大学", type: .privateUniversity),
            University(id: 3501, name: "広島工業大学", type: .privateUniversity),
            University(id: 3502, name: "広島国際大学", type: .privateUniversity),
            University(id: 3503, name: "福山大学", type: .privateUniversity),
            University(id: 3504, name: "安田女子大学", type: .privateUniversity),
            University(id: 3505, name: "岡山理科大学", type: .privateUniversity),
            University(id: 3506, name: "就実大学", type: .privateUniversity),
            University(id: 3507, name: "吉備国際大学", type: .privateUniversity),
            University(id: 3508, name: "ノートルダム清心女子大学", type: .privateUniversity),
            University(id: 3509, name: "山口東京理科大学", type: .privateUniversity),
            University(id: 3510, name: "広島経済大学", type: .privateUniversity),
            University(id: 3511, name: "広島文化学園大学", type: .privateUniversity),
            University(id: 3512, name: "福山平成大学", type: .privateUniversity),
            University(id: 3513, name: "くらしき作陽大学", type: .privateUniversity),
            University(id: 3514, name: "山陽学園大学", type: .privateUniversity),
            University(id: 3515, name: "岡山商科大学", type: .privateUniversity),
            University(id: 3516, name: "川崎医療福祉大学", type: .privateUniversity),
            University(id: 3517, name: "川崎医科大学", type: .privateUniversity),
            University(id: 3518, name: "宇部フロンティア大学", type: .privateUniversity),
            
            // 四国地方の私立大学
            University(id: 3520, name: "松山大学", type: .privateUniversity),
            University(id: 3521, name: "四国学院大学", type: .privateUniversity),
            University(id: 3522, name: "徳島文理大学", type: .privateUniversity),
            University(id: 3523, name: "高松大学", type: .privateUniversity),
            University(id: 3524, name: "松山東雲女子大学", type: .privateUniversity),
            University(id: 3525, name: "聖カタリナ大学", type: .privateUniversity),
            University(id: 3526, name: "徳島bunri国際大学", type: .privateUniversity),
            University(id: 3527, name: "今治明徳短期大学", type: .privateUniversity),
            University(id: 3528, name: "高知工科大学", type: .privateUniversity),
            
            // 九州地方の私立大学
            University(id: 3540, name: "福岡大学", type: .privateUniversity),
            University(id: 3541, name: "西南学院大学", type: .privateUniversity),
            University(id: 3542, name: "九州産業大学", type: .privateUniversity),
            University(id: 3543, name: "久留米大学", type: .privateUniversity),
            University(id: 3544, name: "福岡工業大学", type: .privateUniversity),
            University(id: 3545, name: "熊本学園大学", type: .privateUniversity),
            University(id: 3546, name: "立命館アジア太平洋大学", type: .privateUniversity),
            University(id: 3547, name: "日本文理大学", type: .privateUniversity),
            University(id: 3548, name: "九州共立大学", type: .privateUniversity),
            University(id: 3549, name: "第一工業大学", type: .privateUniversity),
            University(id: 3550, name: "南九州大学", type: .privateUniversity),
            University(id: 3551, name: "福岡女学院大学", type: .privateUniversity),
            University(id: 3552, name: "長崎純心大学", type: .privateUniversity),
            University(id: 3553, name: "崇城大学", type: .privateUniversity),
            University(id: 3554, name: "福岡県医療系大学", type: .privateUniversity),
            University(id: 3555, name: "鹿児島国際大学", type: .privateUniversity),
            University(id: 3556, name: "九州看護福祉大学", type: .privateUniversity),
            University(id: 3557, name: "別府大学", type: .privateUniversity),
            University(id: 3558, name: "西日本工業大学", type: .privateUniversity),
            University(id: 3559, name: "福岡歯科大学", type: .privateUniversity),
            
            // 沖縄地方の私立大学
            University(id: 3570, name: "沖縄国際大学", type: .privateUniversity),
            University(id: 3571, name: "名桜大学", type: .privateUniversity),
            University(id: 3572, name: "沖縄キリスト教学院大学", type: .privateUniversity),
            University(id: 3573, name: "沖縄大学", type: .privateUniversity),

        ]
        
//--------------------------------------------------------------------------------------------------------------------------------------------------------
      
        //学部
        faculties = [
            //国立大学データ
            // 北海道大学 (id: 1)
           Faculty(id: 1, name: "文学部", universityId: 1),
           Faculty(id: 2, name: "教育学部", universityId: 1),
           Faculty(id: 3, name: "法学部", universityId: 1),
           Faculty(id: 4, name: "経済学部", universityId: 1),
           Faculty(id: 5, name: "理学部", universityId: 1),
           Faculty(id: 6, name: "医学部", universityId: 1),
           Faculty(id: 7, name: "歯学部", universityId: 1),
           Faculty(id: 8, name: "薬学部", universityId: 1),
           Faculty(id: 9, name: "工学部", universityId: 1),
           Faculty(id: 10, name: "農学部", universityId: 1),
           Faculty(id: 11, name: "獣医学部", universityId: 1),
           Faculty(id: 12, name: "水産学部", universityId: 1),

           // 北海道教育大学 (id: 2)
           Faculty(id: 13, name: "教育学部", universityId: 2),

           // 室蘭工業大学 (id: 3)
           Faculty(id: 14, name: "理工学部", universityId: 3),

           // 小樽商科大学 (id: 4)
           Faculty(id: 15, name: "商学部", universityId: 4),

           // 帯広畜産大学 (id: 5)
           Faculty(id: 16, name: "畜産学部", universityId: 5),

           // 北見工業大学 (id: 6)
           Faculty(id: 17, name: "工学部", universityId: 6),

           // 弘前大学 (id: 7)
           Faculty(id: 18, name: "人文社会科学部", universityId: 7),
           Faculty(id: 19, name: "教育学部", universityId: 7),
           Faculty(id: 20, name: "医学部", universityId: 7),
           Faculty(id: 21, name: "理工学部", universityId: 7),
           Faculty(id: 22, name: "農学生命科学部", universityId: 7),

           // 岩手大学 (id: 8)
           Faculty(id: 23, name: "人文社会科学部", universityId: 8),
           Faculty(id: 24, name: "教育学部", universityId: 8),
           Faculty(id: 25, name: "理工学部", universityId: 8),
           Faculty(id: 26, name: "農学部", universityId: 8),

           // 東北大学 (id: 9)
           Faculty(id: 27, name: "文学部", universityId: 9),
           Faculty(id: 28, name: "教育学部", universityId: 9),
           Faculty(id: 29, name: "法学部", universityId: 9),
           Faculty(id: 30, name: "経済学部", universityId: 9),
           Faculty(id: 31, name: "理学部", universityId: 9),
           Faculty(id: 32, name: "医学部", universityId: 9),
           Faculty(id: 33, name: "歯学部", universityId: 9),
           Faculty(id: 34, name: "薬学部", universityId: 9),
           Faculty(id: 35, name: "工学部", universityId: 9),
           Faculty(id: 36, name: "農学部", universityId: 9),

           // 宮城教育大学 (id: 10)
           Faculty(id: 37, name: "教育学部", universityId: 10),

           // 秋田大学 (id: 11)
           Faculty(id: 38, name: "国際資源学部", universityId: 11),
           Faculty(id: 39, name: "教育文化学部", universityId: 11),
           Faculty(id: 40, name: "医学部", universityId: 11),
           Faculty(id: 41, name: "理工学部", universityId: 11),

           // 山形大学 (id: 12)
           Faculty(id: 42, name: "人文社会科学部", universityId: 12),
           Faculty(id: 43, name: "地域教育文化学部", universityId: 12),
           Faculty(id: 44, name: "理学部", universityId: 12),
           Faculty(id: 45, name: "医学部", universityId: 12),
           Faculty(id: 46, name: "工学部", universityId: 12),
           Faculty(id: 47, name: "農学部", universityId: 12),

           // 福島大学 (id: 13)
           Faculty(id: 48, name: "人文社会学群", universityId: 13),
           Faculty(id: 49, name: "理工学群", universityId: 13),
           Faculty(id: 50, name: "農学群", universityId: 13),

           // 茨城大学 (id: 14)
           Faculty(id: 51, name: "人文社会科学部", universityId: 14),
           Faculty(id: 52, name: "教育学部", universityId: 14),
           Faculty(id: 53, name: "理学部", universityId: 14),
           Faculty(id: 54, name: "工学部", universityId: 14),
           Faculty(id: 55, name: "農学部", universityId: 14),

           // 筑波大学 (id: 15)
           Faculty(id: 56, name: "人文・文化学群", universityId: 15),
           Faculty(id: 57, name: "社会・国際学群", universityId: 15),
           Faculty(id: 58, name: "人間学群", universityId: 15),
           Faculty(id: 59, name: "生命環境学群", universityId: 15),
           Faculty(id: 60, name: "理工学群", universityId: 15),
           Faculty(id: 61, name: "情報学群", universityId: 15),
           Faculty(id: 62, name: "医学群", universityId: 15),
           Faculty(id: 63, name: "体育専門学群", universityId: 15),
           Faculty(id: 64, name: "芸術専門学群", universityId: 15),

           // 筑波技術大学 (id: 16)
           Faculty(id: 65, name: "産業技術学部", universityId: 16),
           Faculty(id: 66, name: "保健科学部", universityId: 16),

           // 宇都宮大学 (id: 17)
           Faculty(id: 67, name: "地域デザイン科学部", universityId: 17),
           Faculty(id: 68, name: "共同教育学部", universityId: 17),
           Faculty(id: 69, name: "工学部", universityId: 17),
           Faculty(id: 70, name: "農学部", universityId: 17),

           // 群馬大学 (id: 18)
           Faculty(id: 71, name: "共同教育学部", universityId: 18),
           Faculty(id: 72, name: "情報学部", universityId: 18),
           Faculty(id: 73, name: "医学部", universityId: 18),
           Faculty(id: 74, name: "理工学部", universityId: 18),

           // 埼玉大学 (id: 19)
           Faculty(id: 75, name: "教育学部", universityId: 19),
           Faculty(id: 76, name: "教養学部", universityId: 19),
           Faculty(id: 77, name: "経済学部", universityId: 19),
           Faculty(id: 78, name: "理学部", universityId: 19),
           Faculty(id: 79, name: "工学部", universityId: 19),

           // 千葉大学 (id: 20)
           Faculty(id: 80, name: "国際教養学部", universityId: 20),
           Faculty(id: 81, name: "文学部", universityId: 20),
           Faculty(id: 82, name: "法政経学部", universityId: 20),
           Faculty(id: 83, name: "教育学部", universityId: 20),
           Faculty(id: 84, name: "理学部", universityId: 20),
           Faculty(id: 85, name: "工学部", universityId: 20),
           Faculty(id: 86, name: "園芸学部", universityId: 20),
           Faculty(id: 87, name: "医学部", universityId: 20),
           Faculty(id: 88, name: "薬学部", universityId: 20),
           Faculty(id: 89, name: "看護学部", universityId: 20),

           // 東京大学 (id: 21)
           Faculty(id: 90, name: "法学部", universityId: 21),
           Faculty(id: 91, name: "医学部", universityId: 21),
           Faculty(id: 92, name: "工学部", universityId: 21),
           Faculty(id: 93, name: "文学部", universityId: 21),
           Faculty(id: 94, name: "理学部", universityId: 21),
           Faculty(id: 95, name: "農学部", universityId: 21),
           Faculty(id: 96, name: "経済学部", universityId: 21),
           Faculty(id: 97, name: "教養学部", universityId: 21),
           Faculty(id: 98, name: "教育学部", universityId: 21),
           Faculty(id: 99, name: "薬学部", universityId: 21),

           // 東京医科歯科大学 (id: 22)
           Faculty(id: 100, name: "医学部", universityId: 22),
           Faculty(id: 101, name: "歯学部", universityId: 22),
           Faculty(id: 102, name: "保健衛生学部", universityId: 22),

           // 東京外国語大学 (id: 23)
           Faculty(id: 103, name: "言語文化学部", universityId: 23),
           Faculty(id: 104, name: "国際社会学部", universityId: 23),
           Faculty(id: 105, name: "国際日本学部", universityId: 23),

           // 東京学芸大学 (id: 24)
           Faculty(id: 106, name: "教育学部", universityId: 24),

           // 東京農工大学 (id: 25)
           Faculty(id: 107, name: "農学部", universityId: 25),
           Faculty(id: 108, name: "工学部", universityId: 25),

           // 東京藝術大学 (id: 26)
           Faculty(id: 109, name: "美術学部", universityId: 26),
           Faculty(id: 110, name: "音楽学部", universityId: 26),

           // 東京工業大学 (id: 27)
           Faculty(id: 111, name: "理学院", universityId: 27),
           Faculty(id: 112, name: "工学院", universityId: 27),
           Faculty(id: 113, name: "物質理工学院", universityId: 27),
           Faculty(id: 114, name: "情報理工学院", universityId: 27),
           Faculty(id: 115, name: "生命理工学院", universityId: 27),
           Faculty(id: 116, name: "環境・社会理工学院", universityId: 27),

           // 東京海洋大学 (id: 28)
           Faculty(id: 117, name: "海洋生命科学部", universityId: 28),
           Faculty(id: 118, name: "海洋工学部", universityId: 28),
           Faculty(id: 119, name: "海洋資源環境学部", universityId: 28),

           // お茶の水女子大学 (id: 29)
           Faculty(id: 120, name: "文教育学部", universityId: 29),
           Faculty(id: 121, name: "理学部", universityId: 29),
           Faculty(id: 122, name: "生活科学部", universityId: 29),

           // 電気通信大学 (id: 30)
           Faculty(id: 123, name: "情報理工学域", universityId: 30),

           // 一橋大学 (id: 31)
           Faculty(id: 124, name: "商学部", universityId: 31),
           Faculty(id: 125, name: "経済学部", universityId: 31),
           Faculty(id: 126, name: "法学部", universityId: 31),
           Faculty(id: 127, name: "社会学部", universityId: 31),

           // 横浜国立大学 (id: 32)
           Faculty(id: 128, name: "教育学部", universityId: 32),
           Faculty(id: 129, name: "経済学部", universityId: 32),
           Faculty(id: 130, name: "経営学部", universityId: 32),
           Faculty(id: 131, name: "理工学部", universityId: 32),
           Faculty(id: 132, name: "都市科学部", universityId: 32),

           // 新潟大学 (id: 33)
           Faculty(id: 133, name: "人文学部", universityId: 33),
           Faculty(id: 134, name: "教育学部", universityId: 33),
           Faculty(id: 135, name: "法学部", universityId: 33),
           Faculty(id: 136, name: "経済科学部", universityId: 33),
           Faculty(id: 137, name: "理学部", universityId: 33),
           Faculty(id: 138, name: "医学部", universityId: 33),
           Faculty(id: 139, name: "歯学部", universityId: 33),
           Faculty(id: 140, name: "工学部", universityId: 33),
           Faculty(id: 141, name: "農学部", universityId: 33),
           Faculty(id: 142, name: "創生学部", universityId: 33),

           // 長岡技術科学大学 (id: 34)
           Faculty(id: 143, name: "工学部", universityId: 34),

           // 上越教育大学 (id: 35)
           Faculty(id: 144, name: "学校教育学部", universityId: 35),

           // 富山大学 (id: 36)
           Faculty(id: 145, name: "人文学部", universityId: 36),
           Faculty(id: 146, name: "経済学部", universityId: 36),
           Faculty(id: 147, name: "人間発達科学部", universityId: 36),
           Faculty(id: 148, name: "理学部", universityId: 36),
           Faculty(id: 149, name: "医学部", universityId: 36),
           Faculty(id: 150, name: "薬学部", universityId: 36),
           Faculty(id: 151, name: "工学部", universityId: 36),
           Faculty(id: 152, name: "芸術文化学部", universityId: 36),
           Faculty(id: 153, name: "都市デザイン学部", universityId: 36),

           // 金沢大学 (id: 37)
           Faculty(id: 154, name: "人間社会学域", universityId: 37),
           Faculty(id: 155, name: "理工学域", universityId: 37),
           Faculty(id: 156, name: "医薬保健学域", universityId: 37),
           Faculty(id: 157, name: "融合学域", universityId: 37),

           // 北陸先端科学技術大学院大学 (id: 38)
           // 学部なし（大学院大学）

           // 福井大学 (id: 39)
           Faculty(id: 158, name: "教育学部", universityId: 39),
           Faculty(id: 159, name: "医学部", universityId: 39),
           Faculty(id: 160, name: "工学部", universityId: 39),
           Faculty(id: 161, name: "国際地域学部", universityId: 39),

           // 山梨大学 (id: 40)
           Faculty(id: 162, name: "教育学部", universityId: 40),
           Faculty(id: 163, name: "医学部", universityId: 40),
           Faculty(id: 164, name: "工学部", universityId: 40),
           Faculty(id: 165, name: "生命環境学部", universityId: 40),

           // 信州大学 (id: 41)
           Faculty(id: 166, name: "人文学部", universityId: 41),
           Faculty(id: 167, name: "教育学部", universityId: 41),
           Faculty(id: 168, name: "経法学部", universityId: 41),
           Faculty(id: 169, name: "理学部", universityId: 41),
           Faculty(id: 170, name: "医学部", universityId: 41),
           Faculty(id: 171, name: "工学部", universityId: 41),
           Faculty(id: 172, name: "農学部", universityId: 41),
           Faculty(id: 173, name: "繊維学部", universityId: 41),

           // 総合研究大学院大学 (id: 42)
           // 学部なし（大学院大学）

           // 岐阜大学 (id: 43)
           Faculty(id: 174, name: "教育学部", universityId: 43),
           Faculty(id: 175, name: "地域科学部", universityId: 43),
           Faculty(id: 176, name: "医学部", universityId: 43),
           Faculty(id: 177, name: "工学部", universityId: 43),
           Faculty(id: 178, name: "応用生物科学部", universityId: 43),

           // 静岡大学 (id: 44)
           Faculty(id: 179, name: "人文社会科学部", universityId: 44),
           Faculty(id: 180, name: "教育学部", universityId: 44),
           Faculty(id: 181, name: "情報学部", universityId: 44),
           Faculty(id: 182, name: "理学部", universityId: 44),
           Faculty(id: 183, name: "工学部", universityId: 44),
           Faculty(id: 184, name: "農学部", universityId: 44),

           // 浜松医科大学 (id: 45)
           Faculty(id: 185, name: "医学部", universityId: 45),

           // 名古屋大学 (id: 46)
           Faculty(id: 186, name: "文学部", universityId: 46),
           Faculty(id: 187, name: "教育学部", universityId: 46),
           Faculty(id: 188, name: "法学部", universityId: 46),
           Faculty(id: 189, name: "経済学部", universityId: 46),
           Faculty(id: 190, name: "情報学部", universityId: 46),
           Faculty(id: 191, name: "理学部", universityId: 46),
           Faculty(id: 192, name: "医学部", universityId: 46),
           Faculty(id: 193, name: "工学部", universityId: 46),
           Faculty(id: 194, name: "農学部", universityId: 46),

           // 愛知教育大学 (id: 47)
           Faculty(id: 195, name: "教育学部", universityId: 47),

           // 名古屋工業大学 (id: 48)
           Faculty(id: 196, name: "工学部", universityId: 48),

           // 豊橋技術科学大学 (id: 49)
           Faculty(id: 197, name: "工学部", universityId: 49),

           // 滋賀大学 (id: 50)
           Faculty(id: 198, name: "教育学部", universityId: 50),
           Faculty(id: 199, name: "経済学部", universityId: 50),
           Faculty(id: 200, name: "データサイエンス学部", universityId: 50),

           // 滋賀医科大学 (id: 51)
           Faculty(id: 201, name: "医学部", universityId: 51),

           // 京都大学 (id: 52)
           Faculty(id: 202, name: "総合人間学部", universityId: 52),
           Faculty(id: 203, name: "文学部", universityId: 52),
           Faculty(id: 204, name: "教育学部", universityId: 52),
           Faculty(id: 205, name: "法学部", universityId: 52),
           Faculty(id: 206, name: "経済学部", universityId: 52),
           Faculty(id: 207, name: "理学部", universityId: 52),
           Faculty(id: 208, name: "医学部", universityId: 52),
           Faculty(id: 209, name: "薬学部", universityId: 52),
           Faculty(id: 210, name: "工学部", universityId: 52),
           Faculty(id: 211, name: "農学部", universityId: 52),

           // 京都教育大学 (id: 53)
           Faculty(id: 212, name: "教育学部", universityId: 53),

           // 京都工芸繊維大学 (id: 54)
           Faculty(id: 213, name: "工芸科学部", universityId: 54),

           // 大阪大学 (id: 55)
           Faculty(id: 214, name: "文学部", universityId: 55),
           Faculty(id: 215, name: "人間科学部", universityId: 55),
           Faculty(id: 216, name: "外国語学部", universityId: 55),
           Faculty(id: 217, name: "法学部", universityId: 55),
           Faculty(id: 218, name: "経済学部", universityId: 55),
           Faculty(id: 219, name: "理学部", universityId: 55),
           Faculty(id: 220, name: "医学部", universityId: 55),
           Faculty(id: 221, name: "歯学部", universityId: 55),
           Faculty(id: 222, name: "薬学部", universityId: 55),
           Faculty(id: 223, name: "工学部", universityId: 55),
           Faculty(id: 224, name: "基礎工学部", universityId: 55),

           // 大阪教育大学 (id: 56)
           Faculty(id: 225, name: "教育学部", universityId: 56),

           // 神戸大学 (id: 57)
           Faculty(id: 226, name: "文学部", universityId: 57),
           Faculty(id: 227, name: "国際人間科学部", universityId: 57),
           Faculty(id: 228, name: "法学部", universityId: 57),
           Faculty(id: 229, name: "経済学部", universityId: 57),
           Faculty(id: 230, name: "経営学部", universityId: 57),
           Faculty(id: 231, name: "理学部", universityId: 57),
           Faculty(id: 232, name: "医学部", universityId: 57),
           Faculty(id: 233, name: "工学部", universityId: 57),
           Faculty(id: 234, name: "農学部", universityId: 57),
           Faculty(id: 235, name: "海洋政策科学部", universityId: 57),

           // 兵庫教育大学 (id: 58)
           Faculty(id: 236, name: "学校教育学部", universityId: 58),

           // 奈良教育大学 (id: 59)
           Faculty(id: 237, name: "教育学部", universityId: 59),

           // 奈良女子大学 (id: 60)
           Faculty(id: 238, name: "文学部", universityId: 60),
           Faculty(id: 239, name: "理学部", universityId: 60),
           Faculty(id: 240, name: "生活環境学部", universityId: 60),

           // 和歌山大学 (id: 61)
           Faculty(id: 241, name: "教育学部", universityId: 61),
           Faculty(id: 242, name: "経済学部", universityId: 61),
           Faculty(id: 243, name: "システム工学部", universityId: 61),
           Faculty(id: 244, name: "観光学部", universityId: 61),

           // 鳥取大学 (id: 62)
           Faculty(id: 245, name: "地域学部", universityId: 62),
           Faculty(id: 246, name: "医学部", universityId: 62),
           Faculty(id: 247, name: "工学部", universityId: 62),
           Faculty(id: 248, name: "農学部", universityId: 62),

          
           // 島根大学 (id: 63)
           Faculty(id: 249, name: "人間科学部", universityId: 63),
           Faculty(id: 250, name: "教育学部", universityId: 63),
           Faculty(id: 251, name: "医学部", universityId: 63),
           Faculty(id: 252, name: "総合理工学部", universityId: 63),
           Faculty(id: 253, name: "生物資源科学部", universityId: 63),

           // 岡山大学 (id: 64)
           Faculty(id: 254, name: "文学部", universityId: 64),
           Faculty(id: 255, name: "教育学部", universityId: 64),
           Faculty(id: 256, name: "法学部", universityId: 64),
           Faculty(id: 257, name: "経済学部", universityId: 64),
           Faculty(id: 258, name: "理学部", universityId: 64),
           Faculty(id: 259, name: "医学部", universityId: 64),
           Faculty(id: 260, name: "歯学部", universityId: 64),
           Faculty(id: 261, name: "薬学部", universityId: 64),
           Faculty(id: 262, name: "工学部", universityId: 64),
           Faculty(id: 263, name: "環境理工学部", universityId: 64),
           Faculty(id: 264, name: "農学部", universityId: 64),

           // 広島大学 (id: 65)
           Faculty(id: 265, name: "文学部", universityId: 65),
           Faculty(id: 266, name: "教育学部", universityId: 65),
           Faculty(id: 267, name: "法学部", universityId: 65),
           Faculty(id: 268, name: "経済学部", universityId: 65),
           Faculty(id: 269, name: "理学部", universityId: 65),
           Faculty(id: 270, name: "医学部", universityId: 65),
           Faculty(id: 271, name: "歯学部", universityId: 65),
           Faculty(id: 272, name: "薬学部", universityId: 65),
           Faculty(id: 273, name: "工学部", universityId: 65),
           Faculty(id: 274, name: "生物生産学部", universityId: 65),
           Faculty(id: 275, name: "情報科学部", universityId: 65),

           // 山口大学 (id: 66)
           Faculty(id: 276, name: "人文学部", universityId: 66),
           Faculty(id: 277, name: "教育学部", universityId: 66),
           Faculty(id: 278, name: "経済学部", universityId: 66),
           Faculty(id: 279, name: "理学部", universityId: 66),
           Faculty(id: 280, name: "医学部", universityId: 66),
           Faculty(id: 281, name: "工学部", universityId: 66),
           Faculty(id: 282, name: "農学部", universityId: 66),
           Faculty(id: 283, name: "共同獣医学部", universityId: 66),

           // 徳島大学 (id: 67)
           Faculty(id: 284, name: "医学部", universityId: 67),
           Faculty(id: 285, name: "歯学部", universityId: 67),
           Faculty(id: 286, name: "薬学部", universityId: 67),
           Faculty(id: 287, name: "理工学部", universityId: 67),
           Faculty(id: 288, name: "生物資源産業学部", universityId: 67),

           // 鳴門教育大学 (id: 68)
           Faculty(id: 289, name: "学校教育学部", universityId: 68),

           // 香川大学 (id: 69)
           Faculty(id: 290, name: "教育学部", universityId: 69),
           Faculty(id: 291, name: "法学部", universityId: 69),
           Faculty(id: 292, name: "経済学部", universityId: 69),
           Faculty(id: 293, name: "医学部", universityId: 69),
           Faculty(id: 294, name: "創造工学部", universityId: 69),
           Faculty(id: 295, name: "農学部", universityId: 69),

           // 愛媛大学 (id: 70)
           Faculty(id: 296, name: "法文学部", universityId: 70),
           Faculty(id: 297, name: "教育学部", universityId: 70),
           Faculty(id: 298, name: "社会共創学部", universityId: 70),
           Faculty(id: 299, name: "理学部", universityId: 70),
           Faculty(id: 300, name: "医学部", universityId: 70),
           Faculty(id: 301, name: "工学部", universityId: 70),
           Faculty(id: 302, name: "農学部", universityId: 70),

           // 高知大学 (id: 71)
           Faculty(id: 303, name: "人文社会科学部", universityId: 71),
           Faculty(id: 304, name: "教育学部", universityId: 71),
           Faculty(id: 305, name: "理工学部", universityId: 71),
           Faculty(id: 306, name: "医学部", universityId: 71),
           Faculty(id: 307, name: "農林海洋科学部", universityId: 71),
           Faculty(id: 308, name: "地域協働学部", universityId: 71),

           // 福岡教育大学 (id: 72)
           Faculty(id: 309, name: "教育学部", universityId: 72),

           // 九州大学 (id: 73)
           Faculty(id: 310, name: "文学部", universityId: 73),
           Faculty(id: 311, name: "教育学部", universityId: 73),
           Faculty(id: 312, name: "法学部", universityId: 73),
           Faculty(id: 313, name: "経済学部", universityId: 73),
           Faculty(id: 314, name: "理学部", universityId: 73),
           Faculty(id: 315, name: "医学部", universityId: 73),
           Faculty(id: 316, name: "歯学部", universityId: 73),
           Faculty(id: 317, name: "薬学部", universityId: 73),
           Faculty(id: 318, name: "工学部", universityId: 73),
           Faculty(id: 319, name: "芸術工学部", universityId: 73),
           Faculty(id: 320, name: "農学部", universityId: 73),

           // 九州工業大学 (id: 74)
           Faculty(id: 321, name: "工学部", universityId: 74),
           Faculty(id: 322, name: "情報工学部", universityId: 74),

           // 佐賀大学 (id: 75)
           Faculty(id: 323, name: "教育学部", universityId: 75),
           Faculty(id: 324, name: "芸術地域デザイン学部", universityId: 75),
           Faculty(id: 325, name: "経済学部", universityId: 75),
           Faculty(id: 326, name: "医学部", universityId: 75),
           Faculty(id: 327, name: "理工学部", universityId: 75),
           Faculty(id: 328, name: "農学部", universityId: 75),

           // 長崎大学 (id: 76)
           Faculty(id: 329, name: "多文化社会学部", universityId: 76),
           Faculty(id: 330, name: "教育学部", universityId: 76),
           Faculty(id: 331, name: "経済学部", universityId: 76),
           Faculty(id: 332, name: "医学部", universityId: 76),
           Faculty(id: 333, name: "歯学部", universityId: 76),
           Faculty(id: 334, name: "薬学部", universityId: 76),
           Faculty(id: 335, name: "情報データ科学部", universityId: 76),
           Faculty(id: 336, name: "工学部", universityId: 76),
           Faculty(id: 337, name: "環境科学部", universityId: 76),
           Faculty(id: 338, name: "水産学部", universityId: 76),

           // 熊本大学 (id: 77)
           Faculty(id: 339, name: "文学部", universityId: 77),
           Faculty(id: 340, name: "教育学部", universityId: 77),
           Faculty(id: 341, name: "法学部", universityId: 77),
           Faculty(id: 342, name: "理学部", universityId: 77),
           Faculty(id: 343, name: "医学部", universityId: 77),
           Faculty(id: 344, name: "薬学部", universityId: 77),
           Faculty(id: 345, name: "工学部", universityId: 77),

           // 大分大学 (id: 78)
           Faculty(id: 346, name: "教育学部", universityId: 78),
           Faculty(id: 347, name: "経済学部", universityId: 78),
           Faculty(id: 348, name: "医学部", universityId: 78),
           Faculty(id: 349, name: "理工学部", universityId: 78),
           Faculty(id: 350, name: "福祉健康科学部", universityId: 78),

           // 宮崎大学 (id: 79)
           Faculty(id: 351, name: "教育学部", universityId: 79),
           Faculty(id: 352, name: "医学部", universityId: 79),
           Faculty(id: 353, name: "工学部", universityId: 79),
           Faculty(id: 354, name: "農学部", universityId: 79),
           Faculty(id: 355, name: "地域資源創成学部", universityId: 79),

           // 鹿児島大学 (id: 80)
           Faculty(id: 356, name: "法文学部", universityId: 80),
           Faculty(id: 357, name: "教育学部", universityId: 80),
           Faculty(id: 358, name: "理学部", universityId: 80),
           Faculty(id: 359, name: "医学部", universityId: 80),
           Faculty(id: 360, name: "歯学部", universityId: 80),
           Faculty(id: 361, name: "工学部", universityId: 80),
           Faculty(id: 362, name: "農学部", universityId: 80),
           Faculty(id: 363, name: "水産学部", universityId: 80),
           Faculty(id: 364, name: "共同獣医学部", universityId: 80),

           // 鹿屋体育大学 (id: 81)
           Faculty(id: 365, name: "体育学部", universityId: 81),

           // 琉球大学 (id: 82)
           Faculty(id: 366, name: "人文社会学部", universityId: 82),
           Faculty(id: 367, name: "国際地域創造学部", universityId: 82),
           Faculty(id: 368, name: "教育学部", universityId: 82),
           Faculty(id: 369, name: "理学部", universityId: 82),
           Faculty(id: 370, name: "医学部", universityId: 82),
           Faculty(id: 371, name: "工学部", universityId: 82),
           Faculty(id: 372, name: "農学部", universityId: 82),
            
            
            
            //公立大学データ
           // 札幌医科大学 (id: 100)
           Faculty(id: 400, name: "医学部", universityId: 100),
           Faculty(id: 401, name: "保健医療学部", universityId: 100),

           // 公立はこだて未来大学 (id: 101)
           Faculty(id: 402, name: "システム情報科学部", universityId: 101),

           // 札幌市立大学 (id: 102)
           Faculty(id: 403, name: "デザイン学部", universityId: 102),
           Faculty(id: 404, name: "看護学部", universityId: 102),

           // 名寄市立大学 (id: 103)
           Faculty(id: 405, name: "保健福祉学部", universityId: 103),

           // 青森県立保健大学 (id: 104)
           Faculty(id: 406, name: "健康科学部", universityId: 104),

           // 青森公立大学 (id: 105)
           Faculty(id: 407, name: "経営経済学部", universityId: 105),

           // 岩手県立大学 (id: 107)
           Faculty(id: 408, name: "看護学部", universityId: 107),
           Faculty(id: 409, name: "社会福祉学部", universityId: 107),
           Faculty(id: 410, name: "ソフトウェア情報学部", universityId: 107),
           Faculty(id: 411, name: "総合政策学部", universityId: 107),

           // 宮城大学 (id: 109)
           Faculty(id: 412, name: "看護学群", universityId: 109),
           Faculty(id: 413, name: "事業構想学群", universityId: 109),
           Faculty(id: 414, name: "食産業学群", universityId: 109),

           // 秋田県立大学 (id: 110)
           Faculty(id: 415, name: "システム科学技術学部", universityId: 110),
           Faculty(id: 416, name: "生物資源科学部", universityId: 110),

           // 秋田公立美術大学 (id: 111)
           Faculty(id: 417, name: "美術学部", universityId: 111),

           // 国際教養大学 (id: 112)
           Faculty(id: 418, name: "国際教養学部", universityId: 112),

           // 山形県立保健医療大学 (id: 113)
           Faculty(id: 419, name: "保健医療学部", universityId: 113),

           // 山形県立米沢栄養大学 (id: 114)
           Faculty(id: 420, name: "健康栄養学部", universityId: 114),

           // 福島県立医科大学 (id: 115)
           Faculty(id: 421, name: "医学部", universityId: 115),
           Faculty(id: 422, name: "看護学部", universityId: 115),
           Faculty(id: 423, name: "保健科学部", universityId: 115),

           // 会津大学 (id: 116)
           Faculty(id: 424, name: "コンピュータ理工学部", universityId: 116),

           // 茨城県立医療大学 (id: 117)
           Faculty(id: 425, name: "保健医療学部", universityId: 117),

           // 高崎経済大学 (id: 118)
           Faculty(id: 426, name: "経済学部", universityId: 118),
           Faculty(id: 427, name: "地域政策学部", universityId: 118),

           // 前橋工科大学 (id: 119)
           Faculty(id: 428, name: "工学部", universityId: 119),

           // 群馬県立女子大学 (id: 120)
           Faculty(id: 429, name: "文学部", universityId: 120),
           Faculty(id: 430, name: "国際コミュニケーション学部", universityId: 120),

           // 群馬県立県民健康科学大学 (id: 121)
           Faculty(id: 431, name: "看護学部", universityId: 121),
           Faculty(id: 432, name: "診療放射線学部", universityId: 121),

           // 埼玉県立大学 (id: 122)
           Faculty(id: 433, name: "保健医療福祉学部", universityId: 122),

           // 千葉県立保健医療大学 (id: 123)
           Faculty(id: 434, name: "健康科学部", universityId: 123),
           
           // 東京都立大学 (id: 124)
           Faculty(id: 434, name: "人文社会学部", universityId: 124),
           Faculty(id: 435, name: "法学部", universityId: 124),
           Faculty(id: 436, name: "経済経営学部", universityId: 124),
           Faculty(id: 437, name: "理学部", universityId: 124),
           Faculty(id: 438, name: "都市環境学部", universityId: 124),
           Faculty(id: 439, name: "システムデザイン学部", universityId: 124),
           Faculty(id: 440, name: "健康福祉学部", universityId: 124),

           // 産業技術大学院大学 (id: 125)
           Faculty(id: 441, name: "産業技術研究科", universityId: 125),

           // 神奈川県立保健福祉大学 (id: 126)
           Faculty(id: 442, name: "保健福祉学部", universityId: 126),

           // 横浜市立大学 (id: 127)
           Faculty(id: 443, name: "国際教養学部", universityId: 127),
           Faculty(id: 444, name: "国際商学部", universityId: 127),
           Faculty(id: 445, name: "理学部", universityId: 127),
           Faculty(id: 446, name: "データサイエンス学部", universityId: 127),
           Faculty(id: 447, name: "医学部", universityId: 127),

           // 新潟県立大学 (id: 129)
           Faculty(id: 448, name: "国際経済学部", universityId: 129),
           Faculty(id: 449, name: "人間生活学部", universityId: 129),
           Faculty(id: 450, name: "国際地域学部", universityId: 129),

           // 新潟県立看護大学 (id: 130)
           Faculty(id: 451, name: "看護学部", universityId: 130),

           // 富山県立大学 (id: 131)
           Faculty(id: 452, name: "工学部", universityId: 131),
           Faculty(id: 453, name: "看護学部", universityId: 131),
           Faculty(id: 454, name: "ドローン共創学部", universityId: 131),

           // 石川県立大学 (id: 132)
           Faculty(id: 455, name: "生物資源環境学部", universityId: 132),

           // 石川県立看護大学 (id: 133)
           Faculty(id: 456, name: "看護学部", universityId: 133),

           // 金沢美術工芸大学 (id: 134)
           Faculty(id: 457, name: "美術工芸学部", universityId: 134),

           // 福井県立大学 (id: 135)
           Faculty(id: 458, name: "経済学部", universityId: 135),
           Faculty(id: 459, name: "生物資源学部", universityId: 135),
           Faculty(id: 460, name: "海洋生物資源学部", universityId: 135),
           Faculty(id: 461, name: "看護福祉学部", universityId: 135),

           // 敦賀市立看護大学 (id: 136)
           Faculty(id: 462, name: "看護学部", universityId: 136),

           // 都留文科大学 (id: 137)
           Faculty(id: 463, name: "文学部", universityId: 137),
           Faculty(id: 464, name: "教養学部", universityId: 137),

           // 山梨県立大学 (id: 138)
           Faculty(id: 465, name: "国際政策学部", universityId: 138),
           Faculty(id: 466, name: "人間福祉学部", universityId: 138),
           Faculty(id: 467, name: "看護学部", universityId: 138),

           // 長野県立大学 (id: 139)
           Faculty(id: 468, name: "グローバルマネジメント学部", universityId: 139),
           Faculty(id: 469, name: "健康発達学部", universityId: 139),

           // 長野県看護大学 (id: 140)
           Faculty(id: 470, name: "看護学部", universityId: 140),

           // 岐阜県立看護大学 (id: 141)
           Faculty(id: 471, name: "看護学部", universityId: 141),

           // 静岡県立大学 (id: 143)
           Faculty(id: 472, name: "薬学部", universityId: 143),
           Faculty(id: 473, name: "食品栄養科学部", universityId: 143),
           Faculty(id: 474, name: "国際関係学部", universityId: 143),
           Faculty(id: 475, name: "経営情報学部", universityId: 143),
           Faculty(id: 476, name: "看護学部", universityId: 143),

           // 静岡文化芸術大学 (id: 144)
           Faculty(id: 477, name: "文化政策学部", universityId: 144),
           Faculty(id: 478, name: "デザイン学部", universityId: 144),

           // 愛知県立大学 (id: 145)
           Faculty(id: 479, name: "外国語学部", universityId: 145),
           Faculty(id: 480, name: "日本文化学部", universityId: 145),
           Faculty(id: 481, name: "教育福祉学部", universityId: 145),
           Faculty(id: 482, name: "看護学部", universityId: 145),
           Faculty(id: 483, name: "情報科学部", universityId: 145),

           // 愛知県立芸術大学 (id: 146)
           Faculty(id: 484, name: "美術学部", universityId: 146),
           Faculty(id: 485, name: "音楽学部", universityId: 146),

           // 名古屋市立大学 (id: 147)
           Faculty(id: 486, name: "医学部", universityId: 147),
           Faculty(id: 487, name: "薬学部", universityId: 147),
           Faculty(id: 488, name: "経済学部", universityId: 147),
           Faculty(id: 489, name: "人文社会学部", universityId: 147),
           Faculty(id: 490, name: "芸術工学部", universityId: 147),
           Faculty(id: 491, name: "看護学部", universityId: 147),
           Faculty(id: 492, name: "総合生命理学部", universityId: 147),

           // 滋賀県立大学 (id: 148)
           Faculty(id: 493, name: "環境科学部", universityId: 148),
           Faculty(id: 494, name: "工学部", universityId: 148),
           Faculty(id: 495, name: "人間文化学部", universityId: 148),
           Faculty(id: 496, name: "人間看護学部", universityId: 148),

           // 京都市立芸術大学 (id: 149)
           Faculty(id: 497, name: "美術学部", universityId: 149),
           Faculty(id: 498, name: "音楽学部", universityId: 149),

           // 京都府立大学 (id: 150)
           Faculty(id: 499, name: "文学部", universityId: 150),
           Faculty(id: 500, name: "公共政策学部", universityId: 150),
           Faculty(id: 501, name: "生命環境学部", universityId: 150),

           // 京都府立医科大学 (id: 151)
           Faculty(id: 502, name: "医学部", universityId: 151),

           // 大阪公立大学 (id: 152)
           Faculty(id: 503, name: "現代システム科学域", universityId: 152),
           Faculty(id: 504, name: "文学部", universityId: 152),
           Faculty(id: 505, name: "法学部", universityId: 152),
           Faculty(id: 506, name: "経済学部", universityId: 152),
           Faculty(id: 507, name: "商学部", universityId: 152),
           Faculty(id: 508, name: "理学部", universityId: 152),
           Faculty(id: 509, name: "工学部", universityId: 152),
           Faculty(id: 510, name: "医学部", universityId: 152),
           Faculty(id: 511, name: "看護学部", universityId: 152),
           Faculty(id: 512, name: "生活科学部", universityId: 152),
           Faculty(id: 513, name: "農学部", universityId: 152),
           Faculty(id: 514, name: "獣医学部", universityId: 152),

           // 兵庫県立大学 (id: 153)
           Faculty(id: 515, name: "国際商経学部", universityId: 153),
           Faculty(id: 516, name: "社会情報科学部", universityId: 153),
           Faculty(id: 517, name: "工学部", universityId: 153),
           Faculty(id: 518, name: "理学部", universityId: 153),
           Faculty(id: 519, name: "環境人間学部", universityId: 153),
           Faculty(id: 520, name: "看護学部", universityId: 153),

           // 神戸市外国語大学 (id: 154)
           Faculty(id: 521, name: "外国語学部", universityId: 154),

           // 奈良県立医科大学 (id: 155)
           Faculty(id: 522, name: "医学部", universityId: 155),
           Faculty(id: 523, name: "看護学部", universityId: 155),

           // 奈良県立大学 (id: 156)
           Faculty(id: 524, name: "国際地域学部", universityId: 156),

           // 和歌山県立医科大学 (id: 157)
           Faculty(id: 525, name: "医学部", universityId: 157),
           Faculty(id: 526, name: "薬学部", universityId: 157),
           Faculty(id: 527, name: "保健看護学部", universityId: 157),
            
            // 県立広島大学
            Faculty(id: 528, name: "人間文化学部", universityId: 155),
            Faculty(id: 529, name: "経営情報学部", universityId: 155),
            Faculty(id: 530, name: "生物資源科学部", universityId: 155),
            Faculty(id: 531, name: "保健福祉学部", universityId: 155),

           // 県立広島大学 (id: 158)
           Faculty(id: 528, name: "人間文化学部", universityId: 158),
           Faculty(id: 529, name: "経営情報学部", universityId: 158),
           Faculty(id: 530, name: "生物資源科学部", universityId: 158),
           Faculty(id: 531, name: "保健福祉学部", universityId: 158),

           // 広島市立大学 (id: 159)
           Faculty(id: 532, name: "国際学部", universityId: 159),
           Faculty(id: 533, name: "情報科学部", universityId: 159),
           Faculty(id: 534, name: "芸術学部", universityId: 159),

           // 尾道市立大学 (id: 160)
           Faculty(id: 535, name: "経済情報学部", universityId: 160),
           Faculty(id: 536, name: "芸術文化学部", universityId: 160),

           // 福山市立大学 (id: 161)
           Faculty(id: 537, name: "教育学部", universityId: 161),
           Faculty(id: 538, name: "都市経営学部", universityId: 161),

           // 山口県立大学 (id: 162)
           Faculty(id: 539, name: "国際文化学部", universityId: 162),
           Faculty(id: 540, name: "社会福祉学部", universityId: 162),
           Faculty(id: 541, name: "看護栄養学部", universityId: 162),

           // 下関市立大学 (id: 163)
           Faculty(id: 542, name: "経済学部", universityId: 163),

           // 岡山県立大学 (id: 164)
           Faculty(id: 543, name: "保健福祉学部", universityId: 164),
           Faculty(id: 544, name: "情報工学部", universityId: 164),
           Faculty(id: 545, name: "デザイン学部", universityId: 164),

           // 新見公立大学 (id: 165)
           Faculty(id: 546, name: "健康科学部", universityId: 165),

           // 愛媛県立医療技術大学 (id: 166)
           Faculty(id: 547, name: "保健科学部", universityId: 166),

           // 香川県立保健医療大学 (id: 167)
           Faculty(id: 548, name: "保健医療学部", universityId: 167),

           // 高知県立大学 (id: 168)
           Faculty(id: 549, name: "文化学部", universityId: 168),
           Faculty(id: 550, name: "看護学部", universityId: 168),
           Faculty(id: 551, name: "社会福祉学部", universityId: 168),
           Faculty(id: 552, name: "健康栄養学部", universityId: 168),

           // 高知工科大学 (id: 169)
           Faculty(id: 553, name: "システム工学群", universityId: 169),
           Faculty(id: 554, name: "情報学群", universityId: 169),
           Faculty(id: 555, name: "環境理工学群", universityId: 169),
           Faculty(id: 556, name: "経済・マネジメント学群", universityId: 169),

           // 北九州市立大学 (id: 170)
           Faculty(id: 557, name: "外国語学部", universityId: 170),
           Faculty(id: 558, name: "経済学部", universityId: 170),
           Faculty(id: 559, name: "文学部", universityId: 170),
           Faculty(id: 560, name: "法学部", universityId: 170),
           Faculty(id: 561, name: "地域創生学群", universityId: 170),
           Faculty(id: 562, name: "国際環境工学部", universityId: 170),

           // 福岡県立大学 (id: 171)
           Faculty(id: 563, name: "人間社会学部", universityId: 171),
           Faculty(id: 564, name: "看護学部", universityId: 171),

           // 福岡女子大学 (id: 172)
           Faculty(id: 565, name: "国際文理学部", universityId: 172),

           // 長崎県立大学 (id: 173)
           Faculty(id: 566, name: "経営学部", universityId: 173),
           Faculty(id: 567, name: "地域創造学部", universityId: 173),
           Faculty(id: 568, name: "情報システム学部", universityId: 173),
           Faculty(id: 569, name: "看護栄養学部", universityId: 173),

           // 熊本県立大学 (id: 174)
           Faculty(id: 570, name: "文学部", universityId: 174),
           Faculty(id: 571, name: "環境共生学部", universityId: 174),
           Faculty(id: 572, name: "総合管理学部", universityId: 174),

           // 大分県立看護科学大学 (id: 175)
           Faculty(id: 573, name: "看護学部", universityId: 175),

           // 宮崎県立看護大学 (id: 176)
           Faculty(id: 574, name: "看護学部", universityId: 176),

           // 宮崎公立大学 (id: 177)
           Faculty(id: 575, name: "人文学部", universityId: 177),

           // 沖縄県立芸術大学 (id: 178)
           Faculty(id: 576, name: "美術工芸学部", universityId: 178),
           Faculty(id: 577, name: "音楽学部", universityId: 178),

           // 沖縄県立看護大学 (id: 179)
           Faculty(id: 578, name: "看護学部", universityId: 179),
           
            
            //私立大学
            // 札幌大学
            Faculty(id: 1000, name: "地域共創学部", universityId: 1000),

            // 北星学園大学
            Faculty(id: 1001, name: "文学部", universityId: 1001),
            Faculty(id: 1002, name: "経済学部", universityId: 1001),
            Faculty(id: 1003, name: "社会福祉学部", universityId: 1001),

            // 北海学園大学
            Faculty(id: 1004, name: "経済学部", universityId: 1002),
            Faculty(id: 1005, name: "経営学部", universityId: 1002),
            Faculty(id: 1006, name: "法学部", universityId: 1002),
            Faculty(id: 1007, name: "人文学部", universityId: 1002),
            Faculty(id: 1008, name: "工学部", universityId: 1002),

            // 北海道医療大学
            Faculty(id: 1009, name: "薬学部", universityId: 1003),
            Faculty(id: 1010, name: "歯学部", universityId: 1003),
            Faculty(id: 1011, name: "看護福祉学部", universityId: 1003),
            Faculty(id: 1012, name: "心理科学部", universityId: 1003),
            Faculty(id: 1013, name: "リハビリテーション科学部", universityId: 1003),
            Faculty(id: 1014, name: "医療技術学部", universityId: 1003),

            // 北海道科学大学
            Faculty(id: 1015, name: "工学部", universityId: 1004),
            Faculty(id: 1016, name: "保健医療学部", universityId: 1004),
            Faculty(id: 1017, name: "未来デザイン学部", universityId: 1004),

            // 酪農学園大学
            Faculty(id: 1018, name: "農食環境学群", universityId: 1005),
            Faculty(id: 1019, name: "獣医学群", universityId: 1005),

            // 札幌学院大学
            Faculty(id: 1020, name: "経営学部", universityId: 1006),
            Faculty(id: 1021, name: "経済学部", universityId: 1006),
            Faculty(id: 1022, name: "人文学部", universityId: 1006),
            Faculty(id: 1023, name: "心理学部", universityId: 1006),

            // 北海道情報大学
            Faculty(id: 1024, name: "経営情報学部", universityId: 1007),
            Faculty(id: 1025, name: "医療情報学部", universityId: 1007),
            Faculty(id: 1026, name: "情報メディア学部", universityId: 1007),

            // 藤女子大学
            Faculty(id: 1027, name: "文学部", universityId: 1008),
            Faculty(id: 1028, name: "人間生活学部", universityId: 1008),

            // 天使大学
            Faculty(id: 1029, name: "看護栄養学部", universityId: 1009),
           
           //苫小牧駒澤大学
           //該当学部なし
           
           //北海道千歳リハビリテーション大学
           Faculty(id: 5000, name: "健康科学学部", universityId: 1012),
            
            // 北海道文教大学
            Faculty(id: 1030, name: "人間科学部", universityId: 1013),
            Faculty(id: 1031, name: "健康科学部", universityId: 1013),

            // 札幌大谷大学
            Faculty(id: 1032, name: "芸術学部", universityId: 1014),
            Faculty(id: 1033, name: "社会学部", universityId: 1014),

            // 日本医療大学
            Faculty(id: 1034, name: "保健医療学部", universityId: 1015),
            Faculty(id: 1035, name: "看護学部", universityId: 1015),

            // 星槎道都大学
            Faculty(id: 1036, name: "経営学部", universityId: 1016),
            Faculty(id: 1037, name: "社会福祉学部", universityId: 1016),
            Faculty(id: 1038, name: "美術学部", universityId: 1016),
           
           // 旭川大学 (id: 1017)
           Faculty(id: 1500, name: "経済学部", universityId: 1017),
           Faculty(id: 1501, name: "保健福祉学部", universityId: 1017),
           
           // 札幌国際大学 (id: 1018)
           Faculty(id: 1502, name: "人文学部", universityId: 1018),
           Faculty(id: 1503, name: "スポーツ人間学部", universityId: 1018),
           Faculty(id: 1504, name: "観光学部", universityId: 1018),

           // 千歳科学技術大学 (id: 1019)
           Faculty(id: 1505, name: "理工学部", universityId: 1019),

           // 函館大学 (id: 1020)
           Faculty(id: 1506, name: "商学部", universityId: 1020),

           // 北翔大学 (id: 1021)
           Faculty(id: 1507, name: "生涯スポーツ学部", universityId: 1021),
           Faculty(id: 1508, name: "教育文化学部", universityId: 1021),

           // 北海商科大学 (id: 1022)
           Faculty(id: 1509, name: "商学部", universityId: 1022),

           // 稚内北星学園大学 (id: 1023)
           Faculty(id: 1510, name: "情報メディア学部", universityId: 1023),
            
           // 東北学院大学 (id: 1024)
           Faculty(id: 1039, name: "文学部", universityId: 1024),
           Faculty(id: 1040, name: "教養学部", universityId: 1024),
           Faculty(id: 1041, name: "経済学部", universityId: 1024),
           Faculty(id: 1042, name: "経営学部", universityId: 1024),
           Faculty(id: 1043, name: "法学部", universityId: 1024),
           Faculty(id: 1044, name: "工学部", universityId: 1024),

           // 東北福祉大学 (id: 1025)
           Faculty(id: 1045, name: "総合マネジメント学部", universityId: 1025),
           Faculty(id: 1046, name: "社会福祉学部", universityId: 1025),
           Faculty(id: 1047, name: "教育学部", universityId: 1025),
           Faculty(id: 1048, name: "健康科学部", universityId: 1025),

           // 東北工業大学 (id: 1026)
           Faculty(id: 1049, name: "工学部", universityId: 1026),
           Faculty(id: 1050, name: "建築学部", universityId: 1026),
           Faculty(id: 1051, name: "ライフデザイン学部", universityId: 1026),
           
           //石巻専修大学(id: 1027)
           Faculty(id: 5001, name: "理工学部", universityId: 1027),
           Faculty(id: 5002, name: "経営学部", universityId: 1027),
           Faculty(id: 5003, name: "人間学部", universityId: 1027),
           
           //仙台大学(id: 1028)
           Faculty(id: 5004, name: "体育学部", universityId: 1028),
           
           //宮城学院女子大学(id: 1029)
           Faculty(id: 5005, name: "現代ビジネス学部学部", universityId: 1029),
           Faculty(id: 5006, name: "教育学部", universityId: 1029),
           Faculty(id: 5007, name: "生活科学部", universityId: 1029),
           Faculty(id: 5008, name: "学芸学部", universityId: 1029),
           Faculty(id: 5009, name: "一般教育学部", universityId: 1029),
           
           // 東北医科薬科大学 (id: 1030)
           Faculty(id: 1052, name: "医学部", universityId: 1030),
           Faculty(id: 1053, name: "薬学部", universityId: 1030),
           Faculty(id: 1054, name: "看護学部", universityId: 1030),
           
           // 岩手医科大学 (id: 1031)
           Faculty(id: 1055, name: "医学部", universityId: 1031),
           Faculty(id: 1056, name: "歯学部", universityId: 1031),
           Faculty(id: 1057, name: "薬学部", universityId: 1031),
           Faculty(id: 1058, name: "看護学部", universityId: 1031),
            
           // 青森大学 (id: 1032)
           Faculty(id: 1068, name: "総合経営学部", universityId: 1032),
           Faculty(id: 1069, name: "社会学部", universityId: 1032),
           Faculty(id: 1070, name: "ソフトウェア情報学部", universityId: 1032),
           Faculty(id: 1071, name: "薬学部", universityId: 1032),

           // 八戸工業大学 (id: 1033)
           Faculty(id: 1072, name: "工学部", universityId: 1033),
           Faculty(id: 1073, name: "感性デザイン学部", universityId: 1033),

           // 郡山女子大学 (id: 1034)
           Faculty(id: 1076, name: "家政学部", universityId: 1034),
           Faculty(id: 1077, name: "食物栄養学部", universityId: 1034),

           // ノースアジア大学 (id: 1035)
           Faculty(id: 1078, name: "経済学部", universityId: 1035),
           Faculty(id: 1079, name: "法学部", universityId: 1035),

           // 東北芸術工科大学 (id: 1036)
           Faculty(id: 1080, name: "デザイン工学部", universityId: 1036),
           Faculty(id: 1081, name: "芸術学部", universityId: 1036),

           // 東北公益文科大学 (id: 1037)
           Faculty(id: 1082, name: "公益学部", universityId: 1037),

           // 青森中央学院大学 (id: 1038)
           Faculty(id: 1511, name: "経営法学部", universityId: 1038),
           Faculty(id: 1512, name: "看護学部", universityId: 1038),

           // 八戸学院大学 (id: 1039)
           Faculty(id: 1513, name: "健康医療学部", universityId: 1039),
           Faculty(id: 1514, name: "地域経営学部", universityId: 1039),

           // 弘前医療福祉大学 (id: 1040)
           Faculty(id: 1515, name: "保健学部", universityId: 1040),

           // 盛岡大学 (id: 1041)
           Faculty(id: 1516, name: "文学部", universityId: 1041),
           Faculty(id: 1517, name: "栄養科学部", universityId: 1041),

           // 富士大学 (id: 1042)
           Faculty(id: 1518, name: "経済学部", universityId: 1042),

           // 仙台白百合女子大学 (id: 1043)
           Faculty(id: 1519, name: "人間学部", universityId: 1043),

           // 尚絅学院大学 (id: 1044)
           Faculty(id: 1520, name: "総合人間科学部", universityId: 1044),
           Faculty(id: 1521, name: "心理・教育学群", universityId: 1044),
           Faculty(id: 1522, name: "表現文化学群", universityId: 1044),
           Faculty(id: 1523, name: "健康栄養学群", universityId: 1044),

           // 東北文化学園大学 (id: 1045)
           Faculty(id: 1524, name: "医療福祉学部", universityId: 1045),
           Faculty(id: 1525, name: "科学技術学部", universityId: 1045),
           Faculty(id: 1526, name: "現代社会学部", universityId: 1045),

           // 東北生活文化大学 (id: 1046)
           Faculty(id: 1527, name: "家政学部", universityId: 1046),

           // 秋田看護福祉大学 (id: 1047)
           Faculty(id: 1528, name: "看護福祉学部", universityId: 1047),

           // 日本赤十字秋田看護大学 (id: 1048)
           Faculty(id: 1529, name: "看護学部", universityId: 1048),

           // 奥羽大学 (id: 1049)
           Faculty(id: 1530, name: "歯学部", universityId: 1049),
           Faculty(id: 1531, name: "薬学部", universityId: 1049),

           // 福島学院大学 (id: 1050)
           Faculty(id: 1532, name: "福祉学部", universityId: 1050),
            
           // 早稲田大学 (id: 1100)
          Faculty(id: 2000, name: "政治経済学部", universityId: 1100),
          Faculty(id: 2001, name: "法学部", universityId: 1100),
          Faculty(id: 2002, name: "文化構想学部", universityId: 1100),
          Faculty(id: 2003, name: "文学部", universityId: 1100),
          Faculty(id: 2004, name: "教育学部", universityId: 1100),
          Faculty(id: 2005, name: "商学部", universityId: 1100),
          Faculty(id: 2006, name: "基幹理工学部", universityId: 1100),
          Faculty(id: 2007, name: "創造理工学部", universityId: 1100),
          Faculty(id: 2008, name: "先進理工学部", universityId: 1100),
          Faculty(id: 2009, name: "社会科学部", universityId: 1100),
          Faculty(id: 2010, name: "人間科学部", universityId: 1100),
          Faculty(id: 2011, name: "スポーツ科学部", universityId: 1100),
          Faculty(id: 2012, name: "国際教養学部", universityId: 1100),

           // 慶應義塾大学 (id: 1101)
          Faculty(id: 2013, name: "文学部", universityId: 1101),
          Faculty(id: 2014, name: "経済学部", universityId: 1101),
          Faculty(id: 2015, name: "法学部", universityId: 1101),
          Faculty(id: 2016, name: "商学部", universityId: 1101),
          Faculty(id: 2017, name: "医学部", universityId: 1101),
          Faculty(id: 2018, name: "理工学部", universityId: 1101),
          Faculty(id: 2019, name: "総合政策学部", universityId: 1101),
          Faculty(id: 2020, name: "環境情報学部", universityId: 1101),
          Faculty(id: 2021, name: "看護医療学部", universityId: 1101),
          Faculty(id: 2022, name: "薬学部", universityId: 1101),

           // 上智大学 (id: 1102)
          Faculty(id: 2023, name: "神学部", universityId: 1102),
          Faculty(id: 2024, name: "文学部", universityId: 1102),
          Faculty(id: 2025, name: "総合人間科学部", universityId: 1102),
          Faculty(id: 2026, name: "法学部", universityId: 1102),
          Faculty(id: 2027, name: "経済学部", universityId: 1102),
          Faculty(id: 2028, name: "外国語学部", universityId: 1102),
          Faculty(id: 2029, name: "総合グローバル学部", universityId: 1102),
          Faculty(id: 2030, name: "理工学部", universityId: 1102),
            
            //東京理科大学
           Faculty(id: 2031, name: "理学部", universityId: 1103),
           Faculty(id: 2032, name: "工学部", universityId: 1103),
           Faculty(id: 2033, name: "理工学部", universityId: 1103),
           Faculty(id: 2034, name: "基礎工学部", universityId: 1103),
           Faculty(id: 2035, name: "薬学部", universityId: 1103),
           Faculty(id: 2036, name: "先進工学部", universityId: 1103),
           Faculty(id: 2037, name: "経営学部", universityId: 1103),
           
           // 明治大学の学部・学科データ
           Faculty(id: 2038, name: "法学部", universityId: 1104),
           Faculty(id: 2039, name: "商学部", universityId: 1104),
           Faculty(id: 2040, name: "政治経済学部", universityId: 1104),
           Faculty(id: 2041, name: "文学部", universityId: 1104),
           Faculty(id: 2042, name: "理工学部", universityId: 1104),
           Faculty(id: 2043, name: "農学部", universityId: 1104),
           Faculty(id: 2044, name: "経営学部", universityId: 1104),
           Faculty(id: 2045, name: "情報コミュニケーション学部", universityId: 1104),
           Faculty(id: 2046, name: "国際日本学部", universityId: 1104),
           Faculty(id: 2047, name: "総合数理学部", universityId: 1104),
           
           //青山学院大学
           Faculty(id: 2048, name: "文学部", universityId: 1105),
           Faculty(id: 2049, name: "教育人間科学部", universityId: 1105),
           Faculty(id: 2050, name: "経済学部", universityId: 1105),
           Faculty(id: 2051, name: "法学部", universityId: 1105),
           Faculty(id: 2052, name: "経営学部", universityId: 1105),
           Faculty(id: 2053, name: "国際政治経済学部", universityId: 1105),
           Faculty(id: 2054, name: "総合文化政策学部", universityId: 1105),
           Faculty(id: 2055, name: "理工学部", universityId: 1105),
           Faculty(id: 2056, name: "社会情報学部", universityId: 1105),
           Faculty(id: 2057, name: "地球社会共生学部", universityId: 1105),
           Faculty(id: 2058, name: "コミュニティ人間科学部", universityId: 1105),
           
            
            // 立教大学の学部・学科データ
            Faculty(id: 2059, name: "文学部", universityId: 1106),
            Faculty(id: 2060, name: "経済学部", universityId: 1106),
            Faculty(id: 2061, name: "理学部", universityId: 1106),
            Faculty(id: 2062, name: "社会学部", universityId: 1106),
            Faculty(id: 2063, name: "法学部", universityId: 1106),
            Faculty(id: 2064, name: "観光学部", universityId: 1106),
            Faculty(id: 2065, name: "コミュニティ福祉学部", universityId: 1106),
            Faculty(id: 2067, name: "経営学部", universityId: 1106),
            Faculty(id: 2068, name: "現代心理学部", universityId: 1106),
            Faculty(id: 2069, name: "異文化コミュニケーション学部", universityId: 1106),
            
            //中央大学
            Faculty(id: 2070, name: "法学部", universityId: 1107),
            Faculty(id: 2071, name: "経済学部", universityId: 1107),
            Faculty(id: 2072, name: "商学部", universityId: 1107),
            Faculty(id: 2073, name: "理工学部", universityId: 1107),
            Faculty(id: 2074, name: "文学部", universityId: 1107),
            Faculty(id: 2075, name: "総合政策学部", universityId: 1107),
            Faculty(id: 2076, name: "国際経営学部", universityId: 1107),
            Faculty(id: 2077, name: "国際情報学部", universityId: 1107),

            // 法政大学の学部・学科データ
            Faculty(id: 2078, name: "法学部", universityId: 1108),
            Faculty(id: 2079, name: "文学部", universityId: 1108),
            Faculty(id: 2080, name: "経済学部", universityId: 1108),
            Faculty(id: 2081, name: "社会学部", universityId: 1108),
            Faculty(id: 2082, name: "経営学部", universityId: 1108),
            Faculty(id: 2083, name: "国際文化学部", universityId: 1108),
            Faculty(id: 2084, name: "人間環境学部", universityId: 1108),
            Faculty(id: 2085, name: "現代福祉学部", universityId: 1108),
            Faculty(id: 2086, name: "情報科学部", universityId: 1108),
            Faculty(id: 2087, name: "キャリアデザイン学部", universityId: 1108),
            Faculty(id: 2088, name: "デザイン工学部", universityId: 1108),
            Faculty(id: 2089, name: "理工学部", universityId: 1108),
            Faculty(id: 2090, name: "生命科学部", universityId: 1108),
            Faculty(id: 2091, name: "グローバル教養学部", universityId: 1108),
            Faculty(id: 2092, name: "スポーツ健康学部", universityId: 1108),

            //立命館大学
            Faculty(id: 2093, name: "法学部", universityId: 6000),
            Faculty(id: 2094, name: "経済学部", universityId: 6000),
            Faculty(id: 2095, name: "経営学部", universityId: 6000),
            Faculty(id: 2096, name: "産業社会学部", universityId: 6000),
            Faculty(id: 2097, name: "国際関係学部", universityId: 6000),
            Faculty(id: 2098, name: "文学部", universityId: 6000),
            Faculty(id: 2099, name: "映像学部", universityId: 6000),
            Faculty(id: 2100, name: "情報理工学部", universityId: 6000),
            Faculty(id: 2101, name: "理工学部", universityId: 6000),
            Faculty(id: 2102, name: "生命科学部", universityId: 6000),
            Faculty(id: 2103, name: "薬学部", universityId: 6000),
            Faculty(id: 2104, name: "スポーツ健康科学部", universityId: 6000),
            Faculty(id: 2105, name: "総合心理学部", universityId: 6000),
            Faculty(id: 2106, name: "食マネジメント学部", universityId: 6000),
            Faculty(id: 2107, name: "グローバル教養学部", universityId: 6000),

           // 学習院大学
           Faculty(id: 2108, name: "文学部", universityId: 1109),
           Faculty(id: 2109, name: "法学部", universityId: 1109),
           Faculty(id: 2110, name: "経済学部", universityId: 1109),
           Faculty(id: 2111, name: "理学部", universityId: 1109),
           Faculty(id: 2112, name: "国際社会科学部", universityId: 1109),
            
            // 成蹊大学の学部・学科データ
            Faculty(id: 2113, name: "経済学部", universityId: 1110),
            Faculty(id: 2114, name: "法学部", universityId: 1110),
            Faculty(id: 2115, name: "文学部", universityId: 1110),
            Faculty(id: 2116, name: "理工学部", universityId: 1110),
            
            // 成城大学の学部・学科データ
            Faculty(id: 2117, name: "経済学部", universityId: 1111),
            Faculty(id: 2118, name: "文芸学部", universityId: 1111),
            Faculty(id: 2119, name: "法学部", universityId: 1111),
            Faculty(id: 2120, name: "社会イノベーション学部", universityId: 1111),
           
           // 國學院大學
           Faculty(id: 2121, name: "文学部", universityId: 1112),
           Faculty(id: 2122, name: "神道文化学部", universityId: 1112),
           Faculty(id: 2123, name: "法学部", universityId: 1112),
           Faculty(id: 2124, name: "経済学部", universityId: 1112),
           Faculty(id: 2125, name: "人間開発学部", universityId: 1112),
            
            // 明治学院大学の学部・学科データ
            Faculty(id: 2126, name: "文学部", universityId: 6001),
            Faculty(id: 2127, name: "経済学部", universityId: 6001),
            Faculty(id: 2128, name: "社会学部", universityId: 6001),
            Faculty(id: 2129, name: "法学部", universityId: 6001),
            Faculty(id: 2130, name: "国際学部", universityId: 6001),
            Faculty(id: 2131, name: "心理学部", universityId: 6001),
           
           // 東洋大学の学部・学科データ
           Faculty(id: 2132, name: "文学部", universityId: 1113),
           Faculty(id: 2133, name: "経済学部", universityId: 1113),
           Faculty(id: 2134, name: "経営学部", universityId: 1113),
           Faculty(id: 2135, name: "法学部", universityId: 1113),
           Faculty(id: 2136, name: "社会学部", universityId: 1113),
           Faculty(id: 2137, name: "理工学部", universityId: 1113),
           Faculty(id: 2138, name: "国際学部", universityId: 1113),
           Faculty(id: 2139, name: "国際観光学部", universityId: 1113),
           Faculty(id: 2140, name: "情報連携学部", universityId: 1113),
           Faculty(id: 2141, name: "生命科学部", universityId: 1113),
           Faculty(id: 2142, name: "福祉社会デザイン学部", universityId: 1113),
           Faculty(id: 2143, name: "食環境科学部", universityId: 1113),
           
           // 駒澤大学 (id: 1114)
           Faculty(id: 2144, name: "仏教学部", universityId: 1114),
           Faculty(id: 2145, name: "文学部", universityId: 1114),
           Faculty(id: 2146, name: "経済学部", universityId: 1114),
           Faculty(id: 2147, name: "法学部", universityId: 1114),
           Faculty(id: 2148, name: "経営学部", universityId: 1114),
           Faculty(id: 2149, name: "医療健康科学部", universityId: 1114),
           Faculty(id: 2150, name: "グローバル・メディア・スタディーズ学部", universityId: 1114),
           
           // 専修大学 (id: 1115)
           Faculty(id: 2151, name: "法学部", universityId: 1115),
           Faculty(id: 2152, name: "経済学部", universityId: 1115),
           Faculty(id: 2153, name: "経営学部", universityId: 1115),
           Faculty(id: 2154, name: "商学部", universityId: 1115),
           Faculty(id: 2155, name: "文学部", universityId: 1115),
           Faculty(id: 2156, name: "ネットワーク情報学部", universityId: 1115),
           Faculty(id: 2157, name: "人間科学部", universityId: 1115),
           Faculty(id: 2158, name: "国際コミュニケーション学部", universityId: 1115),
           
           // 日本大学の学部・学科データ
           Faculty(id: 2159, name: "法学部", universityId: 1116),
           Faculty(id: 2160, name: "文理学部", universityId: 1116),
           Faculty(id: 2161, name: "経済学部", universityId: 1116),
           Faculty(id: 2162, name: "商学部", universityId: 1116),
           Faculty(id: 2163, name: "芸術学部", universityId: 1116),
           Faculty(id: 2164, name: "国際関係学部", universityId: 1116),
           Faculty(id: 2165, name: "危機管理学部", universityId: 1116),
           Faculty(id: 2166, name: "スポーツ科学部", universityId: 1116),
           Faculty(id: 2167, name: "理工学部", universityId: 1116),
           Faculty(id: 2168, name: "生産工学部", universityId: 1116),
           Faculty(id: 2169, name: "工学部", universityId: 1116),
           Faculty(id: 2170, name: "医学部", universityId: 1116),
           Faculty(id: 2171, name: "歯学部", universityId: 1116),
           Faculty(id: 2172, name: "松戸歯学部", universityId: 1116),
           Faculty(id: 2173, name: "生物資源科学部", universityId: 1116),
           Faculty(id: 2174, name: "薬学部", universityId: 1116),
           Faculty(id: 2175, name: "通信教育部", universityId: 1116),
           
           // 大東文化大学の学部・学科データ
           Faculty(id: 2176, name: "文学部", universityId: 1117),
           Faculty(id: 2177, name: "外国語学部", universityId: 1117),
           Faculty(id: 2178, name: "経済学部", universityId: 1117),
           Faculty(id: 2179, name: "法学部", universityId: 1117),
           Faculty(id: 2180, name: "国際関係学部", universityId: 1117),
           Faculty(id: 2181, name: "経営学部", universityId: 1117),
           Faculty(id: 2182, name: "環境創造学部", universityId: 1117),
           Faculty(id: 2183, name: "スポーツ・健康科学部", universityId: 1117),
           Faculty(id: 2184, name: "社会学部", universityId: 1117),
            
            // 獨協大学の学部・学科データ
            Faculty(id: 2185, name: "外国語学部", universityId: 1118),
            Faculty(id: 2186, name: "国際教養学部", universityId: 1118),
            Faculty(id: 2187, name: "経済学部", universityId: 1118),
            Faculty(id: 2188, name: "法学部", universityId: 1118),
           
            // 東京農業大学の学部・学科データ
            Faculty(id: 2189, name: "農学部", universityId: 1119),
            Faculty(id: 2190, name: "応用生物科学部", universityId: 1119),
            Faculty(id: 2191, name: "生命科学部", universityId: 1119),
            Faculty(id: 2192, name: "地域環境科学部", universityId: 1119),
            Faculty(id: 2193, name: "国際食料情報学部", universityId: 1119),
            Faculty(id: 2194, name: "生物産業学部", universityId: 1119),
           
           // 昭和大学
           Faculty(id: 2195, name: "医学部", universityId: 1120),
           Faculty(id: 2196, name: "歯学部", universityId: 1120),
           Faculty(id: 2197, name: "薬学部", universityId: 1120),
           Faculty(id: 2198, name: "保健医療学部", universityId: 1120),
           
           // 帝京大学 (id: 1121)
           Faculty(id: 2199, name: "医学部", universityId: 1121),
           Faculty(id: 2200, name: "薬学部", universityId: 1121),
           Faculty(id: 2201, name: "経済学部", universityId: 1121),
           Faculty(id: 2202, name: "法学部", universityId: 1121),
           Faculty(id: 2203, name: "文学部", universityId: 1121),
           Faculty(id: 2204, name: "外国語学部", universityId: 1121),
           Faculty(id: 2205, name: "教育学部", universityId: 1121),
           Faculty(id: 2206, name: "理工学部", universityId: 1121),
           Faculty(id: 2207, name: "医療技術学部", universityId: 1121),
           Faculty(id: 2208, name: "福岡医療科学部", universityId: 1121),
           
           // 東京医科大学 (id: 1122)
           Faculty(id: 2209, name: "医学部", universityId: 1122),
           
           // 順天堂大学 (id: 1123)
           Faculty(id: 2210, name: "医学部", universityId: 1123),
           Faculty(id: 2111, name: "スポーツ健康科学部", universityId: 1123),
           Faculty(id: 2112, name: "医療看護学部", universityId: 1123),
           Faculty(id: 2113, name: "保健看護学部", universityId: 1123),
           Faculty(id: 2114, name: "国際教養学部", universityId: 1123),
           Faculty(id: 2115, name: "保健医療学部", universityId: 1123),
           
           // 芝浦工業大学 (id: 1124)
           Faculty(id: 2116, name: "工学部", universityId: 1124),
           Faculty(id: 2117, name: "システム理工学部", universityId: 1124),
           Faculty(id: 2118, name: "デザイン工学部", universityId: 1124),
           Faculty(id: 2119, name: "建築学部", universityId: 1124),
           
           // 東京電機大学 (id: 1125)
           Faculty(id: 2120, name: "システムデザイン工学部", universityId: 1125),
           Faculty(id: 2121, name: "未来科学部", universityId: 1125),
           Faculty(id: 2122, name: "工学部", universityId: 1125),
           Faculty(id: 2123, name: "理工学部", universityId: 1125),
           Faculty(id: 2124, name: "情報環境学部", universityId: 1125),

           // 東京工科大学 (id: 1126)
          Faculty(id: 2125, name: "工学部", universityId: 1126),
          Faculty(id: 2126, name: "コンピュータサイエンス学部", universityId: 1126),
          Faculty(id: 2127, name: "メディア学部", universityId: 1126),
          Faculty(id: 2128, name: "応用生物学部", universityId: 1126),
          Faculty(id: 2129, name: "デザイン学部", universityId: 1126),
          Faculty(id: 2130, name: "医療保健学部", universityId: 1126),
           
           // 工学院大学 (id: 1127)
           Faculty(id: 2131, name: "工学部", universityId: 1127),
           Faculty(id: 2132, name: "建築学部", universityId: 1127),
           Faculty(id: 2133, name: "情報学部", universityId: 1127),
           Faculty(id: 2134, name: "先進工学部", universityId: 1127),
           
           // 千葉工業大学 (id: 1128)
           Faculty(id: 2135, name: "工学部", universityId: 1128),
           Faculty(id: 2136, name: "情報科学部", universityId: 1128),
           Faculty(id: 2137, name: "社会システム科学部", universityId: 1128),
           Faculty(id: 2138, name: "先進工学部", universityId: 1128),
           Faculty(id: 2139, name: "創造工学部", universityId: 1128),

           // 東京都市大学 (id: 1129)
           Faculty(id: 2140, name: "理工学部", universityId: 1129),
           Faculty(id: 2141, name: "建築都市デザイン学部", universityId: 1129),
           Faculty(id: 2142, name: "情報工学部", universityId: 1129),
           Faculty(id: 2143, name: "環境学部", universityId: 1129),
           Faculty(id: 2144, name: "メディア情報学部", universityId: 1129),
           Faculty(id: 2145, name: "デザイン・データ科学部", universityId: 1129),
           
           // 神奈川工科大学 (id: 1130)
          Faculty(id: 2146, name: "工学部", universityId: 1130),
          Faculty(id: 2147, name: "創造工学部", universityId: 1130),
          Faculty(id: 2148, name: "応用バイオ科学部", universityId: 1130),
          Faculty(id: 2149, name: "情報学部", universityId: 1130),
          Faculty(id: 2150, name: "健康医療科学部", universityId: 1130),
           
           // 関東学院大学 (id: 1131)
           Faculty(id: 2151, name: "国際文化学部", universityId: 1131),
           Faculty(id: 2152, name: "社会学部", universityId: 1131),
           Faculty(id: 2153, name: "経済学部", universityId: 1131),
           Faculty(id: 2154, name: "経営学部", universityId: 1131),
           Faculty(id: 2155, name: "法学部", universityId: 1131),
           Faculty(id: 2156, name: "理工学部", universityId: 1131),
           Faculty(id: 2157, name: "建築・環境学部", universityId: 1131),
           Faculty(id: 2158, name: "人間共生学部", universityId: 1131),
           Faculty(id: 2159, name: "教育学部", universityId: 1131),
           Faculty(id: 2160, name: "栄養学部", universityId: 1131),

            // 東海大学の学部・学科データ
            Faculty(id: 2161, name: "文学部", universityId: 1132),
            Faculty(id: 2162, name: "文化社会学部", universityId: 1132),
            Faculty(id: 2163, name: "政治経済学部", universityId: 1132),
            Faculty(id: 2164, name: "法学部", universityId: 1132),
            Faculty(id: 2165, name: "教養学部", universityId: 1132),
            Faculty(id: 2166, name: "体育学部", universityId: 1132),
            Faculty(id: 2167, name: "理学部", universityId: 1132),
            Faculty(id: 2168, name: "情報理工学部", universityId: 1132),
            Faculty(id: 2169, name: "工学部", universityId: 1132),
            Faculty(id: 2170, name: "医学部", universityId: 1132),
            Faculty(id: 2171, name: "観光学部", universityId: 1132),
            Faculty(id: 2172, name: "情報通信学部", universityId: 1132),
            Faculty(id: 2173, name: "海洋学部", universityId: 1132),
            Faculty(id: 2174, name: "人文学部", universityId: 1132),
            Faculty(id: 2175, name: "健康学部", universityId: 1132),
            
           // 日本工業大学 (id: 1133)
           Faculty(id: 2176, name: "工学部", universityId: 1133),
           Faculty(id: 2177, name: "基幹工学部", universityId: 1133),
           Faculty(id: 2178, name: "先進工学部", universityId: 1133),
           
           // 足利大学 (id: 1134)
          Faculty(id: 2179, name: "工学部", universityId: 1134),

          // ものつくり大学 (id: 1135)
          Faculty(id: 2180, name: "技能工芸学部", universityId: 1135),

           // 武蔵大学の学部・学科データ
            Faculty(id: 2181, name: "経済学部", universityId: 6002),
            Faculty(id: 2182, name: "人文学部", universityId: 6002),
            Faculty(id: 2183, name: "社会学部", universityId: 6002),

            // 明星大学の学部・学科データ
            Faculty(id: 2184, name: "理工学部", universityId: 6003),
            Faculty(id: 2185, name: "人文学部", universityId: 6003),
            Faculty(id: 2186, name: "経済学部", universityId: 6003),
            Faculty(id: 2187, name: "情報学部", universityId: 6003),
            Faculty(id: 2188, name: "教育学部", universityId: 6003),
            Faculty(id: 2189, name: "心理学部", universityId: 6003),
            Faculty(id: 2190, name: "デザイン学部", universityId: 6003),

            // 創価大学
            Faculty(id: 2191, name: "経済学部", universityId: 6004),
            Faculty(id: 2192, name: "経営学部", universityId: 6004),
            Faculty(id: 2193, name: "法学部", universityId: 6004),
            Faculty(id: 2194, name: "文学部", universityId: 6004),
            Faculty(id: 2195, name: "教育学部", universityId: 6004),
            Faculty(id: 2196, name: "理工学部", universityId: 6004),
            Faculty(id: 2197, name: "看護学部", universityId: 6004),
            Faculty(id: 2198, name: "国際教養学部", universityId: 6004),
            
            // 亜細亜大学の学部・学科データ
            Faculty(id: 2199, name: "経営学部", universityId: 6005),
            Faculty(id: 2200, name: "経済学部", universityId: 6005),
            Faculty(id: 2201, name: "法学部", universityId: 6005),
            Faculty(id: 2202, name: "国際関係学部", universityId: 6005),
            Faculty(id: 2203, name: "都市創造学部", universityId: 6005),
            
            // 神奈川大学
            Faculty(id: 2204, name: "法学部", universityId: 6006),
            Faculty(id: 2205, name: "経済学部", universityId: 6006),
            Faculty(id: 2206, name: "経営学部", universityId: 6006),
            Faculty(id: 2207, name: "外国語学部", universityId: 6006),
            Faculty(id: 2208, name: "人間科学部", universityId: 6006),
            Faculty(id: 2209, name: "理学部", universityId: 6006),
            Faculty(id: 2210, name: "工学部", universityId: 6006),

            //玉川大学
            Faculty(id: 2211, name: "文学部", universityId: 6007),
            Faculty(id: 2212, name: "農学部", universityId: 6007),
            Faculty(id: 2213, name: "工学部", universityId: 6007),
            Faculty(id: 2214, name: "経営学部", universityId :6007),
            Faculty(id: 2215, name: "教育学部", universityId: 6007),
            Faculty(id: 2216, name: "芸術学部", universityId: 6007),
            Faculty(id: 2217, name: "リベラルアーツ学部", universityId: 6007),
            Faculty(id: 2218, name: "観光学部", universityId: 6007),
            
            // 武蔵野大学
            Faculty(id: 2219, name: "文学部", universityId: 6008),
            Faculty(id: 2220, name: "グローバル学部", universityId: 6008),
            Faculty(id: 2221, name: "人間科学部", universityId: 6008),
            Faculty(id: 2222, name: "工学部", universityId: 6008),
            Faculty(id: 2223, name: "経済学部", universityId: 6008),
            Faculty(id: 2224, name: "経営学部", universityId: 6008),
            Faculty(id: 2225, name: "法学部", universityId: 6008),
            Faculty(id: 2226, name: "データサイエンス学部", universityId: 6008),
            Faculty(id: 2227, name: "薬学部", universityId: 6008),
            Faculty(id: 2228, name: "看護学部", universityId: 6008),
           
           // 多摩美術大学 (id: 1136)
           Faculty(id: 2229, name: "美術学部", universityId: 1136),
           Faculty(id: 2230, name: "統合デザイン学部", universityId: 1136),
           
           // 武蔵野美術大学 (id: 1137)
            Faculty(id: 2231, name: "造形学部", universityId: 1137),
            Faculty(id: 2232, name: "造形構想学部", universityId: 1137),
            Faculty(id: 2233, name: "工芸工業デザイン学部", universityId: 1137),
            Faculty(id: 2234, name: "空間演出デザイン学部", universityId: 1137),
           
           // 東京造形大学 (id: 1138)
           Faculty(id: 2235, name: "造形学部", universityId: 1138),
           
           // 女子美術大学 (id: 1139)
          Faculty(id: 2236, name: "芸術学部", universityId: 1139),
          Faculty(id: 2237, name: "アート・デザイン表現学部", universityId: 1139),

           // 東京工芸大学 (id: 1140)
          Faculty(id: 2238, name: "工学部", universityId: 1140),
          Faculty(id: 2239, name: "芸術学部", universityId: 1140),
           
           // 文化学園大学 (id: 1141)
          Faculty(id: 2240, name: "服装学部", universityId: 1141),
          Faculty(id: 2241, name: "造形学部", universityId: 1141),
          Faculty(id: 2242, name: "国際文化学部", universityId: 1141),
          Faculty(id: 2243, name: "現代文化学部", universityId: 1141),
           
           // 尚美学園大学 (id: 1144)
          Faculty(id: 2244, name: "芸術情報学部", universityId: 1144),
          Faculty(id: 2245, name: "総合政策学部", universityId: 1144),
          Faculty(id: 2246, name: "スポーツマネジメント学部", universityId: 1144),

          // 洗足学園音楽大学 (id: 1145)
          Faculty(id: 2247, name: "音楽学部", universityId: 1145),

          // 昭和音楽大学 (id: 1146)
          Faculty(id: 2248, name: "音楽学部", universityId: 1146),
          Faculty(id: 2249, name: "音楽芸術運営学部", universityId: 1146),

            // 東京国際大学の学部・学科データ
            Faculty(id: 1385, name: "商学部", universityId: 6009),
            Faculty(id: 1386, name: "経済学部", universityId: 6009),
            Faculty(id: 1387, name: "言語コミュニケーション学部", universityId: 6009),
            Faculty(id: 1388, name: "国際関係学部", universityId: 6009),
            Faculty(id: 1389, name: "人間社会学部", universityId: 6009),
            Faculty(id: 1390, name: "医療健康学部", universityId: 6009),
            
            // 日本女子大学
            Faculty(id: 1172, name: "家政学部", universityId: 6010),
            Faculty(id: 1173, name: "文学部", universityId: 6010),
            Faculty(id: 1174, name: "人間社会学部", universityId: 6010),
            Faculty(id: 1175, name: "理学部", universityId: 6010),
            
            // 文教大学の学部・学科データ
            Faculty(id: 1396, name: "教育学部", universityId: 6011),
            Faculty(id: 1397, name: "人間科学部", universityId: 6011),
            Faculty(id: 1398, name: "文学部", universityId: 6011),
            Faculty(id: 1399, name: "情報学部", universityId: 6011),
            Faculty(id: 1400, name: "国際学部", universityId: 6011),
            Faculty(id: 1401, name: "経営学部", universityId: 6011),
            Faculty(id: 1402, name: "健康栄養学部", universityId: 6011),
           
           // 南山大学 (id: 2000)
          Faculty(id: 3000, name: "人文学部", universityId: 2000),
          Faculty(id: 3001, name: "外国語学部", universityId: 2000),
          Faculty(id: 3002, name: "経済学部", universityId: 2000),
          Faculty(id: 3003, name: "経営学部", universityId: 2000),
          Faculty(id: 3004, name: "法学部", universityId: 2000),
          Faculty(id: 3005, name: "総合政策学部", universityId: 2000),
          Faculty(id: 3006, name: "理工学部", universityId: 2000),
          Faculty(id: 3007, name: "国際教養学部", universityId: 2000),

          // 愛知大学 (id: 2001)
          Faculty(id: 3008, name: "文学部", universityId: 2001),
          Faculty(id: 3009, name: "経済学部", universityId: 2001),
          Faculty(id: 3010, name: "法学部", universityId: 2001),
          Faculty(id: 3011, name: "経営学部", universityId: 2001),
          Faculty(id: 3012, name: "現代中国学部", universityId: 2001),
          Faculty(id: 3013, name: "国際コミュニケーション学部", universityId: 2001),
          Faculty(id: 3014, name: "地域政策学部", universityId: 2001),

          // 中京大学 (id: 2002)
          Faculty(id: 3015, name: "文学部", universityId: 2002),
          Faculty(id: 3016, name: "国際学部", universityId: 2002),
          Faculty(id: 3017, name: "心理学部", universityId: 2002),
          Faculty(id: 3018, name: "経済学部", universityId: 2002),
          Faculty(id: 3019, name: "経営学部", universityId: 2002),
          Faculty(id: 3020, name: "総合政策学部", universityId: 2002),
          Faculty(id: 3021, name: "法学部", universityId: 2002),
          Faculty(id: 3022, name: "工学部", universityId: 2002),
          Faculty(id: 3023, name: "スポーツ科学部", universityId: 2002),

          // 愛知学院大学 (id: 2003)
          Faculty(id: 3024, name: "文学部", universityId: 2003),
          Faculty(id: 3025, name: "心身科学部", universityId: 2003),
          Faculty(id: 3026, name: "商学部", universityId: 2003),
          Faculty(id: 3027, name: "経営学部", universityId: 2003),
          Faculty(id: 3028, name: "経済学部", universityId: 2003),
          Faculty(id: 3029, name: "法学部", universityId: 2003),
          Faculty(id: 3030, name: "総合政策学部", universityId: 2003),
          Faculty(id: 3031, name: "歯学部", universityId: 2003),
          Faculty(id: 3032, name: "薬学部", universityId: 2003),
           
           // 金城学院大学 (id: 2004)
           Faculty(id: 3033, name: "文学部", universityId: 2004),
           Faculty(id: 3034, name: "生活環境学部", universityId: 2004),
           Faculty(id: 3035, name: "国際情報学部", universityId: 2004),
           Faculty(id: 3036, name: "現代文化学部", universityId: 2004),
           Faculty(id: 3037, name: "人間科学部", universityId: 2004),
           Faculty(id: 3038, name: "薬学部", universityId: 2004),
           Faculty(id: 3039, name: "看護学部", universityId: 2004),

           // 椙山女学園大学 (id: 2005)
           Faculty(id: 3040, name: "生活科学部", universityId: 2005),
           Faculty(id: 3041, name: "国際コミュニケーション学部", universityId: 2005),
           Faculty(id: 3042, name: "人間関係学部", universityId: 2005),
           Faculty(id: 3043, name: "文化情報学部", universityId: 2005),
           Faculty(id: 3044, name: "現代マネジメント学部", universityId: 2005),
           Faculty(id: 3045, name: "教育学部", universityId: 2005),
           Faculty(id: 3046, name: "看護学部", universityId: 2005),

           // 名古屋学院大学 (id: 2006)
           Faculty(id: 3047, name: "商学部", universityId: 2006),
           Faculty(id: 3048, name: "経済学部", universityId: 2006),
           Faculty(id: 3049, name: "外国語学部", universityId: 2006),
           Faculty(id: 3050, name: "法学部", universityId: 2006),
           Faculty(id: 3051, name: "スポーツ健康学部", universityId: 2006),
           Faculty(id: 3052, name: "リハビリテーション学部", universityId: 2006),
           Faculty(id: 3053, name: "現代社会学部", universityId: 2006),

           // 名城大学 (id: 2008)
           Faculty(id: 3054, name: "法学部", universityId: 2008),
           Faculty(id: 3055, name: "経営学部", universityId: 2008),
           Faculty(id: 3056, name: "経済学部", universityId: 2008),
           Faculty(id: 3057, name: "理工学部", universityId: 2008),
           Faculty(id: 3058, name: "農学部", universityId: 2008),
           Faculty(id: 3059, name: "薬学部", universityId: 2008),
           Faculty(id: 3060, name: "都市情報学部", universityId: 2008),
           Faculty(id: 3061, name: "人間学部", universityId: 2008),
           Faculty(id: 3062, name: "外国語学部", universityId: 2008),

           // 常葉大学 (id: 2009)
           Faculty(id: 3063, name: "教育学部", universityId: 2009),
           Faculty(id: 3064, name: "外国語学部", universityId: 2009),
           Faculty(id: 3065, name: "造形学部", universityId: 2009),
           Faculty(id: 3066, name: "法学部", universityId: 2009),
           Faculty(id: 3067, name: "健康科学部", universityId: 2009),
           Faculty(id: 3068, name: "保健医療学部", universityId: 2009),
           Faculty(id: 3069, name: "経営学部", universityId: 2009),
           Faculty(id: 3070, name: "社会環境学部", universityId: 2009),

           // 静岡産業大学 (id: 2010)
           Faculty(id: 3071, name: "経営学部", universityId: 2010),
           Faculty(id: 3072, name: "情報学部", universityId: 2010),
           Faculty(id: 3073, name: "スポーツ科学部", universityId: 2010),

           // 金沢工業大学 (id: 2012)
           Faculty(id: 3074, name: "工学部", universityId: 2012),
           Faculty(id: 3075, name: "情報フロンティア学部", universityId: 2012),
           Faculty(id: 3076, name: "建築学部", universityId: 2012),
           Faculty(id: 3077, name: "バイオ・化学部", universityId: 2012),

           // 豊田工業大学 (id: 2020)
           Faculty(id: 3078, name: "工学部", universityId: 2020),

           // 中部大学 (id: 2021)
           Faculty(id: 3079, name: "工学部", universityId: 2021),
           Faculty(id: 3080, name: "経営情報学部", universityId: 2021),
           Faculty(id: 3081, name: "国際関係学部", universityId: 2021),
           Faculty(id: 3082, name: "人文学部", universityId: 2021),
           Faculty(id: 3083, name: "応用生物学部", universityId: 2021),
           Faculty(id: 3084, name: "生命健康科学部", universityId: 2021),
           Faculty(id: 3085, name: "現代教育学部", universityId: 2021),

           // 愛知工業大学 (id: 2022)
           Faculty(id: 3086, name: "工学部", universityId: 2022),
           Faculty(id: 3087, name: "経営学部", universityId: 2022),
           Faculty(id: 3088, name: "情報科学部", universityId: 2022),

           // 大同大学 (id: 2023)
           Faculty(id: 3089, name: "工学部", universityId: 2023),
           Faculty(id: 3090, name: "情報学部", universityId: 2023),

           // 名古屋芸術大学 (id: 2030)
           Faculty(id: 3091, name: "芸術学部", universityId: 2030),
           Faculty(id: 3092, name: "人間発達学部", universityId: 2030),
           Faculty(id: 3093, name: "芸術教養領域", universityId: 2030),
           
           // 同志社大学
           Faculty(id: 4000, name: "文学部", universityId: 3000),
           Faculty(id: 4001, name: "法学部", universityId: 3000),
           Faculty(id: 4002, name: "経済学部", universityId: 3000),
           Faculty(id: 4003, name: "商学部", universityId: 3000),
           Faculty(id: 4004, name: "理工学部", universityId: 3000),
           Faculty(id: 4005, name: "社会学部", universityId: 3000),
           Faculty(id: 4006, name: "政策学部", universityId: 3000),
           Faculty(id: 4007, name: "文化情報学部", universityId: 3000),
           Faculty(id: 4008, name: "生命医科学部", universityId: 3000),
           Faculty(id: 4009, name: "スポーツ健康科学部", universityId: 3000),
           Faculty(id: 4010, name: "心理学部", universityId: 3000),
           Faculty(id: 4011, name: "グローバル地域文化学部", universityId: 3000),

           // 立命館大学
           Faculty(id: 4012, name: "法学部", universityId: 3001),
           Faculty(id: 4013, name: "経済学部", universityId: 3001),
           Faculty(id: 4014, name: "経営学部", universityId: 3001),
           Faculty(id: 4015, name: "産業社会学部", universityId: 3001),
           Faculty(id: 4016, name: "国際関係学部", universityId: 3001),
           Faculty(id: 4017, name: "文学部", universityId: 3001),
           Faculty(id: 4018, name: "理工学部", universityId: 3001),
           Faculty(id: 4019, name: "情報理工学部", universityId: 3001),
           Faculty(id: 4020, name: "生命科学部", universityId: 3001),
           Faculty(id: 4021, name: "薬学部", universityId: 3001),
           Faculty(id: 4022, name: "スポーツ健康科学部", universityId: 3001),
           Faculty(id: 4023, name: "総合心理学部", universityId: 3001),

           // 関西大学
           Faculty(id: 4024, name: "法学部", universityId: 3002),
           Faculty(id: 4025, name: "文学部", universityId: 3002),
           Faculty(id: 4026, name: "経済学部", universityId: 3002),
           Faculty(id: 4027, name: "商学部", universityId: 3002),
           Faculty(id: 4028, name: "社会学部", universityId: 3002),
           Faculty(id: 4029, name: "政策創造学部", universityId: 3002),
           Faculty(id: 4030, name: "外国語学部", universityId: 3002),
           Faculty(id: 4031, name: "人間健康学部", universityId: 3002),
           Faculty(id: 4032, name: "総合情報学部", universityId: 3002),
           Faculty(id: 4033, name: "社会安全学部", universityId: 3002),
           Faculty(id: 4034, name: "システム理工学部", universityId: 3002),
           Faculty(id: 4035, name: "環境都市工学部", universityId: 3002),
           Faculty(id: 4036, name: "化学生命工学部", universityId: 3002),

           // 関西学院大学
           Faculty(id: 4037, name: "神学部", universityId: 3003),
           Faculty(id: 4038, name: "文学部", universityId: 3003),
           Faculty(id: 4039, name: "社会学部", universityId: 3003),
           Faculty(id: 4040, name: "法学部", universityId: 3003),
           Faculty(id: 4041, name: "経済学部", universityId: 3003),
           Faculty(id: 4042, name: "商学部", universityId: 3003),
           Faculty(id: 4043, name: "理工学部", universityId: 3003),
           Faculty(id: 4044, name: "総合政策学部", universityId: 3003),
           Faculty(id: 4045, name: "人間福祉学部", universityId: 3003),
           Faculty(id: 4046, name: "教育学部", universityId: 3003),
           Faculty(id: 4047, name: "国際学部", universityId: 3003),

           // 近畿大学
           Faculty(id: 4048, name: "法学部", universityId: 3004),
           Faculty(id: 4049, name: "経済学部", universityId: 3004),
           Faculty(id: 4050, name: "経営学部", universityId: 3004),
           Faculty(id: 4051, name: "理工学部", universityId: 3004),
           Faculty(id: 4052, name: "建築学部", universityId: 3004),
           Faculty(id: 4053, name: "薬学部", universityId: 3004),
           Faculty(id: 4054, name: "医学部", universityId: 3004),
           Faculty(id: 4055, name: "文芸学部", universityId: 3004),
           Faculty(id: 4056, name: "農学部", universityId: 3004),
           Faculty(id: 4057, name: "工学部", universityId: 3004),
           Faculty(id: 4058, name: "産業理工学部", universityId: 3004),
           Faculty(id: 4059, name: "生物理工学部", universityId: 3004),

           // 甲南大学
           Faculty(id: 4060, name: "文学部", universityId: 3005),
           Faculty(id: 4061, name: "理工学部", universityId: 3005),
           Faculty(id: 4062, name: "経済学部", universityId: 3005),
           Faculty(id: 4063, name: "法学部", universityId: 3005),
           Faculty(id: 4064, name: "経営学部", universityId: 3005),
           Faculty(id: 4065, name: "知能情報学部", universityId: 3005),
           Faculty(id: 4066, name: "フロンティアサイエンス学部", universityId: 3005),

           // 龍谷大学
           Faculty(id: 4067, name: "文学部", universityId: 3006),
           Faculty(id: 4068, name: "経済学部", universityId: 3006),
           Faculty(id: 4069, name: "経営学部", universityId: 3006),
           Faculty(id: 4070, name: "法学部", universityId: 3006),
           Faculty(id: 4071, name: "理工学部", universityId: 3006),
           Faculty(id: 4072, name: "社会学部", universityId: 3006),
           Faculty(id: 4073, name: "国際学部", universityId: 3006),
           Faculty(id: 4074, name: "政策学部", universityId: 3006),
           Faculty(id: 4075, name: "農学部", universityId: 3006),

           // 京都産業大学
           Faculty(id: 4076, name: "経済学部", universityId: 3007),
           Faculty(id: 4077, name: "経営学部", universityId: 3007),
           Faculty(id: 4078, name: "法学部", universityId: 3007),
           Faculty(id: 4079, name: "外国語学部", universityId: 3007),
           Faculty(id: 4080, name: "文化学部", universityId: 3007),
           Faculty(id: 4081, name: "理学部", universityId: 3007),
           Faculty(id: 4082, name: "情報理工学部", universityId: 3007),
           Faculty(id: 4083, name: "生命科学部", universityId: 3007),

           // 関西外国語大学
           Faculty(id: 4084, name: "外国語学部", universityId: 3008),
           Faculty(id: 4085, name: "英語キャリア学部", universityId: 3008),
           Faculty(id: 4086, name: "英語国際学部", universityId: 3008),

           // 桃山学院大学
           Faculty(id: 4087, name: "経済学部", universityId: 3009),
           Faculty(id: 4088, name: "経営学部", universityId: 3009),
           Faculty(id: 4089, name: "社会学部", universityId: 3009),
           Faculty(id: 4090, name: "法学部", universityId: 3009),
           Faculty(id: 4091, name: "国際教養学部", universityId: 3009),

           // 京都女子大学
           Faculty(id: 4092, name: "文学部", universityId: 3010),
           Faculty(id: 4093, name: "発達教育学部", universityId: 3010),
           Faculty(id: 4094, name: "家政学部", universityId: 3010),
           Faculty(id: 4095, name: "現代社会学部", universityId: 3010),
           Faculty(id: 4096, name: "法学部", universityId: 3010),

           // 同志社女子大学
           Faculty(id: 4097, name: "学芸学部", universityId: 3011),
           Faculty(id: 4098, name: "現代社会学部", universityId: 3011),
           Faculty(id: 4099, name: "薬学部", universityId: 3011),
           Faculty(id: 4100, name: "看護学部", universityId: 3011),
           Faculty(id: 4101, name: "表象文化学部", universityId: 3011),
           Faculty(id: 4102, name: "生活科学部", universityId: 3011),

           // 大阪工業大学
           Faculty(id: 4103, name: "工学部", universityId: 3012),
           Faculty(id: 4104, name: "ロボティクス＆デザイン工学部", universityId: 3012),
           Faculty(id: 4105, name: "情報科学部", universityId: 3012),
           Faculty(id: 4106, name: "知的財産学部", universityId: 3012),

           // 京都橘大学
           Faculty(id: 4107, name: "文学部", universityId: 3013),
           Faculty(id: 4108, name: "発達教育学部", universityId: 3013),
           Faculty(id: 4109, name: "看護学部", universityId: 3013),
           Faculty(id: 4110, name: "健康科学部", universityId: 3013),
           Faculty(id: 4111, name: "経済学部", universityId: 3013),
           Faculty(id: 4112, name: "工学部", universityId: 3013),

           // 大阪経済大学
           Faculty(id: 4113, name: "経済学部", universityId: 3014),
           Faculty(id: 4114, name: "経営学部", universityId: 3014),
           Faculty(id: 4115, name: "人間科学部", universityId: 3014),
           Faculty(id: 4116, name: "情報社会学部", universityId: 3014),
           
           // 追手門学院大学
           Faculty(id: 4117, name: "経済学部", universityId: 3015),
           Faculty(id: 4118, name: "経営学部", universityId: 3015),
           Faculty(id: 4119, name: "地域創造学部", universityId: 3015),
           Faculty(id: 4120, name: "心理学部", universityId: 3015),
           Faculty(id: 4121, name: "社会学部", universityId: 3015),
           Faculty(id: 4122, name: "国際教養学部", universityId: 3015),

           // 大阪産業大学
           Faculty(id: 4123, name: "工学部", universityId: 3016),
           Faculty(id: 4124, name: "スポーツ健康学部", universityId: 3016),
           Faculty(id: 4125, name: "経営学部", universityId: 3016),
           Faculty(id: 4126, name: "経済学部", universityId: 3016),
           Faculty(id: 4127, name: "デザイン工学部", universityId: 3016),

           // 阪南大学
           Faculty(id: 4128, name: "経済学部", universityId: 3017),
           Faculty(id: 4129, name: "経営学部", universityId: 3017),
           Faculty(id: 4130, name: "流通学部", universityId: 3017),
           Faculty(id: 4131, name: "国際コミュニケーション学部", universityId: 3017),

           // 大阪電気通信大学
           Faculty(id: 4132, name: "工学部", universityId: 3018),
           Faculty(id: 4133, name: "情報通信工学部", universityId: 3018),
           Faculty(id: 4134, name: "医療健康科学部", universityId: 3018),
           Faculty(id: 4135, name: "総合情報学部", universityId: 3018),

           // 摂南大学
           Faculty(id: 4136, name: "法学部", universityId: 3019),
           Faculty(id: 4137, name: "経済学部", universityId: 3019),
           Faculty(id: 4138, name: "経営学部", universityId: 3019),
           Faculty(id: 4139, name: "理工学部", universityId: 3019),
           Faculty(id: 4140, name: "薬学部", universityId: 3019),
           Faculty(id: 4141, name: "看護学部", universityId: 3019),
           Faculty(id: 4142, name: "農学部", universityId: 3019),

           // 大阪商業大学
           Faculty(id: 4143, name: "経済学部", universityId: 3021),
           Faculty(id: 4144, name: "総合経営学部", universityId: 3021),
           Faculty(id: 4145, name: "公共学部", universityId: 3021),

           // 大阪学院大学
           Faculty(id: 4146, name: "商学部", universityId: 3022),
           Faculty(id: 4147, name: "経済学部", universityId: 3022),
           Faculty(id: 4148, name: "法学部", universityId: 3022),
           Faculty(id: 4149, name: "外国語学部", universityId: 3022),
           Faculty(id: 4150, name: "国際学部", universityId: 3022),
           Faculty(id: 4151, name: "情報学部", universityId: 3022),

           // 帝塚山大学
           Faculty(id: 4152, name: "文学部", universityId: 3023),
           Faculty(id: 4153, name: "経済経営学部", universityId: 3023),
           Faculty(id: 4154, name: "心理学部", universityId: 3023),
           Faculty(id: 4155, name: "現代生活学部", universityId: 3023),
           Faculty(id: 4156, name: "教育学部", universityId: 3023),

           // 神戸学院大学
           Faculty(id: 4157, name: "法学部", universityId: 3024),
           Faculty(id: 4158, name: "経済学部", universityId: 3024),
           Faculty(id: 4159, name: "経営学部", universityId: 3024),
           Faculty(id: 4160, name: "人文学部", universityId: 3024),
           Faculty(id: 4161, name: "心理学部", universityId: 3024),
           Faculty(id: 4162, name: "現代社会学部", universityId: 3024),
           Faculty(id: 4163, name: "グローバル・コミュニケーション学部", universityId: 3024),
           Faculty(id: 4164, name: "薬学部", universityId: 3024),
           Faculty(id: 4165, name: "総合リハビリテーション学部", universityId: 3024),
           Faculty(id: 4166, name: "栄養学部", universityId: 3024),

           // 大阪国際大学
           Faculty(id: 4167, name: "経営経済学部", universityId: 3025),
           Faculty(id: 4168, name: "国際教養学部", universityId: 3025),
           Faculty(id: 4169, name: "人間科学部", universityId: 3025),
           
           // 京都芸術大学
           Faculty(id: 4200, name: "芸術学部", universityId: 3030),
           Faculty(id: 4201, name: "芸術研究科", universityId: 3030),
           Faculty(id: 4202, name: "通信教育部芸術学部", universityId: 3030),

           // 大阪芸術大学
           Faculty(id: 4203, name: "芸術学部", universityId: 3031),
           Faculty(id: 4204, name: "通信教育部芸術学部", universityId: 3031),

           // 神戸芸術工科大学
           Faculty(id: 4205, name: "芸術工学部", universityId: 3032),

           // 京都嵯峨芸術大学
           Faculty(id: 4206, name: "芸術学部", universityId: 3033),

           // 大阪成蹊大学
           Faculty(id: 4207, name: "芸術学部", universityId: 3034),
           Faculty(id: 4208, name: "経営学部", universityId: 3034),
           Faculty(id: 4209, name: "教育学部", universityId: 3034),

           // 宝塚大学
           Faculty(id: 4210, name: "東京メディア芸術学部", universityId: 3035),
           Faculty(id: 4211, name: "看護学部", universityId: 3035),

           // 京都美術工芸大学
           Faculty(id: 4212, name: "工芸学部", universityId: 3036),
           Faculty(id: 4213, name: "建築学部", universityId: 3036),
           
           // 中国地方私立大学の学部データ
           // 広島修道大学
           Faculty(id: 4500, name: "商学部", universityId: 3500),
           Faculty(id: 4501, name: "人文学部", universityId: 3500),
           Faculty(id: 4502, name: "法学部", universityId: 3500),
           Faculty(id: 4503, name: "経済科学部", universityId: 3500),
           Faculty(id: 4504, name: "人間環境学部", universityId: 3500),
           Faculty(id: 4505, name: "健康科学部", universityId: 3500),
           Faculty(id: 4506, name: "国際コミュニティ学部", universityId: 3500),

           // 広島工業大学
           Faculty(id: 4507, name: "工学部", universityId: 3501),
           Faculty(id: 4508, name: "情報学部", universityId: 3501),
           Faculty(id: 4509, name: "環境学部", universityId: 3501),
           Faculty(id: 4510, name: "生命学部", universityId: 3501),

           // 広島国際大学
           Faculty(id: 4511, name: "保健医療学部", universityId: 3502),
           Faculty(id: 4512, name: "医療福祉学部", universityId: 3502),
           Faculty(id: 4513, name: "医療経営学部", universityId: 3502),
           Faculty(id: 4514, name: "薬学部", universityId: 3502),
           Faculty(id: 4515, name: "看護学部", universityId: 3502),
           Faculty(id: 4516, name: "心理学部", universityId: 3502),
           Faculty(id: 4517, name: "医療栄養学部", universityId: 3502),
           Faculty(id: 4518, name: "総合リハビリテーション学部", universityId: 3502),

           // 福山大学
           Faculty(id: 4519, name: "経済学部", universityId: 3503),
           Faculty(id: 4520, name: "人間文化学部", universityId: 3503),
           Faculty(id: 4521, name: "工学部", universityId: 3503),
           Faculty(id: 4522, name: "生命工学部", universityId: 3503),
           Faculty(id: 4523, name: "薬学部", universityId: 3503),
           Faculty(id: 4524, name: "看護学部", universityId: 3503),

           // 安田女子大学
           Faculty(id: 4525, name: "文学部", universityId: 3504),
           Faculty(id: 4526, name: "教育学部", universityId: 3504),
           Faculty(id: 4527, name: "心理学部", universityId: 3504),
           Faculty(id: 4528, name: "現代ビジネス学部", universityId: 3504),
           Faculty(id: 4529, name: "家政学部", universityId: 3504),
           Faculty(id: 4530, name: "薬学部", universityId: 3504),
           Faculty(id: 4531, name: "看護学部", universityId: 3504),

           // 岡山理科大学
           Faculty(id: 4532, name: "理学部", universityId: 3505),
           Faculty(id: 4533, name: "工学部", universityId: 3505),
           Faculty(id: 4534, name: "総合情報学部", universityId: 3505),
           Faculty(id: 4535, name: "生物地球学部", universityId: 3505),
           Faculty(id: 4536, name: "獣医学部", universityId: 3505),
           Faculty(id: 4537, name: "教育学部", universityId: 3505),
           Faculty(id: 4538, name: "経営学部", universityId: 3505),
           Faculty(id: 4539, name: "農学部", universityId: 3505),
           Faculty(id: 4540, name: "健康科学部", universityId: 3505),

           // 就実大学
           Faculty(id: 4541, name: "人文科学部", universityId: 3506),
           Faculty(id: 4542, name: "教育学部", universityId: 3506),
           Faculty(id: 4543, name: "経営学部", universityId: 3506),
           Faculty(id: 4544, name: "薬学部", universityId: 3506),

           // 吉備国際大学
           Faculty(id: 4545, name: "心理学部", universityId: 3507),
           Faculty(id: 4546, name: "外国語学部", universityId: 3507),
           Faculty(id: 4547, name: "社会科学部", universityId: 3507),
           Faculty(id: 4548, name: "保健医療福祉学部", universityId: 3507),
           Faculty(id: 4549, name: "農学部", universityId: 3507),
           Faculty(id: 4550, name: "文化財学部", universityId: 3507),

           // ノートルダム清心女子大学
           Faculty(id: 4551, name: "文学部", universityId: 3508),
           Faculty(id: 4552, name: "人間生活学部", universityId: 3508),

           // 山口東京理科大学
           Faculty(id: 4553, name: "工学部", universityId: 3509),
           Faculty(id: 4554, name: "薬学部", universityId: 3509),

           // 広島経済大学
           Faculty(id: 4555, name: "経済学部", universityId: 3510),
           Faculty(id: 4556, name: "メディアビジネス学部", universityId: 3510),
           Faculty(id: 4557, name: "スポーツ経営学部", universityId: 3510),

           // 広島文化学園大学
           Faculty(id: 4558, name: "学芸学部", universityId: 3511),
           Faculty(id: 4559, name: "人間健康学部", universityId: 3511),
           Faculty(id: 4560, name: "看護学部", universityId: 3511),

           // 福山平成大学
           Faculty(id: 4561, name: "経営学部", universityId: 3512),
           Faculty(id: 4562, name: "福祉健康学部", universityId: 3512),
           Faculty(id: 4563, name: "看護学部", universityId: 3512),

           // くらしき作陽大学
           Faculty(id: 4564, name: "音楽学部", universityId: 3513),
           Faculty(id: 4565, name: "食文化学部", universityId: 3513),
           Faculty(id: 4566, name: "子ども教育学部", universityId: 3513),

           // 山陽学園大学
           Faculty(id: 4567, name: "看護学部", universityId: 3514),
           Faculty(id: 4568, name: "総合人間学部", universityId: 3514),
           Faculty(id: 4569, name: "地域マネジメント学部", universityId: 3514),

           // 岡山商科大学
           Faculty(id: 4570, name: "経済学部", universityId: 3515),
           Faculty(id: 4571, name: "経営学部", universityId: 3515),
           Faculty(id: 4572, name: "法学部", universityId: 3515),

           // 川崎医療福祉大学
           Faculty(id: 4573, name: "医療福祉学部", universityId: 3516),
           Faculty(id: 4574, name: "医療技術学部", universityId: 3516),
           Faculty(id: 4575, name: "医療福祉マネジメント学部", universityId: 3516),
           Faculty(id: 4576, name: "リハビリテーション学部", universityId: 3516),
           Faculty(id: 4577, name: "保健看護学部", universityId: 3516),

           // 川崎医科大学
           Faculty(id: 4578, name: "医学部", universityId: 3517),

           // 宇部フロンティア大学
           Faculty(id: 4579, name: "人間健康学部", universityId: 3518),
           Faculty(id: 4580, name: "心理学部", universityId: 3518),
           
           // 四国地方私立大学の学部データ
           // 松山大学
           Faculty(id: 4600, name: "経済学部", universityId: 3520),
           Faculty(id: 4601, name: "経営学部", universityId: 3520),
           Faculty(id: 4602, name: "人文学部", universityId: 3520),
           Faculty(id: 4603, name: "法学部", universityId: 3520),
           Faculty(id: 4604, name: "薬学部", universityId: 3520),

           // 四国学院大学
           Faculty(id: 4605, name: "文学部", universityId: 3521),
           Faculty(id: 4606, name: "社会福祉学部", universityId: 3521),
           Faculty(id: 4607, name: "社会学部", universityId: 3521),

           // 徳島文理大学
           Faculty(id: 4608, name: "文学部", universityId: 3522),
           Faculty(id: 4609, name: "経済学部", universityId: 3522),
           Faculty(id: 4610, name: "理工学部", universityId: 3522),
           Faculty(id: 4611, name: "薬学部", universityId: 3522),
           Faculty(id: 4612, name: "香川薬学部", universityId: 3522),
           Faculty(id: 4613, name: "保健福祉学部", universityId: 3522),
           Faculty(id: 4614, name: "音楽学部", universityId: 3522),
           Faculty(id: 4615, name: "人間生活学部", universityId: 3522),
           Faculty(id: 4616, name: "看護学部", universityId: 3522),
           Faculty(id: 4617, name: "医療科学部", universityId: 3522),

           // 高松大学
           Faculty(id: 4618, name: "経営学部", universityId: 3523),
           Faculty(id: 4619, name: "発達科学部", universityId: 3523),

           // 松山東雲女子大学
           Faculty(id: 4620, name: "人文科学部", universityId: 3524),
           Faculty(id: 4621, name: "心理子ども学部", universityId: 3524),

           // 聖カタリナ大学
           Faculty(id: 4622, name: "人間健康福祉学部", universityId: 3525),

           // 高知工科大学
           Faculty(id: 4623, name: "システム工学群", universityId: 3528),
           Faculty(id: 4624, name: "環境理工学群", universityId: 3528),
           Faculty(id: 4625, name: "情報学群", universityId: 3528),
           Faculty(id: 4626, name: "経済・マネジメント学群", universityId: 3528),
           
           // 九州地方私立大学の学部データ
           // 福岡大学
           Faculty(id: 4700, name: "人文学部", universityId: 3540),
           Faculty(id: 4701, name: "法学部", universityId: 3540),
           Faculty(id: 4702, name: "経済学部", universityId: 3540),
           Faculty(id: 4703, name: "商学部", universityId: 3540),
           Faculty(id: 4704, name: "理学部", universityId: 3540),
           Faculty(id: 4705, name: "工学部", universityId: 3540),
           Faculty(id: 4706, name: "医学部", universityId: 3540),
           Faculty(id: 4707, name: "薬学部", universityId: 3540),
           Faculty(id: 4708, name: "スポーツ科学部", universityId: 3540),
           Faculty(id: 4709, name: "データサイエンス学部", universityId: 3540),

           // 西南学院大学
           Faculty(id: 4710, name: "神学部", universityId: 3541),
           Faculty(id: 4711, name: "文学部", universityId: 3541),
           Faculty(id: 4712, name: "商学部", universityId: 3541),
           Faculty(id: 4713, name: "経済学部", universityId: 3541),
           Faculty(id: 4714, name: "法学部", universityId: 3541),
           Faculty(id: 4715, name: "人間科学部", universityId: 3541),
           Faculty(id: 4716, name: "国際文化学部", universityId: 3541),

           // 九州産業大学
           Faculty(id: 4717, name: "経済学部", universityId: 3542),
           Faculty(id: 4718, name: "商学部", universityId: 3542),
           Faculty(id: 4719, name: "地域共創学部", universityId: 3542),
           Faculty(id: 4720, name: "理工学部", universityId: 3542),
           Faculty(id: 4721, name: "生命科学部", universityId: 3542),
           Faculty(id: 4722, name: "建築都市工学部", universityId: 3542),
           Faculty(id: 4723, name: "芸術学部", universityId: 3542),

           // 久留米大学
           Faculty(id: 4724, name: "文学部", universityId: 3543),
           Faculty(id: 4725, name: "人間健康学部", universityId: 3543),
           Faculty(id: 4726, name: "法学部", universityId: 3543),
           Faculty(id: 4727, name: "経済学部", universityId: 3543),
           Faculty(id: 4728, name: "医学部", universityId: 3543),
           Faculty(id: 4729, name: "看護学部", universityId: 3543),

           // 福岡工業大学
           Faculty(id: 4730, name: "工学部", universityId: 3544),
           Faculty(id: 4731, name: "情報工学部", universityId: 3544),
           Faculty(id: 4732, name: "社会環境学部", universityId: 3544),

           // 熊本学園大学
           Faculty(id: 4733, name: "商学部", universityId: 3545),
           Faculty(id: 4734, name: "経済学部", universityId: 3545),
           Faculty(id: 4735, name: "外国語学部", universityId: 3545),
           Faculty(id: 4736, name: "社会福祉学部", universityId: 3545),

           // 立命館アジア太平洋大学
           Faculty(id: 4737, name: "アジア太平洋学部", universityId: 3546),
           Faculty(id: 4738, name: "国際経営学部", universityId: 3546),

           // 日本文理大学
           Faculty(id: 4739, name: "工学部", universityId: 3547),
           Faculty(id: 4740, name: "経営経済学部", universityId: 3547),

           // 九州共立大学
           Faculty(id: 4741, name: "経済学部", universityId: 3548),
           Faculty(id: 4742, name: "スポーツ学部", universityId: 3548),
           Faculty(id: 4743, name: "工学部", universityId: 3548),

           // 第一工業大学
           Faculty(id: 4744, name: "工学部", universityId: 3549),
           Faculty(id: 4745, name: "航空工学部", universityId: 3549),

           // 南九州大学
           Faculty(id: 4746, name: "環境園芸学部", universityId: 3550),
           Faculty(id: 4747, name: "健康栄養学部", universityId: 3550),
           Faculty(id: 4748, name: "人間発達学部", universityId: 3550),

           // 福岡女学院大学
           Faculty(id: 4749, name: "人文学部", universityId: 3551),
           Faculty(id: 4750, name: "人間関係学部", universityId: 3551),
           Faculty(id: 4751, name: "国際キャリア学部", universityId: 3551),

           // 長崎純心大学
           Faculty(id: 4752, name: "人文学部", universityId: 3552),
           Faculty(id: 4753, name: "看護栄養学部", universityId: 3552),

           // 崇城大学
           Faculty(id: 4754, name: "工学部", universityId: 3553),
           Faculty(id: 4755, name: "情報学部", universityId: 3553),
           Faculty(id: 4756, name: "生物生命学部", universityId: 3553),
           Faculty(id: 4757, name: "薬学部", universityId: 3553),
           Faculty(id: 4758, name: "芸術学部", universityId: 3553),

           // 鹿児島国際大学
           Faculty(id: 4759, name: "経済学部", universityId: 3555),
           Faculty(id: 4760, name: "福祉社会学部", universityId: 3555),
           Faculty(id: 4761, name: "国際文化学部", universityId: 3555),

           // 九州看護福祉大学
           Faculty(id: 4762, name: "看護福祉学部", universityId: 3556),
           Faculty(id: 4763, name: "リハビリテーション学部", universityId: 3556),

           // 別府大学
           Faculty(id: 4764, name: "文学部", universityId: 3557),
           Faculty(id: 4765, name: "食物栄養科学部", universityId: 3557),
           Faculty(id: 4766, name: "国際経営学部", universityId: 3557),

           // 西日本工業大学
           Faculty(id: 4767, name: "工学部", universityId: 3558),
           Faculty(id: 4768, name: "デザイン学部", universityId: 3558),

           // 福岡歯科大学
           Faculty(id: 4769, name: "歯学部", universityId: 3559),
           Faculty(id: 4770, name: "口腔歯学部", universityId: 3559),
           
           // 沖縄地方私立大学の学部データ
           // 沖縄国際大学
           Faculty(id: 4800, name: "法学部", universityId: 3570),
           Faculty(id: 4801, name: "経済学部", universityId: 3570),
           Faculty(id: 4802, name: "産業情報学部", universityId: 3570),
           Faculty(id: 4803, name: "総合文化学部", universityId: 3570),

           // 名桜大学
           Faculty(id: 4804, name: "国際学群", universityId: 3571),
           Faculty(id: 4805, name: "人間健康学部", universityId: 3571),
           Faculty(id: 4806, name: "看護学科", universityId: 3571),
           Faculty(id: 4807, name: "スポーツ健康学科", universityId: 3571),

           // 沖縄キリスト教学院大学
           Faculty(id: 4808, name: "人文学部", universityId: 3572),
           Faculty(id: 4809, name: "英語コミュニケーション学科", universityId: 3572),

           // 沖縄大学
           Faculty(id: 4810, name: "経法商学部", universityId: 3573),
           Faculty(id: 4811, name: "人文学部", universityId: 3573),
           Faculty(id: 4812, name: "健康栄養学部", universityId: 3573),
           Faculty(id: 4813, name: "国際コミュニケーション学部", universityId: 3573)
           
        ]
        
//-----------------------------------------------------------------------------------------------------------------------------------------------------
    
    }
}

