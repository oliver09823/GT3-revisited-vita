# Vita: libchdr forces -fPIC on its bundled miniz, which emits R_ARM_BASE_PREL
# relocations that vita-elf-create rejects. Turn it off again at the end of configure.
cmake_language(DEFER DIRECTORY "${CMAKE_SOURCE_DIR}" CALL set_target_properties miniz PROPERTIES POSITION_INDEPENDENT_CODE OFF)
