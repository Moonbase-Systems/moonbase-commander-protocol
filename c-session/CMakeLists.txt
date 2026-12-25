cmake_minimum_required(VERSION 3.16)

# A component of its own, so that a firmware without the encrypted session does not get PSA Crypto from c/.
if(ESP_PLATFORM)
    idf_component_register(
        SRCS "src/session.c"
        INCLUDE_DIRS "include"
        PRIV_REQUIRES mbedtls
    )
else()
    # The project that adds this folder provides the target tfpsacrypto.
    add_library(mb_commander_session STATIC src/session.c)
    target_include_directories(mb_commander_session PUBLIC include)
    target_link_libraries(mb_commander_session PRIVATE tfpsacrypto)
    target_compile_features(mb_commander_session PUBLIC c_std_11)
    target_compile_options(mb_commander_session PRIVATE -Wall -Wextra -Werror)
endif()
