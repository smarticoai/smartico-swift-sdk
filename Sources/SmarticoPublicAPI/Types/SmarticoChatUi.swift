// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

public struct SmarticoChatUi: Codable, Hashable, Sendable {
    public var placeholder: JSON?

    public init(
        placeholder: JSON? = nil
    ) {
        self.placeholder = placeholder
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.placeholder = try c.lenientJSON("placeholder")
    }
}
