import WidgetKit
import SwiftUI

// MARK: - App Group / SharedPreferences bridge

private let appGroupId = "group.com.nistruct.app-tb"

private var sharedDefaults: UserDefaults {
    UserDefaults(suiteName: appGroupId) ?? .standard
}

// Keys must match HomeWidgetKeys in widget_constants.dart
private enum Keys {
    static let paletteIndex = "clock_palette"
    static let fontIndex    = "clock_font"
    static let sizeIndex    = "clock_size"
    static let styleIndex   = "clock_style"
    static let show24h      = "clock_show_24h"
    static let showDate     = "clock_show_date"
}

// MARK: - Config model

struct ClockConfig {
    let paletteIndex: Int
    let fontIndex: Int
    let sizeIndex: Int     // 0=small 1=medium 2=large
    let styleIndex: Int    // 0=digitalMinimal 1=digitalBold 2=analogClean
    let show24h: Bool
    let showDate: Bool

    static func load() -> ClockConfig {
        ClockConfig(
            paletteIndex: sharedDefaults.integer(forKey: Keys.paletteIndex),
            fontIndex:    sharedDefaults.integer(forKey: Keys.fontIndex),
            sizeIndex:    sharedDefaults.object(forKey: Keys.sizeIndex) != nil
                            ? sharedDefaults.integer(forKey: Keys.sizeIndex) : 1,
            styleIndex:   sharedDefaults.integer(forKey: Keys.styleIndex),
            show24h:      sharedDefaults.bool(forKey: Keys.show24h),
            showDate:     sharedDefaults.object(forKey: Keys.showDate) != nil
                            ? sharedDefaults.bool(forKey: Keys.showDate) : true
        )
    }
}

// MARK: - Palettes (mirrors kPalettes in widget_config.dart)

struct WidgetPalette {
    let name: String
    let primary: Color
    let bg: Color
    let text: Color
}

private let palettes: [WidgetPalette] = [
    WidgetPalette(name: "Midnight", primary: Color(hex: 0x6C5CE7), bg: Color(hex: 0x0A0A1A), text: .white),
    WidgetPalette(name: "Ocean",    primary: Color(hex: 0x0984E3), bg: Color(hex: 0x0A1628), text: Color(hex: 0xE0F0FF)),
    WidgetPalette(name: "Sunset",   primary: Color(hex: 0xE17055), bg: Color(hex: 0x1A0A0A), text: Color(hex: 0xFFE0D6)),
    WidgetPalette(name: "Forest",   primary: Color(hex: 0x00B894), bg: Color(hex: 0x0A1A14), text: Color(hex: 0xD6FFF0)),
    WidgetPalette(name: "Lavender", primary: Color(hex: 0xA29BFE), bg: Color(hex: 0x14101E), text: Color(hex: 0xE8E4FF)),
    WidgetPalette(name: "Minimal",  primary: Color(hex: 0xCCCCCC), bg: .white,              text: Color(hex: 0x222222)),
    WidgetPalette(name: "Neon",     primary: Color(hex: 0xFF00FF), bg: Color(hex: 0x0A0A14), text: Color(hex: 0xFF88FF)),
    WidgetPalette(name: "Earth",    primary: Color(hex: 0xC4A35A), bg: Color(hex: 0x1A1408), text: Color(hex: 0xFFE8B8)),
]

private let fontNames = ["Inter", "Poppins", "JetBrains Mono", "Playfair Display"]

// MARK: - Timeline

struct ClockEntry: TimelineEntry {
    let date: Date
    let config: ClockConfig
}

struct ClockProvider: TimelineProvider {
    func placeholder(in context: Context) -> ClockEntry {
        ClockEntry(date: Date(), config: ClockConfig.load())
    }

    func getSnapshot(in context: Context, completion: @escaping (ClockEntry) -> Void) {
        completion(ClockEntry(date: Date(), config: ClockConfig.load()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<ClockEntry>) -> Void) {
        let now = Date()
        let config = ClockConfig.load()

        // Refresh every minute so the clock stays current
        var entries: [ClockEntry] = []
        for offset in 0..<60 {
            let entryDate = Calendar.current.date(byAdding: .minute, value: offset, to: now)!
            entries.append(ClockEntry(date: entryDate, config: config))
        }

        let nextHour = Calendar.current.date(byAdding: .hour, value: 1, to: now)!
        let timeline = Timeline(entries: entries, policy: .after(nextHour))
        completion(timeline)
    }
}

// MARK: - Widget views

struct ClockWidgetView: View {
    let entry: ClockEntry
    @Environment(\.widgetFamily) var family

