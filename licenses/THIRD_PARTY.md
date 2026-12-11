# Third-party component inventory and redistribution requirements

The Windows MSVC /MD Toolchain SDK integrates independently maintained software. The author does not claim ownership of upstream libraries or tools. Each component retains its own copyright, licensing and applicable redistribution conditions.

This inventory records observed components and known redistribution requirements for the identified original SDK.zip. It is not a complete license bundle, legal clearance, or substitute for required upstream source or notices. The separately documented obligations must be satisfied before publication.

## Component inventory

| Component | Version evidence from original archive |
| --- | --- |
| OpenSSL | 3.5.0; CPython-related OpenSSL 1.1.1u (libcrypto string and libssl version resource) |
| cURL/libcurl | 8.14.1 |
| gRPC | 1.74.0 |
| Protocol Buffers C++ | 6.31.1 |
| c-ares | 1.34.5 |
| libuv | 1.51.0 |
| libssh2 | 1.11.1 |
| nghttp2 | 1.66.0 |
| zlib | 1.3.1 |
| Zstandard | 1.5.7 |
| XZ/liblzma | 5.8.1 |
| GoogleTest / GoogleMock | 1.17.0 |
| CMake | 4.0 resource tree; embedded 4.0.3 build string |
| CPython | 3.10.13 (binary string and PE version resource) |
| Abseil | 20250512.1 (LTS header macros) |
| libarchive | 3.8.1 (archive.h) |
| Expat | 2.7.1 (expat.h) |
| libiconv | 1.18 (compiled COFF symbol); legacy 1.17 macro in shipped iconv.h |
| libidn2 | 2.3.8 (idn2.h) |
| libunistring | 1.3 (unistring/version.h) |
| libpsl | 0.21.5 (libpsl.h) |
| bzip2 | 1.0.8 (libbz2.lib embedded version string) |
| Ninja | 1.13.0 (executable string) |
| NASM | 2.16.03 (executable string) |
| re2c | 4.2 (executable string; candidate version) |
| Other components | RE2, Brotli, utf8_range, upb, and vendored dependencies; exact versions and transitive components require confirmation |

Version identifiers above are artifact-level observations, not an independently authenticated upstream build provenance statement.

## Existing notice locations in SDK.zip

The following 14 license and attribution files were identified in the original ZIP and individually SHA-256 hashed. See [EMBEDDED_NOTICES.sha256](EMBEDDED_NOTICES.sha256) for exact identities; these files do not establish complete upstream notice coverage.

- SDK/cpython/amd64/LICENSE.txt
- SDK/doc/cmake-4.0/LICENSE.rst
- SDK/doc/cmake-4.0/cmcppdap/NOTICE
- SDK/doc/cmake-4.0/cmlibrhash/COPYING
- SDK/doc/cmake-4.0/cmsys/Copyright.txt
- SDK/share/doc/libssh2/AUTHORS
- SDK/share/doc/libssh2/COPYING
- SDK/share/doc/libuv/LICENSE
- SDK/share/doc/libuv/LICENSE-extra
- SDK/share/doc/xz/AUTHORS
- SDK/share/doc/xz/COPYING
- SDK/share/doc/xz/COPYING.0BSD
- SDK/share/doc/xz/COPYING.GPLv2
- SDK/share/expat/AUTHORS

These are observed files, not proof that the archive includes every required notice. In particular, verify version-specific licensing and source obligations for copyleft components, including the IDN/charset libraries, and Microsoft runtime redistribution terms. Dynamic linking is not a blanket exemption from redistribution requirements.

## Distribution requirements

Obtain exact upstream license texts, copyright notices, applicable corresponding source or source offers, and any required modification notices for every distributed component. The author's original materials are addressed separately in [LICENSE](../LICENSE). Do not apply that license to third-party code.

## Priority upstream obligations (review required)

