// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// The current player.
public struct ChatMe: Codable, Hashable, Sendable {
    /// Opaque id of the player, stable for this site. Never the operator's player id.
    public var uid: String?
    /// Public name, already masked by the site's rule.
    public var name: String?
    /// Avatar image, or null.
    public var avatar_url: String?
    /// End of a mute in every room, milliseconds, or null.
    public var muted_till: Double?
    /// The moderator's text for the mute, or null.
    public var mute_note: String?
    /// Other players may start a private chat with this player. Absent on a site without private chats.
    /// Private chats the player already has go on either way.
    public var dm_incoming: Bool?
    /// Players this player blocked. Absent on a site without private chats. Their messages are left out of the rooms
    /// this SDK shows (not of a private chat with them); an unblock shows them again.
    public var blocked_uids: [String]?

    public init(
        uid: String? = nil,
        name: String? = nil,
        avatar_url: String? = nil,
        muted_till: Double? = nil,
        mute_note: String? = nil,
        dm_incoming: Bool? = nil,
        blocked_uids: [String]? = nil
    ) {
        self.uid = uid
        self.name = name
        self.avatar_url = avatar_url
        self.muted_till = muted_till
        self.mute_note = mute_note
        self.dm_incoming = dm_incoming
        self.blocked_uids = blocked_uids
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.uid = try c.lenientString("uid")
        self.name = try c.lenientString("name")
        self.avatar_url = try c.lenientString("avatar_url")
        self.muted_till = try c.lenientDouble("muted_till")
        self.mute_note = try c.lenientString("mute_note")
        self.dm_incoming = try c.lenientBool("dm_incoming")
        self.blocked_uids = try c.lenientList(String.self, "blocked_uids")
    }
}
// Inherited fields from ChatUser are flattened above.
