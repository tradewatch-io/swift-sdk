import Foundation

public struct HistoricalRawTick: Codable, Hashable, Sendable {
    public let time: Date
    public let ask: Double
    public let bid: Double
    public let mid: Double
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        time: Date,
        ask: Double,
        bid: Double,
        mid: Double,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.time = time
        self.ask = ask
        self.bid = bid
        self.mid = mid
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.time = try container.decode(Date.self, forKey: .time)
        self.ask = try container.decode(Double.self, forKey: .ask)
        self.bid = try container.decode(Double.self, forKey: .bid)
        self.mid = try container.decode(Double.self, forKey: .mid)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.time, forKey: .time)
        try container.encode(self.ask, forKey: .ask)
        try container.encode(self.bid, forKey: .bid)
        try container.encode(self.mid, forKey: .mid)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case time
        case ask
        case bid
        case mid
    }
}