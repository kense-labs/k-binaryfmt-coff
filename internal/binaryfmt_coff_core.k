namespace binaryfmt_coff_core;

import std;

inline fn fits(total: i64, off: i64, sz: i64) -> bool {
    return off >= 0 && sz >= 0 && off <= total && sz <= total - off;
}

inline fn u16_le(b: const u8[:], pos: i64) -> i64 {
    let b0: i64 = b[pos];
    let b1: i64 = b[pos + 1];
    return b0 + b1 * 256;
}
