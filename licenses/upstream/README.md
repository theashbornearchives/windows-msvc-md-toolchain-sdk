# Collected third-party license and attribution files

27 version-tagged upstream files covering 18 component families are collected here. All were checked against the upstream Git blob identifiers before commit. These are original upstream license and related documentation files, not replacements for notices applicable to other versions, vendored code, or local modifications.

## File manifest

| Component / release / file | Git blob SHA |
| --- | --- |
| [abseil/20250512.1/LICENSE](abseil/20250512.1/LICENSE) | `ccd61dcfe3dbcdf77a72794d7794b1e112a39e0b` |
| [cares/v1.34.5/LICENSE.md](cares/v1.34.5/LICENSE.md) | `910ddded5c7a698cbf42c4819d24850aff72d744` |
| [cmake/v4.0.3/LICENSE.rst](cmake/v4.0.3/LICENSE.rst) | `782e3659c3a2804c0dfbd5f3bc576ff837eab279` |
| [curl/curl-8_14_1/COPYING](curl/curl-8_14_1/COPYING) | `3fa85ebb641ce13a2baee669f19603e5b1081851` |
| [expat/R_2_7_1/expat/COPYING](expat/R_2_7_1/expat/COPYING) | `c6d184a8aae845ce7bf4d195b214d8244d457f8f` |
| [googletest/v1.17.0/LICENSE](googletest/v1.17.0/LICENSE) | `1941a11f8ce94389160b458927a29ba217542818` |
| [grpc/v1.74.0/LICENSE](grpc/v1.74.0/LICENSE) | `0e09a3e90900cb576f297c9558916a926312a5df` |
| [libarchive/v3.8.1/COPYING](libarchive/v3.8.1/COPYING) | `9d0bcf81ff613bf5f36d71983b75e20cd0f69213` |
| [libidn2/v2.3.8/COPYING](libidn2/v2.3.8/COPYING) | `f288702d2fa16d3cdf0035b15a9fcbc552cd88e7` |
| [libidn2/v2.3.8/COPYING.LESSERv3](libidn2/v2.3.8/COPYING.LESSERv3) | `0a041280bd00a9d068f503b8ee7ce35214bd24a1` |
| [libidn2/v2.3.8/COPYING.unicode](libidn2/v2.3.8/COPYING.unicode) | `292bc7f4d8ba1110a90b54c7db43595700237b58` |
| [libidn2/v2.3.8/COPYINGv2](libidn2/v2.3.8/COPYINGv2) | `9efa6fbc962836e243e20f7f23db062e2c077d28` |
| [libidn2/v2.3.8/README.md](libidn2/v2.3.8/README.md) | `de8082fcf651910a3f421cb45c5fead0c608859e` |
| [libpsl/0.21.5/LICENSE](libpsl/0.21.5/LICENSE) | `85945e764990021c40c3badb34f29bcf5fdd8149` |
| [libssh2/libssh2-1.11.1/COPYING](libssh2/libssh2-1.11.1/COPYING) | `6eb51468404b21423ff3d842adfab0cd475de13d` |
| [libuv/v1.51.0/LICENSE](libuv/v1.51.0/LICENSE) | `6566365d4f238005a3358710e20b2acde266b594` |
| [libuv/v1.51.0/LICENSE-extra](libuv/v1.51.0/LICENSE-extra) | `7d8ee65fce626e203cc355ae25eb22595f7ffc32` |
| [nghttp2/v1.66.0/COPYING](nghttp2/v1.66.0/COPYING) | `80201792ec7234674ea584ef1303d5f428558ae9` |
| [openssl/openssl-3.5.0/LICENSE.txt](openssl/openssl-3.5.0/LICENSE.txt) | `49cc83d2ee29d13453188217f0e4edd70c7f842f` |
| [protobuf/v31.1/LICENSE](protobuf/v31.1/LICENSE) | `19b305b00060a774a9180fb916c14b49edb2008f` |
| [xz/v5.8.1/COPYING](xz/v5.8.1/COPYING) | `ef3371389d7d45db6593a146fd9e027347f3122c` |
| [xz/v5.8.1/COPYING.0BSD](xz/v5.8.1/COPYING.0BSD) | `4322122aecf1aecff317bd50334ba206dcb9ac41` |
| [xz/v5.8.1/COPYING.GPLv2](xz/v5.8.1/COPYING.GPLv2) | `d159169d1050894d3ea3b98e1c965c4058208fe1` |
| [xz/v5.8.1/COPYING.LGPLv2.1](xz/v5.8.1/COPYING.LGPLv2.1) | `4362b49151d7b34ef83b3067a8f9c9f877d72a0e` |
| [zlib/v1.3.1/LICENSE](zlib/v1.3.1/LICENSE) | `ab8ee6f71428c3e4646b12b64ad387cde33462e5` |
| [zstd/v1.5.7/COPYING](zstd/v1.5.7/COPYING) | `ecbc0593737be657aef92e3adcf3bcbd6fdb812e` |
| [zstd/v1.5.7/LICENSE](zstd/v1.5.7/LICENSE) | `75800288cc243f164b9d130f125e2ffae28f8e39` |

Upstream locations and per-batch retrieval history: [1](INDEX-01.md), [2](INDEX-02.md), [3](INDEX-03.md), [4](INDEX-04.md). Zstandard and CMake root license retrieval succeeded in part 3, superseding the earlier unsuccessful Zstandard path. Optional root paths for NOTICE, THANKS, or Copyright.txt that returned 404 are not evidence those materials are required or absent from the source distribution; inspect the actual tree.

## Remaining local evidence

- GNU libiconv 1.17 and libunistring 1.3: recover the original COPYING, COPYING.LIB and applicable supplemental notices. Official source locations: [libiconv](https://ftp.gnu.org/gnu/libiconv/), [libunistring](https://ftp.gnu.org/gnu/libunistring/). The exact tagged files were not accessible through the available connection. Libidn2 2.3.8 license texts have been collected from the project's GitHub mirror.
- Recover corresponding source for applicable GPL/LGPL-covered artifacts, including original changes and scripts used to control compilation and installation where required. A license file or a public upstream URL alone does not establish corresponding-source compliance.
- Exact versions and notice coverage for CPython and its bundled dependencies, RE2, Brotli, bzip2, Ninja, NASM, re2c, utf8_range, upb, CMake/gRPC vendored dependencies, OpenSSL 1.1, and applicable certificate/data files remain to be established.
- Microsoft runtime redistribution authorization must be confirmed separately.
- The original SDK.zip also contains 14 identified licensing/attribution files; see [embedded notice inventory](../EMBEDDED_NOTICES.sha256). Preserve them in the distribution.

See [third-party requirements](../THIRD_PARTY.md). This is a verified collection of individual upstream files, not certification of comprehensive license compliance.
