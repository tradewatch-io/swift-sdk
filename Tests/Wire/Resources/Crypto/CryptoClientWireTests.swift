import Foundation
import Testing
import Api

@Suite("CryptoClient Wire Tests") struct CryptoClientWireTests {
    @Test func convert1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "info": {
                    "timestamp": 1704882030,
                    "rate": 1.23456
                  },
                  "query": {
                    "from": "from",
                    "to": "to",
                    "amount": 1.1,
                    "precision": 1
                  },
                  "result": 1.1
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CryptoConversion(
            info: ConversionInfo(
                timestamp: 1704882030,
                rate: 1.23456
            ),
            query: CryptoConversionQuery(
                from: "from",
                to: "to",
                amount: Optional(1.1),
                precision: Optional(1)
            ),
            result: 1.1
        )
        let response = try await client.crypto.convert(
            from: "from",
            to: "to",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func convert2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "info": {
                    "timestamp": 1,
                    "rate": 1.1
                  },
                  "query": {
                    "from": "from",
                    "to": "to",
                    "amount": 1e-8,
                    "precision": 1
                  },
                  "result": 1.1
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CryptoConversion(
            info: ConversionInfo(
                timestamp: 1,
                rate: 1.1
            ),
            query: CryptoConversionQuery(
                from: "from",
                to: "to",
                amount: Optional(1e-8),
                precision: Optional(1)
            ),
            result: 1.1
        )
        let response = try await client.crypto.convert(
            from: "from",
            to: "to",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getExchanges1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "items": [
                    {
                      "id": "id",
                      "name": "name",
                      "year_established": 1,
                      "country": "country",
                      "website": "website"
                    }
                  ]
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CryptoExchangesList(
            items: [
                CryptoExchangeItem(
                    id: "id",
                    name: "name",
                    yearEstablished: Optional(Nullable<Int>.value(1)),
                    country: Nullable<String>.value("country"),
                    website: "website"
                )
            ]
        )
        let response = try await client.crypto.getExchanges(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func getExchanges2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "items": [
                    {
                      "id": "id",
                      "name": "name",
                      "year_established": 1,
                      "country": "country",
                      "website": "website"
                    },
                    {
                      "id": "id",
                      "name": "name",
                      "year_established": 1,
                      "country": "country",
                      "website": "website"
                    }
                  ]
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CryptoExchangesList(
            items: [
                CryptoExchangeItem(
                    id: "id",
                    name: "name",
                    yearEstablished: Optional(Nullable<Int>.value(1)),
                    country: Nullable<String>.value("country"),
                    website: "website"
                ),
                CryptoExchangeItem(
                    id: "id",
                    name: "name",
                    yearEstablished: Optional(Nullable<Int>.value(1)),
                    country: Nullable<String>.value("country"),
                    website: "website"
                )
            ]
        )
        let response = try await client.crypto.getExchanges(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func getQuotes1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "items": [
                    {
                      "symbol": "string",
                      "ask": 1.23456,
                      "bid": 1.23456,
                      "mid": 1.23456,
                      "timestamp": 1704882030
                    }
                  ]
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LastQuotes(
            items: [
                LastQuote(
                    symbol: "string",
                    ask: 1.23456,
                    bid: 1.23456,
                    mid: 1.23456,
                    timestamp: 1704882030
                )
            ]
        )
        let response = try await client.crypto.getQuotes(
            symbols: "BTCUSD,SOLUSD",
            precision: 2,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getQuotes2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "items": [
                    {
                      "symbol": "symbol",
                      "ask": 1.1,
                      "bid": 1.1,
                      "mid": 1.1,
                      "timestamp": 1
                    },
                    {
                      "symbol": "symbol",
                      "ask": 1.1,
                      "bid": 1.1,
                      "mid": 1.1,
                      "timestamp": 1
                    }
                  ]
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LastQuotes(
            items: [
                LastQuote(
                    symbol: "symbol",
                    ask: 1.1,
                    bid: 1.1,
                    mid: 1.1,
                    timestamp: 1
                ),
                LastQuote(
                    symbol: "symbol",
                    ask: 1.1,
                    bid: 1.1,
                    mid: 1.1,
                    timestamp: 1
                )
            ]
        )
        let response = try await client.crypto.getQuotes(
            symbols: "symbols",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getQuote1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "symbol": "string",
                  "ask": 1.23456,
                  "bid": 1.23456,
                  "mid": 1.23456,
                  "timestamp": 1704882030
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LastQuote(
            symbol: "string",
            ask: 1.23456,
            bid: 1.23456,
            mid: 1.23456,
            timestamp: 1704882030
        )
        let response = try await client.crypto.getQuote(
            symbol: "BTCUSD",
            precision: 2,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getQuote2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "symbol": "symbol",
                  "ask": 1.1,
                  "bid": 1.1,
                  "mid": 1.1,
                  "timestamp": 1
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LastQuote(
            symbol: "symbol",
            ask: 1.1,
            bid: 1.1,
            mid: 1.1,
            timestamp: 1
        )
        let response = try await client.crypto.getQuote(
            symbol: "symbol",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getSymbols1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "items": [
                    {
                      "symbol": "symbol",
                      "name": "name"
                    }
                  ],
                  "total": 1,
                  "current_page": "current_page",
                  "current_page_backwards": "current_page_backwards",
                  "previous_page": "previous_page",
                  "next_page": "next_page"
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CursorPageTCustomizedSymbolsOutFull(
            items: [
                SymbolsOutFull(
                    symbol: "symbol",
                    name: "name"
                )
            ],
            total: Optional(Nullable<Int>.value(1)),
            currentPage: Optional(Nullable<String>.value("current_page")),
            currentPageBackwards: Optional(Nullable<String>.value("current_page_backwards")),
            previousPage: Optional(Nullable<String>.value("previous_page")),
            nextPage: Optional(Nullable<String>.value("next_page"))
        )
        let response = try await client.crypto.getSymbols(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func getSymbols2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "items": [
                    {
                      "symbol": "symbol",
                      "name": "name"
                    },
                    {
                      "symbol": "symbol",
                      "name": "name"
                    }
                  ],
                  "total": 1,
                  "current_page": "current_page",
                  "current_page_backwards": "current_page_backwards",
                  "previous_page": "previous_page",
                  "next_page": "next_page"
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CursorPageTCustomizedSymbolsOutFull(
            items: [
                SymbolsOutFull(
                    symbol: "symbol",
                    name: "name"
                ),
                SymbolsOutFull(
                    symbol: "symbol",
                    name: "name"
                )
            ],
            total: Optional(Nullable<Int>.value(1)),
            currentPage: Optional(Nullable<String>.value("current_page")),
            currentPageBackwards: Optional(Nullable<String>.value("current_page_backwards")),
            previousPage: Optional(Nullable<String>.value("previous_page")),
            nextPage: Optional(Nullable<String>.value("next_page"))
        )
        let response = try await client.crypto.getSymbols(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func getInsights1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "items": [
                    {
                      "timestamp": 1704882030,
                      "content": "content",
                      "meta_data": {}
                    }
                  ],
                  "total": 1,
                  "current_page": "current_page",
                  "current_page_backwards": "current_page_backwards",
                  "previous_page": "previous_page",
                  "next_page": "next_page"
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CursorPageTCustomizedNewsOut(
            items: [
                NewsOut(
                    timestamp: 1704882030,
                    content: "content",
                    metaData: NewsMetaData(

                    )
                )
            ],
            total: Optional(Nullable<Int>.value(1)),
            currentPage: Optional(Nullable<String>.value("current_page")),
            currentPageBackwards: Optional(Nullable<String>.value("current_page_backwards")),
            previousPage: Optional(Nullable<String>.value("previous_page")),
            nextPage: Optional(Nullable<String>.value("next_page"))
        )
        let response = try await client.crypto.getInsights(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func getInsights2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "items": [
                    {
                      "timestamp": 1,
                      "content": "content",
                      "meta_data": {
                        "markets": [
                          "markets",
                          "markets"
                        ],
                        "tickets": [
                          "tickets",
                          "tickets"
                        ],
                        "hashtags": [
                          "hashtags",
                          "hashtags"
                        ]
                      }
                    },
                    {
                      "timestamp": 1,
                      "content": "content",
                      "meta_data": {
                        "markets": [
                          "markets",
                          "markets"
                        ],
                        "tickets": [
                          "tickets",
                          "tickets"
                        ],
                        "hashtags": [
                          "hashtags",
                          "hashtags"
                        ]
                      }
                    }
                  ],
                  "total": 1,
                  "current_page": "current_page",
                  "current_page_backwards": "current_page_backwards",
                  "previous_page": "previous_page",
                  "next_page": "next_page"
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CursorPageTCustomizedNewsOut(
            items: [
                NewsOut(
                    timestamp: 1,
                    content: "content",
                    metaData: NewsMetaData(
                        markets: Optional([
                            "markets",
                            "markets"
                        ]),
                        tickets: Optional([
                            "tickets",
                            "tickets"
                        ]),
                        hashtags: Optional([
                            "hashtags",
                            "hashtags"
                        ])
                    )
                ),
                NewsOut(
                    timestamp: 1,
                    content: "content",
                    metaData: NewsMetaData(
                        markets: Optional([
                            "markets",
                            "markets"
                        ]),
                        tickets: Optional([
                            "tickets",
                            "tickets"
                        ]),
                        hashtags: Optional([
                            "hashtags",
                            "hashtags"
                        ])
                    )
                )
            ],
            total: Optional(Nullable<Int>.value(1)),
            currentPage: Optional(Nullable<String>.value("current_page")),
            currentPageBackwards: Optional(Nullable<String>.value("current_page_backwards")),
            previousPage: Optional(Nullable<String>.value("previous_page")),
            nextPage: Optional(Nullable<String>.value("next_page"))
        )
        let response = try await client.crypto.getInsights(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func getHistoricalOhlc1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "symbol": "string",
                  "resolution": "string",
                  "items": [
                    {
                      "time": 0,
                      "open_ask": 0,
                      "high_ask": 0,
                      "low_ask": 0,
                      "close_ask": 0,
                      "open_bid": 0,
                      "high_bid": 0,
                      "low_bid": 0,
                      "close_bid": 0
                    }
                  ]
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = HistoricalOhlcResponse(
            symbol: "string",
            resolution: "string",
            items: [
                HistoricalOhlcCandle(
                    time: 0,
                    openAsk: 0,
                    highAsk: 0,
                    lowAsk: 0,
                    closeAsk: 0,
                    openBid: 0,
                    highBid: 0,
                    lowBid: 0,
                    closeBid: 0
                )
            ]
        )
        let response = try await client.crypto.getHistoricalOhlc(
            symbol: "BTCUSD",
            resolution: .value86400,
            start: 1797206400,
            end: 1797552000,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getHistoricalOhlc2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "symbol": "symbol",
                  "resolution": "resolution",
                  "items": [
                    {
                      "time": 1,
                      "open_ask": 1.1,
                      "high_ask": 1.1,
                      "low_ask": 1.1,
                      "close_ask": 1.1,
                      "open_bid": 1.1,
                      "high_bid": 1.1,
                      "low_bid": 1.1,
                      "close_bid": 1.1
                    },
                    {
                      "time": 1,
                      "open_ask": 1.1,
                      "high_ask": 1.1,
                      "low_ask": 1.1,
                      "close_ask": 1.1,
                      "open_bid": 1.1,
                      "high_bid": 1.1,
                      "low_bid": 1.1,
                      "close_bid": 1.1
                    }
                  ]
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = HistoricalOhlcResponse(
            symbol: "symbol",
            resolution: "resolution",
            items: [
                HistoricalOhlcCandle(
                    time: 1,
                    openAsk: 1.1,
                    highAsk: 1.1,
                    lowAsk: 1.1,
                    closeAsk: 1.1,
                    openBid: 1.1,
                    highBid: 1.1,
                    lowBid: 1.1,
                    closeBid: 1.1
                ),
                HistoricalOhlcCandle(
                    time: 1,
                    openAsk: 1.1,
                    highAsk: 1.1,
                    lowAsk: 1.1,
                    closeAsk: 1.1,
                    openBid: 1.1,
                    highBid: 1.1,
                    lowBid: 1.1,
                    closeBid: 1.1
                )
            ]
        )
        let response = try await client.crypto.getHistoricalOhlc(
            symbol: "symbol",
            resolution: .value5,
            start: 1,
            end: 1,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getHistoricalTicks1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "items": [
                    {
                      "time": "2025-01-01T00:00:00Z",
                      "ask": 0,
                      "bid": 0,
                      "mid": 0
                    }
                  ]
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CursorPageTCustomizedHistoricalRawTick(
            items: [
                HistoricalRawTick(
                    time: try! Date("2025-01-01T00:00:00Z", strategy: .iso8601),
                    ask: 0,
                    bid: 0,
                    mid: 0
                )
            ]
        )
        let response = try await client.crypto.getHistoricalTicks(
            symbol: "BTCUSD",
            start: 1797345000,
            end: 1797345060,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getHistoricalTicks2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "items": [
                    {
                      "time": "2024-01-15T09:30:00Z",
                      "ask": 1.1,
                      "bid": 1.1,
                      "mid": 1.1
                    },
                    {
                      "time": "2024-01-15T09:30:00Z",
                      "ask": 1.1,
                      "bid": 1.1,
                      "mid": 1.1
                    }
                  ],
                  "total": 1,
                  "current_page": "current_page",
                  "current_page_backwards": "current_page_backwards",
                  "previous_page": "previous_page",
                  "next_page": "next_page"
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CursorPageTCustomizedHistoricalRawTick(
            items: [
                HistoricalRawTick(
                    time: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    ask: 1.1,
                    bid: 1.1,
                    mid: 1.1
                ),
                HistoricalRawTick(
                    time: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    ask: 1.1,
                    bid: 1.1,
                    mid: 1.1
                )
            ],
            total: Optional(Nullable<Int>.value(1)),
            currentPage: Optional(Nullable<String>.value("current_page")),
            currentPageBackwards: Optional(Nullable<String>.value("current_page_backwards")),
            previousPage: Optional(Nullable<String>.value("previous_page")),
            nextPage: Optional(Nullable<String>.value("next_page"))
        )
        let response = try await client.crypto.getHistoricalTicks(
            symbol: "symbol",
            start: 1,
            end: 1,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}