# PS5 Library 0.7.39: archive decoder sources and relinking

The payload uses 7-Zip 26.04 by Igor Pavlov. Its corresponding decoder sources,
local changes and license notices are in vendor/7zip. See DOC/License.txt,
DOC/copying.txt and DOC/unRarLicense.txt there. The RAR decoder must not be used
to develop a RAR compressor. Application objects are provided in app/ so the
decoder can be modified and the payload relinked. No user configuration is included.

Build on Linux (tested on Ubuntu with clang/lld/llvm 18, make, curl, unzip,
Python 3 and tar). The pinned SDK and PacBrew downloads are SHA-256 checked:

```sh
bash tools/bootstrap-sdk.sh
make -j1 PS5_PAYLOAD_SDK="$HOME/.cache/ps5-library/ps5-payload-sdk"
sha256sum ps5-library.elf
```

If PS5_LIBRARY_SDK_CACHE is set, pass that cache's ps5-payload-sdk directory
instead. Edit vendor/7zip before building to use a modified decoder. If changing
headers after an initial build, remove only build/ps5/codecs in this extracted
bundle before rebuilding so all affected objects are compiled again.

The original payload SHA-256 is d3e5b913833941cf36392e3ad056aca788edda093bce9be0b60be105d549e5ad.
The source list, local changes, flags and dependencies are in Makefile and
vendor/7zip/README.library.md. Application objects correspond to this release.
The embedded installer is already in app/assets.o. This bundle does not contain
console firmware, account credentials, catalogs or downloaded games.
