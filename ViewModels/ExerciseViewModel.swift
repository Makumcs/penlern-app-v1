import Foundation
import SwiftData
import SwiftUI

@Observable
class ExerciseViewModel {
    var currentLesson: Lesson?
    var currentWordIndex = 0
    var flowMultiplier: Double = 1.0
    var totalXP: Int = 0
    var mistakeVault: [MistakeVaultItem] = []
    
    // Flow State Logic
    func handleCorrectAnswer() {
        flowMultiplier += 0.5
        if flowMultiplier > 3.0 { flowMultiplier = 3.0 } // Fever Mode cap
        totalXP += Int(10 * flowMultiplier)
    }
    
    func handleMistake() {
        flowMultiplier = 1.0
        // Add to mistake vault logic...
    }
    
    var currentWord: Word? {
        guard let lesson = currentLesson, currentWordIndex < lesson.words.count else { return nil }
        return lesson.words[currentWordIndex]
    }
}
