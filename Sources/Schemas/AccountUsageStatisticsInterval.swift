import Foundation

/// Data interval
public enum AccountUsageStatisticsInterval: String, Codable, Hashable, CaseIterable, Sendable {
    case value1H = "1h"
    case value1D = "1d"
}