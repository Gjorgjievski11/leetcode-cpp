cmake_minimum_required(VERSION 3.20)
project(leetcode C CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_C_STANDARD 17)
enable_testing()

if(NOT MSVC)
  add_compile_options(-Wall -Wextra -fsanitize=address,undefined -fno-sanitize-recover=all)
  add_link_options(-fsanitize=address,undefined)
endif()

file(GLOB sources CONFIGURE_DEPENDS problems/*/solution.c problems/*/solution.cpp)

foreach(src ${sources})
  get_filename_component(dir ${src} DIRECTORY)
  get_filename_component(name ${dir} NAME)
  add_executable(${name} ${src})
  add_test(NAME ${name} COMMAND ${name})
endforeach()
