import std;
import binaryfmt_coff from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let offs: u8[3] = [0, 12, 16];
    let syms: u8[3] = [0, 2, 4];
    for m_ok in 0..2 {
        for oi in 0..3 {
            for si in 0..3 {
                let m0: u8 = if m_ok == 1 { 100 } else { 0 };
                let off = offs[oi];
                let ns = syms[si];
                let buf:  u8[20] = [m0, 134, 1, 0, off, 0, ns, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8];
                let oi_v: i64    = off;
                let si_v: i64    = ns;
                let sym_ok = oi_v == 0 || (oi_v + si_v * 4 <= 20);
                let exp = m_ok == 1 && sym_ok;
                let r = binaryfmt_coff::read_objects(buf[..]);
                let post = if exp { r.rc == 0 && r.symbols == si_v } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
