cmake_minimum_required(VERSION 3.23)
project(SVF-example VERSION 1.0 LANGUAGES C CXX)

find_package(LLVM 16.0.4 EXACT REQUIRED CONFIG PATHS "${LLVM_DIR}" NO_DEFAULT_PATH)
find_package(SVF 3.1 EXACT REQUIRED CONFIG PATHS "${SVF_DIR}" NO_DEFAULT_PATH)
find_package(jsoncpp 1.9.5 EXACT REQUIRED CONFIG PATHS "${jsoncpp_DIR}" NO_DEFAULT_PATH)
if(NOT SVF_VERSION VERSION_EQUAL "3.1" OR NOT SVF_BUILD_TYPE STREQUAL "Release")
    message(FATAL_ERROR "A Release SVF 3.1 package is required")
endif()
if(NOT LLVM_BUILD_TYPE STREQUAL "Release" OR LLVM_ENABLE_RTTI OR LLVM_ENABLE_EH
   OR SVF_ENABLE_RTTI OR SVF_ENABLE_EXCEPTIONS OR LLVM_LINK_LLVM_DYLIB)
    message(FATAL_ERROR "Use Release static LLVM/SVF with RTTI and exceptions disabled")
endif()

foreach(required_file "${Z3_LIBRARY}" "${Z3_INCLUDE_DIR}/z3++.h"
        "${SVF_INSTALL_LIB_DIR}/libSvfLLVM.a" "${SVF_INSTALL_LIB_DIR}/libSvfCore.a")
    if(NOT IS_ABSOLUTE "${required_file}" OR NOT EXISTS "${required_file}")
        message(FATAL_ERROR "Missing required native dependency: ${required_file}")
    endif()
endforeach()

llvm_map_components_to_libnames(llvm_libs
    bitwriter core ipo irreader instcombine instrumentation target
    transformutils linker analysis scalaropts support)
add_subdirectory(src)
