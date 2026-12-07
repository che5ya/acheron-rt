set(VCPKG_TARGET_ARCHITECTURE arm)
set(VCPKG_CRT_LINKAGE static)
set(VCPKG_LIBRARY_LINKAGE static)
set(VCPKG_BUILD_TYPE release)
set(VCPKG_CMAKE_SYSTEM_VERSION 10.0.19041.0)
set(VCPKG_PLATFORM_TOOLSET v143)

set(VCPKG_C_FLAGS "/DWINVER=0x0603 /D_WIN32_WINNT=0x0603")
set(VCPKG_CXX_FLAGS "${VCPKG_C_FLAGS}")

# Keep the caller's ARM32 vcvars environment. vcpkg's default vcvars invocation
# selects the newest installed SDK, whose desktop libraries have no ARM32 build.
set(VCPKG_CHAINLOAD_TOOLCHAIN_FILE "${CMAKE_CURRENT_LIST_DIR}/../vendor/vcpkg/scripts/toolchains/windows.cmake")
set(VCPKG_LOAD_VCVARS_ENV OFF)
set(VCPKG_ENV_PASSTHROUGH WindowsSDKVersion VCToolsVersion)
set(VCPKG_ENV_PASSTHROUGH_UNTRACKED
    PATH INCLUDE LIB LIBPATH VCINSTALLDIR VCToolsInstallDir WindowsSdkDir
    WindowsSDKLibVersion WindowsSdkVerBinPath UniversalCRTSdkDir UCRTVersion
    VSCMD_ARG_TGT_ARCH VSCMD_ARG_HOST_ARCH)
