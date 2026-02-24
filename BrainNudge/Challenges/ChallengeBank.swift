import Foundation

enum ChallengeBank {
    // Keep these easy and fair (no “gotcha” riddles) to prevent rage-dismiss.
    static let all: [Challenge] = [
        // Math
        Challenge(id: "math_001", prompt: "8 + 7 = ?", options: ["14", "15", "16"], correctIndex: 1, kind: .math),
        Challenge(id: "math_002", prompt: "12 − 5 = ?", options: ["6", "7", "8"], correctIndex: 1, kind: .math),
        Challenge(id: "math_003", prompt: "3 × 4 = ?", options: ["12", "14", "16"], correctIndex: 0, kind: .math),
        Challenge(id: "math_004", prompt: "9 + 6 = ?", options: ["14", "15", "16"], correctIndex: 1, kind: .math),
        Challenge(id: "math_005", prompt: "20 − 9 = ?", options: ["10", "11", "12"], correctIndex: 1, kind: .math),

        // Pattern
        Challenge(id: "pat_001", prompt: "Next: 2, 4, 8, 16, ?", options: ["18", "24", "32"], correctIndex: 2, kind: .pattern),
        Challenge(id: "pat_002", prompt: "Next: 3, 6, 9, 12, ?", options: ["13", "15", "18"], correctIndex: 1, kind: .pattern),
        Challenge(id: "pat_003", prompt: "Next: 1, 1, 2, 3, 5, ?", options: ["6", "8", "9"], correctIndex: 1, kind: .pattern),

        // Odd one out
        Challenge(id: "odd_001", prompt: "Odd one out:", options: ["Apple", "Banana", "Carrot"], correctIndex: 2, kind: .oddOneOut),
        Challenge(id: "odd_002", prompt: "Odd one out:", options: ["Circle", "Square", "Blue"], correctIndex: 2, kind: .oddOneOut),
        Challenge(id: "odd_003", prompt: "Odd one out:", options: ["Running", "Swimming", "Chair"], correctIndex: 2, kind: .oddOneOut),

        // Easy riddle (keep it friendly)
        Challenge(id: "rid_001", prompt: "Has hands but can’t clap:", options: ["Clock", "Tree", "Shoe"], correctIndex: 0, kind: .riddleEasy),
        Challenge(id: "rid_002", prompt: "Goes up but never comes down:", options: ["Age", "Rain", "Smoke"], correctIndex: 0, kind: .riddleEasy),
    ]
}
