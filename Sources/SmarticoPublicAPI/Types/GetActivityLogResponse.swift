// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

public struct GetActivityLogResponse: Codable, Hashable, Sendable {
    public var cid: Double?
    public var ts: Double?
    public var uuid: String?
    public var errCode: Int64?
    public var errMsg: String?
    public var logHistory: [ActivityLogEntry]?
    /// Activity types that exist for the user's brand (sent only with `new_format: true`). Brand-wide: the same for any window, filter or page.
    public var availableTypes: [Int64]?

    public init(
        cid: Double? = nil,
        ts: Double? = nil,
        uuid: String? = nil,
        errCode: Int64? = nil,
        errMsg: String? = nil,
        logHistory: [ActivityLogEntry]? = nil,
        availableTypes: [Int64]? = nil
    ) {
        self.cid = cid
        self.ts = ts
        self.uuid = uuid
        self.errCode = errCode
        self.errMsg = errMsg
        self.logHistory = logHistory
        self.availableTypes = availableTypes
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.cid = try c.lenientDouble("cid")
        self.ts = try c.lenientDouble("ts")
        self.uuid = try c.lenientString("uuid")
        self.errCode = try c.lenientInt64("errCode")
        self.errMsg = try c.lenientString("errMsg")
        self.logHistory = try c.lenientList(ActivityLogEntry.self, "logHistory")
        self.availableTypes = try c.lenientList(Int64.self, "availableTypes")
    }
}
// Inherited fields from ProtocolResponse are flattened above.
