# TradeWatch.io Swift SDK

![](https://tradewatch.io/)

![SwiftPM compatible](https://img.shields.io/badge/SwiftPM-compatible-orange.svg)

<a href="https://tradewatch.io/">
  <img src="https://pub-e8bb70a6cc1844138d6a55fa4a44ba42.r2.dev/logo-purple.png" alt="TradeWatch.io logo" title="TradeWatch.io" align="right" height="60" />
</a>

Official SDK for the [TradeWatch.io API](https://tradewatch.io/docs/api-reference/introduction).

## Other SDKs
[![Python SDK](https://img.shields.io/badge/Python_SDK-3776AB?style=flat-square&logo=python&logoColor=white)](https://github.com/tradewatch-io/python-sdk)
[![TypeScript SDK](https://img.shields.io/badge/TypeScript_SDK-3178C6?style=flat-square&logo=typescript&logoColor=white)](https://github.com/tradewatch-io/typescript-sdk)
[![.NET SDK](https://img.shields.io/badge/.NET_SDK-512BD4?style=flat-square&logo=dotnet&logoColor=white)](https://github.com/tradewatch-io/dotnet-sdk)
[![PHP SDK](https://img.shields.io/badge/PHP_SDK-777BB4?style=flat-square&logo=php&logoColor=white)](https://github.com/tradewatch-io/php-sdk)
[![Java SDK](https://img.shields.io/badge/Java_SDK-ED8B00?style=flat-square&logo=openjdk&logoColor=white)](https://github.com/tradewatch-io/java-sdk)
[![Go SDK](https://img.shields.io/badge/Go_SDK-00ADD8?style=flat-square&logo=go&logoColor=white)](https://github.com/tradewatch-io/go-sdk)
[![Ruby SDK](https://img.shields.io/badge/Ruby_SDK-CC342D?style=flat-square&logo=ruby&logoColor=white)](https://github.com/tradewatch-io/ruby-sdk)
[![Rust SDK](https://img.shields.io/badge/Rust_SDK-000000?style=flat-square&logo=rust&logoColor=white)](https://github.com/tradewatch-io/rust-sdk)
## What is TradeWatch.io?
TradeWatch.io is a market data platform and API for real-time and historical prices across crypto, stocks, indices, currencies, and commodities.

## Try the Interactive API Playground
Want to test endpoints without writing code first? Use the [TradeWatch Interactive API Playground](https://dash.tradewatch.io/api-explorer) to run requests directly in your browser.

[![TradeWatch Interactive API Playground](https://tradewatch.io/api-playground.png)](https://dash.tradewatch.io/api-explorer)

## Resources

- REST API reference: [https://tradewatch.io/docs/api-reference/introduction](https://tradewatch.io/docs/api-reference/introduction)
- WebSocket API reference: [https://tradewatch.io/docs/websocket-api/introduction](https://tradewatch.io/docs/websocket-api/introduction)
- Support channels: [https://tradewatch.io/docs/platform/support](https://tradewatch.io/docs/platform/support)

## Quick Start

1. [Create an API key](https://dash.tradewatch.io/register) and store it in the `TRADEWATCH_API_KEY` environment variable.
2. Request a quote for `BTCUSD` and check the response before requesting historical data.
3. For daily candles, use resolution `86400` and Unix seconds. The start is inclusive and the end is exclusive.

[Try the request in API Explorer](https://dash.tradewatch.io/api-explorer) or [read the setup guide](https://tradewatch.io/docs/quickstart).

## Documentation

API reference documentation is available [here](https://tradewatch.io/docs/api-reference/introduction).

## Requirements

This SDK requires:
- Swift 5.7+
- iOS 15+
- macOS 12+
- tvOS 15+
- watchOS 8+

## Installation

With Swift Package Manager (SPM), add the following to the top-level `dependencies` array within your `Package.swift` file:

```swift
dependencies: [
    .package(url: "https://github.com/tradewatch-io/swift-sdk.git", branch: "main"),
]
```

## Reference

A full reference for this library is available [here](./reference.md).

## Usage

Instantiate and use the client with the following:

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.crypto.getQuote(symbol: "BTCUSD")
}

try await main()
```

## Errors

The SDK throws a single error enum for all failures. Client-side issues encoding/decoding failures and network errors use dedicated cases, while non-success HTTP responses are wrapped in an `HTTPError` that exposes the status code, a simple classification and an optional decoded message.

```swift
import Api

let client = ApiClient(...)

do {
    let response = try await client.crypto.getQuote(...)
    // Handle successful response
} catch let error as ApiError {
    switch error {
    case .httpError(let httpError):
        print("Status code:", httpError.statusCode)
        print("Kind:", httpError.kind)
        print("Message:", httpError.body?.message ?? httpError.localizedDescription)
    case .encodingError(let underlying):
        print("Encoding error:", underlying)
    case .networkError(let underlying):
        print("Network error:", underlying)
    default:
        print("Other client error:", error)
    }
} catch {
    print("Unexpected error:", error)
}
```

## Advanced

### Additional Headers

If you would like to send additional headers as part of the request, use the `additionalHeaders` request option.

```swift
try await client.crypto.getQuote(..., requestOptions: .init(
    additionalHeaders: [
        "X-Custom-Header": "custom value"
    ]
))
```

### Additional Query String Parameters

If you would like to send additional query string parameters as part of the request, use the `additionalQueryParameters` request option.

```swift
try await client.crypto.getQuote(..., requestOptions: .init(
    additionalQueryParameters: [
        "custom_query_param_key": "custom_query_param_value"
    ]
))
```

### Timeouts

The SDK defaults to a 60-second timeout. Use the `timeout` option to configure this behavior.

```swift
try await client.crypto.getQuote(..., requestOptions: .init(
    timeout: 30
))
```

### Custom Networking Client

The SDK allows you to customize the underlying `URLSession` used for HTTP requests. Use the `urlSession` option to provide your own configured `URLSession` instance.

```swift
import Foundation
import Api

let client = ApiClient(
    ...,
    urlSession: // Provide your implementation here
)
```

## Contributing

While we value open-source contributions to this SDK, this library is generated programmatically.
Additions made directly to this library would have to be moved over to our generation code,
otherwise they would be overwritten upon the next generated release. Feel free to open a PR as
a proof of concept, but know that we will not be able to merge it as-is. We suggest opening
an issue first to discuss with us!

On the other hand, contributions to the README are always very welcome!

## Available Methods

### `account`

| Method | Required Params | Summary | Description |
| --- | --- | --- | --- |
| [`getUsage()`](https://tradewatch.io/docs/api-reference/account/usage-statistics) | - | Usage statistics | Get the usage statistics of your API account |

### `currencies`

| Method | Required Params | Summary | Description |
| --- | --- | --- | --- |
| [`convert(from, to)`](https://tradewatch.io/docs/api-reference/currencies/conversion) | from, to | Conversion | Convert one symbol to another |
| [`getHistoricalOhlc(symbol, resolution, start, end)`](https://tradewatch.io/docs/api-reference/currencies/get-historical-ohlc) | symbol, resolution, start, end | Get Historical Ohlc | Get historical OHLC candles for a symbol in a selected resolution and time range. |
| [`getHistoricalTicks(symbol, start, end)`](https://tradewatch.io/docs/api-reference/currencies/get-historical-ticks) | symbol, start, end | Get Historical Ticks | Get raw historical ticks for a symbol in a selected time range using cursor pagination. |
| [`getInsights()`](https://tradewatch.io/docs/api-reference/currencies/get-insights) | - | Get Insights | Get recent currencies insights. |
| [`getQuote(symbol)`](https://tradewatch.io/docs/api-reference/currencies/last-quote) | symbol | Last Quote | Get the last quote tick for the provided symbol. |
| [`getQuotes(symbols)`](https://tradewatch.io/docs/api-reference/currencies/last-quotes) | symbols | Last Quotes | Get the last quote tick for the provided symbols. |
| [`getSymbols()`](https://tradewatch.io/docs/api-reference/currencies/available-symbols) | - | Available Symbols | Get list of available symbols |

### `crypto`

| Method | Required Params | Summary | Description |
| --- | --- | --- | --- |
| [`convert(from, to)`](https://tradewatch.io/docs/api-reference/crypto/conversion) | from, to | Conversion | Convert one symbol to another |
| [`getExchanges()`](https://tradewatch.io/docs/api-reference/crypto/available-exchanges) | - | Available Exchanges | Get list of available cryptocurrency exchanges |
| [`getHistoricalOhlc(symbol, resolution, start, end)`](https://tradewatch.io/docs/api-reference/crypto/get-historical-ohlc) | symbol, resolution, start, end | Get Historical Ohlc | Get historical OHLC candles for a symbol in a selected resolution and time range. |
| [`getHistoricalTicks(symbol, start, end)`](https://tradewatch.io/docs/api-reference/crypto/get-historical-ticks) | symbol, start, end | Get Historical Ticks | Get raw historical ticks for a symbol in a selected time range using cursor pagination. |
| [`getInsights()`](https://tradewatch.io/docs/api-reference/crypto/get-insights) | - | Get Insights | Get recent crypto insights. |
| [`getQuote(symbol)`](https://tradewatch.io/docs/api-reference/crypto/last-quote) | symbol | Last Quote | Get the last quote tick for the provided symbol. |
| [`getQuotes(symbols)`](https://tradewatch.io/docs/api-reference/crypto/last-quotes) | symbols | Last Quotes | Get the last quote tick for the provided symbols. |
| [`getSymbols()`](https://tradewatch.io/docs/api-reference/crypto/available-symbols) | - | Available Symbols | Get list of available symbols |

### `indices`

| Method | Required Params | Summary | Description |
| --- | --- | --- | --- |
| [`getHistoricalOhlc(symbol, resolution, start, end)`](https://tradewatch.io/docs/api-reference/indices/get-historical-ohlc) | symbol, resolution, start, end | Get Historical Ohlc | Get historical OHLC candles for a symbol in a selected resolution and time range. |
| [`getHistoricalTicks(symbol, start, end)`](https://tradewatch.io/docs/api-reference/indices/get-historical-ticks) | symbol, start, end | Get Historical Ticks | Get raw historical ticks for a symbol in a selected time range using cursor pagination. |
| [`getInsights()`](https://tradewatch.io/docs/api-reference/indices/get-insights) | - | Get Insights | Get recent indices insights. |
| [`getQuote(symbol)`](https://tradewatch.io/docs/api-reference/indices/last-quote) | symbol | Last Quote | Get the last quote tick for the provided symbol. |
| [`getQuotes(symbols)`](https://tradewatch.io/docs/api-reference/indices/last-quotes) | symbols | Last Quotes | Get the last quote tick for the provided symbols. |
| [`getSymbols()`](https://tradewatch.io/docs/api-reference/indices/available-symbols) | - | Available Symbols | Get list of available symbols |

### `stocks`

| Method | Required Params | Summary | Description |
| --- | --- | --- | --- |
| [`getHistoricalOhlc(symbol, resolution, start, end)`](https://tradewatch.io/docs/api-reference/stocks/get-historical-ohlc) | symbol, resolution, start, end | Get Historical Ohlc | Get historical OHLC candles for a symbol in a selected resolution and time range. |
| [`getHistoricalTicks(symbol, start, end)`](https://tradewatch.io/docs/api-reference/stocks/get-historical-ticks) | symbol, start, end | Get Historical Ticks | Get raw historical ticks for a symbol in a selected time range using cursor pagination. |
| [`getInsights()`](https://tradewatch.io/docs/api-reference/stocks/get-insights) | - | Get Insights | Get recent stocks insights. |
| [`getMarketHolidays(start, end)`](https://tradewatch.io/docs/api-reference/stocks/get-market-holidays) | start, end | Get Market Holidays | Get market holidays. It takes half-days into account. |
| [`getMarketStatus()`](https://tradewatch.io/docs/api-reference/stocks/get-market-status) | - | Get Market Status | Get the current status (open or closed) of a market. It takes holidays and half-days into account but does not factor in circuit breakers or halts. |
| [`getMarkets()`](https://tradewatch.io/docs/api-reference/stocks/get-markets) | - | Get Markets | Get details about the markets available in this API. |
| [`getQuote(symbol)`](https://tradewatch.io/docs/api-reference/stocks/last-quote) | symbol | Last Quote | Get the last quote tick for the provided symbol. |
| [`getQuotes(symbols)`](https://tradewatch.io/docs/api-reference/stocks/last-quotes) | symbols | Last Quotes | Get the last quote tick for the provided symbols. |
| [`getStockData(symbol)`](https://tradewatch.io/docs/api-reference/stocks/get-stock-data) | symbol | Get Stock Data | Get Stock Data |
| [`getSymbols()`](https://tradewatch.io/docs/api-reference/stocks/available-symbols) | - | Available Symbols | Get list of available symbols |
| [`getTradingHours(start, end)`](https://tradewatch.io/docs/api-reference/stocks/get-trading-hours) | start, end | Get Trading Hours | Get trading hours. It takes half-days into account. |
| [`stockGetCountries()`](https://tradewatch.io/docs/api-reference/stocks/available-countries) | - | Available Countries | Get list of available countries |

### `commodities`

| Method | Required Params | Summary | Description |
| --- | --- | --- | --- |
| [`getHistoricalOhlc(symbol, resolution, start, end)`](https://tradewatch.io/docs/api-reference/commodities/get-historical-ohlc) | symbol, resolution, start, end | Get Historical Ohlc | Get historical OHLC candles for a symbol in a selected resolution and time range. |
| [`getHistoricalTicks(symbol, start, end)`](https://tradewatch.io/docs/api-reference/commodities/get-historical-ticks) | symbol, start, end | Get Historical Ticks | Get raw historical ticks for a symbol in a selected time range using cursor pagination. |
| [`getInsights()`](https://tradewatch.io/docs/api-reference/commodities/get-insights) | - | Get Insights | Get recent commodities insights. |
| [`getQuote(symbol)`](https://tradewatch.io/docs/api-reference/commodities/last-quote) | symbol | Last Quote | Get the last quote tick for the provided symbol. |
| [`getQuotes(symbols)`](https://tradewatch.io/docs/api-reference/commodities/last-quotes) | symbols | Last Quotes | Get the last quote tick for the provided symbols. |
| [`getSymbols()`](https://tradewatch.io/docs/api-reference/commodities/available-symbols) | - | Available Symbols | Get list of available symbols |
| [`getTypes()`](https://tradewatch.io/docs/api-reference/commodities/available-types) | - | Available Types | Get list of available commodity types |
