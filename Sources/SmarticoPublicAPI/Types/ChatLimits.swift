// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// Limits the UI should apply before sending.
public struct ChatLimits: Codable, Hashable, Sendable {
    /// Longest allowed message, characters.
    public var max_len: Double?
    /// Shortest time between two messages of one player, milliseconds.
    public var min_interval_ms: Int64?

    public init(
        max_len: Double? = nil,
        min_interval_ms: Int64? = nil
    ) {
        self.max_len = max_len
        self.min_interval_ms = min_interval_ms
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.max_len = try c.lenientDouble("max_len")
        self.min_interval_ms = try c.lenientInt64("min_interval_ms")
    }
}
