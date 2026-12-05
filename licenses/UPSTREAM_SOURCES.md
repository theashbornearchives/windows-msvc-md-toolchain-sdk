# Upstream source discovery and attribution

This index identifies upstream projects and the version evidence recovered from the installed SDK. It is an attribution and source-discovery aid, not a corresponding-source offer or proof that a particular upstream checkout produced the bundled binary. Obtain the exact sources, patches, required build/install scripts and license texts applicable to the actual release before publication.

| Component | Observed version | Upstream source location |
| --- | --- | --- |
| OpenSSL | 3.5.0; separate 1.1 family in CPython | [OpenSSL](https://github.com/openssl/openssl/releases) |
| curl | 8.14.1 | [curl](https://curl.se/download.html) |
| gRPC | 1.74.0 | [gRPC](https://github.com/grpc/grpc/releases) |
| Protocol Buffers C++ | 6.31.1 | [protobuf](https://github.com/protocolbuffers/protobuf/releases) — reconcile language runtime version with upstream release tag |
| Abseil | 20250512.1 | [abseil-cpp](https://github.com/abseil/abseil-cpp/releases) |
| c-ares | 1.34.5 | [c-ares](https://github.com/c-ares/c-ares/releases) |
| libuv | 1.51.0 | [libuv](https://github.com/libuv/libuv/releases) |
| libssh2 | 1.11.1 | [libssh2](https://github.com/libssh2/libssh2/releases) |
| nghttp2 | 1.66.0 | [nghttp2](https://github.com/nghttp2/nghttp2/releases) |
| zlib | 1.3.1 | [zlib](https://github.com/madler/zlib/releases) |
| Zstandard | 1.5.7 | [zstd](https://github.com/facebook/zstd/releases) |
| XZ/liblzma | 5.8.1 | [xz](https://github.com/tukaani-project/xz/releases) |
| GoogleTest/GoogleMock | 1.17.0 | [googletest](https://github.com/google/googletest/releases) |
| CMake | 4.0.3 build string | [CMake](https://github.com/Kitware/CMake/releases) |
| CPython | 3.10 series | [CPython](https://www.python.org/downloads/source/) — patch version unknown |
| libarchive | 3.8.1 | [libarchive](https://github.com/libarchive/libarchive/releases) |
| Expat | 2.7.1 | [libexpat](https://github.com/libexpat/libexpat/releases) |
| libiconv | 1.17 | [GNU archive directory](https://ftp.gnu.org/gnu/libiconv/) |
| libidn2 | 2.3.8 | [GNU Libidn](https://www.gnu.org/software/libidn/) |
| libunistring | 1.3 | [GNU archive directory](https://ftp.gnu.org/gnu/libunistring/) |
| libpsl | 0.21.5 | [libpsl](https://github.com/rockdaboot/libpsl/releases) |
| RE2 | Not established | [RE2](https://github.com/google/re2) |
| Brotli | Not established | [Brotli](https://github.com/google/brotli) |
| bzip2 | Not established | [bzip2](https://sourceware.org/bzip2/) |
| Ninja | Not established | [Ninja](https://github.com/ninja-build/ninja/releases) |
| NASM | Not established | [NASM](https://www.nasm.us/) |
| re2c | Not established | [re2c](https://github.com/skvadrik/re2c/releases) |
| utf8_range, upb and vendored dependencies | Not established | Reconcile with the actual protobuf/gRPC source trees and embedded third-party notices |
| GNU gettext/libintl, if added | Not in original ZIP as imported libintl-8.dll | [GNU gettext](https://www.gnu.org/software/gettext/) |
| Microsoft Visual C++ runtime DLLs | Exact provenance unverified | [Microsoft redistribution terms](https://learn.microsoft.com/en-us/visualstudio/releases/2022/redistribution) |

The GNU source archive indexes and project sites help locate candidate upstream versions. A candidate source archive is not necessarily the complete corresponding source for a locally configured or modified build. See [GNU license guidance](https://www.gnu.org/licenses/gpl-faq.html) and [third-party requirements](THIRD_PARTY.md). In particular, source obligations may require providing the actual modifications, build and installation scripts, and appropriate relinking information; comply with the applicable license version and method of distribution. The upstream project links are navigation references, not a comprehensive verified set of exact source archives.

The author-owned integration work is governed separately by the [Free Public SDK License](../LICENSE); nothing here restricts rights under an upstream license.
