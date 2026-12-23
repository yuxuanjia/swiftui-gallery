import SwiftUI

public struct ProgressDial: View {
    let value: Double
    public init(value: Double) { self.value = Scale.unit(value) }
    public var body: some View {
        ZStack {
            Circle().stroke(.primary.opacity(0.12), lineWidth: 15)
            Circle().trim(from: 0, to: value)
                .stroke(.tint, style: StrokeStyle(lineWidth: 15, lineCap: .round))
                .rotationEffect(.degrees(-90))
            Text(value, format: .percent.precision(.fractionLength(0)))
                .font(.system(size: 32, weight: .medium, design: .rounded)).monospacedDigit()
        }.padding(10).aspectRatio(1, contentMode: .fit)
    }
}

public struct WaveScrubber: View {
    let samples: [Double]
    @Binding var progress: Double
    public init(samples: [Double], progress: Binding<Double>) {
        self.samples = samples
        _progress = progress
    }
    public var body: some View {
        GeometryReader { area in
            HStack(spacing: 0) {
                ForEach(samples.indices, id: \.self) { i in
                    Capsule().fill(Double(i) < Scale.unit(progress) * Double(samples.count)
                        ? AnyShapeStyle(.tint) : AnyShapeStyle(.primary.opacity(0.19)))
                        .frame(height: max(3, area.size.height * Scale.unit(samples[i])))
                        .padding(.horizontal, 1)
                }
            }.frame(width: area.size.width, height: area.size.height)
            .contentShape(Rectangle())
            .gesture(DragGesture(minimumDistance: 0).onChanged { point in
                progress = Scale.unit(point.location.x / max(1, area.size.width))
            })
        }.accessibilityElement(children: .ignore).accessibilityLabel("Position")
        .accessibilityValue(Text(Scale.unit(progress), format: .percent))
        .accessibilityAdjustableAction { direction in
            progress = Scale.unit(progress + (direction == .increment ? 0.05 : -0.05))
        }
    }
}

public struct BarPicker: View {
    let levels: [Double]
    @Binding var selection: Int
    public init(levels: [Double], selection: Binding<Int>) {
        self.levels = levels
        _selection = selection
    }
    public var body: some View {
        GeometryReader { area in
            HStack(alignment: .bottom, spacing: 6) {
                ForEach(levels.indices, id: \.self) { i in
                    Button { selection = i } label: {
                        RoundedRectangle(cornerRadius: 6).fill(.tint)
                            .opacity(i == selection ? 1 : 0.28)
                            .frame(height: max(5, area.size.height * Scale.unit(levels[i])))
                            .frame(maxHeight: .infinity, alignment: .bottom).contentShape(Rectangle())
                    }.buttonStyle(.plain).accessibilityLabel("Sample \(i + 1)")
                    .accessibilityValue(Text(Scale.unit(levels[i]), format: .percent))
                    .accessibilityAddTraits(i == selection ? .isSelected : [])
                }
            }.gesture(DragGesture().onChanged { point in
                if let i = Scale.index(at: point.location.x / max(1, area.size.width), count: levels.count) {
                    selection = i
                }
            })
        }
    }
}

public struct ModeStrip: View {
    let labels: [String]
    @Binding var selection: Int
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Namespace private var space
    public init(_ labels: [String], selection: Binding<Int>) {
        self.labels = labels
        _selection = selection
    }
    public var body: some View {
        HStack(spacing: 0) {
            ForEach(labels.indices, id: \.self) { i in
                Button {
                    withAnimation(reduceMotion ? nil : .snappy) { selection = i }
                } label: {
                    Text(labels[i]).font(.headline).frame(maxWidth: .infinity, minHeight: 44)
                        .foregroundStyle(i == selection ? Color.white : .primary)
                        .background {
                            if i == selection {
                                Capsule().fill(.tint).matchedGeometryEffect(id: "tab", in: space)
                            }
                        }.contentShape(Rectangle())
                }.buttonStyle(.plain).accessibilityAddTraits(i == selection ? .isSelected : [])
            }
        }.padding(5).background(.primary.opacity(0.07), in: Capsule())
    }
}
