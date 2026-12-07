// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// Request of the session call.
public struct ChatSessionRequest: Codable, Hashable, Sendable {
    public var label_key: String?
    public var brand_key: String?
    public var user_ext_id: String?
    public var user_hash: String?
    public var lang: String?

    public init(
        label_key: String? = nil,
        brand_key: String? = nil,
        user_ext_id: String? = nil,
        user_hash: String? = nil,
        lang: String? = nil
    ) {
        self.label_key = label_key
        self.brand_key = brand_key
        self.user_ext_id = user_ext_id
        self.user_hash = user_hash
        self.lang = lang
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.label_key = try c.lenientString("label_key")
        self.brand_key = try c.lenientString("brand_key")
        self.user_ext_id = try c.lenientString("user_ext_id")
        self.user_hash = try c.lenientString("user_hash")
        self.lang = try c.lenientString("lang")
    }
}
