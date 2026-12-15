import SwiftUI

struct TactileButton: View {
    let title: String
    let action: () -> Void
    let color: Color
    let lipColor: Color
    
    @State private var isPressed = false
    private let feedback = UIImpactFeedbackGenerator(style: .medium)
    
    var body: some View {
        Button(action: {
            isPressed.toggle()
            feedback.impactOccurred()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                isPressed.toggle()
                action()
            }
        }) {
            VStack(spacing: 0) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.vertical, 16)
                    .padding(.horizontal, 24)
                
                // The "3D Lip" - compresses when pressed
                Rectangle()
                    .fill(lipColor)
                    .frame(height: isPressed ? 1 : 4)
            }
            .background(color)
            .cornerRadius(16)
            .offset(y: isPressed ? 3 : 0)
            .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 2)
        }
    }
}

struct TactileTile: View {
    let text: String
    let isSelected: Bool
    let color: Color
    let lipColor: Color
    
    @State private var isPressed = false
    private let feedback = UIImpactFeedbackGenerator(style: .medium)
    
    var body: some View {
        Button(action: {
            isPressed.toggle()
            feedback.impactOccurred()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                isPressed.toggle()
            }
        }) {
            VStack(spacing: 0) {
                Text(text)
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.vertical, 12)
                    .padding(.horizontal, 16)
                
                Rectangle()
                    .fill(lipColor)
                    .frame(height: isPressed ? 1 : 4)
            }
            .background(isSelected ? color : Color.gray.opacity(0.3))
            .cornerRadius(12)
            .offset(y: isPressed ? 3 : 0)
        }
    }
}
