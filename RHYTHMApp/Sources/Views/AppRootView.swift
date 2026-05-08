import SwiftUI

struct AppRootView: View {
    @State private var selectedTab: AppTab = .dashboard

    var body: some View {
        TabView(selection: $selectedTab) {
            DashboardView()
                .tabItem { Label("Today", systemImage: "sun.max") }
                .tag(AppTab.dashboard)

            ActivityLogView()
                .tabItem { Label("Log", systemImage: "list.bullet.rectangle") }
                .tag(AppTab.log)

            RecordView()
                .tabItem { Label("Session", systemImage: "record.circle") }
                .tag(AppTab.record)

            CommunityView()
                .tabItem { Label("Club", systemImage: "person.3") }
                .tag(AppTab.community)
        }
        .tint(RhythmTheme.orange)
    }
}

private enum AppTab {
    case dashboard
    case log
    case record
    case community
}

#Preview {
    AppRootView()
}
