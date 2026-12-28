vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO FreewareAdvancedAudio/faad2
    REF "${VERSION}"
    SHA512 87ccf0a05f9e89b37b9b853cdf806bd00e9da3f0dc65e2d331871e916d5cdd468a0272c0d5660f4fb76e71994baa1318b756489ef59fd677442343b38b1973b3
    HEAD_REF master
    PATCHES
        fix-arm-thumb-inline-asm.patch
        fix-math-library-linkage.patch
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
)

vcpkg_cmake_install()

vcpkg_copy_pdbs()
vcpkg_fixup_pkgconfig()

if(VCPKG_TARGET_IS_WINDOWS)
    vcpkg_copy_tools(TOOL_NAMES faad_cli AUTO_CLEAN)
else()
    vcpkg_copy_tools(TOOL_NAMES faad AUTO_CLEAN)
endif()

file(REMOVE_RECURSE
    "${CURRENT_PACKAGES_DIR}/debug/include"
    "${CURRENT_PACKAGES_DIR}/debug/share"
)

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/COPYING")
