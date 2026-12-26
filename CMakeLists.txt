cmake_minimum_required(VERSION 3.10)
project(cidr C)

set(CMAKE_C_STANDARD 99)
set(CMAKE_C_STANDARD_REQUIRED ON)

add_executable(cidr cidr.c)

if(WIN32)
  target_sources(cidr PRIVATE cidr.rc)
  target_link_libraries(cidr PRIVATE iphlpapi ws2_32)
else()
  find_package(Threads REQUIRED)
  target_link_libraries(cidr PRIVATE Threads::Threads)
endif()

if(MINGW)
  target_link_options(cidr PRIVATE -static)
endif()
