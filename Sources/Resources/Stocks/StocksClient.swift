import Foundation

public final class StocksClient: Sendable {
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
            path: "/stocks/quotes",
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
            path: "/stocks/quote",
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
    public func getSymbols(size: Int? = nil, mode: String? = nil, type: String? = nil, country: String? = nil, cursor: String? = nil, requestOptions: RequestOptions? = nil) async throws -> CursorPageTCustomizedSymbolsOutFullStocks {
        return try await httpClient.performRequest(
            method: .get,
            path: "/stocks/symbols",
            queryParams: [
                "size": size.map { .int($0) }, 
                "mode": mode.map { .string($0) }, 
                "type": type.map { .string($0) }, 
                "country": country.map { .string($0) }, 
                "cursor": cursor.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: CursorPageTCustomizedSymbolsOutFullStocks.self
        )
    }

    /// Get recent stocks insights.
    ///
    /// - Parameter cursor: Cursor for the next page
    /// - Parameter size: The number of items per page.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getInsights(cursor: String? = nil, size: Int? = nil, requestOptions: RequestOptions? = nil) async throws -> CursorPageTCustomizedNewsOut {
        return try await httpClient.performRequest(
            method: .get,
            path: "/stocks/insights",
            queryParams: [
                "cursor": cursor.map { .string($0) }, 
                "size": size.map { .int($0) }
            ],
            requestOptions: requestOptions,
            responseType: CursorPageTCustomizedNewsOut.self
        )
    }

    /// Get list of available countries
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func stockGetCountries(requestOptions: RequestOptions? = nil) async throws -> CountriesList {
        return try await httpClient.performRequest(
            method: .get,
            path: "/stocks/countries",
            requestOptions: requestOptions,
            responseType: CountriesList.self
        )
    }

    /// Get details about the markets available in this API.
    ///
    /// - Parameter mic: Optional list of comma separated MIC codes for which market to show data for. All market will be included if MIC code is not specified.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getMarkets(mic: String? = nil, requestOptions: RequestOptions? = nil) async throws -> [MarketResponse] {
        return try await httpClient.performRequest(
            method: .get,
            path: "/stocks/markets",
            queryParams: [
                "mic": mic.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: [MarketResponse].self
        )
    }

    /// Get the current status (open or closed) of a market. It takes holidays and half-days into account but does not factor in circuit breakers or halts.
    ///
    /// - Parameter mic: Optional list of comma separated MIC codes for which market to show data for. All market will be included if MIC code is not specified.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getMarketStatus(mic: String? = nil, requestOptions: RequestOptions? = nil) async throws -> [MarketStatusResponse] {
        return try await httpClient.performRequest(
            method: .get,
            path: "/stocks/markets/status",
            queryParams: [
                "mic": mic.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: [MarketStatusResponse].self
        )
    }

    /// Get trading hours. It takes half-days into account.
    ///
    /// - Parameter mic: Optional list of comma separated MIC codes for which market to show data for. All market will be included if MIC code is not specified.
    /// - Parameter start: Show holidays starting at this date.
    /// - Parameter end: Show holidays until this date.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getTradingHours(mic: String? = nil, start: CalendarDate, end: CalendarDate, requestOptions: RequestOptions? = nil) async throws -> [TradingHoursResponse] {
        return try await httpClient.performRequest(
            method: .get,
            path: "/stocks/markets/hours",
            queryParams: [
                "mic": mic.map { .string($0) }, 
                "start": .calendarDate(start), 
                "end": .calendarDate(end)
            ],
            requestOptions: requestOptions,
            responseType: [TradingHoursResponse].self
        )
    }

    /// Get market holidays. It takes half-days into account.
    ///
    /// - Parameter mic: Specify comma separated list of MIC codes for which market to show data for.
    /// - Parameter start: Show holidays starting at this date.
    /// - Parameter end: Show holidays until this date.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getMarketHolidays(mic: String? = nil, start: CalendarDate, end: CalendarDate, requestOptions: RequestOptions? = nil) async throws -> [MarketHolidayResponse] {
        return try await httpClient.performRequest(
            method: .get,
            path: "/stocks/markets/holidays",
            queryParams: [
                "mic": mic.map { .string($0) }, 
                "start": .calendarDate(start), 
                "end": .calendarDate(end)
            ],
            requestOptions: requestOptions,
            responseType: [MarketHolidayResponse].self
        )
    }

    public func getStockData(symbol: String, requestOptions: RequestOptions? = nil) async throws -> StockDataFlatResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/stocks/\(symbol)",
            requestOptions: requestOptions,
            responseType: StockDataFlatResponse.self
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
            path: "/stocks/\(symbol)/ohlc",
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
            path: "/stocks/\(symbol)/ticks",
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