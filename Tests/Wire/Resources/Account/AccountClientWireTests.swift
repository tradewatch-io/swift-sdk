import Foundation
import Testing
import Api

@Suite("AccountClient Wire Tests") struct AccountClientWireTests {
    @Test func getUsage1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "1685541600": {
                    "requests": 25,
                    "data": {
                      "request": 25372,
                      "response": 23928708
                    }
                  }
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            "1685541600": JSONValue.object(
                [
                    "requests": JSONValue.number(25), 
                    "data": JSONValue.object(
                        [
                            "request": JSONValue.number(25372), 
                            "response": JSONValue.number(23928708)
                        ]
                    )
                ]
            )
        ]
        let response = try await client.account.getUsage(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }

    @Test func getUsage2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Data(
                """
                {
                  "string": {
                    "key": "value"
                  }
                }
                """.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            apiKey: "<value>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            "string": JSONValue.object(
                [
                    "key": JSONValue.string("value")
                ]
            )
        ]
        let response = try await client.account.getUsage(requestOptions: RequestOptions(additionalHeaders: stub.headers))
        try #require(response == expectedResponse)
    }
}