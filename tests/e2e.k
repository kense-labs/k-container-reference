import std;
import container_reference from "..";
fn check(raw: const u8[:], strict: bool, expected: const u8[:]) {
    var p = container_reference::Parts { .. }; var s = str("unused");
    let rc = container_reference::parse_reference(raw, strict, s, p);
    if rc != 0 || s[..] != expected { print("bad ", raw, " got ", rc, " ", s); }
    assert(rc == 0 && s[..] == expected && s[p.registry_end] == 47);
    var second = str(""); var q = container_reference::Parts { .. };
    assert(container_reference::parse_reference(s, strict, second, q) == 0 && second[..] == s[..]);
}
fn bad(raw: const u8[:]) {
    var p = container_reference::Parts { .. }; var s = str("previous");
    let rc = container_reference::parse_reference(raw, false, s, p);
    if rc == 0 { print("accepted ", raw); }
    assert(rc != 0 && container_reference::reference_diagnostic(rc) != "ok" && s[..] == "previous" && p.registry_end == 0);
}
fn main() {
    check("rancher/mirrored-pause:3.10.2", false, "docker.io/rancher/mirrored-pause:3.10.2");
    check("alpine", false, "docker.io/library/alpine:latest");
    check("index.docker.io/alpine:v1", true, "docker.io/library/alpine:v1");
    check("[2001:db8::1]:5000/ns/app:RC", true, "[2001:db8::1]:5000/ns/app:RC");
    check("localhost:5000/a__b---c", false, "localhost:5000/a__b---c:latest");
    let hash = "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef";
    let raw = str("k3s:v1@sha256:", hash);
    check(raw, false, str("docker.io/library/k3s@sha256:", hash));
    check(raw, true, str("docker.io/library/k3s:v1@sha256:", hash));
    bad(hash); bad("rancher/Pause"); bad("ns//a"); bad("[::zzz]/x"); bad("localhost:0/a"); bad("a..b/c"); bad("a___b"); bad("x@sha256:a"); bad("ubuntu:-test"); bad("http://localhost/a"); bad("x/"); bad("foo\0");
    check("127.0.0.1:5000/ns/app:v1", true, "127.0.0.1:5000/ns/app:v1");
    bad("[127.0.0.1]/ns/app");
    print("E2E OK");
}
