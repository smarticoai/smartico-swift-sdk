// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// State of the chat window, kept by the page script.
public struct ChatUiState: Codable, Hashable, Sendable {
    public var open: Bool?
    public var target: ChatTarget?
    /// Grows on every open.
    public var seq: Double?
    /// The bubble and the window widget draw this mode. Missing from a page script older than the modes.
    public var mode: ChatUiMode?
    /// The corner the bubble is placed by: `b`/`t` bottom or top, `r`/`l` right or left.
    public var corner: String?
    /// The bubble is in the operator's own `#smartico-chat-bubble` element: no drawer tab or dock bar, the round look.
    public var inline: Bool?

    public init(
        open: Bool? = nil,
        target: ChatTarget? = nil,
        seq: Double? = nil,
        mode: ChatUiMode? = nil,
        corner: String? = nil,
        inline: Bool? = nil
    ) {
        self.open = open
        self.target = target
        self.seq = seq
        self.mode = mode
        self.corner = corner
        self.inline = inline
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.open = try c.lenientBool("open")
        self.target = try c.lenientJSON("target")
        self.seq = try c.lenientDouble("seq")
        self.mode = try c.lenientString("mode")
        self.corner = try c.lenientString("corner")
        self.inline = try c.lenientBool("inline")
    }
}
