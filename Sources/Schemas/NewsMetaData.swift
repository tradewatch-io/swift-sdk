import Foundation

public struct NewsMetaData: Codable, Hashable, Sendable {
    public let markets: [String]?
    public let tickets: [String]?
    public let hashtags: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        markets: [String]? = nil,
        tickets: [String]? = nil,
        hashtags: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.markets = markets
        self.tickets = tickets
        self.hashtags = hashtags
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.markets = try container.decodeIfPresent([String].self, forKey: .markets)
        self.tickets = try container.decodeIfPresent([String].self, forKey: .tickets)
        self.hashtags = try container.decodeIfPresent([String].self, forKey: .hashtags)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.markets, forKey: .markets)
        try container.encodeIfPresent(self.tickets, forKey: .tickets)
        try container.encodeIfPresent(self.hashtags, forKey: .hashtags)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case markets
        case tickets
        case hashtags
    }
}