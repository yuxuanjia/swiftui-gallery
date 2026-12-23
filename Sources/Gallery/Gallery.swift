import SwiftUI
import StudioKit

struct Showcase: View {
    @State private var position = 0.64
    @State private var bar = 4
    @State private var mode = 1
    let levels = [0.29, 0.47, 0.39, 0.72, 0.94, 0.65, 0.42, 0.8, 0.52, 0.36]
    let samples: [Double] = (0..<52).map { i in
        let x = Double(i)
        let wave = sin(x * 1.7) * cos(x * 0.17)
        return 0.12 + abs(wave) * 0.85
    }
    let modes = ["Loop", "Play", "Hold"]
    let ink = Color(red: 0.12, green: 0.15, blue: 0.17)
    func tile<V: View>(_ title: String, _ detail: String, _ color: Color, @ViewBuilder content: () -> V) -> some View {
        VStack {
            HStack { Text(title).bold(); Spacer(); Text(detail).monospacedDigit() }.font(.system(size: 15))
            content().frame(maxWidth: .infinity, maxHeight: .infinity)
        }.padding(24).frame(height: 226).background(color, in: RoundedRectangle(cornerRadius: 24))
    }
    var body: some View {
        VStack(alignment: .leading, spacing: 22) {
            Text("STUDIO KIT     /     SWIFTUI").font(.system(.caption, design: .monospaced)).tracking(2)
            Text("Rehearsal controls").font(.system(size: 42, weight: .medium, design: .serif))
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 290, maximum: 480), spacing: 16)], spacing: 16) {
                tile("01   Progress dial", "Take 04", ink) {
                    ProgressDial(value: position).frame(height: 142).tint(.mint)
                }.foregroundStyle(.white)
                tile("02   Wave scrubber", Scale.time(position * 180) + " / 3:00", .white) {
                    WaveScrubber(samples: samples, progress: $position).frame(height: 104).tint(.indigo)
                }
                tile("03   Bar picker", "\(Int(levels[bar] * 100))%", Color(red: 0.83, green: 0.81, blue: 1)) {
                    BarPicker(levels: levels, selection: $bar).frame(height: 122).tint(ink)
                }
                tile("04   Mode strip", modes[mode], Color(red: 0.76, green: 0.95, blue: 0.83)) {
                    ModeStrip(modes, selection: $mode).tint(ink)
                }
            }
            Text("Drag the waveform to seek. Select a bar or switch playback mode.").font(.callout)
        }.padding(28).foregroundStyle(ink).background(Color(white: 0.955)).environment(\.colorScheme, .light)
    }
}

@main struct Gallery: App {
    init() {
        #if os(macOS)
        if CommandLine.arguments.contains("--preview") {
            let renderer = ImageRenderer(content: Showcase().frame(width: 820))
            renderer.scale = 2
            guard let image = renderer.cgImage,
                  let data = NSBitmapImageRep(cgImage: image).representation(using: .png, properties: [:])
            else { exit(1) }
            do { try data.write(to: URL(fileURLWithPath: "docs/gallery.png")) }
            catch { print(error); exit(1) }
            exit(0)
        }
        #endif
    }
    var body: some Scene {
        WindowGroup {
            ScrollView { Showcase().frame(maxWidth: 900) }
                .background(Color(white: 0.955))
                #if os(macOS)
                .frame(minWidth: 380, idealWidth: 820, idealHeight: 710)
                #endif
        }
    }
}
