cmake_minimum_required(VERSION 3.16)
project(mb_commander_session_tests C)

if(POLICY CMP0135)
    cmake_policy(SET CMP0135 NEW) # time of the unpacked files
endif()

# PSA Crypto in the version that comes with ESP-IDF 6.1.1, built for this computer.
include(FetchContent)
set(ENABLE_TESTING OFF CACHE BOOL "" FORCE)
set(ENABLE_PROGRAMS OFF CACHE BOOL "" FORCE)
FetchContent_Declare(tf_psa_crypto
    URL https://github.com/Mbed-TLS/TF-PSA-Crypto/releases/download/tf-psa-crypto-1.1.1/tf-psa-crypto-1.1.1.tar.bz2
    URL_HASH SHA256=3236f70e827fa693ae9e97499957a80c6dba25395d4617b7d21ecb60c82a480e
)
FetchContent_MakeAvailable(tf_psa_crypto)

add_subdirectory(${CMAKE_CURRENT_SOURCE_DIR}/../../c ${CMAKE_CURRENT_BINARY_DIR}/c)
add_subdirectory(${CMAKE_CURRENT_SOURCE_DIR}/../../c-session ${CMAKE_CURRENT_BINARY_DIR}/c-session)
# Fixed ephemeral keys for the vectors. Firmware never defines this.
target_compile_definitions(mb_commander_session PRIVATE MB_SECURE_TEST_HOOKS)

add_executable(test_session test_session.c)
target_link_libraries(test_session PRIVATE mb_commander_session mb_commander_protocol tfpsacrypto)
target_compile_definitions(test_session PRIVATE MB_VECTORS_DIR="${CMAKE_CURRENT_SOURCE_DIR}/../../vectors")
target_compile_options(test_session PRIVATE -Wall -Wextra -Werror)

enable_testing()
add_test(NAME session COMMAND test_session)
