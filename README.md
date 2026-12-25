# firefox-builds

Copies of the unbranded Firefox builds that [OpenWPM](https://github.com/openwpm/OpenWPM) installs. Mozilla builds them and deletes them after a while.

There is one [release](https://github.com/openwpm/firefox-builds/releases) per Firefox version, tagged `rev-<mozilla-release revision>`. The files are unmodified; `SHA256SUMS` lists the checksums that Mozilla published with each build.

A daily workflow archives the version that OpenWPM's `master` pins. To add another one, run `./archive.sh <version> <revision>`.

Firefox is available under the [Mozilla Public License 2.0](https://www.mozilla.org/MPL/2.0/). Each release links to its source revision.
