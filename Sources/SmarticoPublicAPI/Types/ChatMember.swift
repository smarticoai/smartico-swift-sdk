// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// A player in a room's member list.
public struct ChatMember: Codable, Hashable, Sendable {
    /// Opaque id of the player, stable for this site. Never the operator's player id.
    public var uid: String?
    /// Public name, already masked by the site's rule.
    public var name: String?
    /// Avatar image, or null.
    public var avatar_url: String?
    public var role: ChatRole?
    public var online: Bool?

    public init(
        uid: String? = nil,
        name: String? = nil,
        avatar_url: String? = nil,
        role: ChatRole? = nil,
        online: Bool? = nil
    ) {
        self.uid = uid
        self.name = name
        self.avatar_url = avatar_url
        self.role = role
        self.online = online
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.uid = try c.lenientString("uid")
        self.name = try c.lenientString("name")
        self.avatar_url = try c.lenientString("avatar_url")
        self.role = try c.lenientString("role")
        self.online = try c.lenientBool("online")
    }
}
// Inherited fields from ChatUser are flattened above.
