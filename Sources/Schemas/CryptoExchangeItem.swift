import Foundation

/// A cryptocurrency exchange
public struct CryptoExchangeItem: Codable, Hashable, Sendable {
    /// Exchange identifier (e.g. binance, coinbase-pro).
    public let id: String
    /// Exchange name (e.g. Binance, Coinbase Pro).
    public let name: String
    /// The year the exchange was established
    public let yearEstablished: Nullable<Int>?
    /// The country where the exchange is based.
    public let country: Nullable<String>
    /// The exchange's official website URL.
    public let website: String
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: String,
        name: String,
        yearEstablished: Nullable<Int>? = nil,
        country: Nullable<String>,
        website: String,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.name = name
        self.yearEstablished = yearEstablished
        self.country = country
        self.website = website
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(String.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.yearEstablished = try container.decodeNullableIfPresent(Int.self, forKey: .yearEstablished)
        self.country = try container.decode(Nullable<String>.self, forKey: .country)
        self.website = try container.decode(String.self, forKey: .website)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.id, forKey: .id)
        try container.encode(self.name, forKey: .name)
        try container.encodeNullableIfPresent(self.yearEstablished, forKey: .yearEstablished)
        try container.encode(self.country, forKey: .country)
        try container.encode(self.website, forKey: .website)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case name
        case yearEstablished = "year_established"
        case country
        case website
    }
}