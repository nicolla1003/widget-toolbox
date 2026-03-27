import WidgetKit
import SwiftUI

@main
struct WidgetExtensionBundle: WidgetBundle {
    var body: some Widget {
        ClockWidget()
        // Add more widgets here as they are built:
        // CountdownWidget()
        // NotesWidget()
        // BatteryWidget()
    }
}