| Component / family | Upstream licensing information | Required review |
| --- | --- | --- |
| libidn2 | [GNU libidn project](https://www.gnu.org/software/libidn/) — library dual GPL/LGPL licensing | Identify exact release and license option; distinguish library and tools; supply applicable notices, corresponding source, and relinking information where required. |
| libunistring | [GNU libunistring](https://www.gnu.org/software/libunistring/) | Confirm exact version and dual-license terms from source archive; preserve source availability and notices. |
| libiconv | [GNU libiconv](https://www.gnu.org/software/libiconv/) — library LGPL; iconv utility GPL | Identify which library/utility artifacts are shipped; comply with each applicable version's terms. |
| libpsl | [Upstream repository](https://github.com/rockdaboot/libpsl) — MIT with separately licensed parts | Preserve license, notices and data provenance; check transitive IDN dependencies independently. |
| libintl (if added) | [GNU gettext license information](https://www.gnu.org/software/gettext/manual/html_node/Licenses.html) | Identify exact build/version and satisfy applicable LGPL obligations. |
| XZ/liblzma | Exact release's COPYING files | Distinguish libraries, executables, and bundled code; comply with GPL obligations wherever applicable. |
| Microsoft redistributables (if included) | [Visual Studio 2022 redistribution list](https://learn.microsoft.com/en-us/visualstudio/releases/2022/redistribution) | Verify every included binary against the applicable Visual Studio license and authorized redistribution terms. Prefer the official redistributable download for runtime prerequisites where appropriate. |
| All other libraries and tools | Exact upstream release license files, including transitive vendored code | Preserve required copyright notices, license texts, attribution, and modification notices; confirm actual component/version and linked dependencies. |

These are starting points, not confirmation of the licensing of a particular compiled artifact. For GPL/LGPL distribution guidance see the [GNU licensing FAQ](https://www.gnu.org/licenses/gpl-faq.html). Dynamic linkage alone does not discharge obligations when distributing the libraries themselves.

## Exact source and redistribution evidence still required

Header macros identify candidate versions, not the exact source trees or patches from which all distributed binaries were compiled. The archive contains no identifiable source tarballs, CMakeCache.txt, cmake_install.cmake, install_manifest.txt, or build.ninja files under those exact names. Separate build records and original source trees may exist outside the ZIP. Recover them before claiming source closure. Do not treat a link to an upstream homepage as a corresponding-source offer.

Two Microsoft runtime files were observed: SDK/cpython/amd64/vcruntime140.dll and SDK/cpython/amd64/vcruntime140_1.dll. Both have PE file version 14.29.30157.0. Their presence does not establish redistribution authorization. The missing libiconv-2.dll and libintl-8.dll are not part of the original distribution; if supplied later, add them to the inventory and verify their actual licenses and versions.

Primary references: [GPL FAQ](https://www.gnu.org/licenses/gpl-faq.html), [GPLv3](https://www.gnu.org/licenses/gpl-3.0.en.html), [GPLv2](https://www.gnu.org/licenses/old-licenses/gpl-2.0.en.html), [Visual Studio 2022 redistribution list](https://learn.microsoft.com/en-us/visualstudio/releases/2022/redistribution), [Microsoft Visual C++ redistribution guidance](https://learn.microsoft.com/en-us/cpp/windows/redistributing-visual-cpp-files).

## Distribution compliance checklist

- [ ] Map all delivered binaries, libraries, headers, tools, data and vendored dependencies to exact upstream versions, source archives and applicable license texts.
- [ ] Preserve full required upstream license and copyright notices in an accompanying notice bundle.
- [ ] For applicable copyleft binaries, provide complete corresponding source, including relevant modifications and required build/install scripts, by a method allowed by the exact license version; ensure source is accessible to recipients.
- [ ] Verify applicable relinking and replacement rights for combined LGPL works and absence of incompatible additional restrictions.
- [ ] Verify Microsoft redistribution permission for each included Microsoft file, or remove files not authorized for redistribution.
- [ ] Record exact source links or accompanying source assets and license evidence for each release; verify access and match to the shipped binary versions.
- [x] Adopt the author's [Free Public SDK License](../LICENSE) in the repository, preserving third-party terms.
- [ ] Include that license and the required third-party materials with the actual release assets.
- [ ] Confirm final archive and notices match the actual asset(s) before publication.

See [UPSTREAM_SOURCES.md](UPSTREAM_SOURCES.md) for component source discovery locations. No upstream obligation is marked complete merely because guidance or a source URL is recorded. If required source or notice material cannot be recovered for a component, hold or exclude that component from the public binary distribution until resolved.

## Retrieved upstream license files

See the [version-tagged upstream license collection](upstream/README.md) for original texts collected from upstream, verified Git blob identifiers, and remaining local evidence requirements. This supplements the embedded notices and does not by itself satisfy all applicable source-distribution obligations.

## Source delivery and owner evidence

See [SOURCE_DELIVERY.md](SOURCE_DELIVERY.md) for version-specific upstream source archive candidates and the remaining original-build evidence. See [upstream/README.md](upstream/README.md) for the reconciled license collection. The repository is not a complete corresponding-source distribution until source identity, actual modifications and required build/install instructions are confirmed.

## December 6 source recovery

See [recovered source evidence](RECOVERED_SOURCE_EVIDENCE.md) for recovered Windows port sources, XZ local modifications, exact MSYS2 candidate sources and source companion status. The earlier header-only libiconv identification is superseded by the compiled-library version symbol. Original Brotli and RE2 license files were also recovered. Remaining obligations are not marked complete until verified.

## Verified MSYS2 sources and expanded review

See [release compliance](RELEASE_COMPLIANCE.md) for exact MSYS2 DLL package-member matches, source archive checksums, original CPython dependency license records, data attribution and Microsoft runtime evidence. The earlier package-candidate status is superseded for libidn2 and libunistring; the publication gates and other incomplete license/combined-work evidence remain binding.


## December 11 provenance and attribution update

The original development evidence was supplied and reconciled in [December 11 closure evidence](DECEMBER_11_CLOSURE_EVIDENCE.md). Brotli version 1.1.0 is supported by original header/build/install metadata. Original gRPC NOTICE.txt and third-party address_sorting, utf8_range and xxhash notices, CMake vendored notices and CPython dependency notices were added to the private R3 companion (91 original-development notice files total). RE2 exact release attribution and final transitive inclusion review remain qualified. The exact XZ 5.8.1 COPYING distinguishes 0BSD liblzma and tools from linked LGPL GNU getopt and distinct GPL scripts; all four original shipped XZ executable rules include GNU getopt. The libiconv Windows port carries LGPLv3 at its root and the underlying libiconv code LGPLv2.1-or-later; preserve both applicable terms and GNU GPLv3. No limitation on upstream modification, redistribution or relinking rights is imposed by the author license. See [current compliance](RELEASE_COMPLIANCE.md) before publication.
