7-Zip 26.04, Igor Pavlov.
Source: https://github.com/ip7z/7zip/tree/9128b80e3a471108678e2b3ec3c985861c8d7b0f
Decoder subset for 7z, RAR and AES ZIP, including encryption.
Local changes: ZIP handler supports Z7_EXTRACT_ONLY (no archive writer); PPMd8
external symbols have a PS5L_ prefix to avoid collisions with libarchive's older copy.
ZipCompressionMode.h, ZipHandler.h/.cpp and C/Ppmd8.h contain these marked changes.
See DOC/License.txt and DOC/copying.txt.
The RAR decoder also has the unRAR restriction; it must not be used to develop a RAR compressor.
