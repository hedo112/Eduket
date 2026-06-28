import SwiftUI

// 検索バー
struct SerchBar: View {
    @Binding var text: String
    var placeholder: String
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)
                .padding(.leading, 16)
            
            TextField(placeholder, text: $text)
                .foregroundColor(.primary)
            
            if !text.isEmpty {
                Button(action: {
                    text = ""
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.gray)
                        .padding(.trailing, 8)
                }
            }
        }
        .frame(height: 36)
        .background(Color(.systemGray6).opacity(0.5))
        .cornerRadius(8)
    }
}

class UniversityHeaderViewModel: ObservableObject {
    @Published var searchText: Binding<String>
    @Published var selectedGrade: Binding<String?>
    @Published var selectedFaculty: Binding<String?>
    
    init(searchText: Binding<String>, selectedGrade: Binding<String?>, selectedFaculty: Binding<String?>) {
        self.searchText = searchText
        self.selectedGrade = selectedGrade
        self.selectedFaculty = selectedFaculty
    }
}

struct UniversityHeaderView: View {
    @EnvironmentObject private var userSettings: UserSettings
    @StateObject private var universityData = UniversityData()
    @State private var showGradeSelector = false
    @State private var showFacultySelector = false
    let viewModel: UniversityHeaderViewModel
    
    private var availableFaculties: [Faculty] {
        if let universityName = userSettings.profile?.university {
            print("Looking for faculties for university: \(universityName)")
            if let university = universityData.universities.first(where: { $0.name == universityName }) {
                let faculties = universityData.faculties.filter { $0.universityId == university.id }
                print("Found \(faculties.count) faculties")
                print("Faculties: \(faculties.map { $0.name }.joined(separator: ", "))")
                return faculties
            } else {
                print("No matching university found for: \(universityName)")
            }
        } else {
            print("No university set in profile")
        }
        print("No faculties found")
        return []
    }
    
    init(searchText: Binding<String>, selectedGrade: Binding<String?>, selectedFaculty: Binding<String?>) {
        self.viewModel = UniversityHeaderViewModel(
            searchText: searchText,
            selectedGrade: selectedGrade,
            selectedFaculty: selectedFaculty
        )
    }
    
