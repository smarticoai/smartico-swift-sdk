// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// How a stream ended; the input of {@link ChatClient.nextStep}.
public struct ChatStreamEnd: Codable, Hashable, Sendable {
    /// The stream got its `hello`.
    public var hello: Bool?
    /// Milliseconds the stream lived after its `hello`.
    public var lived: Double?
    /// Reason of the `bye` event, when the service closed the stream itself.
    public var bye: String?
    /// HTTP status of the stream request; 0 when there was no answer.
    public var status: Double?
    /// `err_code` of a refused stream request.
    public var code: Double?
    /// No `hello` came in time.
    public var timedOut: Bool?

    public init(
        hello: Bool? = nil,
        lived: Double? = nil,
        bye: String? = nil,
        status: Double? = nil,
        code: Double? = nil,
        timedOut: Bool? = nil
    ) {
        self.hello = hello
        self.lived = lived
        self.bye = bye
        self.status = status
        self.code = code
        self.timedOut = timedOut
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: AnyCodingKey.self)
        self.hello = try c.lenientBool("hello")
        self.lived = try c.lenientDouble("lived")
        self.bye = try c.lenientString("bye")
        self.status = try c.lenientDouble("status")
        self.code = try c.lenientDouble("code")
        self.timedOut = try c.lenientBool("timedOut")
    }
}
