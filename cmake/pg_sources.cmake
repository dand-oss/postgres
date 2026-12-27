# Source lists for the ports build, next to the upstream definitions they copy:
#
#   src/port/meson.build              pgport_sources, replace_funcs_neg, replace_funcs_pos
#   src/common/meson.build            common_sources and its _shlib variant, common_sources_cflags
#   src/interfaces/libpq/meson.build  libpq_sources, libpq_so_sources
#
# Upstream sources are not modified. Every .c those files name belongs to
# exactly one list of its group:
#
#   <group>_ALL       built for Windows x64 and for Darwin arm64
#   <group>_WINDOWS   built for Windows x64 only
#   <group>_DARWIN    built for Darwin arm64 only
#   <group>_NEVER     built on neither, with the reason beside it
#
# The drift check at the end fails configure when upstream names a file that
# is in no list, when a list names a file upstream no longer has, or when the
# pgcommon lists differ from the shlib variant meson defines. A new PostgreSQL
# release therefore cannot change the sources silently.

# ---------------------------------------------------------------------------
# src/port/meson.build: pgport_sources (every host)
# ---------------------------------------------------------------------------
set(PG_PORT_ALL_SOURCES
    bsearch_arg.c
    chklocale.c
    inet_net_ntop.c
    noblock.c
    path.c
    pg_bitutils.c
    pg_cpu_x86.c
    pg_getopt_ctx.c
    pg_localeconv_r.c
    pg_numa.c
    pg_popcount_aarch64.c
    pg_popcount_x86.c
    pg_strong_random.c
    pgcheckdir.c
    pgmkdirp.c
    pgsleep.c
    pgstrcasecmp.c
    pgstrsignal.c
    pqsignal.c
    qsort.c
    qsort_arg.c
    quotes.c
    snprintf.c
    strerror.c
    tar.c
    # replace_funcs_neg: neither host has explicit_bzero, which libpq calls
    explicit_bzero.c)

# ---------------------------------------------------------------------------
# src/port/meson.build: host_system == 'windows' with an MSVC-compatible
# compiler (clang-cl)
# ---------------------------------------------------------------------------
set(PG_PORT_WINDOWS_SOURCES
    dirmod.c
    kill.c
    open.c
    system.c
    win32common.c
    win32dlopen.c
    win32env.c
    win32error.c
    win32fdatasync.c
    win32fseek.c
    win32gai_strerror.c
    win32getrusage.c
    win32link.c
    win32ntdll.c
    win32pread.c
    win32pwrite.c
    win32security.c
    win32setlocale.c
    win32stat.c
    # cc.get_id() == 'msvc' (clang-cl uses the MSVC ABI and headers)
    dirent.c
    win32gettimeofday.c
    # replace_funcs_neg: built because HAVE_* is undefined on MSVC. Darwin
    # builds none of the nine: cmake/darwin/pg_config.h has HAVE_* for all of
    # them, and libSystem supplies each function. explicit_bzero.c, the other
    # replace_funcs_neg source, is in the every-host list: macOS lacks it.
    getopt.c
    getopt_long.c
    getpeereid.c
    inet_aton.c
    mkdtemp.c
    strlcat.c
    strlcpy.c
    strsep.c
    timingsafe_bcmp.c
    # replace_funcs_pos: runtime-checked SSE4.2 CRC32C
    # (USE_SSE42_CRC32C_WITH_RUNTIME_CHECK); the chooser is in pg_crc32c_sse42.c
    # and pg_crc32c_sb8.c is the fallback for CPUs without SSE 4.2
    pg_crc32c_sb8.c
    pg_crc32c_sse42.c)

# ---------------------------------------------------------------------------
# src/port/meson.build: Darwin arm64
# ---------------------------------------------------------------------------
set(PG_PORT_DARWIN_SOURCES
    # replace_funcs_pos: USE_ARMV8_CRC32C, which needs no runtime check or
    # fallback file; the chooser owns the pg_comp_crc32c pointer
    pg_crc32c_armv8.c
    pg_crc32c_armv8_choose.c)

# ---------------------------------------------------------------------------
# src/port/meson.build: built on neither host
# ---------------------------------------------------------------------------
set(PG_PORT_NEVER_SOURCES
    # Cygwin and MinGW only, where strtof() is broken
    strtof.c
    # non-Windows hosts without pthread_barrier_wait(); nothing in libpq
    # calls it
    pthread_barrier_wait.c
    # LoongArch only
    pg_crc32c_loongarch.c)

