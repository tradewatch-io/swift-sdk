import Foundation

/// Usage history entry
public struct ApiUsageEntry: Codable, Hashable, Sendable {
    public let requests: Int
    public let data: ApiUsageDataTransfer
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        requests: Int,
        data: ApiUsageDataTransfer,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.requests = requests
        self.data = data
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.requests = try container.decode(Int.self, forKey: .requests)
        self.data = try container.decode(ApiUsageDataTransfer.self, forKey: .data)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.requests, forKey: .requests)
        try container.encode(self.data, forKey: .data)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case requests
        case data
    }
}