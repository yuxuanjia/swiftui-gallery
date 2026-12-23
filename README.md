# SwiftUI Gallery

Four native SwiftUI controls for an imaginary rehearsal recorder. Scrub a synthetic waveform and watch the dial and elapsed time update together.

![A linked dial and waveform above a bar picker and mode switch](docs/gallery.png)

## Run the gallery

On macOS 14 or later with Xcode and Swift 5.9 or newer, run these commands from the package root.

```sh
swift run Gallery
swift test
swift run Gallery --preview
```

The last command renders the view to `docs/gallery.png` with ImageRenderer. The sample illustrates control state without recording or playing audio.

## Use StudioKit

Add this directory as a local Swift package in Xcode and link StudioKit to an iOS 17+ or macOS 14+ target.

```swift
import SwiftUI
import StudioKit

struct Clip: View {
    @State private var position = 0.4
    var body: some View {
        VStack {
            ProgressDial(value: position).frame(height: 120)
            WaveScrubber(samples: [0.2, 0.8, 0.5, 1, 0.3], progress: $position)
                .frame(height: 64)
        }.tint(.indigo)
    }
}
```

## Design notes

The host owns selection and progress. The dial reads a normalized value and the scrubber writes through a binding, including VoiceOver adjustments. BarPicker maps horizontal drag distance to a zero-based index. ModeStrip uses matched geometry and respects Reduce Motion. Both accept an integer selection binding.

[Controls](Sources/StudioKit/Controls.swift) contains the views. [Scale](Sources/StudioKit/Scale.swift) isolates normalization, hit testing and time formatting for unit tests. The [sample](Sources/Gallery/Gallery.swift) uses generated values only.
