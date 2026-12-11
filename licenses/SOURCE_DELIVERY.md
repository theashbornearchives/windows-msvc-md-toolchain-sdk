# Third-party source delivery requirements for SDK.zip

This is the minimum source-evidence plan, not a declaration that corresponding source is available for the exact compiled files.

| Component | Candidate source archive |
| --- | --- |
| GNU libiconv 1.18 (compiled); 1.17 (legacy public header) | Recovered [Windows port](https://github.com/pffang/libiconv-for-Windows) 1.18-eed6782 source and local project files; see recovered evidence |
| GNU libunistring 1.3 | [MSYS2 1.3-1 verified source package](https://repo.msys2.org/mingw/sources/mingw-w64-libunistring-1.3-1.src.tar.zst) |
| GNU libidn2 2.3.8 | [MSYS2 2.3.8-2 verified source package](https://repo.msys2.org/mingw/sources/mingw-w64-libidn2-2.3.8-2.src.tar.zst) |
| XZ 5.8.1 | Recovered original tarball and modified local source/build tree; see recovered evidence |

Compare these candidate archives with the original local source, modifications, and build/install scripts. GNU GPLv3 section 6(d) permits corresponding source hosted on a third-party server offering equivalent access, provided clear directions accompany the binary and the distributor ensures continued availability. GPLv2 and LGPL variants must be evaluated under their own terms. A version-matched archive alone is insufficient if local modifications or necessary scripts are missing. Combined-work source and relinking provisions may be required depending on the chosen license and linkage. See [GPLv3](https://www.gnu.org/licenses/gpl-3.0.en.html), [GPLv2](https://www.gnu.org/licenses/old-licenses/gpl-2.0.en.html), [LGPLv3](https://www.gnu.org/licenses/lgpl-3.0.en.html), [LGPLv2.1](https://www.gnu.org/licenses/old-licenses/lgpl-2.1.en.html) and [GNU FAQ](https://www.gnu.org/licenses/gpl-faq.html).

The 0BSD liblzma library is distinct from GPL-covered XZ tool components. GNU libiconv library and program licenses differ. The libidn2 and libunistring libraries have alternative terms; establish the applicable choice. DLL-only distribution does not itself discharge source obligations. The author's license does not impose further restrictions on upstream rights.

## Microsoft files

The archive has SDK/cpython/amd64/vcruntime140.dll and vcruntime140_1.dll, both 14.29.30157.0. Consult the [Visual Studio 2022 redistribution list](https://learn.microsoft.com/en-us/visualstudio/releases/2022/redistribution) and [redistribution guidance](https://learn.microsoft.com/en-us/cpp/windows/redistributing-visual-cpp-files). Match the original product/edition and applicable terms. The list alone does not prove redistribution authorization. If authorization cannot be established, a separately identified package omitting those copies and relying on the official redistributable is an option.

## Source recovery update — 2026-12-06

The maintainer supplied the original selected development materials; repeated extraction is not required. See [recovered source evidence](RECOVERED_SOURCE_EVIDENCE.md) for binary-confirmed libiconv 1.18, complete XZ tarball comparison, source companion status and exact MSYS2 candidate package links and hashes. The package-member matches and nested source checksums are now verified; remaining obligations are documented in [release compliance](RELEASE_COMPLIANCE.md). No comprehensive clearance is claimed.


## December 11 actual source delivery candidate

[December 11 evidence](DECEMBER_11_CLOSURE_EVIDENCE.md) records restored original CMake/libarchive/libpsl source with byte-exact overlays (28 CMake pristine upstream test/fixture copies are not independently verified local originals), original libiconv Windows port and XZ sources, 36 original non-system direct linker inputs and portable replacement plan. R3 includes the original upstream archive and overlays, both LGPLv2.1 and LGPLv3 terms as applicable, and all relevant recovered source/project files; actual Windows build validation is pending. Use equivalent public access for approved binary and full companion; no unsupported source offer. The original XZ build includes LGPL getopt objects in four executable targets; source-based replacement/rebuild route is included. The Microsoft [scoped notice draft](MICROSOFT_REDISTRIBUTION_NOTICE_DRAFT.md) remains conditional.
