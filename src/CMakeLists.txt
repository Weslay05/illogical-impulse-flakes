cmake_minimum_required(VERSION 3.20)

project(hello-project LANGUAGES CXX)

add_executable(hello-project
    src/main.cpp
)

install(
    TARGETS hello-project
    RUNTIME DESTINATION bin
)
