# Compatibility and SDK usage

## Intended workflow

The SDK is an integrated, precompiled native dependency and tool distribution for Windows x64, targeting Visual Studio 2022/MSVC v143 and release /MD linkage. Extract the archive and consume the installed artifacts; rebuilding each dependency is not a prerequisite for ordinary consumption.

A compatible MSVC compiler, Windows SDK and Visual C++ runtime are separate prerequisites. Set include and library paths relative to the extracted SDK root. Use the appropriate static or import libraries for your application. Component-specific CMake exports are provided where available, not as a single universal SDK package configuration.

## Original archive: static evidence

The October 26, 2026 static review of the original SDK.zip (278,599,983 bytes) identified 7,026 files, 201 library archives, 9,015 examined COFF archive members and 102 PE binaries. All examined COFF members and PE binaries identified AMD64. Of the 201 library archives, 153 had explicit MSVCRT default library markers and 118 had MD_DynamicRelease mismatch markers. These overlapping counts support the runtime integration policy but do not prove every object or binary uses the same runtime. No Windows binaries were executed in that review.

## Observed top-level bin DLL files

- libidn2-0.dll
- libunistring-5.dll
- libpsl-5.dll, libpsl.dll, psl-5.dll (identical aliases in the original archive)
- libutf8_range.dll, libutf8_validity.dll
- libzstd.dll
- uv.dll
- zlib.dll

The CPython subtree also contains its own Python and runtime DLLs; do not treat that subtree as a general Visual C++ runtime installer. OpenSSL providers and supporting resources are also present. Choose deployment dependencies based on actual linkage and applicable upstream licenses, not solely this list.

## Known distinctions

1. **Consumption versus reconstruction:** The original build and installation configurations retain absolute paths. Reconfiguring, regenerating, rebuilding or reinstalling components may require new paths and prefixes. That does not mean all installed binaries must be rebuilt to be used.
2. **Consumer metadata:** Four GoogleTest pkg-config files have an absolute original prefix; use the relocatable CMake exports where suitable or correct the pkg-config prefix. Not every embedded debug/source path is a runtime dependency.
3. **Runtime dependency closure:** Static imports identify libiconv-2.dll and libintl-8.dll as absent from the archive. These are required by some bundled IDN/charset libraries and transitive consumers including curl and CMake. A compatible separately supplied build may resolve those imports; do not assume a clean Windows installation provides them. Use trusted sources and respect their license terms.
4. **Resources:** Configure certificate lookup to use the intended local CA bundle for HTTPS clients; verify freshness. The separate CPython/Tcl configuration also contains an original absolute path. Validate any optional tool before relying on it.
5. **Verification scope:** The original author reports successful integration in the original development environment. Universal clean-machine compatibility, vulnerability status and malware absence are not established by static inspection.

## Suggested consumer verification

On a clean Windows x64 VM, install the compatible Visual C++ Redistributable and use an x64 developer command prompt. Extract to a directory different from the original build root. Inspect required dependencies with dumpbin /dependents, launch the tools needed by your project, and compile/link a representative /MD release application. For HTTPS clients, verify a real TLS connection with the intended CA configuration. Repeat in a second extraction directory to distinguish hard-coded paths from other compatibility problems.

See [release notes](../RELEASE_NOTES.md) and [third-party licensing](../licenses/THIRD_PARTY.md).
