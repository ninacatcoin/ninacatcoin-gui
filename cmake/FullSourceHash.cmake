# Copyright (c) 2026, The ninacatcoin Project
#
# GUI-level override of FullSourceHash.cmake
# Fixes CMAKE_SOURCE_DIR path resolution when building as submodule.
# Source files live under ninacatcoin/src/, not src/.

set(_NINACATCOIN_SRC_DIR "${CMAKE_CURRENT_SOURCE_DIR}/..")
set(FULL_HASH_HEADER "${CMAKE_BINARY_DIR}/generated_include/full_source_hash.h")
set(FULL_FILELIST_PATH "${CMAKE_BINARY_DIR}/full_source_filelist.txt")

# Recursively glob ALL source files in the submodule's src/
file(GLOB_RECURSE ALL_SOURCE_FILES
    "${_NINACATCOIN_SRC_DIR}/src/*.cpp"
    "${_NINACATCOIN_SRC_DIR}/src/*.hpp"
    "${_NINACATCOIN_SRC_DIR}/src/*.h"
    "${_NINACATCOIN_SRC_DIR}/src/*.c"
)

# Also include key CMakeLists and config files that affect the binary
list(APPEND ALL_SOURCE_FILES
    "${_NINACATCOIN_SRC_DIR}/CMakeLists.txt"
    "${_NINACATCOIN_SRC_DIR}/src/CMakeLists.txt"
)

# Exclude patterns: generated files, python ML service, pycache
set(FILTERED_FILES "")
foreach(F ${ALL_SOURCE_FILES})
    string(FIND "${F}" "__pycache__" PYCACHE_POS)
    string(FIND "${F}" "nina_ml" NINAML_POS)
    string(FIND "${F}" "generated_include" GENERATED_POS)
    string(FIND "${F}" "build-linux" BUILD_POS)
    if(PYCACHE_POS EQUAL -1 AND NINAML_POS EQUAL -1 AND GENERATED_POS EQUAL -1 AND BUILD_POS EQUAL -1)
        list(APPEND FILTERED_FILES "${F}")
    endif()
endforeach()

# Sort for deterministic hashing
list(SORT FILTERED_FILES)

# Write file list (one per line)
string(REPLACE ";" "\n" FILELIST_CONTENT "${FILTERED_FILES}")
file(WRITE "${FULL_FILELIST_PATH}" "${FILELIST_CONTENT}")

# Locate GenerateFullHash.cmake in the submodule's cmake/ directory
set(_NINACATCOIN_CMAKE_DIR "${_NINACATCOIN_SRC_DIR}/cmake")

# Custom command: generate full_source_hash.h
add_custom_command(
    OUTPUT "${FULL_HASH_HEADER}"
    COMMAND ${CMAKE_COMMAND}
        -DAI_FILELIST=${FULL_FILELIST_PATH}
        -DOUTPUT_FILE=${FULL_HASH_HEADER}
        -DHASH_TYPE=FULL
        -P ${_NINACATCOIN_CMAKE_DIR}/GenerateFullHash.cmake
    DEPENDS ${FILTERED_FILES}
    COMMENT "[Full Integrity] Calculating SHA-256 of ALL source files..."
)

add_custom_target(full_source_hash ALL
    DEPENDS "${FULL_HASH_HEADER}"
)

list(LENGTH FILTERED_FILES FILTERED_FILES_COUNT)
message(STATUS "[Full Integrity] Enabled: ${FILTERED_FILES_COUNT} source files → ${FULL_HASH_HEADER}")
