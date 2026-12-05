# First free public SDK release — proposed release notes

## Windows MSVC /MD Toolchain SDK

This release makes the original precompiled Windows x64 SDK installation tree available at no charge. It brings together a substantial native C/C++ dependency stack and development tools, with MSVC v143, /MD runtime alignment and static-first linking as the integration design.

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

Author-owned materials are covered by the [Free Public SDK License](LICENSE), Version 1.0, permitting free personal and commercial development while reserving standalone redistribution rights. Third-party components retain their respective licenses and rights. Complete the applicable redistribution notices, corresponding-source requirements and other obligations documented in [licenses/THIRD_PARTY.md](licenses/THIRD_PARTY.md) before attaching the public asset.

See the README for component inventory and usage. Feedback and reproducible technical reports are welcome.
