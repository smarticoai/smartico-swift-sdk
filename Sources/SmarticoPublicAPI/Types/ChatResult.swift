// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// Base of every chat answer.
public struct ChatResult: Codable, Hashable, Sendable {
    public var err_code: Int64?
    public var err_message: String?
    /// With `RATE_LIMITED`: how long to wait, milliseconds.
    public var retry_after_ms: Int64?

    public init(
        err_code: Int64? = nil,
        err_message: String? = nil,
        retry_after_ms: Int64? = nil
    ) {
        self.err_code = err_code
        self.err_message = err_message
        self.retry_after_ms = retry_after_ms
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.err_code = try c.lenientInt64("err_code")
        self.err_message = try c.lenientString("err_message")
        self.retry_after_ms = try c.lenientInt64("retry_after_ms")
    }
}