    private var config: ClockConfig { entry.config }
    private var pal: WidgetPalette { palettes[min(config.paletteIndex, palettes.count - 1)] }
    private var fontName: String { fontNames[min(config.fontIndex, fontNames.count - 1)] }

    var body: some View {
        switch config.styleIndex {
        case 1:  digitalBoldView
        case 2:  analogView
        default: digitalMinimalView
        }
    }

    // MARK: Digital Minimal
    private var digitalMinimalView: some View {
        VStack(spacing: 4) {
            Text(timeString)
                .font(.custom(fontName, size: family == .systemSmall ? 32 : 40))
                .fontWeight(.ultraLight)
                .foregroundColor(pal.text)
                .monospacedDigit()
                .kerning(2)
            if config.showDate {
                Text(dateString)
                    .font(.custom(fontName, size: 12))
                    .foregroundColor(pal.primary)
            }
        }
    }

    // MARK: Digital Bold
    private var digitalBoldView: some View {
        VStack(spacing: 2) {
            Text(timeString)
                .font(.custom(fontName, size: family == .systemSmall ? 38 : 48))
                .fontWeight(.black)
                .foregroundColor(pal.text)
                .monospacedDigit()
            if config.showDate {
                Text(dateString)
                    .font(.custom(fontName, size: 11))
                    .fontWeight(.semibold)
                    .foregroundColor(pal.primary)
            }
        }
    }

    // MARK: Analog
    private var analogView: some View {
        GeometryReader { geo in
            let size = min(geo.size.width, geo.size.height) * 0.78
            ZStack {
                // Dial face
                Circle()
                    .fill(pal.primary.opacity(0.08))
                    .frame(width: size, height: size)

                // Hour ticks
                ForEach(0..<12) { i in
                    Rectangle()
                        .fill(pal.text.opacity(0.3))
                        .frame(width: 1.5, height: 6)
                        .offset(y: -(size / 2 - 5))
                        .rotationEffect(.degrees(Double(i) * 30))
                }

                // Hour hand
                Capsule()
                    .fill(pal.text)
                    .frame(width: 3, height: size * 0.28)
                    .offset(y: -(size * 0.14))
                    .rotationEffect(hourAngle)

                // Minute hand
                Capsule()
                    .fill(pal.text)
                    .frame(width: 2, height: size * 0.38)
                    .offset(y: -(size * 0.19))
                    .rotationEffect(minuteAngle)

                // Center dot
                Circle()
                    .fill(pal.primary)
                    .frame(width: 8, height: 8)

                // Date below hands
                if config.showDate {
                    Text(dateString)
                        .font(.system(size: 9))
                        .foregroundColor(pal.primary)
                        .offset(y: size * 0.3)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }

    // MARK: Helpers
    private var timeString: String {
        let fmt = DateFormatter()
        fmt.dateFormat = config.show24h ? "HH:mm" : "hh:mm"
        return fmt.string(from: entry.date)
    }

    private var dateString: String {
        let fmt = DateFormatter()
        fmt.dateFormat = "EEE, MMM d"
        return fmt.string(from: entry.date)
    }

    private var hourAngle: Angle {
        let h = Calendar.current.component(.hour, from: entry.date) % 12
        let m = Calendar.current.component(.minute, from: entry.date)
        return .degrees(Double(h) * 30 + Double(m) * 0.5)
    }

    private var minuteAngle: Angle {
        let m = Calendar.current.component(.minute, from: entry.date)
        return .degrees(Double(m) * 6)
    }
}

// MARK: - Widget declaration

struct ClockWidget: Widget {
    let kind = "ClockWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: ClockProvider()) { entry in
            let pal = palettes[min(entry.config.paletteIndex, palettes.count - 1)]
            ClockWidgetView(entry: entry)
                .containerBackground(pal.bg, for: .widget)
        }
        .configurationDisplayName("Clock")
        .description("A beautiful clock widget with multiple styles.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

// MARK: - Color hex helper

extension Color {
    init(hex: UInt32) {
        self.init(
            red:   Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8)  & 0xFF) / 255,
            blue:  Double(hex         & 0xFF) / 255
        )
    }
}

// MARK: - Preview

#Preview(as: .systemSmall) {
    ClockWidget()
} timeline: {
    ClockEntry(date: .now, config: ClockConfig(
        paletteIndex: 0, fontIndex: 0, sizeIndex: 0,
        styleIndex: 0, show24h: false, showDate: true
    ))
}
