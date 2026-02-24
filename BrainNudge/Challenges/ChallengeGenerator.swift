import Foundation

enum ChallengeGenerator {
    static func nextChallenge() -> Challenge {
        let stats = LocalStore.loadStats()
        let used = Set(stats.recentQuestionIds)

        // Prefer unused challenges; fall back to any.
        let unused = ChallengeBank.all.filter { !used.contains($0.id) }
        let pickFrom = unused.isEmpty ? ChallengeBank.all : unused

        let chosen = pickFrom.randomElement() ?? ChallengeBank.all[0]
        LocalStore.recordSeenQuestionId(chosen.id)
        return chosen
    }
}
