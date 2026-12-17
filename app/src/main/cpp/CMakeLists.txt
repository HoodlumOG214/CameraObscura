cmake_minimum_required(VERSION 3.22.1)
project("consoledeck_runtime" LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_library(consoledeck_runtime SHARED
    runtime_bridge.cpp
)

find_library(log-lib log)
find_library(android-lib android)

target_link_libraries(consoledeck_runtime
    ${log-lib}
    ${android-lib}
)
