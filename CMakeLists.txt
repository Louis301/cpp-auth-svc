cmake_minimum_required(VERSION 3.20)
project(cpp-auth-svc LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Fetch cpp-httplib (header-only)
include(FetchContent)
FetchContent_Declare(
  cpp-httplib
  GIT_REPOSITORY https://github.com/yhirose/cpp-httplib.git
  GIT_TAG v0.15.3
)
FetchContent_MakeAvailable(cpp-httplib)

# add_executable(cpp-auth-svc main.cpp)



file(GLOB_RECURSE SOURCES "src/*.cpp")
add_executable(${PROJECT_NAME} ${SOURCES})

# add_executable(${PROJECT_NAME} ${SOURCES}
#     # src/imgui_backends/imgui_impl_glfw.cpp
#     # src/imgui_backends/imgui_impl_opengl3_loader.h
#     src/*.cpp
#     )


target_link_libraries(${PROJECT_NAME} PRIVATE httplib)