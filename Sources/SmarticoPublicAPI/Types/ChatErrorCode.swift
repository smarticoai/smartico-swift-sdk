// GENERATED from @smartico/public-api 0.0.466 — DO NOT EDIT.
// Regenerate: cd codegen && npm run gen

import Foundation

/// Result codes of the chat methods (`err_code`). `0` means success. A chat
/// method never throws: it resolves with one of these codes, plus
/// `err_message` and, for {@link ChatErrorCode.RATE_LIMITED}, `retry_after_ms`.
public enum ChatErrorCode {
    public static let OK: Int64 = 0
    public static let NETWORK: Int64 = 1
    public static let CHAT_DISABLED: Int64 = 2
    public static let NOT_IDENTIFIED: Int64 = 3
    public static let BAD_HASH: Int64 = 4
    public static let HASH_EXPIRED: Int64 = 5
    public static let TOKEN_EXPIRED: Int64 = 6
    public static let ROOM_NOT_FOUND: Int64 = 7
    public static let NO_ACCESS: Int64 = 8
    public static let READ_ONLY: Int64 = 9
    public static let BANNED: Int64 = 10
    public static let MUTED: Int64 = 11
    public static let RATE_LIMITED: Int64 = 12
    public static let TOO_LONG: Int64 = 13
    public static let EMPTY: Int64 = 14
    public static let FILTERED: Int64 = 15
    public static let ROOM_LIMIT: Int64 = 16
    public static let BAD_SIGNATURE: Int64 = 17
    public static let NOT_ENABLED: Int64 = 18
    public static let BAD_REQUEST: Int64 = 19
    public static let INTERNAL: Int64 = 20
    public static let PRIZE_NOT_FOUND: Int64 = 21
}
