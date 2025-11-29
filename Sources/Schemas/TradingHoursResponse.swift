import Foundation

public struct TradingHoursResponse: Codable, Hashable, Sendable {
    /// Market Identifier Code (ISO 10383)
    public let mic: String
    /// Date of the trading session (YYYY-MM-DD)
    public let date: String
    /// Day of the week
    public let dayOfWeek: String
    /// Whether the market closes early on this day
    public let isEarlyClose: Bool
    /// Opening time for the day
    public let openTime: Date
    /// Closing time for the day
    public let closeTime: Date
    /// Name of the holiday if applicable
    public let holidayName: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        mic: String,
        date: String,
        dayOfWeek: String,
        isEarlyClose: Bool,
        openTime: Date,
        closeTime: Date,
        holidayName: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.mic = mic
        self.date = date
        self.dayOfWeek = dayOfWeek
        self.isEarlyClose = isEarlyClose
        self.openTime = openTime
        self.closeTime = closeTime
        self.holidayName = holidayName
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.mic = try container.decode(String.self, forKey: .mic)
        self.date = try container.decode(String.self, forKey: .date)
        self.dayOfWeek = try container.decode(String.self, forKey: .dayOfWeek)
        self.isEarlyClose = try container.decode(Bool.self, forKey: .isEarlyClose)
        self.openTime = try container.decode(Date.self, forKey: .openTime)
        self.closeTime = try container.decode(Date.self, forKey: .closeTime)
        self.holidayName = try container.decode(Nullable<String>.self, forKey: .holidayName)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.mic, forKey: .mic)
        try container.encode(self.date, forKey: .date)
        try container.encode(self.dayOfWeek, forKey: .dayOfWeek)
        try container.encode(self.isEarlyClose, forKey: .isEarlyClose)
        try container.encode(self.openTime, forKey: .openTime)
        try container.encode(self.closeTime, forKey: .closeTime)
        try container.encode(self.holidayName, forKey: .holidayName)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case mic
        case date
        case dayOfWeek = "day_of_week"
        case isEarlyClose = "is_early_close"
        case openTime = "open_time"
        case closeTime = "close_time"
        case holidayName = "holiday_name"
    }
}