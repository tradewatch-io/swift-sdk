import Foundation

public struct CryptoConversion: Codable, Hashable, Sendable {
    public let info: ConversionInfo
    public let query: CryptoConversionQuery
    public let result: Double
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        info: ConversionInfo,
        query: CryptoConversionQuery,
        result: Double,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.info = info
        self.query = query
        self.result = result
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.info = try container.decode(ConversionInfo.self, forKey: .info)
        self.query = try container.decode(CryptoConversionQuery.self, forKey: .query)
        self.result = try container.decode(Double.self, forKey: .result)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.info, forKey: .info)
        try container.encode(self.query, forKey: .query)
        try container.encode(self.result, forKey: .result)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case info
        case query
        case result
    }
}