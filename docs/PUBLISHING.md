# v1.0.0 release publication procedure

This is the maintainer procedure for publishing the free public Windows MSVC /MD SDK release. The repository documents the final free-use distribution policy; the binary archive has not yet been published.

## Completed repository work

- [x] Free Public SDK License v1.0 adopted for author-owned materials; upstream rights remain separate.
- [x] Technical README, release notes, support, security policy, issue form, consumer example, compatibility guidance and archive identification.
- [x] Original archive SHA-256 verified and included in SHA256SUMS.txt.
- [x] Existing license and attribution file inventory recorded with exact hashes and upstream source discovery locations documented.
- [x] Exact MSYS2 DLLs and source package hashes matched, and exact historical Mozilla certificate source recovered.
- [x] Consolidated local licensing companion assembled and hash-verified; see [release compliance](../licenses/RELEASE_COMPLIANCE.md).

## Publication requirements

- [ ] Complete applicable third-party license and corresponding-source obligations, including original build modifications and required build/install scripts. See [third-party requirements](../licenses/THIRD_PARTY.md) and [source locators](../licenses/UPSTREAM_SOURCES.md). A version number or upstream link alone does not establish corresponding source.
- [ ] Verify redistribution authorization for the Microsoft runtime files in the CPython subtree, or remove unauthorized copies in a separately identified release package.
- [ ] Review security and build/debug-path exposure; validate intended dependency chains on Windows.
- [ ] Confirm the asset and accompanying notices correspond exactly. The checksum identifies the unchanged original SDK.zip; regenerate if a new package is produced.

## GitHub release configuration

| Field | Value |
| --- | --- |
| Tag | v1.0.0 |
| Target | main |
| Title | Windows MSVC /MD Toolchain SDK — Free Public Release |
| Binary asset | SDK.zip |
| Verification asset | SHA256SUMS.txt |
| Licensing assets | Author license and all applicable upstream notices and source-distribution materials |
| Description | [RELEASE_NOTES.md](../RELEASE_NOTES.md) |

Create the release at [GitHub Releases](https://github.com/theashbornearchives/windows-msvc-md-toolchain-sdk/releases/new). Use the actual SDK.zip asset, not GitHub's auto-generated source archive. Do not commit the large binary ZIP to Git history. Confirm the actual public download and hash after publication.

## Repository About metadata

Description: Windows x64 C/C++ SDK for MSVC v143 and /MD. Precompiled, portable, static-first dependency stack featuring gRPC, Protobuf, Abseil, OpenSSL, cURL, CMake and Ninja. Free public distribution.

Topics: cpp, c, windows, msvc, sdk, x64, cmake, ninja, grpc, protobuf, openssl, static-linking, native-development, build-tools, dependency-management.

The repository About settings and release asset publication are separate from the repository file history.

## License collection status

The [upstream license collection](../licenses/upstream/README.md) and [source delivery requirements](../licenses/SOURCE_DELIVERY.md) record retrieved texts and remaining original-build evidence. The [local inventory script](../tools/Collect-SdkLicensingEvidence.ps1) is read-only and its output must be reviewed before sharing. It does not certify compliance.

## December 6 source recovery checkpoint

The maintainer supplied the selected source and build evidence. Do not repeat the extraction. See [recovered source evidence](../licenses/RECOVERED_SOURCE_EVIDENCE.md) for the candidate source companion, corrected libiconv version, complete XZ comparison and historical MSYS2 package candidates. Package-member matching is complete. Before publication resolve remaining combined-work, transitive-notice, Public Suffix List and Microsoft redistribution authorization requirements; see [release compliance](../licenses/RELEASE_COMPLIANCE.md). The original SDK.zip is unchanged and the release asset remains pending.

## Maintainer handoff — conditional publication only

Candidate assets: unchanged SDK.zip, the consolidated SDK_Licensing_Companion_Release_Candidate.zip and external SHA-256 list. The candidate filename is intentional: it is not comprehensive legal clearance. Resolve the explicit holds in RELEASE_COMPLIANCE.md before publication, then finalize the companion name and regenerate the external checksum list if any bytes or filenames change. Set the repository About metadata above, open the release creation page, select tag v1.0.0 and target main, paste the release notes, and save a draft. Upload only the approved binary and complete corresponding-source/notice companion, not the GitHub auto-generated source ZIP. Publish only after the maintainer has verified all gates, then re-download the actual assets and check hashes. The connected GitHub interface was used for repository edits and Actions, not for release/tag creation, About settings, or asset publication.


## December 8 licensing checkpoint
The original companion was recovered and verified, and a local R2 review candidate was assembled with expanded notices, verified runtime identity and upstream combined-work source candidates. See [December 8 closure evidence](../licenses/DECEMBER_8_CLOSURE_EVIDENCE.md) for exact hashes, source/relinking scope and contractual hold. Do not publish the R2 candidate as final corresponding source until the remaining gates are met. Preserve the unchanged original SDK and author license.


## December 11 current handoff — replaces older candidate names

The verified private R3 companion (`SDK_Licensing_Companion_R3_Review.zip`, 94,656,263 bytes, SHA-256 `41ef5738d189ebcb08989627f4e3c0dc0a8b11d4910ac7f435c4368f570bc3c7`) is not an approved release asset. No bulk evidence extraction is presently needed. Execute the packaged `relink/validate_relink.py` from an x64 Visual Studio 2022 developer prompt (or use its `Run-Validation.cmd`) with the unchanged SDK.zip and a new output directory. Review RESULTS.json and any failed logs, verify exports/ABI and runtime operation, then confirm applicable Microsoft contractual terms/downstream agreement and final notice/privacy review. Only after approval name the final public companion and regenerate its checksum list; do not publish the private R3 ZIP, old candidates, original Dev archive, raw environment snapshots or private review kits. Use the existing About metadata, manual draft v1.0.0 target main, unchanged SDK.zip, approved companion and checksum file. See [December 11 evidence](../licenses/DECEMBER_11_CLOSURE_EVIDENCE.md) for current gates.
