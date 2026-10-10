cmake_minimum_required(VERSION 3.16)
project(CalculatorLab2 LANGUAGES CXX)

add_library(calculator_lib STATIC calculator.cpp)
set_target_properties(calculator_lib PROPERTIES OUTPUT_NAME calculator)
target_include_directories(calculator_lib PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})
target_compile_features(calculator_lib PUBLIC cxx_std_17)

add_executable(calculator main.cpp)
target_link_libraries(calculator PRIVATE calculator_lib)
