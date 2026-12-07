// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// An event the operator's own server pushed to this user through Smartico, delivered on every
/// open connection of the user. Smartico does not read or change `data`: it is exactly the object
/// the operator's server sent (up to 64 KB).
///
/// Surfaced to consumers through the `custom_event` callback
/// (`Smartico.on('custom_event', (data, message) => …)`).
///
/// Delivery is at most once per connection: an event is never sent twice to one connection, but it
/// can be lost (a connection that dropped silently). `uuid` is the same on every connection of the
/// user and on the resend after a short reconnect, so a site open in two tabs can dedupe on it.
public struct CustomEventPush: Codable, Hashable, Sendable {
    public var cid: Double?
    /// The payload exactly as the operator's server sent it
    public var data: JSON?
    /// Unique per event; the same on every connection of the user and on a resend after a short reconnect
    public var uuid: String?
    /// Server time of the push, epoch milliseconds
    public var ts: Double?

    public init(
        cid: Double? = nil,
        data: JSON? = nil,
        uuid: String? = nil,
        ts: Double? = nil
    ) {
        self.cid = cid
        self.data = data
        self.uuid = uuid
        self.ts = ts
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.cid = try c.lenientDouble("cid")
        self.data = try c.lenientJSON("data")
        self.uuid = try c.lenientString("uuid")
        self.ts = try c.lenientDouble("ts")
    }
}
// Inherited fields from ProtocolMessage are flattened above.
