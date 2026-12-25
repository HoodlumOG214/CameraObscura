cmake_minimum_required(VERSION 3.22.1)
project("consoledeck_runtime" LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_library(consoledeck_runtime SHARED
    runtime_bridge.cpp
)

target_link_options(consoledeck_runtime PRIVATE
    "-Wl,-z,max-page-size=16384"
    "-Wl,-z,common-page-size=16384"
)

find_library(log-lib log)
find_library(android-lib android)

target_link_libraries(consoledeck_runtime
    ${log-lib}
    ${android-lib}
)
