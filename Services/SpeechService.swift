import Foundation
import AVFoundation

class SpeechService {
    static let shared = SpeechService()
    private var synthesizer = AVSpeechSynthesizer()
    
    func speak(text: String, language: String, rate: Float = 0.75) {
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: language)
        utterance.rate = rate // Defaulting to "Turtle Mode" (slow playback) as requested
        synthesizer.speak(utterance)
    }
    
    func stopSpeaking() {
        synthesizer.stopSpeaking(at: .immediate)
    }
}
