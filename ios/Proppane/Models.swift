import Foundation

enum CaptureKind: String, CaseIterable, Identifiable {
    case rent = "Sewa"
    case lead = "Lead"
    case discount = "Diskon"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .rent: "banknote"
        case .lead: "person.crop.circle.badge.plus"
        case .discount: "tag"
        }
    }
}

enum CaptureStatus: String {
    case confirmed = "Dikonfirmasi"
    case waiting = "Menunggu kamu"
    case watching = "Observe"
}

struct CaptureItem: Identifiable, Hashable {
    let id: UUID
    var title: String
    var detail: String
    var amount: Int?
    var kind: CaptureKind
    var status: CaptureStatus
    var room: String
}

struct DecisionItem: Identifiable, Hashable {
    let id: UUID
    var title: String
    var reason: String
    var proposedReply: String
    var kind: CaptureKind
    var room: String
}

struct RuleItem: Identifiable, Hashable {
    let id: UUID
    var name: String
    var summary: String
    var mode: String
    var isAuto: Bool
}

enum MoneyFormat {
    static func idr(_ value: Int) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = Locale(identifier: "id_ID")
        formatter.currencyCode = "IDR"
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: value)) ?? "Rp\(value)"
    }
}
