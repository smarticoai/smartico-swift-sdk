// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

public struct SAWGetTemplatesRequest: Codable, Hashable, Sendable {
    public var cid: Double?
    public var ts: Double?
    public var uuid: String?
    public var api_key: String?
    public var brand_key: String?
    public var ext_user_id: String?
    public var force_language: String?
    public var is_visitor_mode: Bool?
    public var saw_template_ids: [Int64]?
    public var only_visible: Bool?
    public var active_saw_template_id: Int64?

    public init(
        cid: Double? = nil,
        ts: Double? = nil,
        uuid: String? = nil,
        api_key: String? = nil,
        brand_key: String? = nil,
        ext_user_id: String? = nil,
        force_language: String? = nil,
        is_visitor_mode: Bool? = nil,
        saw_template_ids: [Int64]? = nil,
        only_visible: Bool? = nil,
        active_saw_template_id: Int64? = nil
    ) {
        self.cid = cid
        self.ts = ts
        self.uuid = uuid
        self.api_key = api_key
        self.brand_key = brand_key
        self.ext_user_id = ext_user_id
        self.force_language = force_language
        self.is_visitor_mode = is_visitor_mode
        self.saw_template_ids = saw_template_ids
        self.only_visible = only_visible
        self.active_saw_template_id = active_saw_template_id
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.cid = try c.lenientDouble("cid")
        self.ts = try c.lenientDouble("ts")
        self.uuid = try c.lenientString("uuid")
        self.api_key = try c.lenientString("api_key")
        self.brand_key = try c.lenientString("brand_key")
        self.ext_user_id = try c.lenientString("ext_user_id")
        self.force_language = try c.lenientString("force_language")
        self.is_visitor_mode = try c.lenientBool("is_visitor_mode")
        self.saw_template_ids = try c.lenientList(Int64.self, "saw_template_ids")
        self.only_visible = try c.lenientBool("only_visible")
        self.active_saw_template_id = try c.lenientInt64("active_saw_template_id")
    }
}
// Inherited fields from ProtocolRequest are flattened above.
