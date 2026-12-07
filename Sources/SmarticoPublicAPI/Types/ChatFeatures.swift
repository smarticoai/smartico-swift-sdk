// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// Features switched on for this site.
public struct ChatFeatures: Codable, Hashable, Sendable {
    /// Private chats.
    public var dm: Bool?
    /// Rooms created from the page by a key.
    public var frontend_rooms: Bool?

    public init(
        dm: Bool? = nil,
        frontend_rooms: Bool? = nil
    ) {
        self.dm = dm
        self.frontend_rooms = frontend_rooms
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.dm = try c.lenientBool("dm")
        self.frontend_rooms = try c.lenientBool("frontend_rooms")
    }
}
