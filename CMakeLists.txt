cmake_minimum_required(
VERSION
    3.25
)

project(
    Pianolexia
VERSION
    0.1.0
LANGUAGES
    CXX
)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_VERBOSE_MAKEFILE ON)

# Let cmake know about our cmake stuff
list(APPEND CMAKE_MODULE_PATH "${PROJECT_SOURCE_DIR}/cmake")
include("dependencies")

# Qt needs to Qt
qt_standard_project_setup(REQUIRES 6.12)

# QML also needs to QML
set(QT_QML_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/qml")

add_subdirectory("src")

# not yet ready!
# enable_testing()
# add_subdirectory("tests")
