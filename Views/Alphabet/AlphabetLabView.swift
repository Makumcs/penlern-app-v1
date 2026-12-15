import SwiftUI
import PencilKit

struct AlphabetLabView: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 30) {
                    Text("Greek Script Mastery")
                        .font(.largeTitle)
                        .bold()
                        .padding(.top)
                    
                    // Alphabet Matrix Placeholder
                    VStack(spacing: 20) {
                        ForEach([
                            ("Α", "alpha"), ("Β", "beta"), ("Γ", "gamma"),
                            ("Δ", "delta"), ("Θ", "theta"), ("Ξ", "xi")
                        ], id: \.0) { letter, name in
                            HStack {
                                Text(letter)
                                    .font(.system(size: 40, weight: .bold))
                                Text(name)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            .padding()
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(12)
                        }
                    }
                    .padding()
                    
                    Divider().padding()
                    
                    Text("Stroke-Order Tracing")
                        .font(.title)
                        .bold()
                    
                    // Drawing Canvas Placeholder
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.gray.opacity(0.1))
                        .frame(height: 300)
                        .overlay(
                            Text("Trace the letter here")
                                .foregroundColor(.secondary)
                        )
                        .padding()
                    
                    Button(action: {}) {
                        Text("Check Accuracy")
                            .font(.headline)
                            .padding()
                            .background(Color.green)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                }
            }
            .navigationTitle("Alphabet Lab")
        }
    }
}
