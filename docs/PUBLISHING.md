# Publishing the first free public binary release

The repository documentation describes the release policy. It does not assert that the binary archive has already been published or that upstream obligations have been discharged.

## Owner release checklist

- [ ] Confirm author-owned materials are covered by the repository Free Public SDK License v1.0.
- [ ] Finish the exact-version third-party license and source inventory in licenses/THIRD_PARTY.md. Attach the complete required notices and corresponding-source materials using a distribution method allowed by the applicable upstream licenses. If obligations cannot be met, do not distribute affected files until resolved.
- [ ] Confirm permission for the two Microsoft runtime DLLs in the CPython subtree or exclude unauthorized copies.
- [ ] Review binary security and private build/debug path exposure; record any limitations and test the intended tools and dependency chains on clean Windows.
- [ ] Verify the final archive and notices. The existing SHA256SUMS.txt identifies the original, unchanged SDK.zip. If the archive changes, regenerate the checksum and inventory instead of reusing the original values.
- [ ] Create a GitHub Release, suggested tag v1.0.0 and title Windows MSVC /MD Toolchain SDK — Free Public Release. This is a proposed initial public version label, not an assertion about historical versions.
- [ ] Attach SDK.zip, the matching SHA256SUMS.txt and the required license/notice/source assets or compliant source-access materials. Include the author license with the release documentation. GitHub's automatically generated source-code ZIP contains repository files, not the compiled SDK.
- [ ] Use RELEASE_NOTES.md as the release description; confirm all links and asset downloads work and the final digest matches.
- [ ] Publish when the above distribution obligations are satisfied. Update any preparation-only language if necessary.

Repository metadata suggestion: Windows x64 C/C++ SDK for MSVC v143 and /MD. Precompiled, portable, static-first dependency stack with gRPC, Protobuf, Abseil, OpenSSL, cURL, CMake and Ninja. Free public distribution.

Suggested topics: cpp, c, windows, msvc, sdk, x64, cmake, ninja, grpc, protobuf, openssl, static-linking, build-tools, dependency-management.

Use [GitHub Releases](https://github.com/theashbornearchives/windows-msvc-md-toolchain-sdk/releases/new) for the owner-controlled upload and publication. Do not commit the large binary archive directly to Git history.
