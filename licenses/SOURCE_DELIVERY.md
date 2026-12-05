# Third-party source delivery requirements for SDK.zip

This is the minimum source-evidence plan, not a declaration that corresponding source is available for the exact compiled files.

| Component | Candidate source archive |
| --- | --- |
| GNU libiconv 1.17 | [libiconv-1.17.tar.gz](https://ftp.gnu.org/gnu/libiconv/libiconv-1.17.tar.gz) |
| GNU libunistring 1.3 | [libunistring-1.3.tar.xz](https://ftp.gnu.org/gnu/libunistring/libunistring-1.3.tar.xz) |
| GNU libidn2 2.3.8 | [libidn2-2.3.8.tar.gz](https://ftp.gnu.org/gnu/libidn/libidn2-2.3.8.tar.gz) |
| XZ 5.8.1 | [upstream v5.8.1 release](https://github.com/tukaani-project/xz/releases/tag/v5.8.1) |

Compare these candidate archives with the original local source, modifications, and build/install scripts. GNU GPLv3 section 6(d) permits corresponding source hosted on a third-party server offering equivalent access, provided clear directions accompany the binary and the distributor ensures continued availability. GPLv2 and LGPL variants must be evaluated under their own terms. A version-matched archive alone is insufficient if local modifications or necessary scripts are missing. Combined-work source and relinking provisions may be required depending on the chosen license and linkage. See [GPLv3](https://www.gnu.org/licenses/gpl-3.0.en.html), [GPLv2](https://www.gnu.org/licenses/old-licenses/gpl-2.0.en.html), [LGPLv3](https://www.gnu.org/licenses/lgpl-3.0.en.html), [LGPLv2.1](https://www.gnu.org/licenses/old-licenses/lgpl-2.1.en.html) and [GNU FAQ](https://www.gnu.org/licenses/gpl-faq.html).

The 0BSD liblzma library is distinct from GPL-covered XZ tool components. GNU libiconv library and program licenses differ. The libidn2 and libunistring libraries have alternative terms; establish the applicable choice. DLL-only distribution does not itself discharge source obligations. The author's license does not impose further restrictions on upstream rights.

## Microsoft files

The archive has SDK/cpython/amd64/vcruntime140.dll and vcruntime140_1.dll, both 14.29.30157.0. Consult the [Visual Studio 2022 redistribution list](https://learn.microsoft.com/en-us/visualstudio/releases/2022/redistribution) and [redistribution guidance](https://learn.microsoft.com/en-us/cpp/windows/redistributing-visual-cpp-files). Match the original product/edition and applicable terms. The list alone does not prove redistribution authorization. If authorization cannot be established, a separately identified package omitting those copies and relying on the official redistributable is an option.

## Minimum remaining owner input

The original development trees are on the author's local machine and are not accessible through the GitHub or ChatGPT file connection. Run the read-only [inventory script](../tools/Collect-SdkLicensingEvidence.ps1) locally to identify relevant directory names, license files, build metadata and git source identities. Review the output for private material before sharing. The script does not upload, copy, modify or delete source files. Recover the exact source and applicable local modifications/build-install scripts; keep unrelated personal files and credentials out of the public repository.

No full release compliance claim is made until these gaps are resolved.
