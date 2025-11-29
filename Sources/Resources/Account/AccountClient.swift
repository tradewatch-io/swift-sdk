import Foundation

public final class AccountClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Get the usage statistics of your API account
    ///
    /// - Parameter limit: The number of data points to return (max 168).
    /// - Parameter interval: The time interval for the usage statistics.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func getUsage(limit: Int? = nil, interval: AccountUsageStatisticsInterval? = nil, requestOptions: RequestOptions? = nil) async throws -> AccountUsageStatisticsInput {
        return try await httpClient.performRequest(
            method: .get,
            path: "/usage",
            queryParams: [
                "limit": limit.map { .int($0) }, 
                "interval": interval.map { .string($0.rawValue) }
            ],
            requestOptions: requestOptions,
            responseType: AccountUsageStatisticsInput.self
        )
    }
}