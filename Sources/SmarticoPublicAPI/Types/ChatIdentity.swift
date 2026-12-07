// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// What the chat needs to know about the page and the player. Read again for every session.
public struct ChatIdentity: Codable, Hashable, Sendable {
    /// The env's chat host (`https://chat-api{env}.smartico.ai`), or a local dev override.
    public var api_url: String?
    /// `CHAT_ENABLED` of the label, and only on an env where the chat runs while in development (SmarticoAPI).
    public var enabled: Bool?
    public var label_key: String?
    public var brand_key: String?
    public var user_ext_id: String?
    public var user_hash: String?
    public var lang: String?

    public init(
        api_url: String? = nil,
        enabled: Bool? = nil,
        label_key: String? = nil,
        brand_key: String? = nil,
        user_ext_id: String? = nil,
        user_hash: String? = nil,
        lang: String? = nil
    ) {
        self.api_url = api_url
        self.enabled = enabled
        self.label_key = label_key
        self.brand_key = brand_key
        self.user_ext_id = user_ext_id
        self.user_hash = user_hash
        self.lang = lang
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.api_url = try c.lenientString("api_url")
        self.enabled = try c.lenientBool("enabled")
        self.label_key = try c.lenientString("label_key")
        self.brand_key = try c.lenientString("brand_key")
        self.user_ext_id = try c.lenientString("user_ext_id")
        self.user_hash = try c.lenientString("user_hash")
        self.lang = try c.lenientString("lang")
    }
}
