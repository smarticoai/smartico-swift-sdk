// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// Events of the chat stream: event name → data.
public struct ChatStreamEvents: Codable, Hashable, Sendable {
    /// First event of every stream; the full state.
    public var hello: JSON?
    /// A room appeared or its summary changed.
    public var room: ChatRoom?
    /// A room closed, or the player lost access to it.
    public var room_gone: JSON?
    /// A new message in the room this tab shows.
    public var msg: ChatMessage?
    /// A message in the shown room was removed or restored.
    public var msg_update: JSON?
    /// The player's mute changed.
    public var me: ChatMe?
    /// Who is online in the shown room.
    public var presence: JSON?
    /// The service closes the stream.
    public var bye: JSON?

    public init(
        hello: JSON? = nil,
        room: ChatRoom? = nil,
        room_gone: JSON? = nil,
        msg: ChatMessage? = nil,
        msg_update: JSON? = nil,
        me: ChatMe? = nil,
        presence: JSON? = nil,
        bye: JSON? = nil
    ) {
        self.hello = hello
        self.room = room
        self.room_gone = room_gone
        self.msg = msg
        self.msg_update = msg_update
        self.me = me
        self.presence = presence
        self.bye = bye
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.hello = try c.lenientJSON("hello")
        self.room = try c.lenientObject(ChatRoom.self, "room")
        self.room_gone = try c.lenientJSON("room_gone")
        self.msg = try c.lenientObject(ChatMessage.self, "msg")
        self.msg_update = try c.lenientJSON("msg_update")
        self.me = try c.lenientObject(ChatMe.self, "me")
        self.presence = try c.lenientJSON("presence")
        self.bye = try c.lenientJSON("bye")
    }
}
