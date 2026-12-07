// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// One chat message.
public struct ChatMessage: Codable, Hashable, Sendable {
    /// Grows within a room; the key for paging.
    public var id: Int64?
    public var room_id: Int64?
    /// Null for a system or operator message.
    public var author: ChatUser?
    /// Already filtered; empty when the message was removed.
    public var text: String?
    /// Server time, milliseconds.
    public var ts: Double?
    public var kind: String?
    public var status: String?
    /// Echo of the id the sender's tab gave the message, so it can match its pending copy. Use it as the key of a pending message: its `id` is `0`.
    public var client_msg_id: String?
    /// With `kind: 'prize_share'`: the prize the author shared.
    public var extra: ChatPrizeShare?
    /// Set by the SDK only: the message is shown but not confirmed by the service yet.
    public var pending: Bool?
    /// Set by the SDK only: sending failed with this code.
    public var failed: Int64?

    public init(
        id: Int64? = nil,
        room_id: Int64? = nil,
        author: ChatUser? = nil,
        text: String? = nil,
        ts: Double? = nil,
        kind: String? = nil,
        status: String? = nil,
        client_msg_id: String? = nil,
        extra: ChatPrizeShare? = nil,
        pending: Bool? = nil,
        failed: Int64? = nil
    ) {
        self.id = id
        self.room_id = room_id
        self.author = author
        self.text = text
        self.ts = ts
        self.kind = kind
        self.status = status
        self.client_msg_id = client_msg_id
        self.extra = extra
        self.pending = pending
        self.failed = failed
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.id = try c.lenientInt64("id")
        self.room_id = try c.lenientInt64("room_id")
        self.author = try c.lenientObject(ChatUser.self, "author")
        self.text = try c.lenientString("text")
        self.ts = try c.lenientDouble("ts")
        self.kind = try c.lenientString("kind")
        self.status = try c.lenientString("status")
        self.client_msg_id = try c.lenientString("client_msg_id")
        self.extra = try c.lenientObject(ChatPrizeShare.self, "extra")
        self.pending = try c.lenientBool("pending")
        self.failed = try c.lenientInt64("failed")
    }
}
