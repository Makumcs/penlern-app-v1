import Foundation
import SwiftData

@Model
final class Word {
    var id: UUID
    var greekText: String
    var englishTranslation: String
    var audioUrl: String?
    var masteryLevel: MasteryLevel // New, Learning, Familiar, Mastered
    var nextReviewDate: Date?
    var easeFactor: Double // For FSRS-like logic
    var interval: Int // Number of days until next review
    
    @Relationship(deleteRule: .cascade) 
    var mistakeHistory: [MistakeVaultItem] = []

    init(greekText: String, englishTranslation: String, masteryLevel: MasteryLevel = .new, easeFactor: Double = 2.5, interval: Int = 0) {
        self.id = UUID()
        self.greekText = greekText
        self.englishTranslation = englishTranslation
        self.masteryLevel = masteryLevel
        self.easeFactor = easeFactor
        self.interval = interval
    }
}

enum MasteryLevel: String, Codable {
    case new = "New"
    case learning = "Learning"
    case familiar = "Familiar"
    case mastered = "Mastered"
}

@Model
final class MistakeVaultItem {
    var id: UUID
    var wordId: UUID
    var timestamp: Date
    var count: Int // Number of times missed in a row
    
    init(wordId: UUID, count: Int = 1) {
        self.id = UUID()
        self.wordId = wordId
        self.timestamp = Date()
        self.count = count
    }
}

@Model
final class Lesson {
    var id: UUID
    var title: String
    var unitId: UUID
    var orderIndex: Int
    var words: [Word] = []
    
    init(title: String, unitId: UUID, orderIndex: Int) {
        self.id = UUID()
        self.title = title
        self.unitId = unitId
        self.orderIndex = orderIndex
    }
}

@Model
final class Unit {
    var id: UUID
    var title: String
    var description: String
    @Relationship(deleteRule: .cascade, inverse: \Lesson.unitId) 
    var lessons: [Lesson] = []
    
    init(title: String, description: String) {
        self.id = UUID()
        self.title = title
        self.description = description
    }
}

@Model
final class UserProgress {
    var totalXP: Int
    var currentStreak: Int
    var flowMultiplier: Double
    var lastPracticeDate: Date?
    
    init(totalXP: Int = 0, currentStreak: Int = 0, flowMultiplier: Double = 1.0) {
        self.totalXP = totalXP
        self.currentStreak = currentStreak
        self.flowMultiplier = flowMultiplier
        self.lastPracticeDate = Date()
    }
}
