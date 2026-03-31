const std = @import("std");
const types = @import("types.zig");

/// Canonical transaction fixture corpus for testing
pub const Fixtures = struct {
    /// Payment transaction with basic fields
    pub const payment_basic = struct {
        pub const hex = "12000024000000012e0000000761400000000000006468400000000000000a8114010101010101010101010101010101010101010183140202020202020202020202020202020202020202";
        pub const description = "Payment with sequence=1, destination tag=7, amount=100 drops, fee=10 drops";
    };

    /// AccountSet transaction with flags
    pub const account_set_with_flags = struct {
        pub const hex = "1200032400000002250000000226000000012b0000000768400000000000000a81140303030303030303030303030303030303030303";
        pub const description = "AccountSet with sequence=2, set_flag=2, clear_flag=1, transfer_rate=7, fee=10 drops";
    };

    /// OfferCreate transaction with expiration
    pub const offer_create_with_expiration = struct {
        pub const hex = "12000724000000032a000000096140000000000000c862400000000000012c68400000000000000a81140404040404040404040404040404040404040404";
        pub const description = "OfferCreate with sequence=3, expiration=9, taker_pays=200 drops, taker_gets=300 drops, fee=10 drops";
    };

    /// OfferCancel transaction
    pub const offer_cancel = struct {
        pub const hex = "1200082400000004290000003768400000000000000a81140505050505050505050505050505050505050505";
        pub const description = "OfferCancel with sequence=4, offer_sequence=55, fee=10 drops";
    };

    /// Payment transaction for serialization tests
    pub const payment_serialization = struct {
        pub const hex = "12000024000000012e0000000761400000000000006468400000000000000a8114010101010101010101010101010101010101010183140202020202020202020202020202020202020202";
        pub const description = "Payment with destination tag for serialization test";
    };

    /// AccountSet for serialization tests
    pub const account_set_serialization = struct {
        pub const hex = "1200032400000002250000000226000000012b0000000768400000000000000a81140303030303030303030303030303030303030303";
        pub const description = "AccountSet for serialization test";
    };

    /// OfferCreate for serialization tests
    pub const offer_create_serialization = struct {
        pub const hex = "12000724000000032a000000096140000000000000c862400000000000012c68400000000000000a81140404040404040404040404040404040404040404";
        pub const description = "OfferCreate for serialization test";
    };

    /// OfferCancel for serialization tests
    pub const offer_cancel_serialization = struct {
        pub const hex = "1200082400000004290000003768400000000000000a81140505050505050505050505050505050505050505";
        pub const description = "OfferCancel for serialization test";
    };

    /// Helper function to decode hex string to bytes
    pub fn decodeHex(allocator: std.mem.Allocator, hex_str: []const u8) ![]u8 {
        if (hex_str.len % 2 != 0) return error.InvalidHexLength;
        const result = try allocator.alloc(u8, hex_str.len / 2);
        for (0..result.len) |i| {
            const hi = std.fmt.charToDigit(hex_str[i * 2], 16) catch return error.InvalidHexChar;
            const lo = std.fmt.charToDigit(hex_str[i * 2 + 1], 16) catch return error.InvalidHexChar;
            result[i] = (@as(u8, hi) << 4) | @as(u8, lo);
        }
        return result;
    }

    /// Helper function to get fixture bytes
    pub fn getBytes(allocator: std.mem.Allocator, hex_str: []const u8) ![]u8 {
        return decodeHex(allocator, hex_str);
    }
};
