cmake_minimum_required(VERSION 3.16)
project(mb_commander_protocol_tests C)

add_subdirectory(${CMAKE_CURRENT_SOURCE_DIR}/../../c ${CMAKE_CURRENT_BINARY_DIR}/c)

add_executable(test_protocol test_protocol.c)
target_link_libraries(test_protocol PRIVATE mb_commander_protocol)
target_compile_definitions(test_protocol PRIVATE MB_VECTORS_DIR="${CMAKE_CURRENT_SOURCE_DIR}/../../vectors")
target_compile_options(test_protocol PRIVATE -Wall -Wextra -Werror)

enable_testing()
add_test(NAME protocol COMMAND test_protocol)
