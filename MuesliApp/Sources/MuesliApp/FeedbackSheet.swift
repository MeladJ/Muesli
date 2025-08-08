import SwiftUI

struct FeedbackSheet: View {
    @ObservedObject var store: FeedbackStore
    @Environment(\.dismiss) private var dismiss
    @State private var message = ""
    @State private var email = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Send Feedback").font(.title2).fontWeight(.semibold)
            Text("Tell us what works well or what needs improvement.").foregroundColor(.secondary)
            TextEditor(text: $message).frame(minHeight: 160).overlay(RoundedRectangle(cornerRadius: 8).stroke(.quaternary))
            TextField("Email (optional)", text: $email)
            HStack {
                Spacer()
                Button("Cancel") { dismiss() }
                Button("Send") {
                    store.add(message: message.trimmingCharacters(in: .whitespacesAndNewlines), email: email.isEmpty ? nil : email)
                    dismiss()
                }
                .disabled(message.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                .buttonStyle(.borderedProminent)
            }
        }
        .padding()
        .frame(width: 520)
    }
}