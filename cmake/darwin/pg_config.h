/*
 * pg_config.h for the Darwin arm64 frontend build.
 * Values match PostgreSQL's configure output on macOS (LP64).
 */
#ifndef PG_CONFIG_H
#define PG_CONFIG_H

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

#define DEF_PGPORT 5432
#define DEF_PGPORT_STR "5432"
#define DLSUFFIX ".dylib"
#define PG_KRB_SRVNAM "postgres"
#define CONFIGURE_ARGS ""
#define PG_USE_STDBOOL 1

/* Types and sizes (LP64) */
#define PG_INT64_TYPE long int
#define HAVE_LONG_INT_64 1
#define HAVE_LONG_LONG_INT_64 1
#define INT64_MODIFIER "l"
#define BLCKSZ 8192
#define RELSEG_SIZE 131072
#define XLOG_BLCKSZ 8192
#define PG_INT32_TYPE int
#define PG_UINT32_TYPE unsigned int
#define PG_UINT64_TYPE unsigned long int
#define SIZEOF_BOOL 1
#define SIZEOF_LONG 8
#define SIZEOF_SIZE_T 8
#define SIZEOF_VOID_P 8
#define MAXIMUM_ALIGNOF 8
#define ALIGNOF_INT 4
#define ALIGNOF_LONG 8
#define ALIGNOF_DOUBLE 8
#define ALIGNOF_SHORT 2

/* Standard headers (Darwin has all of these) */
#define STDC_HEADERS 1
#define HAVE_SYS_TYPES_H 1
#define HAVE_SYS_STAT_H 1
#define HAVE_STDLIB_H 1
#define HAVE_STRING_H 1
#define HAVE_MEMORY_H 1
#define HAVE_STRINGS_H 1
#define HAVE_INTTYPES_H 1
#define HAVE_STDINT_H 1
#define HAVE_UNISTD_H 1
#define HAVE_CRYPT_H 1
#define HAVE_ERRNO_H 1
#define HAVE_GETOPT_H 1
#define HAVE_ICONV_H 1
#define HAVE_LOCALE_H 1
#define HAVE_NETDB_H 1
#define HAVE_NETINET_IN_H 1
#define HAVE_NETINET_TCP_H 1
#define HAVE_PTHREAD_H 1
#define HAVE_READLINE_READLINE_H 1
#define HAVE_SEARCH_H 1
#define HAVE_STDINT_H 1
#define HAVE_STRING_H 1
#define HAVE_SYS_IOCTL_H 1
#define HAVE_SYS_IPC_H 1
#define HAVE_SYS_POLL_H 1
#define HAVE_SYS_RESOURCE_H 1
#define HAVE_SYS_SELECT_H 1
#define HAVE_SYS_SOCKET_H 1
#define HAVE_SYS_TIME_H 1
#define HAVE_SYS_UN_H 1
#define HAVE_TERMIOS_H 1
#define HAVE_UCRED_H 1
#define HAVE_WCHAR_H 1
#define HAVE_WCTYPE_H 1

/* Functions (Darwin/BSD) */
#define HAVE_ATEXIT 1
#define HAVE_FDATASYNC 1
#define HAVE_GETADDRINFO 1
#define HAVE_GETHOSTNAME 1
#define HAVE_GETOPT 1
#define HAVE_GETOPT_LONG 1
#define HAVE_GETPWUID 1
#define HAVE_GETRLIMIT 1
#define HAVE_GETTIMEOFDAY 1
#define HAVE_INET_ATON 1
#define HAVE_ISINF 1
#define HAVE_MBSTOWCS_L 1
#define HAVE_MEMMOVE 1
#define HAVE_MEMSET 1
#define HAVE_POLL 1
#define HAVE_PTHREAD 1
#define HAVE_PTHREAD_PRIO_INHERIT 1
#define HAVE_READLINK 1
#define HAVE_SETSID 1
#define HAVE_SNPRINTF 1
#define HAVE_SOCKET 1
#define HAVE_SRAND48 1
#define HAVE_STRERROR 1
#define HAVE_STRERROR_R 1
#define STRERROR_R_INT 1
#define HAVE_STRTOUL 1
#define HAVE_SYSCONF 1
#define HAVE_TZSET 1
#define HAVE_VSNPRINTF 1
#define HAVE_WAITPID 1

/* BSD string functions (Darwin has them) */
#define HAVE_DECL_STRLCAT 1
#define HAVE_DECL_STRLCPY 1
#define HAVE_DECL_STRNLEN 1
#define HAVE_STRLCAT 1
#define HAVE_STRLCPY 1
#define HAVE_STRNLEN 1

/* Darwin specifics */
#define HAVE_POSIX_FADVISE 1
#define USE_POSIX_FADVISE 1
#define HAVE_STRTOLL 1
#define HAVE_STRTOULL 1
#define HAVE_LL_CONSTANTS 1

/* TLS */
#define USE_OPENSSL 1
#define HAVE_LIBSSL 1
#define HAVE_LIBCRYPTO 1
#define HAVE_HMAC_CTX_NEW 1
#define HAVE_HMAC_CTX_FREE 1
#define HAVE_BIO_METH_NEW 1

/* ARM64 CRC32C */
#define USE_ARMV8_CRC32C 1
#define USE_SLICING_BY_8_CRC32C 1

/* Printf format attribute */
#define PG_C_PRINTF_ATTRIBUTE printf
#define PG_CXX_PRINTF_ATTRIBUTE __printf__
#define pg_restrict restrict
#define MEMSET_LOOP_LIMIT 1024

#endif /* PG_CONFIG_H */
