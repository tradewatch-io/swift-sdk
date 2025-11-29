import Foundation

public enum Status: String, Codable, Hashable, CaseIterable, Sendable {
    case open = "Open"
    case closed = "Closed"
}