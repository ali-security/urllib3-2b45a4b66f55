#!/bin/bash
# Prints why each skip in the preceding pytest summary ("SKIPPED [n] file:line:
# reason") is expected. Every entry is a guard upstream wrote into the suite,
# except the three marked "seal", which this build added with the reason inline.
cat <<'TXT'
==================== skipped-test report ====================
SEAL test_connection.py::test_recent_date: time bomb - asserts the 2021 RECENT_DATE is < 2 years old.
SEAL test_ssltransport.py::test_ssl_object_attributes: shared_ciphers() is None under OpenSSL 3.x; runs on OpenSSL 1.1.1 legs.
SEAL test_socketlevel.py::test_ignore_broken_pipe_errors (darwin): BSD raises ECONNRESET not EPIPE; runs on Linux legs.
"Skipping base test class": abstract TestHTTPS bases; only the TLSv1/1_1/1_2/1_3 subclasses run.
"requires Python 2.x"/"requires Python3.x"/"requires python 3.8+"/"requires python3.5 or higher"/"python3 has a different internal header implementation"/"Python 2 raises UnicodeEncodeError"/"Header parsing errors not available": interpreter-version guards; each runs on the legs of the other version.
"only run if brotlipy is absent": test sessions install the brotli extra (brotlipy); it runs in the google_brotli-2/-3 Travis legs.
"Could not import SecureTransport"/"only runs with SecureTransport": macOS-only backend; runs on the macOS legs.
"does not run with SecureTransport"/"requires password parameter for SSLContext.load_cert_chain()": SecureTransport variants on macOS; same tests run in the stdlib and pyOpenSSL variants.
"requires OpenSSL 1.1.1+" (test_sslkeylogfile): checks util.SSLContext.keylog_filename; test_pyopenssl/test_securetransport replace util.SSLContext with PyOpenSSLContext/SecureTransportContext, which have no keylog_filename, so those variants always skip; the stdlib variant runs wherever CPython links OpenSSL >= 1.1.1.
"Test requires TLSv1.3" and the stdlib "requires OpenSSL 1.1.1+": Travis xenial CPython links OpenSSL 1.0.2g (no TLS 1.3, no keylog; dist: bionic legs stall in test_socks); both run on every GitHub leg (OpenSSL 1.1.1/3.x).
"Test requires TLSv1"/"Test requires TLSv1.1": Python 3.10's ssl module enforces a TLS 1.2 minimum (PEP 644), so the dummyserver cannot offer TLS 1.0/1.1 on the Linux 3.10 leg; both run on the Travis legs and the macOS/Windows 3.6-3.9 legs.
"does not run on Windows"/"Skipping windows due to text makefile support"/"need setitimer() support"/"Timezone patching is not supported": POSIX-only features; run on Linux and macOS legs.
"IPv6 not available"/"Only runs on IPv6 systems": Travis VMs have no ::1 on loopback; run on the GitHub macOS/Windows/Linux legs.
=============================================================
TXT
