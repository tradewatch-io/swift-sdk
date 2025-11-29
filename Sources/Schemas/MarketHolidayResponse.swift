import Foundation

public struct MarketHolidayResponse: Codable, Hashable, Sendable {
    /// Full name of the exchange
    public let exchange: String
    /// Country flag emoji
    public let flag: String
    /// Market Identifier Code (ISO 10383)
    public let mic: String
    /// Date of the holiday (YYYY-MM-DD)
    public let date: String
    /// Day of the week
    public let dayOfWeek: String
    /// Whether the holiday falls on a weekend
    public let isWeekend: Bool
    /// Whether the day is a business day
    public let isBusinessDay: Bool
    /// Name of the holiday
    public let holidayName: Nullable<String>
    /// Whether the market closes early on this day
    public let isEarlyClose: Nullable<Bool>
    /// Opening time for the day
    public let openTime: Nullable<Date>
    /// Closing time for the day
    public let closeTime: Nullable<Date>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        exchange: String,
        flag: String,
        mic: String,
        date: String,
        dayOfWeek: String,
        isWeekend: Bool,
        isBusinessDay: Bool,
        holidayName: Nullable<String>,
        isEarlyClose: Nullable<Bool>,
        openTime: Nullable<Date>,
        closeTime: Nullable<Date>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.exchange = exchange
        self.flag = flag
        self.mic = mic
        self.date = date
        self.dayOfWeek = dayOfWeek
        self.isWeekend = isWeekend
        self.isBusinessDay = isBusinessDay
        self.holidayName = holidayName
        self.isEarlyClose = isEarlyClose
        self.openTime = openTime
        self.closeTime = closeTime
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.exchange = try container.decode(String.self, forKey: .exchange)
        self.flag = try container.decode(String.self, forKey: .flag)
        self.mic = try container.decode(String.self, forKey: .mic)
        self.date = try container.decode(String.self, forKey: .date)
        self.dayOfWeek = try container.decode(String.self, forKey: .dayOfWeek)
        self.isWeekend = try container.decode(Bool.self, forKey: .isWeekend)
        self.isBusinessDay = try container.decode(Bool.self, forKey: .isBusinessDay)
        self.holidayName = try container.decode(Nullable<String>.self, forKey: .holidayName)
        self.isEarlyClose = try container.decode(Nullable<Bool>.self, forKey: .isEarlyClose)
        self.openTime = try container.decode(Nullable<Date>.self, forKey: .openTime)
        self.closeTime = try container.decode(Nullable<Date>.self, forKey: .closeTime)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.exchange, forKey: .exchange)
        try container.encode(self.flag, forKey: .flag)
        try container.encode(self.mic, forKey: .mic)
        try container.encode(self.date, forKey: .date)
        try container.encode(self.dayOfWeek, forKey: .dayOfWeek)
        try container.encode(self.isWeekend, forKey: .isWeekend)
        try container.encode(self.isBusinessDay, forKey: .isBusinessDay)
        try container.encode(self.holidayName, forKey: .holidayName)
        try container.encode(self.isEarlyClose, forKey: .isEarlyClose)
        try container.encode(self.openTime, forKey: .openTime)
        try container.encode(self.closeTime, forKey: .closeTime)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case exchange
        case flag
        case mic
        case date
        case dayOfWeek = "day_of_week"
        case isWeekend = "is_weekend"
        case isBusinessDay = "is_business_day"
        case holidayName = "holiday_name"
        case isEarlyClose = "is_early_close"
        case openTime = "open_time"
        case closeTime = "close_time"
    }
}