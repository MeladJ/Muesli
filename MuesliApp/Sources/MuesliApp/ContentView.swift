import SwiftUI

final class Debouncer {
    private let delay: TimeInterval
    private var work: DispatchWorkItem?
    init(delay: TimeInterval) { self.delay = delay }
    func schedule(_ block: @escaping () -> Void) {
        work?.cancel()
        let item = DispatchWorkItem(block: block)
        work = item
        DispatchQueue.main.asyncAfter(deadline: .now() + delay, execute: item)
    }
}

struct ContentView: View {
    @StateObject private var store = NoteStore()
    @State private var selected: Note?
    @State private var draft = ""
    @State private var searchText = ""
    @State private var showPreview = false
    @State private var renaming: Note?
    @State private var tempTitle = ""
    @State private var showFeedback = false
    @StateObject private var feedbackStore = FeedbackStore()
    private let debouncer = Debouncer(delay: 0.4)

    var filteredNotes: [Note] {
        let q = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        if q.isEmpty { return store.notes }
        return store.notes.filter { $0.title.localizedCaseInsensitiveContains(q) || $0.content.localizedCaseInsensitiveContains(q) }
    }

    var body: some View {
        NavigationSplitView {
            List(selection: $selected) {
                Section("Notes") {
                    ForEach(filteredNotes) { note in
                        HStack {
                            if renaming?.id == note.id {
                                TextField("Title", text: $tempTitle, onCommit: commitRename)
                                    .textFieldStyle(.roundedBorder)
                                    .frame(maxWidth: .infinity)
                            } else {
                                Text(note.title)
                                    .fontWeight(note.id == selected?.id ? .semibold : .regular)
                            }
                        }
                        .tag(note)
                        .contextMenu {
                            Button("Rename") { beginRename(note) }
                            Button("Delete", role: .destructive) { delete(note) }
                        }
                    }
                }
            }
            .listStyle(.sidebar)
            .toolbar {
                ToolbarItem(placement: .navigation) {
                    Button { showFeedback = true } label: { Label("Feedback", systemImage: "bubble.left") }
                }
                ToolbarItemGroup {
                    Button {
                        let n = store.createNote()
                        selected = n
                        draft = n.content
                        renaming = n
                        tempTitle = n.title
                    } label: { Label("New", systemImage: "plus") }
                    Button {
                        if let s = selected { delete(s) }
                    } label: { Label("Delete", systemImage: "trash") }
                    .disabled(selected == nil)
                    Button { if let s = selected { beginRename(s) } } label: { Label("Rename", systemImage: "pencil") }
                    .disabled(selected == nil)
                }
            }
            .navigationSplitViewColumnWidth(min: 220, ideal: 260)
        } content: {
            VStack(spacing: 0) {
                HStack {
                    Text(selected?.title ?? "No Selection")
                        .font(.title2)
                        .fontWeight(.semibold)
                    Spacer()
                    Toggle(isOn: $showPreview) { Text("Preview") }
                        .toggleStyle(.switch)
                        .help("Toggle Markdown preview")
                        .disabled(selected == nil)
                }
                .padding([.top, .horizontal])
                Divider()
                if let _ = selected {
                    if showPreview {
                        ScrollView {
                            if let attr = try? AttributedString(markdown: draft) {
                                Text(attr)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding()
                            } else {
                                Text(draft)
                                    .monospaced()
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding()
                            }
                        }
                    } else {
                        TextEditor(text: $draft)
                            .font(.body)
                            .padding()
                            .onChange(of: draft) { newValue in
                                guard let s = selected else { return }
                                debouncer.schedule { store.updateContent(for: s, content: newValue) }
                            }
                    }
                } else {
                    VStack {
                        Image(systemName: "note.text")
                            .font(.system(size: 64))
                            .foregroundColor(.accentColor)
                        Text("Select or create a note")
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .onChange(of: selected) { newValue in
                if let s = newValue { draft = s.content }
            }
        } detail: {
            EmptyView()
        }
        .searchable(text: $searchText, placement: .toolbar)
        .onAppear { if selected == nil { selected = store.notes.first; draft = selected?.content ?? "" } }
        .sheet(isPresented: $showFeedback) { FeedbackSheet(store: feedbackStore) }
    }

    private func beginRename(_ note: Note) {
        renaming = note
        tempTitle = note.title
    }

    private func commitRename() {
        guard let n = renaming else { return }
        let updated = store.rename(n, to: tempTitle)
        selected = updated
        renaming = nil
    }

    private func delete(_ note: Note) {
        store.delete(note)
        if selected?.id == note.id {
            selected = store.notes.first
            draft = selected?.content ?? ""
        }
    }
}

struct SettingsView: View {
    @AppStorage("darkMode") private var darkMode = false
    @AppStorage("showNotifications") private var showNotifications = true
    var body: some View {
        Form {
            Section("Appearance") {
                Toggle("Dark Mode", isOn: $darkMode)
            }
            Section("Notifications") {
                Toggle("Show Notifications", isOn: $showNotifications)
            }
        }
        .padding()
        .frame(maxWidth: 600)
    }
}
