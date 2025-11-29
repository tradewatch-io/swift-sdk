import Foundation

public struct HistoricalOhlcResponse: Codable, Hashable, Sendable {
    public let symbol: String
    public let resolution: String
    public let items: [HistoricalOhlcCandle]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        symbol: String,
        resolution: String,
        items: [HistoricalOhlcCandle],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.symbol = symbol
        self.resolution = resolution
        self.items = items
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.symbol = try container.decode(String.self, forKey: .symbol)
        self.resolution = try container.decode(String.self, forKey: .resolution)
        self.items = try container.decode([HistoricalOhlcCandle].self, forKey: .items)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.symbol, forKey: .symbol)
        try container.encode(self.resolution, forKey: .resolution)
        try container.encode(self.items, forKey: .items)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case symbol
        case resolution
        case items
    }
}