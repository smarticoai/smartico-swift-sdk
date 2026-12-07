// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// Answer of `GET /rooms`. `me` is not in the hello-only design: a client that polls has no stream to hear its mute on.
public struct ChatRoomsResponse: Codable, Hashable, Sendable {
    public var rooms: [ChatRoom]?
    public var me: ChatMe?

    public init(
        rooms: [ChatRoom]? = nil,
        me: ChatMe? = nil
    ) {
        self.rooms = rooms
        self.me = me
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.rooms = try c.lenientList(ChatRoom.self, "rooms")
        self.me = try c.lenientObject(ChatMe.self, "me")
    }
}
