import SwiftUI

struct DialogueRoleplayView: View {
    @State private var messages: [ChatMessage] = [
        ChatMessage(text: "Γεια σας! Πώς μπορώ να σας βοηθήσω;", sender: .character),
        ChatMessage(text: "I'd like to order a coffee, please.", sender: .user)
    ]
    @State private var inputText: String = ""
    
    var body: some View {
        VStack {
            ScrollView {
                ForEach(messages) { msg in
                    ChatBubble(message: msg.text, isUser: msg.sender == .user)
                        .padding(.horizontal)
                }
            }
            
            HStack {
                TextField("Type your response...", text: $inputText)
                    .textFieldStyle(.roundedBorder)
                    .padding()
                
                Button(action: sendMessage) {
                    Image(systemName: "paperplane.fill")
                        .font(.title)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
            }
            .padding()
        }
    }
    
    func sendMessage() {
        guard !inputText.isEmpty else { return }
        messages.append(ChatMessage(text: inputText, sender: .user))
        // Simulate character response
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            messages.append(ChatMessage(text: "Πολύ καλό! (Very good!)", sender: .character))
        }
        inputText = ""
    }
}

enum ChatMessageSender {
    case user, character
}

struct ChatMessage: Identifiable {
    let id = UUID()
    let text: String
    let sender: ChatMessageSender
}

struct ChatBubble: View {
    let message: String
    let isUser: Bool
    
    var body: some View {
        HStack {
            if isUser { Spacer() }
            Text(message)
                .padding()
                .background(isUser ? Color.blue : Color.gray.opacity(0.2))
                .foregroundColor(.white)
                .cornerRadius(18)
                .padding(.horizontal, 4)
                .padding(.vertical, 5)
            if !isUser { Spacer() }
        }
    }
}
