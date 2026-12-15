import SwiftUI
import SwiftData

@main
struct PenlernApp: App {
    var body: some Scene {
        WindowGroup {
            MainTabView()
        }
    }
}

// Main Tab View with custom styling
struct MainTabView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $selectedTab) {
                LearnPathView()
                    .tabItem {
                        Label("Learn", systemImage: "map")
                    }
                    .tag(0)
                
                AlphabetLabView()
                    .tabItem {
                        Label("Alphabet", systemImage: "abc")
                    }
                    .tag(1)
                
                PracticeHubView()
                    .tabItem {
                        Label("Practice", systemImage: "dumbbell")
                    }
                    .tag(2)
                
                ProfileStatsView()
                    .tabItem {
                        Label("Profile", systemImage: "person.circle")
                    }
                    .tag(3)
            }
            .accentColor(.green) // Primary Accent (Olive / Mediterranean Emerald)
            
            // Custom Floating Tab Bar Overlay could go here if needed, 
            // but standard tab bar with accent color is a solid production start.
        }
    }
}

struct LearnPathView: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 50) {
                    // Language Switcher Pill
                    HStack {
                        Text("🇬🇷 Greek")
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(20)
                        
                        Text("↔")
                        
                        Text("🇬🇧 English")
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.gray.opacity(0.3))
                            .foregroundColor(.black)
                            .cornerRadius(20)
                    }
                    .padding()
                    
                    Text("Your Journey")
                        .font(.largeTitle)
                        .bold()
                    
                    // Serpentine Path Placeholder
                    VStack(spacing: 40) {
                        ForEach(1...5, id: \.self) { i in
                            HStack {
                                if i % 2 == 0 { Spacer() }
                                
                                VStack {
                                    Image(systemName: "gift.fill")
                                        .resizable()
                                        .frame(width: 60, height: 60)
                                        .foregroundColor(.orange)
                                    Text("Unit \(i)")
                                        .bold()
                                }
                                
                                if i % 2 != 0 { Spacer() }
                            }
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Learn")
        }
    }
}

struct PracticeHubView: View {
    var body: some View {
        NavigationView {
            List {
                Section("Quick Practice") {
                    NavigationLink("Mistake Vault", destination: Text("Vault Content"))
                    NavigationLink("60s Speed Blitz", destination: SpeedBlitzView())
                }
                
                Section("Tools") {
                    NavigationLink("Grammar X-Ray Glossary", destination: Text("Glossary Content"))
                    NavigationLink("Custom Phrase Deck", destination: Text("Custom Deck Content"))
                }
            }
            .navigationTitle("Practice Hub")
        }
    }
}

struct ProfileStatsView: View {
    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                Text("Your Progress")
                    .font(.title)
                    .bold()
                
                Chart {
                    BarMark(x: .value("Day", "Mon"), y: .value("XP", 120))
                    BarMark(x: .value("Day", "Tue"), y: .value("XP", 150))
                    BarMark(x: .value("Day", "Wed"), y: .value("XP", 80))
                    BarMark(x: .value("Day", "Thu"), y: .value("XP", 200))
                }
                .frame(height: 300)
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(20)
                
                Text("Weekly XP")
                    .font(.headline)
                
                Spacer()
            }
            .navigationTitle("Profile & Stats")
        }
    }
}
