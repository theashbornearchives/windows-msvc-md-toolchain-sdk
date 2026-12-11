# Windows MSVC /MD Toolchain SDK v1.0.0 — Free Public Release

## Windows MSVC /MD Toolchain SDK

The v1.0.0 release consists of the original precompiled Windows x64 SDK installation tree, distributed at no charge when the release is published. It brings together a substantial native C/C++ dependency stack and development tools, with MSVC v143, /MD runtime alignment and static-first linking as the integration design.

The archive includes compiled libraries, headers, executable tools, runtime libraries and supporting resources. It is intended for direct consumption using a compatible Visual Studio and Windows SDK environment, without rebuilding the entire dependency stack.

### Portability and rebuilding

Using the installed artifacts is distinct from regenerating the original build and installation configurations. Rebuilding or reinstalling components may require reconfiguring absolute paths and installation prefixes.

### Archive identification

- Asset: SDK.zip
- Size: 278,599,983 bytes (approximately 265.7 MiB)
- SHA-256: d40a6dcb810c6abd92dc4e8e0a551e7837fec5236a785b0662248332627213de
- Architecture: x64 / AMD64
- Target integration policy: MSVC v143, /MD, static-first

### Known compatibility considerations

- Use a compatible Visual C++ dynamic runtime and Windows SDK.
- Some pkg-config metadata and resource paths may need adjustment to the extracted location.
- Static inspection identified imports of libiconv-2.dll and libintl-8.dll that are not supplied in the original archive. Affected IDN/PSL dependency chains, including bundled curl and CMake, may require compatible separately supplied DLLs. Do not assume a clean system provides them.
- Some optional tools and older dependency versions require further clean-machine and security validation.
- The archive is an installed SDK snapshot, not a complete source rebuild kit.

Author-owned materials are covered by the [Free Public SDK License](https://github.com/theashbornearchives/windows-msvc-md-toolchain-sdk/blob/main/LICENSE), Version 1.0, permitting free personal and commercial development while reserving standalone redistribution rights. Third-party components retain their respective licenses and rights. Complete the applicable redistribution notices, corresponding-source requirements and other obligations documented in [third-party license and source requirements](https://github.com/theashbornearchives/windows-msvc-md-toolchain-sdk/blob/main/licenses/THIRD_PARTY.md) before attaching the public asset.

See the [README](https://github.com/theashbornearchives/windows-msvc-md-toolchain-sdk/blob/main/README.md) for component inventory and usage. Feedback and reproducible technical reports are welcome.

### Licensing status before publication

Exact historical MSYS2 source packages and the matching Mozilla certificate source have been recovered; the original local XZ/libiconv sources and notices are included in a consolidated licensing candidate. This release description must not be used to represent an approved public binary until the remaining conditions documented in [release compliance](https://github.com/theashbornearchives/windows-msvc-md-toolchain-sdk/blob/main/licenses/RELEASE_COMPLIANCE.md) have been resolved. The original SDK is unchanged.


### December 11 pre-publication update

The original SDK remains unchanged. The original source/build evidence was recovered, and a private R3 review companion was assembled with original relink inputs, source restoration and portable validation instructions. A successful static preflight is not a Windows relinking test. Before finalizing this release description, close the [December 11 licensing and distribution gates](https://github.com/theashbornearchives/windows-msvc-md-toolchain-sdk/blob/main/licenses/DECEMBER_11_CLOSURE_EVIDENCE.md), finalize the public companion and checksum file, and verify Windows compatibility/security. Do not attach private review candidates.
