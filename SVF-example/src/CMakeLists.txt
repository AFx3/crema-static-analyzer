add_executable(svf-example svf-ex.cpp)
set_target_properties(svf-example PROPERTIES
    CXX_STANDARD 17
    CXX_STANDARD_REQUIRED ON
    CXX_EXTENSIONS ON
    INSTALL_RPATH "$ORIGIN/../lib"
    INSTALL_RPATH_USE_LINK_PATH OFF)
target_compile_options(svf-example PRIVATE
    -fPIC -fno-rtti -fno-exceptions -Wno-deprecated
    "$<$<CONFIG:Debug>:-O0>"
    "$<$<NOT:$<CONFIG:Debug>>:-O3>")
separate_arguments(llvm_definitions NATIVE_COMMAND "${LLVM_DEFINITIONS}")
target_compile_options(svf-example PRIVATE ${llvm_definitions})
target_include_directories(svf-example SYSTEM PRIVATE
    ${LLVM_INCLUDE_DIRS} ${SVF_INSTALL_INCLUDE_DIR} "${Z3_INCLUDE_DIR}")
target_link_libraries(svf-example PRIVATE "${Z3_LIBRARY}" ${llvm_libs}
    "${SVF_INSTALL_LIB_DIR}/libSvfLLVM.a" "${SVF_INSTALL_LIB_DIR}/libSvfCore.a"
    jsoncpp_lib)
file(GENERATE OUTPUT "${CMAKE_BINARY_DIR}/runtime-libs.txt"
    CONTENT "${Z3_LIBRARY}\n$<TARGET_FILE:jsoncpp_lib>\n")
install(TARGETS svf-example RUNTIME DESTINATION libexec)
