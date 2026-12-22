# Third-party components

This project is distributed under GPL-3.0-or-later.

| Component | Version / revision | License | Use |
| --- | --- | --- | --- |
| PS5 Payload SDK | v0.43 | GPL-3.0-or-later and BSD headers | Public payload ABI, cross compiler, runtime |
| PacBrew libraries | v0.40.2 distribution | Individual library licenses | Static curl, OpenSSL, libarchive, compression libraries |
| PS5Upload installer | phantomptr/ps5upload, 9371ddd90627621078edae0d7c163f15d51265e7 | GPL-3.0-or-later | Package installation through the console service |
| nlohmann/json | v3.12.0 | MIT | JSON parser, in vendor/json.hpp |
| cpp-httplib | v0.20.0 | MIT | Embedded HTTP server, in vendor/httplib.h |
| [7-Zip](https://www.7-zip.org/) by Igor Pavlov | 26.04, 9128b80e3a471108678e2b3ec3c985861c8d7b0f | LGPL-2.1-or-later, public domain portions; RAR decoder also carries the unRAR restriction | In-process 7z/RAR extraction and AES ZIP fallback; decoder-only sources in vendor/7zip |
| curl CA bundle | bundled download | Mozilla Public License 2.0 roots | Certificate validation for downloads |
| Telethon | 1.45.0 | MIT | Optional account collector on the host |
| qrcode | 8.2 | BSD | Local Telegram login QR code |

The PS5Upload installer source is retained in `vendor/installer`. Its listener
is changed to loopback only. The payload embeds its compiled ELF and starts it
through the existing console ELF loader when a package is installed.

The SDK and static library archives are fetched from their upstream GitHub
releases and checked against pinned SHA-256 values by `tools/bootstrap-sdk.sh`.
Library license files are also present in the downloaded SDK homebrew tree.

ShadowMountPlus communicates through its documented public HTTP API; its code
is not compiled into this payload.

The bundled 7-Zip source and license texts are retained in `vendor/7zip`.
The RAR decoder must not be used to develop a RAR compressor. Binary distribution
must include the applicable notices, corresponding library source and the materials
needed to relink the application with a modified LGPL library; preserve the unstripped
application and codec objects when packaging a release.
