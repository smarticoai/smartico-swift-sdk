// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// Answer of `chatGetMembers`.
public struct ChatMembersResult: Codable, Hashable, Sendable {
    public var err_code: Int64?
    public var err_message: String?
    /// With `RATE_LIMITED`: how long to wait, milliseconds.
    public var retry_after_ms: Int64?
    /// Online players first.
    public var members: [ChatMember]?
    /// There are more members after this page.
    public var more: Bool?

    public init(
        err_code: Int64? = nil,
        err_message: String? = nil,
        retry_after_ms: Int64? = nil,
        members: [ChatMember]? = nil,
        more: Bool? = nil
    ) {
        self.err_code = err_code
        self.err_message = err_message
        self.retry_after_ms = retry_after_ms
        self.members = members
        self.more = more
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.err_code = try c.lenientInt64("err_code")
        self.err_message = try c.lenientString("err_message")
        self.retry_after_ms = try c.lenientInt64("retry_after_ms")
        self.members = try c.lenientList(ChatMember.self, "members")
        self.more = try c.lenientBool("more")
    }
}
// Inherited fields from ChatResult are flattened above.
