cmake_minimum_required(VERSION 3.16)

set(MB_SRCS
    src/envelope.c
    src/midi.c
    src/stream.c
    src/transfer.c
    src/update.c
    generated/moonbase/commander/v1/protocol.pb.c
    third_party/nanopb/pb_common.c
    third_party/nanopb/pb_encode.c
    third_party/nanopb/pb_decode.c
)

if(ESP_PLATFORM)
    idf_component_register(
        SRCS ${MB_SRCS}
        INCLUDE_DIRS "include" "generated/moonbase/commander/v1" "third_party/nanopb"
    )
else()
    add_library(mb_commander_protocol STATIC ${MB_SRCS})
    target_include_directories(mb_commander_protocol
        PUBLIC include generated/moonbase/commander/v1 third_party/nanopb
    )
    target_compile_features(mb_commander_protocol PUBLIC c_std_11)
    target_compile_options(mb_commander_protocol PRIVATE -Wall -Wextra -Werror)
endif()
