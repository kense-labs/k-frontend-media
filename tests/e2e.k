import std;
import frontend_media from "..";

fn main() {
    let r = frontend_media::match_media(768, 600, 1024, true, true);
    assert(r.ok && r.matches);

    let bad = frontend_media::match_media(800, 1000, 600, false, false);
    assert(!bad.ok && bad.rc == 1);
    assert(frontend_media::media_diagnostic(bad.rc) == "invalid_media_query_bounds");

    let miss = frontend_media::match_media(1280, 600, 1024, false, false);
    assert(miss.ok && !miss.matches);
    print("E2E OK");
}
