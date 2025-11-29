import Foundation

public struct MarketStatusResponse: Codable, Hashable, Sendable {
    public let mic: String
    public let dayOfWeek: String
    public let isWeekend: Bool
    public let isBusinessDay: Bool
    public let status: Status
    public let isEarlyClose: Nullable<Bool>
    public let localTime: Date
    public let openTime: Nullable<Date>
    public let closeTime: Nullable<Date>
    public let holidayName: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        mic: String,
        dayOfWeek: String,
        isWeekend: Bool,
        isBusinessDay: Bool,
        status: Status,
        isEarlyClose: Nullable<Bool>,
        localTime: Date,
        openTime: Nullable<Date>,
        closeTime: Nullable<Date>,
        holidayName: Nullable<String>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.mic = mic
        self.dayOfWeek = dayOfWeek
        self.isWeekend = isWeekend
        self.isBusinessDay = isBusinessDay
        self.status = status
        self.isEarlyClose = isEarlyClose
        self.localTime = localTime
        self.openTime = openTime
        self.closeTime = closeTime
        self.holidayName = holidayName
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.mic = try container.decode(String.self, forKey: .mic)
        self.dayOfWeek = try container.decode(String.self, forKey: .dayOfWeek)
        self.isWeekend = try container.decode(Bool.self, forKey: .isWeekend)
        self.isBusinessDay = try container.decode(Bool.self, forKey: .isBusinessDay)
        self.status = try container.decode(Status.self, forKey: .status)
        self.isEarlyClose = try container.decode(Nullable<Bool>.self, forKey: .isEarlyClose)
        self.localTime = try container.decode(Date.self, forKey: .localTime)
        self.openTime = try container.decode(Nullable<Date>.self, forKey: .openTime)
        self.closeTime = try container.decode(Nullable<Date>.self, forKey: .closeTime)
        self.holidayName = try container.decodeNullableIfPresent(String.self, forKey: .holidayName)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.mic, forKey: .mic)
        try container.encode(self.dayOfWeek, forKey: .dayOfWeek)
        try container.encode(self.isWeekend, forKey: .isWeekend)
        try container.encode(self.isBusinessDay, forKey: .isBusinessDay)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.isEarlyClose, forKey: .isEarlyClose)
        try container.encode(self.localTime, forKey: .localTime)
        try container.encode(self.openTime, forKey: .openTime)
        try container.encode(self.closeTime, forKey: .closeTime)
        try container.encodeNullableIfPresent(self.holidayName, forKey: .holidayName)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case mic
        case dayOfWeek = "day_of_week"
        case isWeekend = "is_weekend"
        case isBusinessDay = "is_business_day"
        case status
        case isEarlyClose = "is_early_close"
        case localTime = "local_time"
        case openTime = "open_time"
        case closeTime = "close_time"
        case holidayName = "holiday_name"
    }
}