import SwiftUI

struct ContentView: View {
    @State private var statusText: String = "Ready."
    @State private var stats = LocalStore.loadStats()

    var body: some View {
        NavigationView {
            List {
                Section("Actions") {
                    Button("Enable Notifications") {
                        NotificationManager.requestAuthorization { ok, err in
                            DispatchQueue.main.async {
                                if let err = err {
                                    statusText = "Error: \(err.localizedDescription)"
                                } else {
                                    statusText = ok ? "Notifications enabled." : "Notifications not allowed."
                                }
                            }
                        }
                    }

                    Button("Send Test Challenge (in 5s)") {
                        let challenge = ChallengeGenerator.nextChallenge()
                        ChallengeScheduler.schedule(
                            challenge: challenge,
                            secondsFromNow: 5
                        ) { err in
                            DispatchQueue.main.async {
                                if let err = err {
                                    statusText = "Schedule error: \(err.localizedDescription)"
                                } else {
                                    statusText = "Scheduled: \(challenge.id)"
                                }
                            }
                        }
                    }
                }

                Section("Stats") {
                    HStack {
                        Text("Attempts")
                        Spacer()
                        Text("\(stats.attempts)")
                            .monospacedDigit()
                    }
                    HStack {
                        Text("Correct")
                        Spacer()
                        Text("\(stats.correct)")
                            .monospacedDigit()
                    }
                    HStack {
                        Text("Wrong")
                        Spacer()
                        Text("\(stats.wrong)")
                            .monospacedDigit()
                    }
                    Button("Refresh Stats") {
                        stats = LocalStore.loadStats()
                        statusText = "Stats refreshed."
                    }
                    Button("Reset Stats") {
                        LocalStore.resetStats()
                        stats = LocalStore.loadStats()
                        statusText = "Stats reset."
                    }
                }

                Section("Status") {
                    Text(statusText)
                        .font(.footnote)
                        .foregroundColor(.secondary)
                }

                Section("Next steps") {
                    NavigationLink("Settings (placeholder)") { SettingsView() }
                }
            }
            .navigationTitle("BrainNudge")
        }
    }
}

#Preview {
    ContentView()
}
