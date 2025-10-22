import SwiftUI

struct SettingsView: View {
    @AppStorage("theme") private var theme: String = Theme.system.rawValue
    @AppStorage("fontSize") private var fontSize: Double = 16      // 12...28
    @AppStorage("accentHue") private var accentHue: String = Accent.orange.rawValue  // 0...1

    var body: some View {
        Form {
            Section("Appearance") {
                Picker("Theme", selection: Binding(
                    get: { Theme(rawValue: themeRaw) ?? .system
                    set: { themeRaw = $0.rawValue }
                )) {
                    ForEach(Theme.allCases) { t in
                        Text(t.title).tag(t)
                            
                }
                .pickerStyle(.segmented)
                        
                HStack {
                   Text("Font Size")
                   Slider(value: $fontSize, in: 12...28, step: 1) {
                       Text("Font Size")
                   } minimumValueLabel: {
                       Text("12")
                   } maximumValueLabel: {
                       Text("28")
                   }
                 }
                 .accessibilityLabel("Font size")
                        
            Section("Accent Color") {
                Picker("Accent", selection: Binding(
                    get: { Accent(rawValue: accentRaw) ?? .orange },
                    set: { accentRaw = $0.rawValue }
                )) {
                                
                    ForEach(Accent.allCases) { a in
                        HStack {
                            Circle()
                                .fill(Color(a.swiftUIColor)
                                                .frame(width: 14, height: 14)
                                                  Text(a.title)
                                                  
                                    }
                                }
                            }
                            
                            
            Section("Reset") {
                Button(role: .destructive) {
                    themeRaw = Theme.system.rawValue
                    fontSize = 16
                    accentRaw = Accent.orange.rawValue
                } label: {
                Label("Reset to Defaults", systemImage: "arrow.counterclockwise")
                                }
                            }
                        }
                        .navigationTitle("Settings")
                    }
                }
#Preview {
    SettingsView()
}
