/*
 * pg_config.h for the Darwin arm64 (Apple Silicon) frontend build.
 *
 * Values mirror the meson.build cdata for host_system == 'darwin' with clang
 * and OpenSSL enabled, minus the optional features this port does not build
 * and the C++ checks. Only defined macros are listed; everything else is
 * "not defined", as the autoconf template's undefined-macro lines would
 * leave it.
 *
 * clang takes meson's arm64 branch without -march: __crc32cb and friends
 * link for the default target, so the CRC-32C instruction is used
 * unconditionally and the slicing-by-8 fallback is not selected.
 */

#ifndef PG_CONFIG_H
#define PG_CONFIG_H

/* PostgreSQL version (configure.ac AC_INIT) */
#define PACKAGE_NAME "PostgreSQL"
#define PACKAGE_BUGREPORT "pgsql-bugs@lists.postgresql.org"
#define PACKAGE_URL "https://www.postgresql.org/"
#define PACKAGE_VERSION "@PG_VERSION@"
#define PACKAGE_STRING "PostgreSQL @PG_VERSION@"
#define PACKAGE_TARNAME "postgresql"
#define PG_VERSION "@PG_VERSION@"
#define PG_MAJORVERSION "@PG_MAJOR@"
#define PG_MAJORVERSION_NUM @PG_MAJOR@
#define PG_MINORVERSION_NUM @PG_MINOR@
#define PG_VERSION_NUM @PG_VERSION_NUM@
#define PG_VERSION_STR "PostgreSQL @PG_VERSION@ on aarch64-darwin, compiled by clang, 64-bit"

/* Default port and file suffixes */
#define DEF_PGPORT 5432
#define DEF_PGPORT_STR "5432"
#define DLSUFFIX ".dylib"
#define PG_KRB_SRVNAM "postgres"
#define CONFIGURE_ARGS ""

/* Types and sizes (LP64; int64 comes from stdint.h) */
#define SIZEOF_LONG 8
#define SIZEOF_LONG_LONG 8
#define SIZEOF_SIZE_T 8
#define SIZEOF_VOID_P 8
#define SIZEOF_INTMAX_T 8
#define ALIGNOF_SHORT 2
#define ALIGNOF_INT 4
#define ALIGNOF_INT64_T 8
#define ALIGNOF_DOUBLE 8
#define MAXIMUM_ALIGNOF 8
#define PG_INT128_TYPE __int128
#define ALIGNOF_PG_INT128_TYPE 16
#define MEMSET_LOOP_LIMIT 1024
#define BLCKSZ 8192
#define RELSEG_SIZE 131072
#define XLOG_BLCKSZ 8192
#define pg_restrict __restrict

/* macOS system interfaces, popcount and CRC-32C. meson leaves both the
 * semaphore and the shared-memory kind at their SysV default on darwin. */
#define USE_SYSV_SEMAPHORES 1
#define USE_SYSV_SHARED_MEMORY 1
#define USE_SVE_POPCNT_WITH_RUNTIME_CHECK 1
#define USE_ARMV8_CRC32C 1
#define USE_PMULL_CRC32C_WITH_RUNTIME_CHECK 1

/* Headers */
#define HAVE_COPYFILE_H 1
#define HAVE_EXECINFO_H 1
#define HAVE_GETOPT_H 1
#define HAVE_IFADDRS_H 1
#define HAVE_STRINGS_H 1
#define HAVE_SYS_EVENT_H 1
#define HAVE_SYS_UCRED_H 1
#define HAVE_TERMIOS_H 1
#define HAVE_XLOCALE_H 1

/* Library functions and types present in the macOS SDK */
#define HAVE_BACKTRACE_SYMBOLS 1
#define HAVE_COMPUTED_GOTO 1
#define HAVE_COPYFILE 1
#define HAVE_GETIFADDRS 1
#define HAVE_GETOPT 1
#define HAVE_GETOPT_LONG 1
#define HAVE_GETPEEREID 1
#define HAVE_INET_ATON 1
#define HAVE_INET_PTON 1
#define HAVE_INT_OPTERR 1
#define HAVE_INT_OPTRESET 1
#define HAVE_INT_TIMEZONE 1
#define HAVE_KQUEUE 1
#define HAVE_LOCALECONV_L 1
#define HAVE_MBSTOWCS_L 1
#define HAVE_MKDTEMP 1
#define HAVE_PTHREAD_IS_THREADED_NP 1
#define HAVE_SA_SIGINFO 1
#define HAVE_SOCKLEN_T 1
#define HAVE_STRERROR_R 1
#define HAVE_STRLCAT 1
#define HAVE_STRLCPY 1
#define HAVE_STRSEP 1
#define HAVE_STRSIGNAL 1
#define HAVE_STRUCT_OPTION 1
#define HAVE_STRUCT_SOCKADDR_SA_LEN 1
#define HAVE_STRUCT_TM_TM_ZONE 1
#define HAVE_SYSLOG 1
#define HAVE_TIMINGSAFE_BCMP 1
#define HAVE_UNION_SEMUN 1
#define HAVE_USELOCALE 1
#define HAVE_VISIBILITY_ATTRIBUTE 1
#define HAVE_WCSTOMBS_L 1
#define PG_C_PRINTF_ATTRIBUTE gnu_printf
#define STRERROR_R_INT 1

/* Compiler builtins (clang) */
#define HAVE__BUILTIN_BSWAP16 1
#define HAVE__BUILTIN_BSWAP32 1
#define HAVE__BUILTIN_BSWAP64 1
#define HAVE__BUILTIN_CLZ 1
#define HAVE__BUILTIN_CONSTANT_P 1
#define HAVE__BUILTIN_CTZ 1
#define HAVE__BUILTIN_FRAME_ADDRESS 1
#define HAVE__BUILTIN_TYPES_COMPATIBLE_P 1
#define HAVE__BUILTIN_OP_OVERFLOW 1
#define HAVE__BUILTIN_UNREACHABLE 1

/* typeof: typeof is a C23 keyword and __typeof_unqual__ is clang's spelling */
#define HAVE_TYPEOF 1
#define HAVE_TYPEOF_UNQUAL 1
#define typeof_unqual __typeof_unqual__

/* Declaration checks (0 = not declared on this platform) */
#define HAVE_DECL_FDATASYNC 0
#define HAVE_DECL_F_FULLFSYNC 1
#define HAVE_DECL_MEMSET_S 1
#define HAVE_DECL_POSIX_FADVISE 0
#define HAVE_DECL_PREADV 1
#define HAVE_DECL_PWRITEV 1
#define HAVE_DECL_STRCHRNUL 1
#define HAVE_DECL_STRLCAT 1
#define HAVE_DECL_STRLCPY 1
#define HAVE_DECL_STRSEP 1
#define HAVE_DECL_TIMINGSAFE_BCMP 1

/* OpenSSL 3.x (meson: OPENSSL_API_COMPAT 0x10101000L and its function checks) */
#define USE_OPENSSL 1
#define OPENSSL_API_COMPAT 0x10101000L
#define HAVE_SSL_CTX_SET_CERT_CB 1
#define HAVE_SSL_CTX_SET_CLIENT_HELLO_CB 1
#define HAVE_SSL_CTX_SET_KEYLOG_CALLBACK 1
#define HAVE_SSL_CTX_SET_NUM_TICKETS 1
#define HAVE_X509_GET_SIGNATURE_INFO 1

#endif /* PG_CONFIG_H */
