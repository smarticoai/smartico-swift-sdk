// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// Answer of `chatGetMember`: the player as that room shows them, or null when the service does not know them.
public struct ChatMemberResult: Codable, Hashable, Sendable {
    public var err_code: Int64?
    public var err_message: String?
    /// With `RATE_LIMITED`: how long to wait, milliseconds.
    public var retry_after_ms: Int64?
    public var member: ChatMember?

    public init(
        err_code: Int64? = nil,
        err_message: String? = nil,
        retry_after_ms: Int64? = nil,
        member: ChatMember? = nil
    ) {
        self.err_code = err_code
        self.err_message = err_message
        self.retry_after_ms = retry_after_ms
        self.member = member
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.err_code = try c.lenientInt64("err_code")
        self.err_message = try c.lenientString("err_message")
        self.retry_after_ms = try c.lenientInt64("retry_after_ms")
        self.member = try c.lenientObject(ChatMember.self, "member")
    }
}
// Inherited fields from ChatResult are flattened above.
