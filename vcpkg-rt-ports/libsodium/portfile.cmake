# Use the same libsodium release and package interface as the bundled vcpkg
# port. Its VS project contains portable C sources but has no ARM32 configuration.
vcpkg_check_linkage(ONLY_STATIC_LIBRARY)
vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO jedisct1/libsodium
    REF "${VERSION}-RELEASE"
    SHA512 477b9dc10d87ae3c83db3fc207b50b9fe39593684a59f164986cce32bdaba95db0df7dee32149bf9a23c5794354fce8241d88a9a4bd4bbf2630483cbbc378c2f
)

set(project "builds/msvc/vs2022/libsodium/libsodium.vcxproj")
set(props "${SOURCE_PATH}/builds/msvc/properties")
file(READ "${props}/ARM64.props" arm_props)
string(REPLACE "ARM64" "ARM" arm_props "${arm_props}")
string(REPLACE ";WIN64;_WIN64" "" arm_props "${arm_props}")
file(WRITE "${props}/ARM.props" "${arm_props}")

set(configurations "")
foreach(config ReleaseLIB DebugLIB)
    string(APPEND configurations
        "<ProjectConfiguration Include=\"${config}|ARM\"><Configuration>${config}</Configuration><Platform>ARM</Platform></ProjectConfiguration>\n")
endforeach()
vcpkg_replace_string("${SOURCE_PATH}/${project}"
    "<ItemGroup Label=\"ProjectConfigurations\">"
    "<ItemGroup Label=\"ProjectConfigurations\">\n${configurations}")

vcpkg_msbuild_install(
    SOURCE_PATH "${SOURCE_PATH}"
    PROJECT_SUBPATH "${project}"
    RELEASE_CONFIGURATION ReleaseLIB
    DEBUG_CONFIGURATION DebugLIB
)

file(INSTALL "${SOURCE_PATH}/src/libsodium/include/sodium.h" "${SOURCE_PATH}/src/libsodium/include/sodium"
    DESTINATION "${CURRENT_PACKAGES_DIR}/include")
file(INSTALL "${CURRENT_BUILDTREES_DIR}/${TARGET_TRIPLET}-rel/src/libsodium/include/sodium/version.h"
    DESTINATION "${CURRENT_PACKAGES_DIR}/include/sodium")
file(REMOVE "${CURRENT_PACKAGES_DIR}/include/sodium/version.h.in")
vcpkg_replace_string("${CURRENT_PACKAGES_DIR}/include/sodium/export.h" "#ifdef SODIUM_STATIC" "#if 1")
configure_file(
    "${CMAKE_CURRENT_LIST_DIR}/../../vendor/vcpkg/ports/libsodium/sodiumConfig.cmake.in"
    "${CURRENT_PACKAGES_DIR}/share/unofficial-sodium/unofficial-sodiumConfig.cmake"
    @ONLY
)
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
