import Foundation

public enum HistoricalDataResolution: String, Codable, Hashable, CaseIterable, Sendable {
    case value5 = "5"
    case value10 = "10"
    case value30 = "30"
    case value60 = "60"
    case value600 = "600"
    case value1800 = "1800"
    case value3600 = "3600"
    case value14400 = "14400"
    case value43200 = "43200"
    case value86400 = "86400"
}