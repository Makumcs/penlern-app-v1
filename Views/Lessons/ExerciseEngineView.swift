import SwiftUI
import AVFoundation
import Speech

struct ListeningDictationView: View {
    @State private var currentPhrase = "Πού είναι η στάση;"
    @State private var isPlaying = false
    @State private var playbackSpeed: Float = 0.75
    
    var body: some View {
        VStack(spacing: 40) {
            Text("Listening Dictation")
                .font(.title2)
                .bold()
            
            Text(currentPhrase)
                .font(.system(size: 32, weight: .bold))
                .foregroundColor(.secondary)
            
            HStack(spacing: 20) {
                Button("Play Audio") {
                    isPlaying = true
                    SpeechService.shared.speak(text: currentPhrase, language: "el-GR", rate: playbackSpeed)
                    DispatchQueue.main.asyncAfter(deadline: .now() + 3) { isPlaying = false }
                }
                .buttonStyle(.borderedProminent)
                
                Button("Turtle Mode (0.75x)") {
                    playbackSpeed = 0.75
                }
                .buttonStyle(.bordered)
            }
            
            TextField("Type what you heard...", text: .constant(""))
                .textFieldStyle(.roundedBorder)
                .padding()
                .frame(height: 100)
            
            Button("Submit") {
                // Validation logic
            }
            .buttonStyle(.borderedProminent)
            .tint(.green)
        }
        .padding()
    }
}

struct PronunciationCheckView: View {
    @State private var targetPhrase = "Γεια σας"
    @State private var transcription = ""
    @State private var isRecording = false
    
    var body: some View {
        VStack(spacing: 40) {
            Text("Pronunciation Check")
                .font(.title2)
                .bold()
            
            Text("Say this:")
                .font(.headline)
            
            Text(targetPhrase)
                .font(.system(size: 36, weight: .bold))
                .foregroundColor(.blue)
            
            VStack {
                Text("Transcription:")
                    .font(.caption)
                Text(transcription.isEmpty ? "..." : transcription)
                    .font(.title2)
                    .foregroundColor(.secondary)
            }
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(12)
            
            Button(action: toggleRecording) {
                Image(systemName: isRecording ? "stop.fill" : "mic.fill")
                    .resizable()
                    .frame(width: 64, height: 64)
                    .foregroundColor(isRecording ? .red : .blue)
            }
        }
        .padding()
    }
    
    func toggleRecording() {
        isRecording.toggle()
        if isRecording {
            // Start SFSpeechRecognizer logic here
        } else {
            // Stop and process transcription
        }
    }
}

struct SpeedBlitzView: View {
    @State private var matchedPairs = Set<Int>()
    let pairs = [("Γεια", "Hello"), ("Καλημέρα", "Good Morning"), ("Ευχαριστώ", "Thank you")]
    
    var body: some View {
        VStack(spacing: 30) {
            Text("Speed Blitz")
                .font(.title2)
                .bold()
            
            Text("Match the pairs in 60 seconds!")
                .font(.caption)
            
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                ForEach(0..<pairs.count, id: \.self) { i in
                    TactileTile(text: pairs[i].0, isSelected: matchedPairs.contains(i), color: .blue, lipColor: .black)
                        .onTapGesture {
                            if matchedPairs.contains(i) {
                                matchedPairs.remove(i)
                            } else {
                                matchedPairs.insert(i)
                            }
                        }
                }
            }
            .padding()
            
            Button("Start Blitz") {
                // Start timer and haptics
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}
