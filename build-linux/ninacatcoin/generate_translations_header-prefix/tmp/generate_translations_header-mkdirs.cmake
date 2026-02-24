# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION 3.5)

file(MAKE_DIRECTORY
  "/mnt/i/ninacatcoin-gui/ninacatcoin/translations"
  "/mnt/i/ninacatcoin-gui/build-linux/ninacatcoin/translations"
  "/mnt/i/ninacatcoin-gui/build-linux/ninacatcoin/generate_translations_header-prefix"
  "/mnt/i/ninacatcoin-gui/build-linux/ninacatcoin/generate_translations_header-prefix/tmp"
  "/mnt/i/ninacatcoin-gui/build-linux/ninacatcoin/generate_translations_header-prefix/src/generate_translations_header-stamp"
  "/mnt/i/ninacatcoin-gui/build-linux/ninacatcoin/generate_translations_header-prefix/src"
  "/mnt/i/ninacatcoin-gui/build-linux/ninacatcoin/generate_translations_header-prefix/src/generate_translations_header-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/mnt/i/ninacatcoin-gui/build-linux/ninacatcoin/generate_translations_header-prefix/src/generate_translations_header-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/mnt/i/ninacatcoin-gui/build-linux/ninacatcoin/generate_translations_header-prefix/src/generate_translations_header-stamp${cfgdir}") # cfgdir has leading slash
endif()
