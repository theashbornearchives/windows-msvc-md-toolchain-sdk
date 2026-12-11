# Windows MSVC /MD Toolchain SDK

A precompiled, portable C/C++ linking SDK for Windows x64, built around MSVC v143 (Visual Studio 2022), the dynamic C runtime (`/MD`), static-first linking, and an integrated dependency stack.

**Free public SDK — Windows x64 / MSVC v143 / /MD.** The SDK's download channel is [GitHub Releases](https://github.com/theashbornearchives/windows-msvc-md-toolchain-sdk/releases). The repository contains documentation, licensing, component information and a consumer example; the compiled SDK is distributed separately as `SDK.zip`. The v1.0.0 binary download is not yet available; publication requires the accompanying redistribution materials.

## Why this exists

Native Windows C/C++ development often involves incompatible runtime settings, linker conflicts, dependency build order, and fragmented installation trees. This SDK integrates independently maintained libraries and tools into one development environment, with a consistent `bin/`, `lib/`, `include/`, and `certs/` layout.

- MSVC v143 and x64 target, with `/MD` runtime alignment as the integration policy.
- Static-first linking, with a deliberately limited dynamic library surface and import libraries where applicable.
- Externalized dependencies and staged builds rather than relying on a package manager at consumption time.
- Precompiled libraries, headers and development tools; no requirement to rebuild the entire stack for ordinary use.
- Original engineering validation using dumpbin and linker diagnostics.

## Portability versus reinstallation

The SDK is an already-built, integrated installation tree, intended to be extracted and used directly with a compatible Windows/MSVC environment. It does not require developers to recreate the original build environment or reinstall every dependency merely to link against the supplied libraries.

The original build and installation configurations are a separate matter. Reconfiguring, regenerating, rebuilding, or reinstalling individual components may require changing absolute paths and installation prefixes associated with the original build environment. Generated installation metadata is not a universally relocatable build recipe. The ZIP is an installed snapshot, not a complete archive of the original configured build trees, build commands or source trees.

Some component-specific consumer metadata and runtime resources may also require local configuration (for example, pkg-config prefixes and certificate paths). The author reports validation in the original development environment; universal clean-machine operation of every included executable and optional component has not been independently established. This is not a claim that the precompiled SDK must be rebuilt before use.

## Included tools

| Area | Tools |
| --- | --- |
| Build | CMake (cmake, ctest, cpack), Ninja |
| Protocol Buffers / gRPC | protoc, grpc_cpp_plugin and additional language plugins |
| Network / crypto | curl, openssl |
| Compression | xz, xzdec |
| Assembly / generation | NASM, re2c |
| Scripting | CPython x64 and standard library |

## Included libraries and headers

| Area | Components |
| --- | --- |
| Core / compression / parsing | Abseil, Brotli, bzip2, Expat, XZ/LZMA, zlib, Zstandard |
| Networking / HTTP / crypto | c-ares, nghttp2, libssh2, OpenSSL, libcurl |
| Event / filesystem / archive | libuv, libarchive |
| Google stack | Protocol Buffers, gRPC, RE2 |
| Character sets / IDN / PSL | libiconv, libidn2, libpsl, libunistring |
| Testing | GoogleTest / GoogleMock, including configurations with and without Abseil integration |

The original integration includes static libraries and headers as well as import libraries for supplied DLLs. The original design minimizes dynamic linking, but the archive also contains DLLs for UTF-8 range/validity and Zstandard, libpsl aliases, OpenSSL providers, and the separate CPython runtime. See [compatibility and archive details](docs/COMPATIBILITY.md) for exact observed top-level DLL names and known dependency requirements. The original archive does not include `libiconv-2.dll` or `libintl-8.dll`; affected import chains must resolve them separately.

## Requirements

