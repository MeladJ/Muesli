import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    @State private var searchText = ""
    
    var body: some View {
        NavigationSplitView {
            // Sidebar
            List {
                Section("Navigation") {
                    Label("Home", systemImage: "house")
                        .tag(0)
                        .onTapGesture {
                            selectedTab = 0
                        }
                    Label("Documents", systemImage: "doc")
                        .tag(1)
                        .onTapGesture {
                            selectedTab = 1
                        }
                    Label("Settings", systemImage: "gear")
                        .tag(2)
                        .onTapGesture {
                            selectedTab = 2
                        }
                }
            }
            .listStyle(SidebarListStyle())
            .navigationSplitViewColumnWidth(min: 200, ideal: 250)
        } content: {
            // Main content area
            VStack {
                switch selectedTab {
                case 0:
                    HomeView()
                case 1:
                    DocumentsView()
                case 2:
                    SettingsView()
                default:
                    HomeView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        } detail: {
            // Detail view (for future use)
            Text("Select an item to view details")
                .foregroundColor(.secondary)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .searchable(text: $searchText, placement: .toolbar)
    }
}

struct HomeView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "house.fill")
                .font(.system(size: 64))
                .foregroundColor(.accentColor)
            
            Text("Welcome to MuesliApp")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Your native macOS application is ready to go!")
                .font(.title3)
                .foregroundColor(.secondary)
            
            HStack(spacing: 15) {
                Button("Get Started") {
                    // Add action
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                
                Button("Learn More") {
                    // Add action
                }
                .buttonStyle(.bordered)
                .controlSize(.large)
            }
            .padding(.top)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct DocumentsView: View {
    var body: some View {
        VStack {
            Text("Documents")
                .font(.largeTitle)
                .padding()
            
            Text("Your documents will appear here")
                .foregroundColor(.secondary)
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct SettingsView: View {
    @AppStorage("darkMode") private var darkMode = false
    @AppStorage("showNotifications") private var showNotifications = true
    
    var body: some View {
        Form {
            Section("Appearance") {
                Toggle("Dark Mode", isOn: $darkMode)
                    .toggleStyle(.switch)
            }
            
            Section("Notifications") {
                Toggle("Show Notifications", isOn: $showNotifications)
                    .toggleStyle(.switch)
            }
            
            Section("About") {
                HStack {
                    Text("Version")
                    Spacer()
                    Text("1.0.0")
                        .foregroundColor(.secondary)
                }
                
                HStack {
                    Text("Build")
                    Spacer()
                    Text("1")
                        .foregroundColor(.secondary)
                }
            }
        }
        .formStyle(.grouped)
        .frame(maxWidth: 600)
        .padding()
    }
}

// Preview is only available in Xcode
#if DEBUG && canImport(SwiftUI) && canImport(PreviewProvider)
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
#endif
