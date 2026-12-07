# Recovered source evidence — SDK v1.0.0
Evidence reviewed 2026-12-06. Original SDK.zip SHA-256: `d40a6dcb810c6abd92dc4e8e0a551e7837fec5236a785b0662248332627213de`. The original binary archive has not been modified. This is a source identification record, not a statement of comprehensive redistribution clearance.

## Recovered development trees
The two owner-provided review archives contain the same 1,745 regular files after removing their different wrapper directories; every normalized path and file byte matched. Source materials and notices have been assembled locally into a candidate companion asset, **SDK_Recovered_Source_and_Notices.zip** (SHA-256 `17a23a97cffea6f42690cc55a26e4994fb572358b34bd9fb2c35fb6f5ddf38bb`). The candidate has not been uploaded to a public release. It contains original libiconv Windows sources/project files, XZ source and original build metadata, original XZ tarball, Brotli and RE2 license files, and 14 original embedded notices. Review the build metadata before publication; retain applicable upstream license terms.

### libiconv
The compiled `SDK/lib/libiconv.lib` defines the COFF symbol `_libiconv_version` with value `0x0112` (1.18). Its embedded build paths identify the local libiconv Windows ReleaseStatic x64 project. The recovered Windows port README identifies [pffang/libiconv-for-Windows](https://github.com/pffang/libiconv-for-Windows), version 1.18-eed6782; configure.ac and the internal header identify 1.18. The distributed public header is byte-identical to the recovered Windows wrapper header and retains the 0x0111 (1.17) macro. Thus the previous 1.17-only inventory described the header, not the compiled library. The recovered project includes the original license files, Visual Studio solution, project configuration, source files and build helper scripts. The separate missing runtime libiconv-2.dll is not this static library.

### XZ 5.8.1
The recovered original tarball contains 632 regular files. The recovered source tree contains 634: 630 byte-identical to the tarball, two modified and two added, with no missing original regular files.
- Modified: CMakeLists.txt; src/common/tuklib_integer.h.
- Added: cmake/msinttypes/inttypes.h; cmake/msinttypes/stdint.h.
- Recovered build cache records Release, Ninja, BUILD_SHARED_LIBS=OFF, /MD, and XZ_NLS=OFF. The actual source tree and build metadata must accompany covered binaries as required by applicable licenses. Preserve original XZ licensing and document local modifications.

### MSYS2 UCRT64 packages — exact DLL member hashes verified
The DLLs contain MSYS2 GCC 14.2.0 compiler identifiers and UCRT imports. Their PE timestamps align closely with the following archived package versions. Both downloaded package DLL members matched the SHA-256 values measured from the original SDK in GitHub Actions run 47742485819. The nested source archive hashes also matched their original PKGBUILD values. See [release compliance](RELEASE_COMPLIANCE.md) for source hashes and receipts.

| Component | Candidate binary package | Candidate source package | SDK DLL SHA-256 |
| --- | --- | --- | --- |
| libidn2 2.3.8 | [2.3.8-2 UCRT64](https://repo.msys2.org/mingw/ucrt64/mingw-w64-ucrt-x86_64-libidn2-2.3.8-2-any.pkg.tar.zst) | [2.3.8-2 source](https://repo.msys2.org/mingw/sources/mingw-w64-libidn2-2.3.8-2.src.tar.zst) | `e2e96a13357c6a30ca16c027f594f376871e1d8c760b19c632c4d16660a06ce3` |
| libunistring 1.3 | [1.3-1 UCRT64](https://repo.msys2.org/mingw/ucrt64/mingw-w64-ucrt-x86_64-libunistring-1.3-1-any.pkg.tar.zst) | [1.3-1 source](https://repo.msys2.org/mingw/sources/mingw-w64-libunistring-1.3-1.src.tar.zst) | `2fd22f7d04bfa8ee8614e0f2445265df3dceb9bf32021c826a72f53ee693cf3e` |

libidn2 PE timestamp: 2025-04-11 13:17:21 UTC; UCRT64 package listed 2025-04-11 13:23 UTC. libunistring PE timestamp: 2024-12-31 18:10:31 UTC; UCRT64 package listed 2024-12-31 18:34 UTC. Both extracted DLL SHA-256 values have now been matched against the SDK. Retain the package recipes, patches and applicable notices; distinguish import-library generation from underlying library builds.

### Import-library distinction
The SDK libidn2.lib contains 25 ordinary AMD64 COFF import objects, all with .idata sections, and identifies libidn2-0.dll. The SDK libunistring.lib contains 783 such AMD64 import objects, all with .idata sections, and identifies libunistring-5.dll. These are import-library artifacts, not evidence of static copies of the two upstream implementations. The supplied DLLs still carry their own redistribution requirements; other static-linked combinations require separate review.

## Remaining publication gates
- Exact MSYS2 package members and source tarball checksums verified; attach the verified source packages and applicable notices to the actual release.
- Incorporate collected upstream notices, including the recovered original Brotli/RE2 notices, and reconcile transitive license coverage and applicable relinking/combined-work provisions. Do not assert a comprehensive clearance from a source inventory.
- Confirm Microsoft redistribution authorization for the two CPython runtime DLLs (14.29.30157.0) under the applicable license terms. See [Visual Studio 2019 REDIST](https://learn.microsoft.com/en-us/visualstudio/releases/2019/redistribution), [Visual Studio 2022 REDIST](https://learn.microsoft.com/en-us/visualstudio/releases/2022/redistribution) and [Microsoft redistribution guidance](https://learn.microsoft.com/en-us/cpp/windows/redistributing-visual-cpp-files). Inclusion in a REDIST list does not establish an individual's authorization.
- Attach actual verified source/notice materials to the binary release, check hashes, and retain the original author's license only for author-owned materials.

No SDK binary release or tag was created during this evidence review.