- Windows x64 (Windows 10/11 target).
- Visual Studio 2022 / MSVC v143 and a compatible Windows SDK for compiling and linking consumer applications.
- Appropriate [Microsoft Visual C++ Redistributable](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist/) for applications requiring the dynamic CRT.
- Use `/MD` consistently when linking against the SDK's release libraries.

The SDK is not a compiler or a replacement for the Windows SDK. No vcpkg or Conan installation is required for normal consumption of the included precompiled libraries.

## Getting started

The [direct-link consumer example](examples/zlib-smoke/README.md) demonstrates how to use the supplied headers and static library without rebuilding a dependency or relying on a hard-coded original installation path.

1. Download the SDK archive from [Releases](https://github.com/theashbornearchives/windows-msvc-md-toolchain-sdk/releases) once published. Select the separately attached `SDK.zip`, not GitHub's automatically generated source-code ZIP.
2. Extract it to a directory of your choice.
3. Open a Visual Studio x64 developer command prompt.
4. Configure your project with the SDK's include and library directories and use the bundled tools as needed.
5. Where a component provides CMake package configuration files, add the SDK root to `CMAKE_PREFIX_PATH` and use the appropriate `find_package(... CONFIG)` calls. For direct linking, select the appropriate static or import libraries.
6. Deploy required runtime DLLs with your application and configure component-specific resource paths as needed.

### HTTPS and certificates

The original layout includes a CA certificate bundle under `certs/`. Configure the certificate path for your installation when using curl or OpenSSL, e.g. `CURL_CA_BUNDLE`, `SSL_CERT_FILE`, or libcurl's `CURLOPT_CAINFO` / `CURLOPT_CAPATH`. Review certificate freshness before production use.

## Licensing and attribution

The SDK's author-owned materials are licensed for free public use under the [Free Public SDK License](LICENSE), Version 1.0, for the author's original materials. Personal, educational, research, and commercial development are permitted without royalties to the author, including distribution of independently developed applications. Standalone redistribution, mirroring or resale of author-owned SDK materials requires permission except as expressly allowed by the license or law.

The bundled libraries and tools remain separately licensed. The author does not claim ownership of upstream components or impose additional restrictions on upstream license rights. See the [third-party inventory and redistribution requirements](licenses/THIRD_PARTY.md), [upstream source locators](licenses/UPSTREAM_SOURCES.md), and [embedded notice inventory](licenses/EMBEDDED_NOTICES.sha256). Exact MSYS2 source packages, recovered local sources and matching historical CA source have been assembled with the collected notices into a local release candidate. The binary release remains pending completion of applicable notice, combined-work and redistribution obligations; see [release compliance](licenses/RELEASE_COMPLIANCE.md).

## Support and feedback

See [SUPPORT.md](SUPPORT.md), [compatibility and usage details](docs/COMPATIBILITY.md), [release notes](RELEASE_NOTES.md), and [security reporting](SECURITY.md). Questions about linking, dependency integration, portability, and rebuilding are welcome.

## FAQ

**Is this a package manager?** No. It is an integrated, precompiled SDK.

**Does it include a compiler?** No. Supply MSVC v143 and the Windows SDK.

**Do I have to rebuild the libraries to use them?** No, the intended workflow is to consume the installed artifacts. Rebuilding or reinstalling the original dependencies is a separate workflow that may require adjusting absolute paths.

**Does it support /MT?** This distribution targets /MD. An /MT build is not included as a supported edition.

**Is this an open-source release?** The author's original materials are licensed for free use, not under an open-source license. Bundled upstream components retain their own open-source or other applicable licenses.


### December 11 licensing progress

The original development source and build evidence has now been recovered and verified. The private R3 review companion includes exact source overlays, original notices, recovered direct linker inputs and a portable replacement procedure. Actual Windows relinking/source-build validation and the remaining contractual/notice/publication gates are not yet closed. See [current licensing checkpoint](licenses/DECEMBER_11_CLOSURE_EVIDENCE.md). The binary download is not yet published.
