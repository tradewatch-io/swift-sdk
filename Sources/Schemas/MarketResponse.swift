import Foundation

public struct MarketResponse: Codable, Hashable, Sendable {
    /// Market Identifier Code (ISO 10383)
    public let mic: String
    /// Full name of the exchange
    public let exchange: String
    /// Exchange acronym
    public let acronym: Nullable<String>
    /// Legal Entity Identifier
    public let lei: String
    /// Exchange website URL
    public let url: String
    /// City where the exchange is located
    public let city: String
    /// Country where the exchange is located
    public let country: String
    /// ISO 3166-1 alpha-2 country code
    public let countryCode: String
    /// Country flag emoji
    public let flag: String
    /// Name of the primary currency used
    public let currencyName: String
    /// ISO 4217 currency code
    public let currencyCode: String
    /// Symbol of the currency
    public let currencySymbol: String
    /// Geographical region
    public let region: String
    /// Timezone identifier (IANA database)
    public let timezone: String
    /// Timezone abbreviation
    public let timezoneAbbr: String
    /// UTC offset in hours
    public let utcOffset: String
    /// Whether Daylight Saving Time is currently observed
    public let dst: Bool
    /// Date of the previous DST transition
    public let previousDstTransition: Nullable<CalendarDate>
    /// Date of the next DST transition
    public let nextDstTransition: Nullable<CalendarDate>
    /// List of working days
    public let workingDays: [Weekday]
    /// Regular trading session opening time
    public let openTime: String
    /// Regular trading session closing time
    public let closeTime: String
    /// Trading session closing time on early close days
    public let earlyCloseTime: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        mic: String,
        exchange: String,
        acronym: Nullable<String>,
        lei: String,
        url: String,
        city: String,
        country: String,
        countryCode: String,
        flag: String,
        currencyName: String,
        currencyCode: String,
        currencySymbol: String,
        region: String,
        timezone: String,
        timezoneAbbr: String,
        utcOffset: String,
        dst: Bool,
        previousDstTransition: Nullable<CalendarDate>,
        nextDstTransition: Nullable<CalendarDate>,
        workingDays: [Weekday],
        openTime: String,
        closeTime: String,
        earlyCloseTime: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.mic = mic
        self.exchange = exchange
        self.acronym = acronym
        self.lei = lei
        self.url = url
        self.city = city
        self.country = country
        self.countryCode = countryCode
        self.flag = flag
        self.currencyName = currencyName
        self.currencyCode = currencyCode
        self.currencySymbol = currencySymbol
        self.region = region
        self.timezone = timezone
        self.timezoneAbbr = timezoneAbbr
        self.utcOffset = utcOffset
        self.dst = dst
        self.previousDstTransition = previousDstTransition
        self.nextDstTransition = nextDstTransition
        self.workingDays = workingDays
        self.openTime = openTime
        self.closeTime = closeTime
        self.earlyCloseTime = earlyCloseTime
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.mic = try container.decode(String.self, forKey: .mic)
        self.exchange = try container.decode(String.self, forKey: .exchange)
        self.acronym = try container.decode(Nullable<String>.self, forKey: .acronym)
        self.lei = try container.decode(String.self, forKey: .lei)
        self.url = try container.decode(String.self, forKey: .url)
        self.city = try container.decode(String.self, forKey: .city)
        self.country = try container.decode(String.self, forKey: .country)
        self.countryCode = try container.decode(String.self, forKey: .countryCode)
        self.flag = try container.decode(String.self, forKey: .flag)
        self.currencyName = try container.decode(String.self, forKey: .currencyName)
        self.currencyCode = try container.decode(String.self, forKey: .currencyCode)
        self.currencySymbol = try container.decode(String.self, forKey: .currencySymbol)
        self.region = try container.decode(String.self, forKey: .region)
        self.timezone = try container.decode(String.self, forKey: .timezone)
        self.timezoneAbbr = try container.decode(String.self, forKey: .timezoneAbbr)
        self.utcOffset = try container.decode(String.self, forKey: .utcOffset)
        self.dst = try container.decode(Bool.self, forKey: .dst)
        self.previousDstTransition = try container.decode(Nullable<CalendarDate>.self, forKey: .previousDstTransition)
        self.nextDstTransition = try container.decode(Nullable<CalendarDate>.self, forKey: .nextDstTransition)
        self.workingDays = try container.decode([Weekday].self, forKey: .workingDays)
        self.openTime = try container.decode(String.self, forKey: .openTime)
        self.closeTime = try container.decode(String.self, forKey: .closeTime)
        self.earlyCloseTime = try container.decode(Nullable<String>.self, forKey: .earlyCloseTime)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.mic, forKey: .mic)
        try container.encode(self.exchange, forKey: .exchange)
        try container.encode(self.acronym, forKey: .acronym)
        try container.encode(self.lei, forKey: .lei)
        try container.encode(self.url, forKey: .url)
        try container.encode(self.city, forKey: .city)
        try container.encode(self.country, forKey: .country)
        try container.encode(self.countryCode, forKey: .countryCode)
        try container.encode(self.flag, forKey: .flag)
        try container.encode(self.currencyName, forKey: .currencyName)
        try container.encode(self.currencyCode, forKey: .currencyCode)
        try container.encode(self.currencySymbol, forKey: .currencySymbol)
        try container.encode(self.region, forKey: .region)
        try container.encode(self.timezone, forKey: .timezone)
        try container.encode(self.timezoneAbbr, forKey: .timezoneAbbr)
        try container.encode(self.utcOffset, forKey: .utcOffset)
        try container.encode(self.dst, forKey: .dst)
        try container.encode(self.previousDstTransition, forKey: .previousDstTransition)
        try container.encode(self.nextDstTransition, forKey: .nextDstTransition)
        try container.encode(self.workingDays, forKey: .workingDays)
        try container.encode(self.openTime, forKey: .openTime)
        try container.encode(self.closeTime, forKey: .closeTime)
        try container.encode(self.earlyCloseTime, forKey: .earlyCloseTime)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case mic
        case exchange
        case acronym
        case lei
        case url
        case city
        case country
        case countryCode = "country_code"
        case flag
        case currencyName = "currency_name"
        case currencyCode = "currency_code"
        case currencySymbol = "currency_symbol"
        case region
        case timezone
        case timezoneAbbr = "timezone_abbr"
        case utcOffset = "utc_offset"
        case dst
        case previousDstTransition = "previous_dst_transition"
        case nextDstTransition = "next_dst_transition"
        case workingDays = "working_days"
        case openTime = "open_time"
        case closeTime = "close_time"
        case earlyCloseTime = "early_close_time"
    }
}