    var body: some View {
        VStack(spacing: 0) {
            Color.white
                .frame(height: UIApplication.shared.windows.first?.safeAreaInsets.top ?? 0)
            
            Text(userSettings.profile?.university ?? "大学名未設定")
                .font(.system(size: 21, weight: .semibold))
                .foregroundColor(Color(red: 0.29, green: 0.29, blue: 0.29))
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .padding(.top, 8)
                .onAppear {
                    print("🔵 UniversityHeaderView - Title appeared")
                    print("🔵 UserSettings profile: \(String(describing: userSettings.profile))")
                    print("🔵 Current university: \(userSettings.profile?.university ?? "nil")")
                    print("🔵 Current faculty: \(userSettings.profile?.faculty ?? "nil")")
                    
                    if let universityName = userSettings.profile?.university {
                        let matchingUniversity = universityData.universities.first { $0.name == universityName }
                        print("🔵 Found matching university: \(matchingUniversity?.name ?? "none")")
                        
                        if let university = matchingUniversity {
                            let availableFacs = universityData.faculties.filter { $0.universityId == university.id }
                            print("🔵 Available faculties for \(universityName): \(availableFacs.map { $0.name })")
                        }
                    }
                }
            
            SerchBar(text: viewModel.searchText, placeholder: "キーワードで探す")
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
            
            HStack(spacing: 8) {
                FilterButton1(
                    title: viewModel.selectedGrade.wrappedValue ?? "すべての学年",
                    showArrow: true,
                    action: { showGradeSelector = true }
                )
                
                FilterButton2(
                    title: viewModel.selectedFaculty.wrappedValue ?? "すべての学部",
                    showArrow: true,
                    action: { showFacultySelector = true }
                )
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .onAppear {
                print("🔵 Filter buttons appeared")
                print("🔵 Selected grade: \(viewModel.selectedGrade.wrappedValue ?? "nil")")
                print("🔵 Selected faculty: \(viewModel.selectedFaculty.wrappedValue ?? "nil")")
            }
        }
        .sheet(isPresented: $showGradeSelector) {
            GradeSelectorView(selectedGrade: viewModel.selectedGrade)
        }
        .sheet(isPresented: $showFacultySelector) {
            FacultySelectorView(
                selectedFaculty: viewModel.selectedFaculty,
                faculties: availableFaculties
            )
        }
        .onAppear {
            print("🔵 UniversityHeaderView appeared")
            print("🔵 UserSettings profile: \(String(describing: userSettings.profile))")
            print("🔵 Current university: \(userSettings.profile?.university ?? "Not set")")
            print("🔵 Current faculty: \(userSettings.profile?.faculty ?? "Not set")")
            print("🔵 Available faculties: \(availableFaculties.map { $0.name })")
            
            // Debugging university data
            print("🔵 All universities: \(universityData.universities.map { $0.name })")
            if let universityName = userSettings.profile?.university {
                print("🔵 Looking for university: \(universityName)")
                if let matchingUniversity = universityData.universities.first(where: { $0.name == universityName }) {
                    print("🔵 Found matching university: \(matchingUniversity.name)")
                    print("🔵 University ID: \(matchingUniversity.id)")
                    let matchingFaculties = universityData.faculties.filter { $0.universityId == matchingUniversity.id }
                    print("🔵 Matching faculties: \(matchingFaculties.map { $0.name })")
                } else {
                    print("🔴 Error: University not found in data")
                }
            } else {
                print("🔴 Error: No university set in profile")
            }
        }
    }
    
    // フィルターボタンコンポーネント
    struct FilterButton1: View {
        let title: String
        var showArrow: Bool = false
        let action: () -> Void
        
        var body: some View {
            Button(action: action) {
                HStack {
                    Text(title)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .font(.system(size: 14))
                    Spacer()
                    if showArrow {
                        Image(systemName: "chevron.right")
                            .foregroundColor(.white)
                            .font(.system(size: 14))
                    }
                }
                .padding(.horizontal, 12)
                .frame(height: 32)
                .frame(maxWidth: 140)
                .background(Color(red: 0.29, green: 0.29, blue: 0.29))
                .cornerRadius(8)
            }
        }
    }
    
    struct FilterButton2: View {
        let title: String
        var showArrow: Bool = false
        let action: () -> Void
        
        var body: some View {
            Button(action: action) {
                HStack {
                    Text(title)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .font(.system(size: 14))
                    Spacer()
                    if showArrow {
                        Image(systemName: "chevron.right")
                            .foregroundColor(.white)
                            .font(.system(size: 14))
                    }
                }
                .padding(.horizontal, 12)
                .frame(height: 32)
                .frame(maxWidth: .infinity)
                .background(Color(red: 0.29, green: 0.29, blue: 0.29))
                .cornerRadius(8)
            }
        }
    }
    // 学年選択ビュー
    struct GradeSelectorView: View {
        @Environment(\.presentationMode) var presentationMode
        @Binding var selectedGrade: String?
        let grades = ["1年生", "2年生", "3年生", "4年生"]
        
        var body: some View {
            NavigationView {
                ZStack {
                    Color(red: 0.96, green: 0.96, blue: 0.96)
                        .ignoresSafeArea()
                    
                    VStack {
                        VStack(spacing: 0) {
                            // すべての学年ボタン
                            Button(action: {
                                selectedGrade = nil
                                presentationMode.wrappedValue.dismiss()
                            }) {
                                HStack {
                                    Text("すべての学年")
                                        .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                                    Spacer()
                                    if selectedGrade == nil {
                                        Image(systemName: "checkmark")
                                            .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                                    }
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 12)
                                .background(Color.white)
                            }
                            
                            Divider()
                            
                            // 学年リスト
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
                        Text("学年を選択")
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
    
    // 学部選択view
    struct FacultySelectorView: View {
        @Environment(\.presentationMode) var presentationMode
        @Binding var selectedFaculty: String?
        let faculties: [Faculty]
        
        var body: some View {
            NavigationView {
                ZStack {
                    Color(red: 0.96, green: 0.96, blue: 0.96)
                        .ignoresSafeArea()
                    
                    VStack {
                        VStack(spacing: 0) {
                            // すべての学部ボタン
                            Button(action: {
                                selectedFaculty = nil
                                presentationMode.wrappedValue.dismiss()
                            }) {
                                HStack {
                                    Text("すべての学部")
                                        .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                                    Spacer()
                                    if selectedFaculty == nil {
                                        Image(systemName: "checkmark")
                                            .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                                    }
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 12)
                                .background(Color.white)
                            }
                            
                            Divider()
                            
                            // 学部リスト
                            ForEach(faculties) { faculty in
                                Button(action: {
                                    selectedFaculty = faculty.name
                                    presentationMode.wrappedValue.dismiss()
                                }) {
                                    HStack {
                                        Text(faculty.name)
                                            .foregroundColor(Color(red: 0.33, green: 0.64, blue: 0.79))
                                        Spacer()
                                        if faculty.name == selectedFaculty {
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
}
