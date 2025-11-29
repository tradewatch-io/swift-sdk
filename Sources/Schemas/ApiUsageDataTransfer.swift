import Foundation

/// Data transfer
public struct ApiUsageDataTransfer: Codable, Hashable, Sendable {
    public let request: Int
    public let response: Int
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        request: Int,
        response: Int,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.request = request
        self.response = response
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.request = try container.decode(Int.self, forKey: .request)
        self.response = try container.decode(Int.self, forKey: .response)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.request, forKey: .request)
        try container.encode(self.response, forKey: .response)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case request
        case response
    }
}