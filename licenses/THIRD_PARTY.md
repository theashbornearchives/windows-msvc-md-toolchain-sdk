# Third-party component inventory and redistribution review

The Windows MSVC /MD Toolchain SDK integrates independently maintained software. The author does not claim ownership of upstream libraries or tools. Each component retains its own copyright, licensing and applicable redistribution conditions.

This is a preliminary inventory and notice-location index for the original SDK.zip, not a complete license bundle, legal clearance, or substitute for required upstream source or notices. Review and complete the applicable obligations before publishing the binary archive.

## Component inventory

| Component | Version evidence from original archive |
| --- | --- |
| OpenSSL | 3.5.0; separate CPython-related OpenSSL 1.1 binaries |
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
| CPython | 3.10 series |
| Other components | Abseil, RE2, Brotli, bzip2, Expat, libarchive, libiconv, libidn2, libpsl, libunistring, Ninja, NASM, re2c; exact versions and transitive components require confirmation |

Version identifiers above are artifact-level observations, not an independently authenticated upstream build provenance statement.

## Existing notice locations in SDK.zip

- SDK/cpython/amd64/LICENSE.txt
- SDK/doc/cmake-4.0/LICENSE.rst
- SDK/doc/cmake-4.0/cmcppdap/NOTICE
- SDK/doc/cmake-4.0/cmlibrhash/COPYING
- SDK/doc/cmake-4.0/cmsys/Copyright.txt
- SDK/share/doc/libssh2/COPYING
- SDK/share/doc/libuv/LICENSE
- SDK/share/doc/libuv/LICENSE-extra
- SDK/share/doc/xz/COPYING
- SDK/share/doc/xz/COPYING.0BSD
- SDK/share/doc/xz/COPYING.GPLv2

These are observed files, not proof that the archive includes every required notice. In particular, verify version-specific licensing and source obligations for copyleft components, including the IDN/charset libraries, and Microsoft runtime redistribution terms. Dynamic linking is not a blanket exemption from redistribution requirements.

## Release completion

Obtain exact upstream license texts, copyright notices, applicable corresponding source or source offers, and any required modification notices for every distributed component. Document the author's separate terms for original material. Do not apply a single project license to third-party code.
