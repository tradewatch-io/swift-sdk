import Foundation

public struct LastQuote: Codable, Hashable, Sendable {
    /// Symbol name
    public let symbol: String
    /// The ask price.
    public let ask: Double
    /// The bid price.
    public let bid: Double
    /// The mid price.
    public let mid: Double
    public let timestamp: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        symbol: String,
        ask: Double,
        bid: Double,
        mid: Double,
        timestamp: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.symbol = symbol
        self.ask = ask
        self.bid = bid
        self.mid = mid
        self.timestamp = timestamp
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.symbol = try container.decode(String.self, forKey: .symbol)
        self.ask = try container.decode(Double.self, forKey: .ask)
        self.bid = try container.decode(Double.self, forKey: .bid)
        self.mid = try container.decode(Double.self, forKey: .mid)
        self.timestamp = try container.decode(Int.self, forKey: .timestamp)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.symbol, forKey: .symbol)
        try container.encode(self.ask, forKey: .ask)
        try container.encode(self.bid, forKey: .bid)
        try container.encode(self.mid, forKey: .mid)
        try container.encode(self.timestamp, forKey: .timestamp)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case symbol
        case ask
        case bid
        case mid
        case timestamp
    }
}