import Foundation
import Testing
import Api

@Suite("StocksClient Wire Tests") struct StocksClientWireTests {
    @Test func getQuotes1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "items": [
                    {
                      "symbol": "symbol",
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
                    symbol: "symbol",
                    ask: 1.23456,
                    bid: 1.23456,
                    mid: 1.23456,
                    timestamp: 1704882030
                )
            ]
        )
        let response = try await client.stocks.getQuotes(
            symbols: "symbols",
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
        let response = try await client.stocks.getQuotes(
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
                  "symbol": "symbol",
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
            symbol: "symbol",
            ask: 1.23456,
            bid: 1.23456,
            mid: 1.23456,
            timestamp: 1704882030
        )
        let response = try await client.stocks.getQuote(
            symbol: "symbol",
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
        let response = try await client.stocks.getQuote(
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
                      "name": "name",
                      "country": "country",
                      "description": "description"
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
        let expectedResponse = CursorPageTCustomizedSymbolsOutFullStocks(
            items: [
                SymbolsOutFullStocks(
                    symbol: "symbol",
                    name: "name",
                    country: "country",
                    description: "description"
                )
            ],
            total: Optional(Nullable<Int>.value(1)),
            currentPage: Optional(Nullable<String>.value("current_page")),
            currentPageBackwards: Optional(Nullable<String>.value("current_page_backwards")),
            previousPage: Optional(Nullable<String>.value("previous_page")),
            nextPage: Optional(Nullable<String>.value("next_page"))
        )
        let response = try await client.stocks.getSymbols(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
                      "name": "name",
                      "country": "country",
                      "description": "description"
                    },
                    {
                      "symbol": "symbol",
                      "name": "name",
                      "country": "country",
                      "description": "description"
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
        let expectedResponse = CursorPageTCustomizedSymbolsOutFullStocks(
            items: [
                SymbolsOutFullStocks(
                    symbol: "symbol",
                    name: "name",
                    country: "country",
                    description: "description"
                ),
                SymbolsOutFullStocks(
                    symbol: "symbol",
                    name: "name",
                    country: "country",
                    description: "description"
                )
            ],
            total: Optional(Nullable<Int>.value(1)),
            currentPage: Optional(Nullable<String>.value("current_page")),
            currentPageBackwards: Optional(Nullable<String>.value("current_page_backwards")),
            previousPage: Optional(Nullable<String>.value("previous_page")),
            nextPage: Optional(Nullable<String>.value("next_page"))
        )
        let response = try await client.stocks.getSymbols(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
        let response = try await client.stocks.getInsights(requestOptions: RequestOptions(additionalHeaders: stub.headers))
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
        let response = try await client.stocks.getInsights(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func stockGetCountries1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "items": [
                    {
                      "symbol": "symbol"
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
        let expectedResponse = CountriesList(
            items: [
                CountryObj(
                    symbol: "symbol"
                )
            ]
        )
        let response = try await client.stocks.stockGetCountries(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func stockGetCountries2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "items": [
                    {
                      "symbol": "symbol"
                    },
                    {
                      "symbol": "symbol"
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
        let expectedResponse = CountriesList(
            items: [
                CountryObj(
                    symbol: "symbol"
                ),
                CountryObj(
                    symbol: "symbol"
                )
            ]
        )
        let response = try await client.stocks.stockGetCountries(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func getMarkets1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                [
                  {
                    "mic": "XNYS",
                    "exchange": "New York Stock Exchange",
                    "acronym": "acronym",
                    "lei": "5493000F4ZO33MV32P92",
                    "url": "https://www.nyse.com/index",
                    "city": "New York",
                    "country": "United States",
                    "country_code": "US",
                    "flag": "🇺🇸",
                    "currency_name": "US dollar",
                    "currency_code": "USD",
                    "currency_symbol": "$",
                    "region": "North America",
                    "timezone": "America/New_York",
                    "timezone_abbr": "EDT",
                    "utc_offset": "-0400",
                    "dst": true,
                    "previous_dst_transition": "2023-01-15",
                    "next_dst_transition": "2023-01-15",
                    "working_days": [
                      "Monday",
                      "Tuesday",
                      "Wednesday",
                      "Thursday",
                      "Friday"
                    ],
                    "open_time": "09:30",
                    "close_time": "16:00",
                    "early_close_time": "early_close_time"
                  }
                ]
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            MarketResponse(
                mic: "XNYS",
                exchange: "New York Stock Exchange",
                acronym: Nullable<String>.value("acronym"),
                lei: "5493000F4ZO33MV32P92",
                url: "https://www.nyse.com/index",
                city: "New York",
                country: "United States",
                countryCode: "US",
                flag: "🇺🇸",
                currencyName: "US dollar",
                currencyCode: "USD",
                currencySymbol: "$",
                region: "North America",
                timezone: "America/New_York",
                timezoneAbbr: "EDT",
                utcOffset: "-0400",
                dst: true,
                previousDstTransition: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                nextDstTransition: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                workingDays: [
                    .monday,
                    .tuesday,
                    .wednesday,
                    .thursday,
                    .friday
                ],
                openTime: "09:30",
                closeTime: "16:00",
                earlyCloseTime: Nullable<String>.value("early_close_time")
            )
        ]
        let response = try await client.stocks.getMarkets(
            mic: "XNYS",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getMarkets2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                [
                  {
                    "mic": "mic",
                    "exchange": "exchange",
                    "acronym": "acronym",
                    "lei": "lei",
                    "url": "url",
                    "city": "city",
                    "country": "country",
                    "country_code": "country_code",
                    "flag": "flag",
                    "currency_name": "currency_name",
                    "currency_code": "currency_code",
                    "currency_symbol": "currency_symbol",
                    "region": "region",
                    "timezone": "timezone",
                    "timezone_abbr": "timezone_abbr",
                    "utc_offset": "utc_offset",
                    "dst": true,
                    "previous_dst_transition": "2023-01-15",
                    "next_dst_transition": "2023-01-15",
                    "working_days": [
                      "Monday",
                      "Monday"
                    ],
                    "open_time": "open_time",
                    "close_time": "close_time",
                    "early_close_time": "early_close_time"
                  },
                  {
                    "mic": "mic",
                    "exchange": "exchange",
                    "acronym": "acronym",
                    "lei": "lei",
                    "url": "url",
                    "city": "city",
                    "country": "country",
                    "country_code": "country_code",
                    "flag": "flag",
                    "currency_name": "currency_name",
                    "currency_code": "currency_code",
                    "currency_symbol": "currency_symbol",
                    "region": "region",
                    "timezone": "timezone",
                    "timezone_abbr": "timezone_abbr",
                    "utc_offset": "utc_offset",
                    "dst": true,
                    "previous_dst_transition": "2023-01-15",
                    "next_dst_transition": "2023-01-15",
                    "working_days": [
                      "Monday",
                      "Monday"
                    ],
                    "open_time": "open_time",
                    "close_time": "close_time",
                    "early_close_time": "early_close_time"
                  }
                ]
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            MarketResponse(
                mic: "mic",
                exchange: "exchange",
                acronym: Nullable<String>.value("acronym"),
                lei: "lei",
                url: "url",
                city: "city",
                country: "country",
                countryCode: "country_code",
                flag: "flag",
                currencyName: "currency_name",
                currencyCode: "currency_code",
                currencySymbol: "currency_symbol",
                region: "region",
                timezone: "timezone",
                timezoneAbbr: "timezone_abbr",
                utcOffset: "utc_offset",
                dst: true,
                previousDstTransition: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                nextDstTransition: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                workingDays: [
                    .monday,
                    .monday
                ],
                openTime: "open_time",
                closeTime: "close_time",
                earlyCloseTime: Nullable<String>.value("early_close_time")
            ),
            MarketResponse(
                mic: "mic",
                exchange: "exchange",
                acronym: Nullable<String>.value("acronym"),
                lei: "lei",
                url: "url",
                city: "city",
                country: "country",
                countryCode: "country_code",
                flag: "flag",
                currencyName: "currency_name",
                currencyCode: "currency_code",
                currencySymbol: "currency_symbol",
                region: "region",
                timezone: "timezone",
                timezoneAbbr: "timezone_abbr",
                utcOffset: "utc_offset",
                dst: true,
                previousDstTransition: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                nextDstTransition: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                workingDays: [
                    .monday,
                    .monday
                ],
                openTime: "open_time",
                closeTime: "close_time",
                earlyCloseTime: Nullable<String>.value("early_close_time")
            )
        ]
        let response = try await client.stocks.getMarkets(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func getMarketStatus1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                [
                  {
                    "mic": "XNYS",
                    "day_of_week": "Wednesday",
                    "is_weekend": false,
                    "is_business_day": true,
                    "status": "Open",
                    "is_early_close": true,
                    "local_time": "2024-01-15T09:30:00Z",
                    "open_time": "2024-01-15T09:30:00Z",
                    "close_time": "2024-01-15T09:30:00Z",
                    "holiday_name": "holiday_name"
                  }
                ]
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            MarketStatusResponse(
                mic: "XNYS",
                dayOfWeek: "Wednesday",
                isWeekend: false,
                isBusinessDay: true,
                status: .open,
                isEarlyClose: Nullable<Bool>.value(true),
                localTime: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                openTime: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                closeTime: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                holidayName: Optional(Nullable<String>.value("holiday_name"))
            )
        ]
        let response = try await client.stocks.getMarketStatus(
            mic: "XNYS",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getMarketStatus2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                [
                  {
                    "mic": "mic",
                    "day_of_week": "day_of_week",
                    "is_weekend": true,
                    "is_business_day": true,
                    "status": "Open",
                    "is_early_close": true,
                    "local_time": "2024-01-15T09:30:00Z",
                    "open_time": "2024-01-15T09:30:00Z",
                    "close_time": "2024-01-15T09:30:00Z",
                    "holiday_name": "holiday_name"
                  },
                  {
                    "mic": "mic",
                    "day_of_week": "day_of_week",
                    "is_weekend": true,
                    "is_business_day": true,
                    "status": "Open",
                    "is_early_close": true,
                    "local_time": "2024-01-15T09:30:00Z",
                    "open_time": "2024-01-15T09:30:00Z",
                    "close_time": "2024-01-15T09:30:00Z",
                    "holiday_name": "holiday_name"
                  }
                ]
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            MarketStatusResponse(
                mic: "mic",
                dayOfWeek: "day_of_week",
                isWeekend: true,
                isBusinessDay: true,
                status: .open,
                isEarlyClose: Nullable<Bool>.value(true),
                localTime: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                openTime: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                closeTime: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                holidayName: Optional(Nullable<String>.value("holiday_name"))
            ),
            MarketStatusResponse(
                mic: "mic",
                dayOfWeek: "day_of_week",
                isWeekend: true,
                isBusinessDay: true,
                status: .open,
                isEarlyClose: Nullable<Bool>.value(true),
                localTime: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                openTime: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                closeTime: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                holidayName: Optional(Nullable<String>.value("holiday_name"))
            )
        ]
        let response = try await client.stocks.getMarketStatus(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func getTradingHours1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                [
                  {
                    "open_time": "2025-01-01T00:00:00Z",
                    "holiday_name": "string",
                    "date": "string",
                    "is_early_close": false,
                    "close_time": "2025-01-01T00:00:00Z",
                    "day_of_week": "string",
                    "mic": "string"
                  }
                ]
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            TradingHoursResponse(
                openTime: try! Date("2025-01-01T00:00:00Z", strategy: .iso8601),
                holidayName: Nullable<String>.value("string"),
                date: "string",
                isEarlyClose: false,
                closeTime: try! Date("2025-01-01T00:00:00Z", strategy: .iso8601),
                dayOfWeek: "string",
                mic: "string"
            )
        ]
        let response = try await client.stocks.getTradingHours(
            mic: "XNAS",
            start: CalendarDate("2025-01-01")!,
            end: CalendarDate("2025-01-31")!,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getTradingHours2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                [
                  {
                    "mic": "mic",
                    "date": "date",
                    "day_of_week": "day_of_week",
                    "is_early_close": true,
                    "open_time": "2024-01-15T09:30:00Z",
                    "close_time": "2024-01-15T09:30:00Z",
                    "holiday_name": "holiday_name"
                  },
                  {
                    "mic": "mic",
                    "date": "date",
                    "day_of_week": "day_of_week",
                    "is_early_close": true,
                    "open_time": "2024-01-15T09:30:00Z",
                    "close_time": "2024-01-15T09:30:00Z",
                    "holiday_name": "holiday_name"
                  }
                ]
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            TradingHoursResponse(
                mic: "mic",
                date: "date",
                dayOfWeek: "day_of_week",
                isEarlyClose: true,
                openTime: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                closeTime: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                holidayName: Nullable<String>.value("holiday_name")
            ),
            TradingHoursResponse(
                mic: "mic",
                date: "date",
                dayOfWeek: "day_of_week",
                isEarlyClose: true,
                openTime: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                closeTime: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                holidayName: Nullable<String>.value("holiday_name")
            )
        ]
        let response = try await client.stocks.getTradingHours(
            start: CalendarDate("2023-01-15")!,
            end: CalendarDate("2023-01-15")!,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getMarketHolidays1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                [
                  {
                    "exchange": "New York Stock Exchange",
                    "flag": "🇺🇸",
                    "mic": "XNYS",
                    "date": "2024-11-29",
                    "day_of_week": "Friday",
                    "is_weekend": false,
                    "is_business_day": true,
                    "holiday_name": "holiday_name",
                    "is_early_close": true,
                    "open_time": "2024-01-15T09:30:00Z",
                    "close_time": "2024-01-15T09:30:00Z"
                  }
                ]
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            MarketHolidayResponse(
                exchange: "New York Stock Exchange",
                flag: "🇺🇸",
                mic: "XNYS",
                date: "2024-11-29",
                dayOfWeek: "Friday",
                isWeekend: false,
                isBusinessDay: true,
                holidayName: Nullable<String>.value("holiday_name"),
                isEarlyClose: Nullable<Bool>.value(true),
                openTime: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                closeTime: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))
            )
        ]
        let response = try await client.stocks.getMarketHolidays(
            mic: "XNYS",
            start: CalendarDate("2026-02-17")!,
            end: CalendarDate("2026-02-24")!,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getMarketHolidays2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                [
                  {
                    "exchange": "exchange",
                    "flag": "flag",
                    "mic": "mic",
                    "date": "date",
                    "day_of_week": "day_of_week",
                    "is_weekend": true,
                    "is_business_day": true,
                    "holiday_name": "holiday_name",
                    "is_early_close": true,
                    "open_time": "2024-01-15T09:30:00Z",
                    "close_time": "2024-01-15T09:30:00Z"
                  },
                  {
                    "exchange": "exchange",
                    "flag": "flag",
                    "mic": "mic",
                    "date": "date",
                    "day_of_week": "day_of_week",
                    "is_weekend": true,
                    "is_business_day": true,
                    "holiday_name": "holiday_name",
                    "is_early_close": true,
                    "open_time": "2024-01-15T09:30:00Z",
                    "close_time": "2024-01-15T09:30:00Z"
                  }
                ]
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            MarketHolidayResponse(
                exchange: "exchange",
                flag: "flag",
                mic: "mic",
                date: "date",
                dayOfWeek: "day_of_week",
                isWeekend: true,
                isBusinessDay: true,
                holidayName: Nullable<String>.value("holiday_name"),
                isEarlyClose: Nullable<Bool>.value(true),
                openTime: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                closeTime: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))
            ),
            MarketHolidayResponse(
                exchange: "exchange",
                flag: "flag",
                mic: "mic",
                date: "date",
                dayOfWeek: "day_of_week",
                isWeekend: true,
                isBusinessDay: true,
                holidayName: Nullable<String>.value("holiday_name"),
                isEarlyClose: Nullable<Bool>.value(true),
                openTime: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                closeTime: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))
            )
        ]
        let response = try await client.stocks.getMarketHolidays(
            start: CalendarDate("2023-01-15")!,
            end: CalendarDate("2023-01-15")!,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getStockData1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "symbol": "string"
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = StockDataFlatResponse(
            symbol: Optional(Nullable<String>.value("string"))
        )
        let response = try await client.stocks.getStockData(
            symbol: "AAPL",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getStockData2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "symbol": "symbol"
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = StockDataFlatResponse(
            symbol: Optional(Nullable<String>.value("symbol"))
        )
        let response = try await client.stocks.getStockData(
            symbol: "symbol",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func getHistoricalOhlc1() async throws -> Void {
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
                )
            ]
        )
        let response = try await client.stocks.getHistoricalOhlc(
            symbol: "symbol",
            resolution: .value5,
            start: 1,
            end: 1,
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
        let response = try await client.stocks.getHistoricalOhlc(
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
                )
            ],
            total: Optional(Nullable<Int>.value(1)),
            currentPage: Optional(Nullable<String>.value("current_page")),
            currentPageBackwards: Optional(Nullable<String>.value("current_page_backwards")),
            previousPage: Optional(Nullable<String>.value("previous_page")),
            nextPage: Optional(Nullable<String>.value("next_page"))
        )
        let response = try await client.stocks.getHistoricalTicks(
            symbol: "symbol",
            start: 1,
            end: 1,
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
        let response = try await client.stocks.getHistoricalTicks(
            symbol: "symbol",
            start: 1,
            end: 1,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}