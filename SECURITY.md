# Security

This SDK is a historical precompiled Windows development snapshot. It contains upstream dependencies from different release generations, including OpenSSL 3 and a separate older OpenSSL 1.1 runtime in the CPython subtree. No claim of current vulnerability-free status, malware-free status or continuous security maintenance is made.

Before production use, review the exact versions of the components you use against upstream security advisories, use a supported Visual C++ runtime, verify the archive checksum, and test the SDK in an isolated Windows environment. Review certificate freshness and debug-symbol/build-path exposure before redistribution.

To report a potentially sensitive vulnerability or exposed private information, contact the project author at stillstanding.stillburning@gmail.com rather than posting exploit details or private information in a public issue. Provide affected SDK version, affected component, reproduction information and relevant logs with sensitive details removed. Support and remediation are best effort, not guaranteed.
