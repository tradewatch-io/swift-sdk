import Foundation

public struct HistoricalOhlcCandle: Codable, Hashable, Sendable {
    public let time: Int
    public let openAsk: Double
    public let highAsk: Double
    public let lowAsk: Double
    public let closeAsk: Double
    public let openBid: Double
    public let highBid: Double
    public let lowBid: Double
    public let closeBid: Double
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        time: Int,
        openAsk: Double,
        highAsk: Double,
        lowAsk: Double,
        closeAsk: Double,
        openBid: Double,
        highBid: Double,
        lowBid: Double,
        closeBid: Double,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.time = time
        self.openAsk = openAsk
        self.highAsk = highAsk
        self.lowAsk = lowAsk
        self.closeAsk = closeAsk
        self.openBid = openBid
        self.highBid = highBid
        self.lowBid = lowBid
        self.closeBid = closeBid
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.time = try container.decode(Int.self, forKey: .time)
        self.openAsk = try container.decode(Double.self, forKey: .openAsk)
        self.highAsk = try container.decode(Double.self, forKey: .highAsk)
        self.lowAsk = try container.decode(Double.self, forKey: .lowAsk)
        self.closeAsk = try container.decode(Double.self, forKey: .closeAsk)
        self.openBid = try container.decode(Double.self, forKey: .openBid)
        self.highBid = try container.decode(Double.self, forKey: .highBid)
        self.lowBid = try container.decode(Double.self, forKey: .lowBid)
        self.closeBid = try container.decode(Double.self, forKey: .closeBid)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.time, forKey: .time)
        try container.encode(self.openAsk, forKey: .openAsk)
        try container.encode(self.highAsk, forKey: .highAsk)
        try container.encode(self.lowAsk, forKey: .lowAsk)
        try container.encode(self.closeAsk, forKey: .closeAsk)
        try container.encode(self.openBid, forKey: .openBid)
        try container.encode(self.highBid, forKey: .highBid)
        try container.encode(self.lowBid, forKey: .lowBid)
        try container.encode(self.closeBid, forKey: .closeBid)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case time
        case openAsk = "open_ask"
        case highAsk = "high_ask"
        case lowAsk = "low_ask"
        case closeAsk = "close_ask"
        case openBid = "open_bid"
        case highBid = "high_bid"
        case lowBid = "low_bid"
        case closeBid = "close_bid"
    }
}