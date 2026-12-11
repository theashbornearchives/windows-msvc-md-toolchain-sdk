# December 11, 2026 licensing closure evidence — SDK v1.0.0

Status: private review candidate; not approved for public distribution. This dated checkpoint supersedes the December 8 candidate and unresolved original-evidence search. No original SDK bytes or author license changed.

## Original evidence verification and exact source recovery

The maintainer supplied the original collection index and ten unique evidence ZIPs. Every one of 106,244 received original source, notice, configuration and object files was independently rehashed against the collection manifest, with zero mismatches; each of the ten ZIPs matched its recorded hash. SDK.zip remains 278,599,983 bytes, SHA-256 d40a6dcb810c6abd92dc4e8e0a551e7837fec5236a785b0662248332627213de.

| Original source | Unchanged local vs upstream | Modified | Added | Not recovered locally |
|---|---:|---:|---:|---:|
| CMake 4.0.3 | 26305 | 5 | 0 | 28 |
| libarchive 3.8.1 | 1477 | 1 | 0 | 0 |
| libpsl 0.21.5 | 2352 | 3 | 1 | 0 |

The original upstream archives and exact byte overlays were recovered. A source restoration program ran successfully and compared all 30,144 recovered source members against the original manifest, with zero discrepancies. The 28 missing local CMake copies are supplied as pristine upstream versions, mostly test fixtures; their local provenance remains qualified. The recovered libpsl source and data are included with MIT, Chromium BSD and applicable MPL2.0 notices; original configuration disables built-in PSL data, consistent with the prior PE examination. Exact historical Mozilla source is retained.

## Combined-work scope and validation

Original final CMake and libarchive linker instructions and 36 distinct local direct linker inputs were recovered; all 20 referenced external libraries are present and hash-pinned in the unchanged SDK (15 match original scoped inventory by size/CRC; five lack an original scoped comparison record). The two libpsl original compilation objects were not recovered, but the exact two source files, generated configuration, headers and compile/link instructions were recovered. A portable recipient-controlled Python procedure substitutes a separately built or modified ABI-compatible x64 /MD static libiconv library into all eight distinct original ordered link commands. Original library/port license texts include LGPLv2.1-or-later and LGPLv3; the Windows port root license is LGPLv3. Preserve GNU GPLv3 and both LGPL texts and permit modification, relinking and reverse engineering for debugging such modification. Use the LGPLv3 section 4(d)(0) source/application-code route where applicable, preserving all original license options and any LGPLv2.1 section 6 requirements.

Correction to the earlier XZ classification: the exact local XZ 5.8.1 COPYING identifies liblzma and the command-line tools as 0BSD except applicable linked components. All four original shipped XZ executable rules include GNU getopt.c and getopt1.c (LGPL 2.1+); GPL scripts are a distinct component and were not found under those script names in SDK.zip. The recovered complete original XZ source, changes and build records support a source-based replacement/build route for the four tools. The validation script covers these as well. The source restoration and preflight passed: 20 SDK library hashes, 36 distinct local direct inputs and all eight replacement slots. Real Windows compilation/linking of the eight targets and four XZ tools has NOT been run. No build success, bitwise identity, runtime behavior or legal compliance is inferred from preflight alone. Five external comparison gaps and any additional static/transitive component review remain explicitly qualified.

## Notice and contract reconciliation

91 additional actual original-development notice files were collected into the companion, including original gRPC NOTICE and vendor notices, CMake vendor notices and original CPython dependency notices. Brotli source header and build/install version metadata identify 1.1.0; RE2 exact release attribution remains qualified. Source-tree inclusion is not proof that every vendor component was linked. Original MSYS2 package matches, notices and source recipes, and exact historical CA source, remain preserved. Missing libiconv-2.dll and libintl-8.dll were not added. See [Microsoft scoped notice draft](MICROSOFT_REDISTRIBUTION_NOTICE_DRAFT.md). Owner confirms individual development, acquisition of runtime DLLs from legitimately obtained Visual Studio versions, and authorization for necessary Microsoft-specific downstream terms. Prior authenticated Microsoft installer member matches stand. A REDIST-list match and ownership do not alone establish contractual permission for a standalone SDK aggregate, or a valid downstream assent mechanism. Confirm applicable product license and actual release method before publication; do not extend Microsoft restrictions to upstream covered rights. Removal of two app-local DLLs alone does not establish entitlement for Microsoft code embedded in linked binaries.

## R3 companion and release hold

Local private review candidate SDK_Licensing_Companion_R3_Review.zip: 94,656,263 bytes, 2,013 files, SHA-256 41ef5738d189ebcb08989627f4e3c0dc0a8b11d4910ac7f435c4368f570bc3c7; all 2,012 manifest entries independently verified and ZIP CRC passed. R3 contains original sources, overlays, relinking inputs, source restoration/validation scripts, license notices and provenance evidence. It supersedes R2 for review; it is not a public release asset. Do not publish private historical build rules or raw original evidence without review. The companion was locally assembled and is not stored in this public repository.

Remaining gates: actual Windows relink/source-build test and export/runtime validation, applicable Microsoft contractual review and downstream agreement, remaining exact transitive notice and private/non-redistributable content review, final public companion packaging and checksums. Separate compatibility/security validation still applies. No tag, release or binary publication performed. No further bulk original development archive extraction is currently required.
