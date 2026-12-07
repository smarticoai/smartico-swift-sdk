// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// Answer of `chatGetStatus`.
public struct ChatStatus: Codable, Hashable, Sendable {
    public var state: ChatConnectionState?
    /// Why the chat is `stopped`; `0` otherwise.
    public var err_code: Int64?
    /// Set when the service itself closed the chat: `too_many` (the chat is open in too many tabs) or `chat_disabled`.
    public var bye: String?
    public var me: ChatMe?
    public var features: ChatFeatures?
    public var limits: ChatLimits?

    public init(
        state: ChatConnectionState? = nil,
        err_code: Int64? = nil,
        bye: String? = nil,
        me: ChatMe? = nil,
        features: ChatFeatures? = nil,
        limits: ChatLimits? = nil
    ) {
        self.state = state
        self.err_code = err_code
        self.bye = bye
        self.me = me
        self.features = features
        self.limits = limits
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.state = try c.lenientString("state")
        self.err_code = try c.lenientInt64("err_code")
        self.bye = try c.lenientString("bye")
        self.me = try c.lenientObject(ChatMe.self, "me")
        self.features = try c.lenientObject(ChatFeatures.self, "features")
        self.limits = try c.lenientObject(ChatLimits.self, "limits")
    }
}
