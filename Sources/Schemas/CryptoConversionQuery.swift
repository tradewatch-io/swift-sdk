import Foundation

public struct CryptoConversionQuery: Codable, Hashable, Sendable {
    /// The symbol you want to convert from.
    public let from: String
    /// The symbol you want to convert to.
    public let to: String
    /// The amount to be converted.
    public let amount: Double?
    /// The decimal precision of the result.
    public let precision: Int?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        from: String,
        to: String,
        amount: Double? = nil,
        precision: Int? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.from = from
        self.to = to
        self.amount = amount
        self.precision = precision
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.from = try container.decode(String.self, forKey: .from)
        self.to = try container.decode(String.self, forKey: .to)
        self.amount = try container.decodeIfPresent(Double.self, forKey: .amount)
        self.precision = try container.decodeIfPresent(Int.self, forKey: .precision)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.from, forKey: .from)
        try container.encode(self.to, forKey: .to)
        try container.encodeIfPresent(self.amount, forKey: .amount)
        try container.encodeIfPresent(self.precision, forKey: .precision)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case from
        case to
        case amount
        case precision
    }
}