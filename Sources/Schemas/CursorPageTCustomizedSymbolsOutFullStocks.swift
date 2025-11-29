import Foundation

public struct CursorPageTCustomizedSymbolsOutFullStocks: Codable, Hashable, Sendable {
    public let items: [SymbolsOutFullStocks]
    /// Total items
    public let total: Nullable<Int>?
    /// Cursor to refetch the current page
    public let currentPage: Nullable<String>?
    /// Cursor to refetch the current page starting from the last item
    public let currentPageBackwards: Nullable<String>?
    /// Cursor for the previous page
    public let previousPage: Nullable<String>?
    /// Cursor for the next page
    public let nextPage: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        items: [SymbolsOutFullStocks],
        total: Nullable<Int>? = nil,
        currentPage: Nullable<String>? = nil,
        currentPageBackwards: Nullable<String>? = nil,
        previousPage: Nullable<String>? = nil,
        nextPage: Nullable<String>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.items = items
        self.total = total
        self.currentPage = currentPage
        self.currentPageBackwards = currentPageBackwards
        self.previousPage = previousPage
        self.nextPage = nextPage
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.items = try container.decode([SymbolsOutFullStocks].self, forKey: .items)
        self.total = try container.decodeNullableIfPresent(Int.self, forKey: .total)
        self.currentPage = try container.decodeNullableIfPresent(String.self, forKey: .currentPage)
        self.currentPageBackwards = try container.decodeNullableIfPresent(String.self, forKey: .currentPageBackwards)
        self.previousPage = try container.decodeNullableIfPresent(String.self, forKey: .previousPage)
        self.nextPage = try container.decodeNullableIfPresent(String.self, forKey: .nextPage)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.items, forKey: .items)
        try container.encodeNullableIfPresent(self.total, forKey: .total)
        try container.encodeNullableIfPresent(self.currentPage, forKey: .currentPage)
        try container.encodeNullableIfPresent(self.currentPageBackwards, forKey: .currentPageBackwards)
        try container.encodeNullableIfPresent(self.previousPage, forKey: .previousPage)
        try container.encodeNullableIfPresent(self.nextPage, forKey: .nextPage)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case items
        case total
        case currentPage = "current_page"
        case currentPageBackwards = "current_page_backwards"
        case previousPage = "previous_page"
        case nextPage = "next_page"
    }
}