import Foundation
import Observation

@Observable
final class CaptureStore {
    var captures: [CaptureItem]
    var decisions: [DecisionItem]
    var rules: [RuleItem]
    var observeOnly = true

    init() {
        captures = [
            CaptureItem(
                id: UUID(),
                title: "Sewa kamar 2B",
                detail: "Bukti transfer masuk. Menunggu tandai lunas.",
                amount: 2_500_000,
                kind: .rent,
                status: .confirmed,
                room: "2B"
            ),
            CaptureItem(
                id: UUID(),
                title: "DP lead baru",
                detail: "Calon penyewa kirim DP setelah kualifikasi singkat.",
                amount: 1_500_000,
                kind: .lead,
                status: .confirmed,
                room: "3A"
            ),
            CaptureItem(
                id: UUID(),
                title: "Chat minta diskon",
                detail: "Permintaan potongan sewa. Tidak dijawab mesin.",
                amount: nil,
                kind: .discount,
                status: .waiting,
                room: "1C"
            ),
            CaptureItem(
                id: UUID(),
                title: "Tanya kamar kosong",
                detail: "Nomor asing. Diklasifikasi sebagai lead.",
                amount: nil,
                kind: .lead,
                status: .watching,
                room: "—"
            )
        ]

        decisions = [
            DecisionItem(
                id: UUID(),
                title: "Setujui kirim reminder sewa",
                reason: "Aturan menandai sewa 2B jatuh tempo. Mode observe: belum terkirim.",
                proposedReply: "Malam Bu Sari, sewa kamar 2B jatuh tempo besok. Transfer bisa ke rekening kos seperti biasa.",
                kind: .rent,
                room: "2B"
            ),
            DecisionItem(
                id: UUID(),
                title: "Jawab permintaan diskon",
                reason: "Diskon selalu ke panel manusia. Tidak ada potongan otomatis.",
                proposedReply: "Untuk potongan sewa saya cek dulu ke pemilik. Saya kabari setelah ada keputusan.",
                kind: .discount,
                room: "1C"
            )
        ]

        rules = [
            RuleItem(
                id: UUID(),
                name: "SOP sewa",
                summary: "Tandai jatuh tempo dan bukti transfer. Kirim hanya setelah kamu setujui.",
                mode: "Observe",
                isAuto: false
            ),
            RuleItem(
                id: UUID(),
                name: "SOP lead",
                summary: "Kualifikasi singkat, lalu serahkan closing ke kamu.",
                mode: "Observe",
                isAuto: false
            ),
            RuleItem(
                id: UUID(),
                name: "SOP diskon",
                summary: "Setiap permintaan potongan atau refund masuk panel manusia.",
                mode: "Manusia",
                isAuto: false
            )
        ]
    }

    var confirmedTotal: Int {
        captures.compactMap { item in
            item.status == .confirmed ? item.amount : nil
        }.reduce(0, +)
    }

    var waitingCount: Int {
        decisions.count
    }

    func approve(_ decision: DecisionItem) {
        decisions.removeAll { $0.id == decision.id }
        if let index = captures.firstIndex(where: { $0.room == decision.room && $0.status == .waiting }) {
            captures[index].status = .confirmed
        }
    }

    func hold(_ decision: DecisionItem) {
        decisions.removeAll { $0.id == decision.id }
    }
}
