include("${SETTINGS_FILE}")

if(PHASE STREQUAL "configure")
    file(MAKE_DIRECTORY "${BINARY_DIR}")
    set(override "${BINARY_DIR}/install-openddlparser.cmake")
    file(CONFIGURE OUTPUT "${override}" CONTENT [=[
function(configure_openddlparser)
    set_target_properties(openddlparser PROPERTIES PREFIX "" PDB_NAME "openddlparser")
    if(MINGW)
        set_target_properties(openddlparser PROPERTIES IMPORT_PREFIX "lib")
        target_link_options(openddlparser PRIVATE -static "LINKER:--exclude-libs,ALL")
    endif()
    if(MSVC AND CMAKE_BUILD_TYPE STREQUAL "Debug")
        install(FILES "$<TARGET_PDB_FILE:openddlparser>" DESTINATION bin)
    endif()
endfunction()
cmake_language(DEFER CALL configure_openddlparser)
]=] @ONLY)
    execute_process(COMMAND "${CMAKE_COMMAND}" -S "${SOURCE_DIR}" -B "${BINARY_DIR}" -G Ninja
        "-DCMAKE_CXX_COMPILER=${CMAKE_CXX_COMPILER}"
        "-DCMAKE_MAKE_PROGRAM=${CMAKE_MAKE_PROGRAM}"
        "-DCMAKE_BUILD_TYPE=${CMAKE_BUILD_TYPE}"
        "-DCMAKE_INSTALL_PREFIX=${OPENDDLPARSER_INSTALL_DIR}"
        "-DCMAKE_PROJECT_OpenDDL-Parser_INCLUDE=${override}"
        -DBUILD_SHARED_LIBS=ON -DDDL_BUILD_SHARED_LIBS=ON
        -DDDL_BUILD_TESTS=OFF -DDDL_BUILD_PARSER_DEMO=OFF
        COMMAND_ERROR_IS_FATAL ANY)
elseif(PHASE STREQUAL "build")
    execute_process(COMMAND "${CMAKE_COMMAND}" --build "${BINARY_DIR}"
        --parallel "${OPENDDLPARSER_JOBS}" COMMAND_ERROR_IS_FATAL ANY)
elseif(PHASE STREQUAL "install")
    execute_process(COMMAND "${CMAKE_COMMAND}" --install "${BINARY_DIR}"
        COMMAND_ERROR_IS_FATAL ANY)
else()
    message(FATAL_ERROR "Unknown PHASE: ${PHASE}")
endif()
