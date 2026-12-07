// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

public struct DomainRemapEntry: Codable, Hashable, Sendable {
    public var purpose: DomainRemapPurpose?
    public var from: String?
    public var to: String?

    public init(
        purpose: DomainRemapPurpose? = nil,
        from: String? = nil,
        to: String? = nil
    ) {
        self.purpose = purpose
        self.from = from
        self.to = to
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.purpose = try c.lenientJSON("purpose")
        self.from = try c.lenientString("from")
        self.to = try c.lenientString("to")
    }
}
