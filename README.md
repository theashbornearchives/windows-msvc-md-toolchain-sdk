# Windows MSVC /MD Toolchain SDK

A Windows x64 C/C++ linking SDK designed for MSVC v143 (Visual Studio 2022), dynamic CRT alignment (`/MD`), and static-first dependency integration.

## Public distribution transition

The project is transitioning from private commercial distribution to a planned free public SDK release. **The binary download is not yet published.** The release will be provided through [GitHub Releases](https://github.com/theashbornearchives/windows-msvc-md-toolchain-sdk/releases) after packaging, redistribution, and compatibility checks. The existing repository license remains in effect pending explicit licensing updates; this announcement does not grant new redistribution rights.

Type: Windows C/C++ linking SDK for MSVC v143 (VS 2022), x64  
Runtime target: /MD (MultiThreadedDLL)  
Packaging target: static-first libraries and headers, with an explicitly documented DLL dependency set.

## Engineering design goals
MSVC-oriented /MD alignment — minimize runtime conflicts and LNK2038 errors


Static-first with an explicit DLL set — DLLs for legal/technical reasons only


Reproducible builds and relocatability — goals subject to clean-machine validation


Why this exists
Windows C++ teams lose days to /MT vs /MD mismatches, hidden in-tree builds, and DLL creep. This SDK is a drop-in linking stack: unzip → point CMake at bin/, lib/, include/ → link. No vcpkg/Conan required.
 Not a compiler or cross-compiler. You bring MSVC v143 and a Windows 10+ SDK; this provides the libraries, headers, and tools intended to link together under /MD.
Why it’s different
/MD runtime alignment assessed with dumpbin and link diagnostics


Static libraries + clean headers for drop-in CI and reproducible builds


Dependencies externalized — no hidden in-tree builds


Relocatable layout: bin/, lib/, include/, certs/


Built with CMake + Ninja; public-release validation remains in progress
What’s in the original SDK bundle
Tools (bin/)
CMake: cmake.exe, ctest.exe, cpack.exe


Ninja: ninja.exe


Protocol Buffers & gRPC:
 protoc.exe, grpc_cpp_plugin.exe, grpc_csharp_plugin.exe, grpc_node_plugin.exe,
 grpc_objective_c_plugin.exe, grpc_php_plugin.exe, grpc_python_plugin.exe, grpc_ruby_plugin.exe


OpenSSL: openssl.exe


cURL: curl.exe


XZ/LZMA: xz.exe, xzdec.exe


Assembler / Generator: nasm.exe, re2c.exe


CPython (x64): python.exe (+ stdlib; built from PCbuild\amd64)


The SDK targets MSVC v143 (VS 2022), x64 and /MD; individual bundled tools and libraries require component-level verification.
Libraries (lib/ + include/)
Core / Compression / Parsing: abseil, brotli, bzip2, expat, xz/lzma, zlib, libzstd


Networking / HTTP / Crypto: c-ares, nghttp2, libssh2, OpenSSL 3, curl


Event / FS / Archive: libuv, libarchive


Google stack: protobuf, gRPC, RE2


Charsets / IDN / PSL: libiconv, libidn2, libpsl, libunistring


Testing: gtest/gmock (without Abseil) and gtest/gmock (with Abseil integrated)


Policy: /MD (MultiThreadedDLL) across the stack; static-first delivery (static .lib + headers), with import .lib provided wherever a DLL is supplied.
Declared DLL set (present in bin/)
Small, explicit dynamic surface shipped by design:
libidn2-0.dll


libunistring-5.dll


libpsl-5.dll


uv.dll


zlib.dll (static zlibstatic.lib also included)


Static libraries and import libraries are included. The complete runtime dependency closure will be documented before release.

Requirements
Windows 10/11 (x64)


MSVC v143 (Visual Studio 2022) and Windows 10 SDK


VC++ Redistributable recommended for end-users (installer: VC_redist.x64.exe).
 Portable ZIPs with local CRT DLLs are possible, but the redist is preferred for security updates.


HTTPS & certificates (curl/OpenSSL)
Ship certs\cacert.pem (Mozilla CA bundle).


Overrides:


Env: CURL_CA_BUNDLE, SSL_CERT_FILE


Build-time (curl): -DCURL_CA_BUNDLE=..., -DCURL_CA_PATH=...


Per-app (libcurl): CURLOPT_CAINFO, CURLOPT_CAPATH


You can use CAPATH (hashed PEM directory) or embed certs into your EXE for a single-binary workflow.


What it is / what it isn’t
Is
A prebuilt linking SDK designed for relocatability for MSVC v143 /MD, with tools: CMake, Ninja, protoc, gRPC plugins, OpenSSL/curl, nasm, re2c, xz.


Designed for CI, game/tool pipelines, SDK maintainers, and offline/security-sensitive environments.


Static-first with a tiny declared DLL set and verifiable boundaries.


Isn’t
Not a compiler or MinGW/Clang cross-toolchain.


Not vcpkg/Conan (no online resolution; everything is externalized).


Not a compiler distribution or an upstream package mirror. Free binary distribution is planned.

## Licensing and attribution

Third-party components retain their respective licenses. A component inventory, required notices, and any applicable source-distribution obligations will be reconciled before distributing the binary archive. The current documentation license is unchanged until a replacement is adopted.

## Access and support

The public binary release is being prepared. Follow this repository or its [Releases page](https://github.com/theashbornearchives/windows-msvc-md-toolchain-sdk/releases) for availability. Feedback on dependency integration, build configuration, and documentation is welcome.

## Release validation

- Verify runtime DLL dependency closure on a clean Windows environment.
- Review redistribution obligations and aggregate third-party notices.
- Review security freshness and private build-path information.
- Document toolchain prerequisites, exact component versions, and consumer build examples.
- Publish the approved release archive with a SHA-256 checksum.

---

## FAQ

**Q: Is this vcpkg/Conan?**  
**A:** No. It’s a prebuilt **/MD** linking SDK designed for a simple unzip-and-use workflow.  
In SKUs that include export files, set `CMAKE_PREFIX_PATH` and use `find_package(... CONFIG)`.

**Q: Does it include a compiler?**  
**A:** No. You bring **MSVC v143 (VS 2022)** and the **Windows 10+ SDK**.

**Q: /MT support?**  
**A:** This release targets /MD; an /MT edition is not part of the planned initial release.

**Q: End-user runtime?**  
**A:** Prefer the official **VC++ Redistributable** for security updates.  
Any local CRT deployment must comply with the applicable Microsoft redistribution terms and be tested.

**Q: Which DLLs am I expected to ship?**  
**A:** The intended set includes `libidn2-0.dll`, `libunistring-5.dll`, `libpsl-5.dll`, `uv.dll`, and optionally `zlib.dll`. The final runtime dependency list will be verified and published with the release.

