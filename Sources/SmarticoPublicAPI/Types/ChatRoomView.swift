// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// Answer of `chatOpenRoom`, and the data its `onUpdate` receives.
public struct ChatRoomView: Codable, Hashable, Sendable {
    public var err_code: Int64?
    public var err_message: String?
    /// With `RATE_LIMITED`: how long to wait, milliseconds.
    public var retry_after_ms: Int64?
    public var room: ChatRoom?
    /// Oldest first.
    public var messages: [ChatMessage]?
    /// There are older messages to load with `chatLoadOlder`.
    public var more_before: Bool?
    public var online: JSON?

    public init(
        err_code: Int64? = nil,
        err_message: String? = nil,
        retry_after_ms: Int64? = nil,
        room: ChatRoom? = nil,
        messages: [ChatMessage]? = nil,
        more_before: Bool? = nil,
        online: JSON? = nil
    ) {
        self.err_code = err_code
        self.err_message = err_message
        self.retry_after_ms = retry_after_ms
        self.room = room
        self.messages = messages
        self.more_before = more_before
        self.online = online
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.err_code = try c.lenientInt64("err_code")
        self.err_message = try c.lenientString("err_message")
        self.retry_after_ms = try c.lenientInt64("retry_after_ms")
        self.room = try c.lenientObject(ChatRoom.self, "room")
        self.messages = try c.lenientList(ChatMessage.self, "messages")
        self.more_before = try c.lenientBool("more_before")
        self.online = try c.lenientJSON("online")
    }
}
// Inherited fields from ChatResult are flattened above.
