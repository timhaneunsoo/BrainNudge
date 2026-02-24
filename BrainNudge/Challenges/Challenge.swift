import Foundation

struct Challenge: Identifiable, Codable {
    let id: String
    let prompt: String
    let options: [String]   // exactly 3 for A/B/C
    let correctIndex: Int   // 0, 1, or 2
    let kind: ChallengeKind

    enum ChallengeKind: String, Codable {
        case math
        case pattern
        case oddOneOut
        case riddleEasy
    }

    var notificationBody: String {
        // Keep it short so it displays well in notification expanded view.
        // We put the choices in the body and keep the buttons as A/B/C only.
        let a = options.indices.contains(0) ? options[0] : ""
        let b = options.indices.contains(1) ? options[1] : ""
        let c = options.indices.contains(2) ? options[2] : ""
        return """
\(prompt)
A) \(a)   B) \(b)   C) \(c)
"""
    }
}
