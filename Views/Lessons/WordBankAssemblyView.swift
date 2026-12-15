import SwiftUI
import Penlern_Resources // Assuming a local module or just using relative paths

struct WordBankAssemblyView: View {
    @State private var selectedWords: [Word] = []
    var lesson: Lesson
    
    var body: some View {
        VStack(spacing: 40) {
            Text("Translate the sentence")
                .font(.title2)
                .bold()
            
            // Sentence Construction Area
            HStack(spacing: 10) {
                ForEach(selectedWords, id: \.id) { word in
                    TactileTile(text: word.greekText, isSelected: true, color: .blue, lipColor: .black)
                        .onTapGesture {
                            if let index = selectedWords.firstIndex(where: { $0.id == word.id }) {
                                selectedWords.remove(at: index)
                            }
                        }
                }
            }
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(20)
            
            // Word Bank
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 15) {
                    ForEach(lesson.words) { word in
                        TactileTile(text: word.englishTranslation, isSelected: false, color: .green, lipColor: .black)
                            .onTapGesture {
                                if !selectedWords.contains(where: { $0.id == word.id }) {
                                    selectedWords.append(word)
                                }
                            }
                    }
                }
                .padding()
            }
            
            Button("Check Answer") {
                // Validation logic here
            }
            .font(.headline)
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(16)
        }
        .padding()
    }
}

struct GrammarXRayView: View {
    let word: Word
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Grammar X-Ray")
                .font(.title)
                .bold()
            
            HStack {
                Text(word.greekText)
                    .font(.largeTitle)
                    .bold()
                Spacer()
                Text(word.englishTranslation)
                    .foregroundColor(.secondary)
            }
            
            VStack(alignment: .leading, spacing: 10) {
                Text("Lemma: \(word.greekText)") // Placeholder for actual lemma logic
                Text("Part of Speech: Noun")
                Text("Gender: Masculine")
                Text("Case: Nominative")
                Divider()
                Text("Literal Meaning:\n\(word.englishTranslation)")
                    .font(.body)
            }
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(12)
            
            Button("Close") {
                dismiss()
            }
            .padding()
        }
        .presentationDetents([.medium]) // Bottom sheet style
    }
}