# ---------------------------------------------------------------------------
# src/common/meson.build: the _shlib variant (common_sources_frontend_shlib)
# ---------------------------------------------------------------------------
set(PG_COMMON_ALL_SOURCES
    archive.c
    base64.c
    binaryheap.c
    blkreftable.c
    checksum_helper.c
    compression.c
    controldata_utils.c
    encnames.c
    exec.c
    file_perm.c
    file_utils.c
    hashfn.c
    instr_time.c
    ip.c
    jsonapi.c
    keywords.c
    kwlookup.c
    link-canary.c
    md5_common.c
    parse_manifest.c
    percentrepl.c
    pg_get_line.c
    pg_lzcompress.c
    pg_prng.c
    pgfnames.c
    psprintf.c
    relpath.c
    rmtree.c
    saslprep.c
    scram-common.c
    string.c
    stringinfo.c
    unicode_case.c
    unicode_category.c
    unicode_norm.c
    username.c
    wait_error.c
    wchar.c
    # ssl.found()
    cryptohash_openssl.c
    hmac_openssl.c
    # common_sources_frontend_shlib additions (logging.c and fe_memutils.c
    # are excluded for shlib: libpq must not exit() on allocation failure)
    restricted_token.c
    sprompt.c)

# common_sources_cflags: ryu and config_info (link_whole into pgcommon)
set(PG_COMMON_CFLAG_SOURCES
    d2s.c
    f2s.c
    config_info.c)

# ---------------------------------------------------------------------------
# src/common/meson.build: built on neither host
# ---------------------------------------------------------------------------
set(PG_COMMON_NEVER_SOURCES
    # the fallbacks for !ssl.found()
    cryptohash.c
    hmac.c
    md5.c
    sha1.c
    sha2.c
    # common_sources_excluded_shlib: libpq must not exit() on allocation
    # failure or report errors directly
    fe_memutils.c
    logging.c)

# ---------------------------------------------------------------------------
# src/interfaces/libpq/meson.build: libpq_sources
# ---------------------------------------------------------------------------
set(PG_LIBPQ_ALL_SOURCES
    fe-auth-oauth.c
    fe-auth-scram.c
    fe-auth.c
    fe-cancel.c
    fe-connect.c
    fe-exec.c
    fe-lobj.c
    fe-misc.c
    fe-print.c
    fe-protocol3.c
    fe-secure.c
    fe-trace.c
    legacy-pqsignal.c
    libpq-events.c
    pqexpbuffer.c
    # ssl.found()
    fe-secure-common.c
    fe-secure-openssl.c)

set(PG_LIBPQ_WINDOWS_SOURCES
    # host_system == 'windows'
    pthread-win32.c
    win32.c)

set(PG_LIBPQ_NEVER_SOURCES
    # gssapi.found(): the ports carry no GSSAPI
    fe-gssapi-common.c
    fe-secure-gssapi.c)

