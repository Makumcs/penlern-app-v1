import SwiftUI

struct PenlernColors {
    static let canvasLight = Color(hex: "FAF8F5")
    static let canvasDark = Color(hex: "14171A")
    
    // Primary Accents (Olive / Mediterranean Emerald)
    static let primaryAccent = Color(hex: "2E8B57")
    static let primaryLip = Color(hex: "1E603B")
    
    // Secondary Accents (Aegean Cobalt)
    static let secondaryAccent = Color(hex: "1D6FA5")
    static let secondaryLip = Color(hex: "124B73")
    
    // Highlight / Streak Gold
    static let goldAccent = Color(hex: "F59E0B")
    static let goldLip = Color(hex: "B45309")
    
    // Error / Mistake Coral
    static let errorCoral = Color(hex: "E11D48")
    static let errorLip = Color(hex: "9F1239")
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var intHex = 0
        Scanner(string: hex).scanHexInt64(&intHex)
        let r, g, b: UInt64
        if hex.count == 6 {
            r = (intHex & 0xFF0000) >> 16
            g = (intHex & 0x00FF00) >> 8
            b = intHex & 0x0000FF
        } else {
            r = 255
            g = 255
            b = 255
        }
        self.init(red: Double(r) / 255, green: Double(g) / 255, blue: Double(b) / 255)
    }
}

struct PenlernTheme {
    static let fontHeader = Font.system(.title, design: .rounded).bold()
    static let fontBody = Font.system(.body, design: .rounded)
    static let greekFont = Font.system(size: 20, weight: .medium, design: .default) // For diacritics
}
