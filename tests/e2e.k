import std;
import binaryfmt_coff from "..";

fn main() {
    let obj: u8[20] = [100, 134, 1, 0, 12, 0, 2, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8];
    let r = binaryfmt_coff::read_objects(obj[..]);
    assert(r.ok && r.machine == 34404 && r.sections == 1 && r.symbols == 2);

    let bad: u8[20] = [100, 134, 1, 0, 16, 0, 3, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8];
    let br = binaryfmt_coff::read_objects(bad[..]);
    assert(!br.ok && br.rc == 2);
    assert(binaryfmt_coff::coff_diagnostic(br.rc) == "COFF section or symbol table out of file bounds");
    print("E2E OK");
}
