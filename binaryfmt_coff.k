namespace binaryfmt_coff;

import std;
import .internal.binaryfmt_coff_core;

struct CoffObject {
    ok:       bool = false,
    rc:       i64  = 0,
    machine:  i64  = 0,
    sections: i64  = 0,
    symbols:  i64  = 0,
}

inline fn coff_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "truncated COFF header or unknown machine"; }
    return "COFF section or symbol table out of file bounds";
}

// Compact COFF: [machine(u16), nsec(u16), sym_off(u16), nsyms(u16), data...]
inline fn read_objects(b: const u8[:]) -> CoffObject {
    if b.len < 8 {
        return CoffObject { ok: false, rc: 1, .. };
    }
    let mach = binaryfmt_coff_core::u16_le(b, 0);
    if mach != 34404 && mach != 43620 { // AMD64=0x8664, ARM64=0xAA64
        return CoffObject { ok: false, rc: 1, .. };
    }
    let nsec = binaryfmt_coff_core::u16_le(b, 2);
    let sym_off = binaryfmt_coff_core::u16_le(b, 4);
    let nsyms = binaryfmt_coff_core::u16_le(b, 6);
    if !binaryfmt_coff_core::fits(b.len, 8, nsec * 4) {
        return CoffObject { ok: false, rc: 2, .. };
    }
    if sym_off > 0 && !binaryfmt_coff_core::fits(b.len, sym_off, nsyms * 4) {
        return CoffObject { ok: false, rc: 2, .. };
    }
    return CoffObject { ok: true, rc: 0, machine: mach, sections: nsec, symbols: nsyms };
}
