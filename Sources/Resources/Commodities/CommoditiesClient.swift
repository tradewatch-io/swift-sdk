import Foundation

public final class CommoditiesClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Get the last quote tick for the provided symbols.
    ///
    /// - Parameter symbols: Comma separated list of symbols.
    /// - Parameter precision: The decimal precision of the result.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getQuotes(symbols: String, precision: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> LastQuotes {
        return try await httpClient.performRequest(
            method: .get,
            path: "/commodities/quotes",
            queryParams: [
                "symbols": .string(symbols), 
                "precision": precision.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: LastQuotes.self
        )
    }

    /// Get the last quote tick for the provided symbol.
    ///
    /// - Parameter symbol: The symbol to get the quote for.
    /// - Parameter precision: The decimal precision of the result.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getQuote(symbol: String, precision: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> LastQuote {
        return try await httpClient.performRequest(
            method: .get,
            path: "/commodities/quote",
            queryParams: [
                "symbol": .string(symbol), 
                "precision": precision.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: LastQuote.self
        )
    }

    /// Get list of available symbols
    ///
    /// - Parameter size: The number of items per page.
    /// - Parameter mode: The mode of the response.
    /// - Parameter type: Type of the instrument.
    /// - Parameter country: Country of the instrument.
    /// - Parameter cursor: Cursor for the next page
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getSymbols(size: Int? = nil, mode: String? = nil, type: String? = nil, country: String? = nil, cursor: String? = nil, requestOptions: RequestOptions? = nil) async throws -> CursorPageTCustomizedSymbolsOutFull {
        return try await httpClient.performRequest(
            method: .get,
            path: "/commodities/symbols",
            queryParams: [
                "size": size.map { .int($0) }, 
                "mode": mode.map { .string($0) }, 
                "type": type.map { .string($0) }, 
                "country": country.map { .string($0) }, 
                "cursor": cursor.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: CursorPageTCustomizedSymbolsOutFull.self
        )
    }

    /// Get recent commodities insights.
    ///
    /// - Parameter cursor: Cursor for the next page
    /// - Parameter size: The number of items per page.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getInsights(cursor: String? = nil, size: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> CursorPageTCustomizedNewsOut {
        return try await httpClient.performRequest(
            method: .get,
            path: "/commodities/insights",
            queryParams: [
                "cursor": cursor.map { .string($0) }, 
                "size": size.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: CursorPageTCustomizedNewsOut.self
        )
    }

    /// Get list of available commodity types
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getTypes(requestOptions: RequestOptions? = nil) async throws -> CommodityTypesList {
        return try await httpClient.performRequest(
            method: .get,
            path: "/commodities/types",
            requestOptions: requestOptions,
            responseType: CommodityTypesList.self
        )
    }

    /// Get historical OHLC candles for a symbol in a selected resolution and time range.
    ///
    /// - Parameter resolution: Resolution in seconds.
    /// - Parameter start: Unix timestamp (inclusive).
    /// - Parameter end: Unix timestamp (exclusive).
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getHistoricalOhlc(symbol: String, resolution: HistoricalDataResolution, start: Int, end: Int, requestOptions: RequestOptions? = nil) async throws -> HistoricalOhlcResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/commodities/\(symbol)/ohlc",
            queryParams: [
                "resolution": .string(resolution.rawValue), 
                "start": .int(start), 
                "end": .int(end)
            ],
            requestOptions: requestOptions,
            responseType: HistoricalOhlcResponse.self
        )
    }

    /// Get raw historical ticks for a symbol in a selected time range using cursor pagination.
    ///
    /// - Parameter start: Unix timestamp (inclusive).
    /// - Parameter end: Unix timestamp (exclusive).
    /// - Parameter cursor: Cursor for the next page
    /// - Parameter limit: The number of ticks per page.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getHistoricalTicks(symbol: String, start: Int, end: Int, cursor: String? = nil, limit: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> CursorPageTCustomizedHistoricalRawTick {
        return try await httpClient.performRequest(
            method: .get,
            path: "/commodities/\(symbol)/ticks",
            queryParams: [
                "start": .int(start), 
                "end": .int(end), 
                "cursor": cursor.map { .string($0) }, 
                "limit": limit.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: CursorPageTCustomizedHistoricalRawTick.self
        )
    }
}