# ---------------------------------------------------------------------------
# This host's sources
# ---------------------------------------------------------------------------
if(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
    set(PG_PORT_SOURCES ${PG_PORT_ALL_SOURCES} ${PG_PORT_DARWIN_SOURCES})
    set(PG_LIBPQ_SOURCES ${PG_LIBPQ_ALL_SOURCES})
else()
    set(PG_PORT_SOURCES ${PG_PORT_ALL_SOURCES} ${PG_PORT_WINDOWS_SOURCES})
    set(PG_LIBPQ_SOURCES ${PG_LIBPQ_ALL_SOURCES} ${PG_LIBPQ_WINDOWS_SOURCES})
endif()
set(PG_COMMON_SOURCES ${PG_COMMON_ALL_SOURCES} ${PG_COMMON_CFLAG_SOURCES})

set(PG_PORT_SRC_FILES "")
foreach(_f IN LISTS PG_PORT_SOURCES)
    list(APPEND PG_PORT_SRC_FILES "${PG_SRC}/src/port/${_f}")
endforeach()

set(PG_COMMON_SRC_FILES "")
foreach(_f IN LISTS PG_COMMON_SOURCES)
    list(APPEND PG_COMMON_SRC_FILES "${PG_SRC}/src/common/${_f}")
endforeach()

set(PG_LIBPQ_SRC_FILES "")
foreach(_f IN LISTS PG_LIBPQ_SOURCES)
    list(APPEND PG_LIBPQ_SRC_FILES "${PG_SRC}/src/interfaces/libpq/${_f}")
endforeach()

# ---------------------------------------------------------------------------
# Drift check against the meson files the lists copy
# ---------------------------------------------------------------------------
set(_pg_drift "")

function(_pg_meson_text path out)
    file(READ "${path}" text)
    # meson comments start with #
    string(REGEX REPLACE "#[^\n]*" "" text "${text}")
    set(${out} "${text}" PARENT_SCOPE)
endfunction()

# Every .c quoted in TEXT, each once.
function(_pg_quoted_c text out)
    set(names "")
    string(REGEX MATCHALL "'[A-Za-z0-9_.+-]+\\.c'" quoted "${text}")
    foreach(name IN LISTS quoted)
        string(REGEX REPLACE "[']" "" name "${name}")
        list(APPEND names "${name}")
    endforeach()
    list(REMOVE_DUPLICATES names)
    set(${out} "${names}" PARENT_SCOPE)
endfunction()

# Report names that upstream lists and no list classifies, names in the lists
# that upstream no longer has, and names in more than one list.
#
# _pg_classified(<meson file> <upstream names> <list names>...)
function(_pg_classified meson upstream)
    set(listed "")
    foreach(list_name IN LISTS ARGN)
        list(APPEND listed ${${list_name}})
    endforeach()
    if(NOT listed)
        return()
    endif()

    set(missing "${upstream}")
    list(REMOVE_DUPLICATES missing)
    list(REMOVE_ITEM missing ${listed})
    set(unknown ${listed})
    list(REMOVE_DUPLICATES unknown)
    if(upstream)
        list(REMOVE_ITEM unknown ${upstream})
    endif()

    set(seen "")
    set(twice "")
    foreach(name IN LISTS listed)
        if(name IN_LIST seen)
            list(APPEND twice "${name}")
        else()
            list(APPEND seen "${name}")
        endif()
    endforeach()

    set(drift "${_pg_drift}")
    if(missing)
        list(JOIN missing ", " names)
        string(APPEND drift "  ${meson} names ${names}, which cmake/pg_sources.cmake does not classify\n")
    endif()
    if(unknown)
        list(JOIN unknown ", " names)
        string(APPEND drift "  cmake/pg_sources.cmake lists ${names}, which ${meson} no longer names\n")
    endif()
    if(twice)
        list(JOIN twice ", " names)
        string(APPEND drift "  cmake/pg_sources.cmake classifies ${names} more than once for ${meson}\n")
    endif()
    set(_pg_drift "${drift}" PARENT_SCOPE)
endfunction()

# ---------------------------------------------------------------------------
# The three meson files. A file the check cannot read gets one message
# saying so, and its list comparison is skipped because the names would all
# look stale.
#
# src/port/meson.build: every quoted .c, plus the sources replace_funcs_neg
# and replace_funcs_pos would build when a HAVE_ test goes the other way.
set(_pg_ok TRUE)
_pg_meson_text("${PG_SRC}/src/port/meson.build" _pg_text)
_pg_quoted_c("${_pg_text}" PG_PORT_UPSTREAM)
string(FIND "${_pg_text}" "replace_funcs_neg" _pg_start)
string(FIND "${_pg_text}" "pgport_variants" _pg_end)
if(_pg_start EQUAL -1 OR _pg_end EQUAL -1 OR NOT _pg_end GREATER _pg_start)
    string(APPEND _pg_drift "  src/port/meson.build has no replace_funcs_neg block before pgport_variants; the drift check cannot read it\n")
    set(_pg_ok FALSE)
else()
    math(EXPR _pg_length "${_pg_end} - ${_pg_start}")
    string(SUBSTRING "${_pg_text}" ${_pg_start} ${_pg_length} _pg_replace)
    # The first element of each [ ... ] group, as meson's loops read it. CMake
    # keeps a ';' inside [...] within one list element, so the matches must
    # not carry the bracket: every "['" becomes a marker first.
    string(REGEX REPLACE "\\[[ \t]*'" "@@@" _pg_replace "${_pg_replace}")
    string(REGEX MATCHALL "@@@[A-Za-z0-9_]+'" _pg_firsts "${_pg_replace}")
    foreach(_pg_first IN LISTS _pg_firsts)
        string(REGEX REPLACE "[@']" "" _pg_name "${_pg_first}")
        list(APPEND PG_PORT_UPSTREAM "${_pg_name}.c")
    endforeach()
    list(REMOVE_DUPLICATES PG_PORT_UPSTREAM)
endif()
if(NOT PG_PORT_UPSTREAM)
    string(APPEND _pg_drift "  src/port/meson.build names no sources; the drift check cannot read it\n")
    set(_pg_ok FALSE)
endif()
if(_pg_ok)
    _pg_classified(src/port/meson.build "${PG_PORT_UPSTREAM}"
        PG_PORT_ALL_SOURCES PG_PORT_WINDOWS_SOURCES PG_PORT_DARWIN_SOURCES PG_PORT_NEVER_SOURCES)
endif()

# src/common/meson.build: every quoted .c, plus the composition of the _shlib
# variant from the common_sources statements.
set(_pg_shlib "")
_pg_meson_text("${PG_SRC}/src/common/meson.build" _pg_text)
_pg_quoted_c("${_pg_text}" PG_COMMON_UPSTREAM)
string(REGEX MATCH "common_sources[ \t]*=[ \t]*files\\(([^)]*)\\)" _pg_match "${_pg_text}")
if(_pg_match)
    _pg_quoted_c("${CMAKE_MATCH_1}" _pg_names)
    list(APPEND _pg_shlib ${_pg_names})
endif()
string(REGEX MATCH "if ssl\\.found\\(\\)[ \t\n]*common_sources[ \t]*\\+=[ \t]*files\\(([^)]*)\\)" _pg_match "${_pg_text}")
if(_pg_match)
    _pg_quoted_c("${CMAKE_MATCH_1}" _pg_names)
    list(APPEND _pg_shlib ${_pg_names})
endif()
string(REGEX MATCH "common_sources_frontend_shlib[ \t]*=[ \t]*common_sources[ \t\n]" _pg_match "${_pg_text}")
if(NOT _pg_match)
    string(APPEND _pg_drift "  src/common/meson.build no longer starts common_sources_frontend_shlib from common_sources; the drift check cannot read the _shlib variant\n")
    set(_pg_shlib "")
endif()
string(REGEX MATCHALL "common_sources_frontend_shlib[ \t]*\\+=[ \t]*files\\(([^)]*)\\)" _pg_adds "${_pg_text}")
foreach(_pg_add IN LISTS _pg_adds)
    _pg_quoted_c("${_pg_add}" _pg_names)
    list(APPEND _pg_shlib ${_pg_names})
endforeach()
if(NOT PG_COMMON_UPSTREAM)
    string(APPEND _pg_drift "  src/common/meson.build names no sources; the drift check cannot read it\n")
elseif(NOT _pg_shlib)
    string(APPEND _pg_drift "  src/common/meson.build has no common_sources = files(...) statement; the drift check cannot read the _shlib variant\n")
else()
    _pg_classified(src/common/meson.build "${PG_COMMON_UPSTREAM}"
        PG_COMMON_ALL_SOURCES PG_COMMON_CFLAG_SOURCES PG_COMMON_NEVER_SOURCES)
    set(_pg_extra ${PG_COMMON_ALL_SOURCES})
    list(REMOVE_ITEM _pg_extra ${_pg_shlib})
    set(_pg_lacking ${_pg_shlib})
    list(REMOVE_ITEM _pg_lacking ${PG_COMMON_ALL_SOURCES})
    if(_pg_extra OR _pg_lacking)
        set(_pg_detail "")
        if(_pg_extra)
            list(JOIN _pg_extra ", " _pg_names)
            string(APPEND _pg_detail " PG_COMMON_ALL_SOURCES has ${_pg_names} outside the variant.")
        endif()
        if(_pg_lacking)
            list(JOIN _pg_lacking ", " _pg_names)
            string(APPEND _pg_detail " The variant has ${_pg_names} that PG_COMMON_ALL_SOURCES lacks.")
        endif()
        string(APPEND _pg_drift "  the _shlib variant of src/common/meson.build and PG_COMMON_ALL_SOURCES differ:${_pg_detail}\n")
    endif()
endif()

# src/interfaces/libpq/meson.build: the libpq_sources and libpq_so_sources
# statements.
set(PG_LIBPQ_UPSTREAM "")
_pg_meson_text("${PG_SRC}/src/interfaces/libpq/meson.build" _pg_text)
foreach(_pg_var libpq_sources libpq_so_sources)
    # CMake's regex has no "|", so "=" and "+=" are both "[+]*="
    string(REGEX MATCHALL "${_pg_var}[ \t]*[+]*=[ \t]*files\\(([^)]*)\\)" _pg_stmts "${_pg_text}")
    foreach(_pg_stmt IN LISTS _pg_stmts)
        _pg_quoted_c("${_pg_stmt}" _pg_names)
        list(APPEND PG_LIBPQ_UPSTREAM ${_pg_names})
    endforeach()
endforeach()
list(REMOVE_DUPLICATES PG_LIBPQ_UPSTREAM)
if(NOT PG_LIBPQ_UPSTREAM)
    string(APPEND _pg_drift "  src/interfaces/libpq/meson.build has no libpq_sources = files(...) statement; the drift check cannot read it\n")
else()
    _pg_classified(src/interfaces/libpq/meson.build "${PG_LIBPQ_UPSTREAM}"
        PG_LIBPQ_ALL_SOURCES PG_LIBPQ_WINDOWS_SOURCES PG_LIBPQ_NEVER_SOURCES)
endif()

if(_pg_drift)
    message(FATAL_ERROR "The postgres port source lists have drifted from the meson files they copy (PostgreSQL ${PG_VERSION}):\n${_pg_drift}Classify every name in cmake/pg_sources.cmake (built on all hosts, on Windows only, on Darwin only, or never, with a reason), then configure again.")
endif()
