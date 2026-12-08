# December 8, 2026 licensing closure evidence — SDK v1.0.0

This dated update supersedes earlier uncertainty about the exact Microsoft binary identity, the built-in PSL data in the shipped libpsl DLLs, and the absence of certain upstream notices. It does not approve public redistribution. Original SDK.zip remains unchanged (SHA-256 d40a6dcb810c6abd92dc4e8e0a551e7837fec5236a785b0662248332627213de).

## Microsoft official runtime identity
[Successful Windows workflow 48166079071](https://github.com/theashbornearchives/windows-msvc-md-toolchain-sdk/actions/runs/48166079071) downloaded both the version-specific and generic historical Microsoft VC142 x64 redistributable URLs, confirmed the installer Authenticode signature as Valid with Microsoft Corporation signer, and extracted MSI contents. Both installers were identical (SHA-256 6afae68a783f11292149175844aed0e2ce3f247bc0250f6cb18c931295b3f399, version 14.29.30157.0). Both yielded exact matching members:

- vcruntime140.dll: 270ba17bf89cc2eb6e6ce536eb78e4614ab5499f653ab7e07fe9e3d33bf3b6e3
- vcruntime140_1.dll: f3754fc6ec87bcf84e05f3287b5de7bd305a30a0e1db7d478cb6353600682784

Other same-name package members differed; file hashes, not name or version alone, establish the exact matches. [Python comparison 48165823909](https://github.com/theashbornearchives/windows-msvc-md-toolchain-sdk/actions/runs/48165823909) found neither original member in the tested official CPython 3.10.0–3.10.11 x64 embeddable ZIPs; this does not rule out all other acquisition routes.

Official sources: [Microsoft 2019 REDIST](https://learn.microsoft.com/en-us/visualstudio/releases/2019/redistribution), [2022 REDIST](https://learn.microsoft.com/en-us/visualstudio/releases/2022/redistribution), [Community 2022 terms](https://visualstudio.microsoft.com/license-terms/vs2022-ga-community/), [VC lifecycle FAQ](https://learn.microsoft.com/en-us/lifecycle/faq/visual-c-faq). The maintainer identified Visual Studio 2022 Community as the original SDK build environment. Authentic file identity is now verified; contract eligibility for this particular distribution, the applicable license edition and conditions on downstream distribution still require confirmation. In particular, Community Section 4 requires significant application functionality and adequate downstream protection of Microsoft code. The SDK is a development-tool aggregate; do not assume merely bundling code satisfies that requirement. Preserve the existing embedded Python license and apply any Microsoft-specific requirements only to the Microsoft code, without narrowing upstream LGPL/GPL rights. If permission cannot be established, use a separate approved distribution variant relying on an official runtime installation, not silent replacement of the original archive.

## libiconv combined works
The recovered GNU libiconv 1.18 implementation header permits LGPL 2.1 or later. Use LGPL 2.1 as a proposed compliance route where applicable and retain the complete actual license and notices; review any incompatible dependencies. [LGPL 2.1 section 6](https://www.gnu.org/licenses/old-licenses/lgpl-2.1.html) allows complete machine-readable library source and application source and/or object code enabling replacement and relinking (among other specified alternatives). A version-matched public source link alone is not sufficient if actual modifications, scripts, configuration or objects are missing.

Ten shipped PE paths (eight distinct byte sequences) contain a defined exported _libiconv_version with value 0x0112:
| Binary | SHA-256 |
|---|---|
| bsdcat.exe | d0963265ddf43a254c0ee06bfbe8a2867488eb0fd1f7e0ea007225905d12354b |
| bsdcpio.exe | f0229434f05c8905b36ac5d66b51d06b019ac14b5580d5b02a85882e4e6f8854 |
| bsdtar.exe | c28f2bac9e16fe109ab8f6765ed21f7231ebdee6bcad7a43d17de648a51cbc14 |
| cmake.exe | 49ad50eec7de092f3037ea19712347eed6a456626f511251445c728c03ce1065 |
| cmcldeps.exe | 249d5a7fc7a9b25885b777fd083b0c814a1565f27c18523c75ec3b98c0d842d1 |
| cpack.exe | 77918ea23eb0537ab138f72c95fa4f909c24459089c70cbfb1241fc210c81cc3 |
| ctest.exe | cd0e07d3209cd92217994d132181d94e09221de298605dc94df8e67d979964a9 |
| libpsl-5.dll; libpsl.dll; psl-5.dll (identical) | 0caf4e00b0ceaf9c43f2701fd03d88c6f0b29a3a2bdb72ae005407720c1688b6 |

The actual archive.lib contains undefined libiconv, libiconv_open and libiconv_close references in archive_string.c.obj; this is not evidence it embeds libiconv implementation. The export-bearing PE files are strong combined-work candidates. Source/relinking materials are still not proven complete. Focus original evidence on the actual CMake, libarchive and libpsl source trees, local modifications, build caches and actual linker inputs; recover original objects or actual complete rebuildable source as applicable. Do not require rebuilding the SDK for this review, but validate the relinking route separately. Existing XZ/libiconv source recovery is not repeated.

[Source collection run 48166179380](https://github.com/theashbornearchives/windows-msvc-md-toolchain-sdk/actions/runs/48166179380) successfully retrieved the following upstream source candidates. Artifact 16219162979 contains them and the expanded notice snapshot; all 60 manifest entries matched locally.

| Candidate | SHA-256 |
|---|---|
| CMake 4.0.3 tag archive | caff19e6f55dc6de04fc47978cda88a44be3b439faf489d0876265adf9242e49 |
| libarchive 3.8.1 tag archive | ad5dfe0d9a5999494c445b9bc3271d84160950bb1790cf892fb132f563d036b6 |
| libpsl 0.21.5 tag archive | d6717685a5f221403041907cca98ae9f72aef163b9d813d40d417c2663373a32 |

These upstream tag archives are not established as the exact original modified trees, nor as complete transitive source/relinking materials.

## PSL data and generator attribution
For the byte-identical libpsl aliases, PE export psl_builtin at RVA 0x1730 contains xor eax,eax; ret. psl_builtin_filename and psl_builtin_sha1sum reference empty strings and psl_builtin_file_time is zero. [Exact upstream libpsl 0.21.5 source](https://github.com/rockdaboot/libpsl/blob/0.21.5/src/psl.c) confirms a null return when builtin data is disabled. An archive-wide search of decompressed files found no plain-text PSL data markers or filename string; no standalone public_suffix_list.dat was found. No built-in historical PSL dataset obligation is established for the supplied libpsl DLLs. This is a bounded static result, not categorical proof that no other encoded data exists.

psl-make-dafsa and psl-make-dafsa.exe are identical Python source (SHA-256 252e22a3ad8e48542a71ae5625b3c2ca7e9b90ce5edbab68ecf4d0ccec82c604), exact upstream [script](https://github.com/rockdaboot/libpsl/blob/0.21.5/src/psl-make-dafsa) Git blob a7480bbd85c5726ab438078060cdab5458a0198e. The corresponding [Chromium BSD notice](upstream/libpsl/0.21.5/LICENSE.chromium) is now present (exact upstream blob e29f4ffbe499f0af97f146a333eaa159ddffbb66). Distinguish code/generator attribution from data licensing.

## Attribution expansion and companion R2
[15 CMake 4.0.3 contributor and vendor documents](upstream/cmake/v4.0.3/VENDORED_NOTICES.md) were collected and read back (source blob IDs in document). Actual inclusion of each vendor code path remains under review. The original companion was recovered from Library and its archive SHA-256 and all 1,856 entries matched. Revision 2 was assembled locally with all original materials preserved, new source candidates, expanded notices and both runtime evidence JSON files. R2 is a review candidate, not an approved redistribution asset: SDK_Licensing_Companion_Release_Candidate_R2.zip, 44,039,187 bytes, 1,922 files, all 1,921 manifest entries matched, CRC passed, SHA-256 88c591aea8323bb580c158bc74e3f9f44017e0183e71d8471943cc6acfabb168. Original candidate and SDK unchanged. Final hold: exact combined-work source/relinking, applicable Microsoft contractual conditions, remaining transitive notices, and Windows/security checks. No release/tag or binary asset published.
