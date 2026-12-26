if(POLICY CMP0091)
    cmake_policy(SET CMP0091 NEW)
endif()

set(CMAKE_SYSTEM_NAME Windows)
set(CMAKE_SYSTEM_PROCESSOR x86)

# xwin --accept-license --cache-dir "/sdb2/~Cache-XWin" --include-debug-runtime --http-retry 5 --arch x86 splat --output "/sdb2/~XWin" --use-winsysroot-style --preserve-ms-arch-notation --include-debug-libs
if(NOT DEFINED XWIN_SYSROOT)
    if(DEFINED ENV{XWIN_SYSROOT})
        set(XWIN_SYSROOT "$ENV{XWIN_SYSROOT}" CACHE PATH "Path to xwin --use-winsysroot-style output")
    else()
        message (FATAL_ERROR "XWIN_SYSROOT var is not set.")
    endif()
endif()

set(CMAKE_C_COMPILER clang-cl)
set(CMAKE_CXX_COMPILER clang-cl)
set(CMAKE_LINKER lld-link)
set(CMAKE_AR llvm-lib)
set(CMAKE_MT llvm-mt)
set(CMAKE_RC_COMPILER llvm-rc)

set(CMAKE_C_COMPILER_TARGET i686-pc-windows-msvc)
set(CMAKE_CXX_COMPILER_TARGET i686-pc-windows-msvc)

# clang-cl: space-separated, NO colon
set(_CC_WINSYSROOT_FLAG "/winsysroot ${XWIN_SYSROOT}")
# lld-link: REQUIRES the colon
set(_LD_WINSYSROOT_FLAG "/winsysroot:${XWIN_SYSROOT}")

set(CMAKE_C_FLAGS_INIT "${_CC_WINSYSROOT_FLAG}")
set(CMAKE_CXX_FLAGS_INIT "${_CC_WINSYSROOT_FLAG} /EHsc")
set(CMAKE_EXE_LINKER_FLAGS_INIT "${_LD_WINSYSROOT_FLAG}")
set(CMAKE_SHARED_LINKER_FLAGS_INIT "${_LD_WINSYSROOT_FLAG}")
set(CMAKE_MODULE_LINKER_FLAGS_INIT "${_LD_WINSYSROOT_FLAG}")

set(CMAKE_FIND_ROOT_PATH "${XWIN_SYSROOT}")
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)

# Default must match your triplet since vcpkg does not load the triplet in project scope.
if(NOT DEFINED VCPKG_CRT_LINKAGE)
    set(VCPKG_CRT_LINKAGE static)
endif()
set(CMAKE_MSVC_RUNTIME_LIBRARY
    "MultiThreaded$<$<CONFIG:Debug>:Debug>$<$<STREQUAL:${VCPKG_CRT_LINKAGE},dynamic>:DLL>"
    CACHE STRING ""
)

list(APPEND CMAKE_TRY_COMPILE_PLATFORM_VARIABLES
    XWIN_SYSROOT
    VCPKG_CRT_LINKAGE
)
