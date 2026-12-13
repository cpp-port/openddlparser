set(headers "${SDK_DIR}/include/openddlparser")
if(NOT EXISTS "${headers}/OpenDDLParser.h" OR NOT EXISTS "${IMPLIB}" OR
        NOT EXISTS "${SDK_DIR}/bin/openddlparser.dll")
    message(FATAL_ERROR "Incomplete OpenDDL Parser SDK: ${SDK_DIR}")
endif()
file(MAKE_DIRECTORY "${STORAGE_PROFILE_DIR}/include"
    "${STORAGE_PROFILE_DIR}/binary" "${STORAGE_PROFILE_DIR}/library")
file(COPY "${headers}" DESTINATION "${STORAGE_PROFILE_DIR}/include")
file(COPY "${IMPLIB}" DESTINATION "${STORAGE_PROFILE_DIR}/library")
file(COPY "${SDK_DIR}/bin/openddlparser.dll" DESTINATION "${STORAGE_PROFILE_DIR}/binary")
if(MSVC AND BUILD_TYPE STREQUAL "Debug")
    file(COPY "${SDK_DIR}/bin/openddlparser.pdb" DESTINATION "${STORAGE_PROFILE_DIR}/binary")
endif()
