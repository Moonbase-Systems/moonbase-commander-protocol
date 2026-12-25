cmake_minimum_required(VERSION 3.16)

# Shows that both components build and link in ESP-IDF. CI only builds it. On a chip it does one handshake and prints ok.
set(EXTRA_COMPONENT_DIRS "${CMAKE_CURRENT_LIST_DIR}/../../c" "${CMAKE_CURRENT_LIST_DIR}/../../c-session")
include($ENV{IDF_PATH}/tools/cmake/project.cmake)
idf_build_set_property(MINIMAL_BUILD ON)
project(mb_commander_protocol_build)
