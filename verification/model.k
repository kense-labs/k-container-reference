import std;
import container_reference from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let hosts = ["localhost:1", "localhost:65535", "localhost:65536", "localhost:0", "[::1]:443", "localhost:x"];
    let tags = ["", ":A", ":_1", ":.bad", ":", ":v-2"];
    let names = ["app", "a__b", "x/y", "A", "b..c"];
    var n = 0;
    for h in 6 { for t in 6 { for r in 5 { for strict in 2 {
        let raw = str(hosts[h], "/", names[r], tags[t]);
        let ok = (h == 0 || h == 1 || h == 4) && (t == 1 || t == 2 || t == 5 || (t == 0 && strict == 0)) && r < 3;
        var p = container_reference::Parts { .. }; p.registry_end = 99;
        var out = str("old"); let rc = container_reference::parse_reference(raw, strict == 1, out, p);
        var expected = str(raw); if t == 0 { expected.append(":latest"); }
        var post = out[..] == "old" && p.registry_end == 99;
        if ok { post = out[..] == expected[..] && p.registry_end == hosts[h].len && p.repository_end == hosts[h].len + names[r].len + 1 && p.tag_start == p.repository_end + 1 && p.tag_end == out.len && p.digest_start == 0; }
        law(n, ok, rc == 0, post); n += 1;
    } } } }
}
