import Foundation
import OSLog
import SwiftUI

enum AppLog {
    private static let logger = Logger(
        subsystem: Bundle.main.bundleIdentifier ?? "CashFlow",
        category: "App"
    )

    private static let formatter: ISO8601DateFormatter = {
        let f = ISO8601DateFormatter()
        f.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return f
    }()

    static func info(_ message: String) {
        let ts = formatter.string(from: Date())
        logger.info("[\(ts, privacy: .public)] \(message, privacy: .public)")
    }
}

extension View {
    func keyboardDoneToolbar(action: @escaping () -> Void) -> some View {
        toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done", action: action)
            }
        }
    }
}

