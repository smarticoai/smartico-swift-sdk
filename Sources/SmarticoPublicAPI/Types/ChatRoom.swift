// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// One room as the current player sees it.
public struct ChatRoom: Codable, Hashable, Sendable {
    public var room_id: Int64?
    public var kind: ChatRoomKind?
    public var name: String?
    public var image_url: String?
    /// Pinned text shown on top of the room, or null.
    public var pinned: String?
    /// Key of a keyed room.
    public var room_key: String?
    /// The tournament, clan or raffle an automatic room belongs to.
    public var source: JSON?
    /// The other player of a private chat (`kind: 'dm'`). The room's `name` is that player's name.
    public var peer: ChatUser?
    /// A private chat: the current player has blocked the other one (see `chatBlockUser`).
    public var peer_blocked: Bool?
    public var my_role: ChatRole?
    /// The moderator's text for a read-only or banned player, or null.
    public var my_note: String?
    /// Role, mute and the room's write mode in one flag.
    public var can_write: Bool?
    /// Players can share a mini-game prize into this room. Absent when they cannot.
    public var can_share_prizes: Bool?
    /// Players who view this room now.
    public var online_count: Int64?
    /// Capped at 99.
    public var unread_count: Int64?
    public var last_read_id: Int64?
    public var last_message: ChatMessage?
    /// Grows on every moderation change (removal, restore, clean).
    public var rev: Double?
    /// When the room closes, milliseconds, or null.
    public var active_till: Double?
    /// Order of the room in the list.
    public var sort: Double?

    public init(
        room_id: Int64? = nil,
        kind: ChatRoomKind? = nil,
        name: String? = nil,
        image_url: String? = nil,
        pinned: String? = nil,
        room_key: String? = nil,
        source: JSON? = nil,
        peer: ChatUser? = nil,
        peer_blocked: Bool? = nil,
        my_role: ChatRole? = nil,
        my_note: String? = nil,
        can_write: Bool? = nil,
        can_share_prizes: Bool? = nil,
        online_count: Int64? = nil,
        unread_count: Int64? = nil,
        last_read_id: Int64? = nil,
        last_message: ChatMessage? = nil,
        rev: Double? = nil,
        active_till: Double? = nil,
        sort: Double? = nil
    ) {
        self.room_id = room_id
        self.kind = kind
        self.name = name
        self.image_url = image_url
        self.pinned = pinned
        self.room_key = room_key
        self.source = source
        self.peer = peer
        self.peer_blocked = peer_blocked
        self.my_role = my_role
        self.my_note = my_note
        self.can_write = can_write
        self.can_share_prizes = can_share_prizes
        self.online_count = online_count
        self.unread_count = unread_count
        self.last_read_id = last_read_id
        self.last_message = last_message
        self.rev = rev
        self.active_till = active_till
        self.sort = sort
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.room_id = try c.lenientInt64("room_id")
        self.kind = try c.lenientString("kind")
        self.name = try c.lenientString("name")
        self.image_url = try c.lenientString("image_url")
        self.pinned = try c.lenientString("pinned")
        self.room_key = try c.lenientString("room_key")
        self.source = try c.lenientJSON("source")
        self.peer = try c.lenientObject(ChatUser.self, "peer")
        self.peer_blocked = try c.lenientBool("peer_blocked")
        self.my_role = try c.lenientString("my_role")
        self.my_note = try c.lenientString("my_note")
        self.can_write = try c.lenientBool("can_write")
        self.can_share_prizes = try c.lenientBool("can_share_prizes")
        self.online_count = try c.lenientInt64("online_count")
        self.unread_count = try c.lenientInt64("unread_count")
        self.last_read_id = try c.lenientInt64("last_read_id")
        self.last_message = try c.lenientObject(ChatMessage.self, "last_message")
        self.rev = try c.lenientDouble("rev")
        self.active_till = try c.lenientDouble("active_till")
        self.sort = try c.lenientDouble("sort")
    }
}
