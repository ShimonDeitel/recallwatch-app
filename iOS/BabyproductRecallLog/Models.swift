import Foundation

struct Product: Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var productName: String
    var modelNumber: String
    var date: Date = Date()
}
