import Foundation

public struct NewsOut: Codable, Hashable, Sendable {
    public let timestamp: Int
    public let content: String
    public let metaData: NewsMetaData
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        timestamp: Int,
        content: String,
        metaData: NewsMetaData,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.timestamp = timestamp
        self.content = content
        self.metaData = metaData
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.timestamp = try container.decode(Int.self, forKey: .timestamp)
        self.content = try container.decode(String.self, forKey: .content)
        self.metaData = try container.decode(NewsMetaData.self, forKey: .metaData)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.timestamp, forKey: .timestamp)
        try container.encode(self.content, forKey: .content)
        try container.encode(self.metaData, forKey: .metaData)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case timestamp
        case content
        case metaData = "meta_data"
    }
}