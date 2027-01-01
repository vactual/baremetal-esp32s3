#toolchain dipisahkan dari root CMakeLists.txt karena CMake harus tau compiler dulu sebelum project() mneginialisasi bahasa C, C++, ASSAMBLY


set(CMAKE_SYSTEM_NAME Generic) #bare metal
set(CMAKE_SYSTEM_PROCESSOR xtensa) #arsitektur target

set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

#set compiler
#/home/wisenx/.espressif/tools/xtensa-esp-elf/esp-15.2.0_20251204/xtensa-esp-elf/bin/xtensa-esp32s3-elf-g++  | for C++
#/home/wisenx/.espressif/tools/xtensa-esp-elf/esp-15.2.0_20251204/xtensa-esp-elf/bin/xtensa-esp32s3-elf-gcc  | for C
set(tools $ENV{HOME}/.espressif/tools/xtensa-esp-elf/esp-15.2.0_20251204/xtensa-esp-elf)
set(CMAKE_CXX_COMPILER ${tools}/bin/xtensa-esp32s3-elf-g++) #untuk C++
set(CMAKE_C_COMPILER ${tools}/bin/xtensa-esp32s3-elf-gcc) #untuk C
set(CMAKE_ASM_COMPILER ${tools}/bin/xtensa-esp32s3-elf-gcc) 


