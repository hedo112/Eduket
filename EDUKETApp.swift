import SwiftUI

@main
struct EduketApp: App {
    @StateObject private var userSettings = UserSettings.shared
    @AppStorage("isLoggedIn") private var isLoggedIn: Bool = false
    @State private var showingSplash = true
    @StateObject private var productStateManager = ProductStateManager.shared
    
    init() {
        #if DEBUG
        UserDefaults.standard.set(false, forKey: "isLoggedIn")
       UserDefaults.standard.set(0, forKey: "selectedTab")
        print("Initializing EduketApp")
        print("UserSettings.shared: \(UserSettings.shared)")
        #endif
        
        let appearance = UITabBarAppearance()
        appearance.backgroundColor = UIColor.white
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView(isLoggedIn: $isLoggedIn, showingSplash: $showingSplash)
                .environmentObject(userSettings)
                .environmentObject(productStateManager)
        }
    }
}

struct SplashScreen: View {
    @Binding var isShowing: Bool
    @State private var imageVisible = false
    
    var body: some View {
        ZStack {
            Color.white
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                VStack(spacing: 25) {
                    Rectangle()
                        .foregroundColor(.clear)
                        .frame(width: UIScreen.main.bounds.width * 0.6, height: UIScreen.main.bounds.width * 0.6)
                        .background(
                            Image("logo_top")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .opacity(imageVisible ? 1 : 0)
                        )
                    HStack(alignment: .bottom, spacing: 4.5) {
                       
                    }
                    .frame(height: 88)
                }
                .frame(maxWidth: .infinity, minHeight: 302, maxHeight: 302)
            }
            .padding(EdgeInsets(top: 100, leading: 16, bottom: 34, trailing: 16))
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.5)) {
                imageVisible = true
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                withAnimation(.easeOut(duration: 0.5)) {
                    isShowing = false
                }
            }
        }
    }
}


struct ContentView: View {
    @Binding var isLoggedIn: Bool
    @Binding var showingSplash: Bool
    @EnvironmentObject private var userSettings: UserSettings
    @EnvironmentObject private var productStateManager: ProductStateManager
    
    var body: some View {
        ZStack {
            Group {
                if isLoggedIn {
                    MainTabView()
                } else {
                    NavigationView {
                        NextView()
                            .environmentObject(userSettings)
                            .environmentObject(productStateManager)
                    }
                }
            }
            .opacity(showingSplash ? 0 : 1)
            
            if showingSplash {
                SplashScreen(isShowing: $showingSplash)
                    .transition(.opacity)
            }
        }
    }
}

struct MainTabView: View {
    @StateObject private var viewModel = MainTabViewModel()
    @State private var initialOpacity: Double = 0
    @EnvironmentObject private var userSettings: UserSettings
    @EnvironmentObject private var productStateManager: ProductStateManager
    
    var body: some View {
        TabView(selection: $viewModel.selectedTab) {
           
            NavigationView {
                ChatRoomListView(isVisible: viewModel.selectedTab == 1, selectedTab: $viewModel.selectedTab)
                    .environmentObject(userSettings)
                    .environmentObject(productStateManager)
            }
            .tag(1)
            .tabItem {
                Label("メッセージ", systemImage: "bubble")
            }
            
           
            EnhancedSaleView(isVisible: viewModel.selectedTab == 2)
                .environmentObject(userSettings)
                .environmentObject(productStateManager)
                .tag(2)
                .tabItem {
                    Label("出品", systemImage: "camera")
                }
            
            HomeView(isVisible: viewModel.selectedTab == 0)
                .environmentObject(userSettings)
                .tag(0)
                .tabItem {
                    Label("ホーム", systemImage: "house")
                }
            
            NewsView(isVisible: viewModel.selectedTab == 3)
                .environmentObject(userSettings)
                .environmentObject(productStateManager)
                .tag(3)
                .tabItem {
                    Label("お知らせ", systemImage: "bell")
                }
            
            MypageView(isVisible: viewModel.selectedTab == 4)
                .environmentObject(userSettings)
                .environmentObject(productStateManager)
                .tag(4)
                .tabItem {
                    Label("マイページ", systemImage: "person")
                }
        }
        .onAppear {
            setupTabBarAppearance()
            animateInitialAppearance()
        }
    }
    
    private func setupTabBarAppearance() {
        let appearance = UITabBarAppearance()
        appearance.stackedLayoutAppearance.selected.iconColor = UIColor(Color(red: 0.42, green: 0.73, blue: 0.40))
        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [
            .foregroundColor: UIColor(Color(red: 0.42, green: 0.73, blue: 0.40))
        ]
        
        UITabBar.appearance().standardAppearance = appearance
        if #available(iOS 15.0, *) {
            UITabBar.appearance().scrollEdgeAppearance = appearance
        }
    }
    
    private func animateInitialAppearance() {
        withAnimation(.easeInOut(duration: 0.5)) {
            initialOpacity = 1
        }
    }
}
    
   
final class MainTabViewModel: ObservableObject {
    @Published var selectedTab: Int {
        didSet {
            // 0-4の範囲内に収める
            if selectedTab < 0 || selectedTab > 4 {
                selectedTab = 0
            }
            UserDefaults.standard.set(selectedTab, forKey: "selectedTab")
        }
    }
    
    init() {
        // UserDefaultsから値を読み込む時も範囲チェック
        let savedTab = UserDefaults.standard.integer(forKey: "selectedTab")
        self.selectedTab = (0...4).contains(savedTab) ? savedTab : 0
    }
}


struct LazyView<Content: View>: View {
    let build: () -> Content
    
    init(_ build: @autoclosure @escaping () -> Content) {
        self.build = build
    }
    
    var body: some View {
        build()
    }
}

private struct KeyboardHeightKey: EnvironmentKey {
    static var defaultValue: CGFloat = 0
}

extension EnvironmentValues {
    var keyboardHeight: CGFloat {
        get { self[KeyboardHeightKey.self] }
        set { self[KeyboardHeightKey.self] = newValue }
    }
}

struct TransitionModifier: ViewModifier {
    let isVisible: Bool
    @State private var opacity: Double = 0
    
    func body(content: Content) -> some View {
        content
            .opacity(isVisible ? opacity : 0)
            .onChange(of: isVisible) { newValue in
                if newValue {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        opacity = 1
                    }
                } else {
                    opacity = 0
                }
            }
            .onAppear {
                if isVisible {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        opacity = 1
                    }
                }
            }
    }
}

extension View {
    func smoothTransition() -> some View {
        self
            .transition(.opacity)
            .animation(.easeInOut(duration: 0.3))
    }
}
