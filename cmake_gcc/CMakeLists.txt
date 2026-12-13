# Define minimal required version of CMake.
cmake_minimum_required(VERSION "3.25")

# Project definition
project(
	the-specious-flash
	VERSION 1.0
	LANGUAGES C CXX ASM
)

# Include the definition of the slc_the-specious-flash target,
# which contains the content of the SLC project
include(the-specious-flash.cmake)

add_executable(the-specious-flash
    # Add additional sources here
)

target_include_directories(the-specious-flash PUBLIC
    # Add additional include paths here
)

target_compile_definitions(the-specious-flash PUBLIC
    # Add additional macros here
)

target_compile_options(the-specious-flash PUBLIC
    # Set additional compiler flags here
)

target_link_options(the-specious-flash PUBLIC
    # Set additional linker flags here
)

# Link with the content defined in the SLC project
target_link_libraries(the-specious-flash PRIVATE
    slc
)

# Include managed project content if available
include(the-specious-flash_project.cmake OPTIONAL RESULT_VARIABLE managed_project)
if(managed_project)
    message(STATUS "Using managed project content from ${managed_project}")
endif()

# Force the gcc linker command
set_target_properties(the-specious-flash PROPERTIES LINKER_LANGUAGE C)

# Create .bin, .hex and .s37 artifacts after building the project
add_custom_command(TARGET the-specious-flash
    POST_BUILD
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_SREC_CMD} "$<TARGET_FILE:the-specious-flash>" "$<TARGET_FILE_DIR:the-specious-flash>/$<TARGET_FILE_BASE_NAME:the-specious-flash>.s37"
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_IHEX_CMD} "$<TARGET_FILE:the-specious-flash>" "$<TARGET_FILE_DIR:the-specious-flash>/$<TARGET_FILE_BASE_NAME:the-specious-flash>.hex"
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_BIN_CMD}  "$<TARGET_FILE:the-specious-flash>" "$<TARGET_FILE_DIR:the-specious-flash>/$<TARGET_FILE_BASE_NAME:the-specious-flash>.bin" 
)

# Run post-build pipeline to perform additional post-processing
if(post_build_command)
add_custom_command(TARGET the-specious-flash
    POST_BUILD
    WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}/..
    COMMAND ${post_build_command}
)
endif()