# Reference
## account
<details><summary><code>client.account.<a href="/Sources/Resources/Account/AccountClient.swift">getUsage</a>(limit: Int?, interval: AccountUsageStatisticsInterval?, requestOptions: RequestOptions?) -> AccountUsageStatisticsInput</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the usage statistics of your API account
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.account.getUsage()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**limit:** `Int?` — The number of data points to return (max 168).
    
</dd>
</dl>

<dl>
<dd>

**interval:** `AccountUsageStatisticsInterval?` — The time interval for the usage statistics.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## currencies
<details><summary><code>client.currencies.<a href="/Sources/Resources/Currencies/CurrenciesClient.swift">convert</a>(from: String, to: String, amount: Double?, precision: Int?, requestOptions: RequestOptions?) -> Conversion</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Convert one symbol to another
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.currencies.convert(
        from: "EUR",
        to: "USD",
        amount: 1000,
        precision: 2
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**from:** `String` — The symbol you want to convert from.
    
</dd>
</dl>

<dl>
<dd>

**to:** `String` — The symbol you want to convert to.
    
</dd>
</dl>

<dl>
<dd>

**amount:** `Double?` — The amount to be converted.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Int?` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.currencies.<a href="/Sources/Resources/Currencies/CurrenciesClient.swift">getQuotes</a>(symbols: String, precision: Int?, requestOptions: RequestOptions?) -> LastQuotes</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbols.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.currencies.getQuotes(
        symbols: "EURUSD,GBPUSD",
        precision: 4
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbols:** `String` — Comma separated list of symbols.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Int?` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.currencies.<a href="/Sources/Resources/Currencies/CurrenciesClient.swift">getQuote</a>(symbol: String, precision: Int?, requestOptions: RequestOptions?) -> LastQuote</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbol.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.currencies.getQuote(
        symbol: "EURUSD",
        precision: 4
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` — The symbol to get the quote for.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Int?` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.currencies.<a href="/Sources/Resources/Currencies/CurrenciesClient.swift">getSymbols</a>(size: Int?, mode: String?, type: String?, country: String?, cursor: String?, requestOptions: RequestOptions?) -> CursorPageTCustomizedSymbolsOutFull</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get list of available symbols
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.currencies.getSymbols()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**size:** `Int?` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**mode:** `String?` — The mode of the response.
    
</dd>
</dl>

<dl>
<dd>

**type:** `String?` — Type of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**country:** `String?` — Country of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.currencies.<a href="/Sources/Resources/Currencies/CurrenciesClient.swift">getInsights</a>(cursor: String?, size: Int?, requestOptions: RequestOptions?) -> CursorPageTCustomizedNewsOut</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get recent currencies insights.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.currencies.getInsights()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**cursor:** `String?` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**size:** `Int?` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.currencies.<a href="/Sources/Resources/Currencies/CurrenciesClient.swift">getHistoricalOhlc</a>(symbol: String, resolution: HistoricalDataResolution, start: Int, end: Int, requestOptions: RequestOptions?) -> HistoricalOhlcResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get historical OHLC candles for a symbol in a selected resolution and time range.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.currencies.getHistoricalOhlc(
        symbol: "EURUSD",
        resolution: .value86400,
        start: 1797206400,
        end: 1797552000
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**resolution:** `HistoricalDataResolution` — Resolution in seconds.
    
</dd>
</dl>

<dl>
<dd>

**start:** `Int` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end:** `Int` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.currencies.<a href="/Sources/Resources/Currencies/CurrenciesClient.swift">getHistoricalTicks</a>(symbol: String, start: Int, end: Int, cursor: String?, limit: Int?, requestOptions: RequestOptions?) -> CursorPageTCustomizedHistoricalRawTick</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get raw historical ticks for a symbol in a selected time range using cursor pagination.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.currencies.getHistoricalTicks(
        symbol: "EURUSD",
        start: 1797345000,
        end: 1797345060
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**start:** `Int` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end:** `Int` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` — The number of ticks per page.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## crypto
<details><summary><code>client.crypto.<a href="/Sources/Resources/Crypto/CryptoClient.swift">convert</a>(from: String, to: String, amount: Double?, precision: Int?, requestOptions: RequestOptions?) -> CryptoConversion</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Convert one symbol to another
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.crypto.convert(
        from: "from",
        to: "to"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**from:** `String` — The symbol you want to convert from.
    
</dd>
</dl>

<dl>
<dd>

**to:** `String` — The symbol you want to convert to.
    
</dd>
</dl>

<dl>
<dd>

**amount:** `Double?` — The amount to be converted.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Int?` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.crypto.<a href="/Sources/Resources/Crypto/CryptoClient.swift">getExchanges</a>(requestOptions: RequestOptions?) -> CryptoExchangesList</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get list of available cryptocurrency exchanges
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.crypto.getExchanges()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.crypto.<a href="/Sources/Resources/Crypto/CryptoClient.swift">getQuotes</a>(symbols: String, precision: Int?, requestOptions: RequestOptions?) -> LastQuotes</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbols.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.crypto.getQuotes(
        symbols: "BTCUSD,SOLUSD",
        precision: 2
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbols:** `String` — Comma separated list of symbols.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Int?` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.crypto.<a href="/Sources/Resources/Crypto/CryptoClient.swift">getQuote</a>(symbol: String, precision: Int?, requestOptions: RequestOptions?) -> LastQuote</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbol.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.crypto.getQuote(
        symbol: "BTCUSD",
        precision: 2
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` — The symbol to get the quote for.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Int?` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.crypto.<a href="/Sources/Resources/Crypto/CryptoClient.swift">getSymbols</a>(size: Int?, mode: String?, type: String?, country: String?, cursor: String?, requestOptions: RequestOptions?) -> CursorPageTCustomizedSymbolsOutFull</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get list of available symbols
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.crypto.getSymbols()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**size:** `Int?` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**mode:** `String?` — The mode of the response.
    
</dd>
</dl>

<dl>
<dd>

**type:** `String?` — Type of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**country:** `String?` — Country of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.crypto.<a href="/Sources/Resources/Crypto/CryptoClient.swift">getInsights</a>(cursor: String?, size: Int?, requestOptions: RequestOptions?) -> CursorPageTCustomizedNewsOut</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get recent crypto insights.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.crypto.getInsights()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**cursor:** `String?` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**size:** `Int?` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.crypto.<a href="/Sources/Resources/Crypto/CryptoClient.swift">getHistoricalOhlc</a>(symbol: String, resolution: HistoricalDataResolution, start: Int, end: Int, requestOptions: RequestOptions?) -> HistoricalOhlcResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get historical OHLC candles for a symbol in a selected resolution and time range.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.crypto.getHistoricalOhlc(
        symbol: "BTCUSD",
        resolution: .value86400,
        start: 1797206400,
        end: 1797552000
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**resolution:** `HistoricalDataResolution` — Resolution in seconds.
    
</dd>
</dl>

<dl>
<dd>

**start:** `Int` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end:** `Int` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.crypto.<a href="/Sources/Resources/Crypto/CryptoClient.swift">getHistoricalTicks</a>(symbol: String, start: Int, end: Int, cursor: String?, limit: Int?, requestOptions: RequestOptions?) -> CursorPageTCustomizedHistoricalRawTick</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get raw historical ticks for a symbol in a selected time range using cursor pagination.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.crypto.getHistoricalTicks(
        symbol: "BTCUSD",
        start: 1797345000,
        end: 1797345060
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**start:** `Int` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end:** `Int` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` — The number of ticks per page.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## indices
<details><summary><code>client.indices.<a href="/Sources/Resources/Indices/IndicesClient.swift">getQuotes</a>(symbols: String, precision: Int?, requestOptions: RequestOptions?) -> LastQuotes</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbols.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.indices.getQuotes(
        symbols: "SP500,NAS100",
        precision: 2
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbols:** `String` — Comma separated list of symbols.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Int?` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.indices.<a href="/Sources/Resources/Indices/IndicesClient.swift">getQuote</a>(symbol: String, precision: Int?, requestOptions: RequestOptions?) -> LastQuote</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbol.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.indices.getQuote(
        symbol: "SP500",
        precision: 2
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` — The symbol to get the quote for.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Int?` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.indices.<a href="/Sources/Resources/Indices/IndicesClient.swift">getSymbols</a>(size: Int?, mode: String?, type: String?, country: String?, cursor: String?, requestOptions: RequestOptions?) -> CursorPageTCustomizedSymbolsOutFull</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get list of available symbols
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.indices.getSymbols()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**size:** `Int?` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**mode:** `String?` — The mode of the response.
    
</dd>
</dl>

<dl>
<dd>

**type:** `String?` — Type of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**country:** `String?` — Country of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.indices.<a href="/Sources/Resources/Indices/IndicesClient.swift">getInsights</a>(cursor: String?, size: Int?, requestOptions: RequestOptions?) -> CursorPageTCustomizedNewsOut</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get recent indices insights.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.indices.getInsights()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**cursor:** `String?` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**size:** `Int?` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.indices.<a href="/Sources/Resources/Indices/IndicesClient.swift">getHistoricalOhlc</a>(symbol: String, resolution: HistoricalDataResolution, start: Int, end: Int, requestOptions: RequestOptions?) -> HistoricalOhlcResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get historical OHLC candles for a symbol in a selected resolution and time range.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.indices.getHistoricalOhlc(
        symbol: "SP500",
        resolution: .value86400,
        start: 1797206400,
        end: 1797552000
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**resolution:** `HistoricalDataResolution` — Resolution in seconds.
    
</dd>
</dl>

<dl>
<dd>

**start:** `Int` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end:** `Int` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.indices.<a href="/Sources/Resources/Indices/IndicesClient.swift">getHistoricalTicks</a>(symbol: String, start: Int, end: Int, cursor: String?, limit: Int?, requestOptions: RequestOptions?) -> CursorPageTCustomizedHistoricalRawTick</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get raw historical ticks for a symbol in a selected time range using cursor pagination.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.indices.getHistoricalTicks(
        symbol: "SP500",
        start: 1797345000,
        end: 1797345060
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**start:** `Int` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end:** `Int` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` — The number of ticks per page.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## stocks
<details><summary><code>client.stocks.<a href="/Sources/Resources/Stocks/StocksClient.swift">getQuotes</a>(symbols: String, precision: Int?, requestOptions: RequestOptions?) -> LastQuotes</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbols.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.stocks.getQuotes(
        symbols: "AAPL,MSFT",
        precision: 2
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbols:** `String` — Comma separated list of symbols.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Int?` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/Sources/Resources/Stocks/StocksClient.swift">getQuote</a>(symbol: String, precision: Int?, requestOptions: RequestOptions?) -> LastQuote</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbol.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.stocks.getQuote(
        symbol: "AAPL",
        precision: 2
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` — The symbol to get the quote for.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Int?` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/Sources/Resources/Stocks/StocksClient.swift">getSymbols</a>(size: Int?, mode: String?, type: String?, country: String?, cursor: String?, requestOptions: RequestOptions?) -> CursorPageTCustomizedSymbolsOutFullStocks</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get list of available symbols
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.stocks.getSymbols()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**size:** `Int?` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**mode:** `String?` — The mode of the response.
    
</dd>
</dl>

<dl>
<dd>

**type:** `String?` — Type of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**country:** `String?` — Country of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/Sources/Resources/Stocks/StocksClient.swift">getInsights</a>(cursor: String?, size: Int?, requestOptions: RequestOptions?) -> CursorPageTCustomizedNewsOut</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get recent stocks insights.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.stocks.getInsights()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**cursor:** `String?` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**size:** `Int?` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/Sources/Resources/Stocks/StocksClient.swift">stockGetCountries</a>(requestOptions: RequestOptions?) -> CountriesList</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get list of available countries
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.stocks.stockGetCountries()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/Sources/Resources/Stocks/StocksClient.swift">getMarkets</a>(mic: String?, requestOptions: RequestOptions?) -> [MarketResponse]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get details about the markets available in this API.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.stocks.getMarkets(mic: "XNYS")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**mic:** `String?` — Optional list of comma separated MIC codes for which market to show data for. All market will be included if MIC code is not specified.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/Sources/Resources/Stocks/StocksClient.swift">getMarketStatus</a>(mic: String?, requestOptions: RequestOptions?) -> [MarketStatusResponse]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the current status (open or closed) of a market. It takes holidays and half-days into account but does not factor in circuit breakers or halts.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.stocks.getMarketStatus(mic: "XNYS")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**mic:** `String?` — Optional list of comma separated MIC codes for which market to show data for. All market will be included if MIC code is not specified.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/Sources/Resources/Stocks/StocksClient.swift">getTradingHours</a>(mic: String?, start: CalendarDate, end: CalendarDate, requestOptions: RequestOptions?) -> [TradingHoursResponse]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get trading hours. It takes half-days into account.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.stocks.getTradingHours(
        mic: "XNAS",
        start: CalendarDate("2025-01-01")!,
        end: CalendarDate("2025-01-31")!
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**mic:** `String?` — Optional list of comma separated MIC codes for which market to show data for. All market will be included if MIC code is not specified.
    
</dd>
</dl>

<dl>
<dd>

**start:** `CalendarDate` — Show holidays starting at this date.
    
</dd>
</dl>

<dl>
<dd>

**end:** `CalendarDate` — Show holidays until this date.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/Sources/Resources/Stocks/StocksClient.swift">getMarketHolidays</a>(mic: String?, start: CalendarDate, end: CalendarDate, requestOptions: RequestOptions?) -> [MarketHolidayResponse]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get market holidays. It takes half-days into account.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.stocks.getMarketHolidays(
        mic: "XNYS",
        start: CalendarDate("2026-02-20")!,
        end: CalendarDate("2026-02-27")!
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**mic:** `String?` — Specify comma separated list of MIC codes for which market to show data for.
    
</dd>
</dl>

<dl>
<dd>

**start:** `CalendarDate` — Show holidays starting at this date.
    
</dd>
</dl>

<dl>
<dd>

**end:** `CalendarDate` — Show holidays until this date.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/Sources/Resources/Stocks/StocksClient.swift">getStockData</a>(symbol: String, requestOptions: RequestOptions?) -> StockDataFlatResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.stocks.getStockData(symbol: "AAPL")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/Sources/Resources/Stocks/StocksClient.swift">getHistoricalOhlc</a>(symbol: String, resolution: HistoricalDataResolution, start: Int, end: Int, requestOptions: RequestOptions?) -> HistoricalOhlcResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get historical OHLC candles for a symbol in a selected resolution and time range.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.stocks.getHistoricalOhlc(
        symbol: "AAPL",
        resolution: .value86400,
        start: 1797206400,
        end: 1797552000
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**resolution:** `HistoricalDataResolution` — Resolution in seconds.
    
</dd>
</dl>

<dl>
<dd>

**start:** `Int` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end:** `Int` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.stocks.<a href="/Sources/Resources/Stocks/StocksClient.swift">getHistoricalTicks</a>(symbol: String, start: Int, end: Int, cursor: String?, limit: Int?, requestOptions: RequestOptions?) -> CursorPageTCustomizedHistoricalRawTick</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get raw historical ticks for a symbol in a selected time range using cursor pagination.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.stocks.getHistoricalTicks(
        symbol: "AAPL",
        start: 1797345000,
        end: 1797345060
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**start:** `Int` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end:** `Int` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` — The number of ticks per page.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## commodities
<details><summary><code>client.commodities.<a href="/Sources/Resources/Commodities/CommoditiesClient.swift">getQuotes</a>(symbols: String, precision: Int?, requestOptions: RequestOptions?) -> LastQuotes</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbols.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.commodities.getQuotes(
        symbols: "GOLD,BRENT",
        precision: 2
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbols:** `String` — Comma separated list of symbols.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Int?` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.commodities.<a href="/Sources/Resources/Commodities/CommoditiesClient.swift">getQuote</a>(symbol: String, precision: Int?, requestOptions: RequestOptions?) -> LastQuote</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get the last quote tick for the provided symbol.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.commodities.getQuote(
        symbol: "GOLD",
        precision: 2
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` — The symbol to get the quote for.
    
</dd>
</dl>

<dl>
<dd>

**precision:** `Int?` — The decimal precision of the result.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.commodities.<a href="/Sources/Resources/Commodities/CommoditiesClient.swift">getSymbols</a>(size: Int?, mode: String?, type: String?, country: String?, cursor: String?, requestOptions: RequestOptions?) -> CursorPageTCustomizedSymbolsOutFull</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get list of available symbols
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.commodities.getSymbols()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**size:** `Int?` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**mode:** `String?` — The mode of the response.
    
</dd>
</dl>

<dl>
<dd>

**type:** `String?` — Type of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**country:** `String?` — Country of the instrument.
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.commodities.<a href="/Sources/Resources/Commodities/CommoditiesClient.swift">getInsights</a>(cursor: String?, size: Int?, requestOptions: RequestOptions?) -> CursorPageTCustomizedNewsOut</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get recent commodities insights.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.commodities.getInsights()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**cursor:** `String?` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**size:** `Int?` — The number of items per page.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.commodities.<a href="/Sources/Resources/Commodities/CommoditiesClient.swift">getTypes</a>(requestOptions: RequestOptions?) -> CommodityTypesList</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get list of available commodity types
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.commodities.getTypes()
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.commodities.<a href="/Sources/Resources/Commodities/CommoditiesClient.swift">getHistoricalOhlc</a>(symbol: String, resolution: HistoricalDataResolution, start: Int, end: Int, requestOptions: RequestOptions?) -> HistoricalOhlcResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get historical OHLC candles for a symbol in a selected resolution and time range.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.commodities.getHistoricalOhlc(
        symbol: "GOLD",
        resolution: .value86400,
        start: 1797206400,
        end: 1797552000
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**resolution:** `HistoricalDataResolution` — Resolution in seconds.
    
</dd>
</dl>

<dl>
<dd>

**start:** `Int` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end:** `Int` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.commodities.<a href="/Sources/Resources/Commodities/CommoditiesClient.swift">getHistoricalTicks</a>(symbol: String, start: Int, end: Int, cursor: String?, limit: Int?, requestOptions: RequestOptions?) -> CursorPageTCustomizedHistoricalRawTick</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Get raw historical ticks for a symbol in a selected time range using cursor pagination.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(apiKey: "<value>")

    _ = try await client.commodities.getHistoricalTicks(
        symbol: "GOLD",
        start: 1797345000,
        end: 1797345060
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**symbol:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**start:** `Int` — Unix timestamp (inclusive).
    
</dd>
</dl>

<dl>
<dd>

**end:** `Int` — Unix timestamp (exclusive).
    
</dd>
</dl>

<dl>
<dd>

**cursor:** `String?` — Cursor for the next page
    
</dd>
</dl>

<dl>
<dd>

**limit:** `Int?` — The number of ticks per page.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

