// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// Answer of the session call.
public struct ChatSessionResponse: Codable, Hashable, Sendable {
    public var token: String?
    /// Lifetime of the token, seconds.
    public var expires_in: Double?
    public var me: ChatMe?
    public var features: ChatFeatures?
    public var limits: ChatLimits?

    public init(
        token: String? = nil,
        expires_in: Double? = nil,
        me: ChatMe? = nil,
        features: ChatFeatures? = nil,
        limits: ChatLimits? = nil
    ) {
        self.token = token
        self.expires_in = expires_in
        self.me = me
        self.features = features
        self.limits = limits
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.token = try c.lenientString("token")
        self.expires_in = try c.lenientDouble("expires_in")
        self.me = try c.lenientObject(ChatMe.self, "me")
        self.features = try c.lenientObject(ChatFeatures.self, "features")
        self.limits = try c.lenientObject(ChatLimits.self, "limits")
    }
}
