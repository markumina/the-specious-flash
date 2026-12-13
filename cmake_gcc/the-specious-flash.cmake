####################################################################
# Automatically-generated file. Do not edit!                       #
####################################################################

set(SDK_PATH "/home/markumina/.silabs/slt/installs/conan/p/simpleca33d691c539/p")
set(COPIED_SDK_PATH "simplicity_sdk_2026.6.1")
set(PKG_PATH "/home/markumina/.silabs/slt/installs")

add_library(slc OBJECT
    "${SDK_PATH}/boards/hardware/board/src/sl_board_control_gpio.c"
    "${SDK_PATH}/boards/hardware/board/src/sl_board_init.c"
    "${SDK_PATH}/platform_core/platform/common/src/sl_assert.c"
    "${SDK_PATH}/platform_core/platform/common/src/sl_core_cortexm.c"
    "${SDK_PATH}/platform_core/platform/common/src/sl_slist.c"
    "${SDK_PATH}/platform_core/platform/common/src/sl_syscalls.c"
    "${SDK_PATH}/platform_core/platform/Device/SiliconLabs/EFR32ZG28/Source/startup_efr32zg28.c"
    "${SDK_PATH}/platform_core/platform/Device/SiliconLabs/EFR32ZG28/Source/system_efr32zg28.c"
    "${SDK_PATH}/platform_core/platform/driver/button/src/sl_button.c"
    "${SDK_PATH}/platform_core/platform/driver/button/src/sl_simple_button.c"
    "${SDK_PATH}/platform_core/platform/driver/gpio/src/sl_gpio.c"
    "${SDK_PATH}/platform_core/platform/driver/leddrv/src/sl_led.c"
    "${SDK_PATH}/platform_core/platform/driver/leddrv/src/sl_simple_led.c"
    "${SDK_PATH}/platform_core/platform/emlib/src/em_burtc.c"
    "${SDK_PATH}/platform_core/platform/emlib/src/em_cmu.c"
    "${SDK_PATH}/platform_core/platform/emlib/src/em_emu.c"
    "${SDK_PATH}/platform_core/platform/emlib/src/em_gpio.c"
    "${SDK_PATH}/platform_core/platform/emlib/src/em_msc.c"
    "${SDK_PATH}/platform_core/platform/emlib/src/em_prs.c"
    "${SDK_PATH}/platform_core/platform/emlib/src/em_system.c"
    "${SDK_PATH}/platform_core/platform/emlib/src/em_timer.c"
    "${SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_gpio.c"
    "${SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_syscfg.c"
    "${SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_sysrtc.c"
    "${SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_sysrtc_subsystem.c"
    "${SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_system.c"
    "${SDK_PATH}/platform_core/platform/service/clock_manager/src/sl_clock_manager.c"
    "${SDK_PATH}/platform_core/platform/service/clock_manager/src/sl_clock_manager_hal_s2.c"
    "${SDK_PATH}/platform_core/platform/service/clock_manager/src/sl_clock_manager_init.c"
    "${SDK_PATH}/platform_core/platform/service/clock_manager/src/sl_clock_manager_init_hal_s2.c"
    "${SDK_PATH}/platform_core/platform/service/device_init/src/sl_device_init_dcdc_s2.c"
    "${SDK_PATH}/platform_core/platform/service/device_manager/clocks/sl_device_clock_efr32xg28.c"
    "${SDK_PATH}/platform_core/platform/service/device_manager/devices/sl_device_peripheral_hal_efr32xg28.c"
    "${SDK_PATH}/platform_core/platform/service/device_manager/dma/sl_device_dma_s2.c"
    "${SDK_PATH}/platform_core/platform/service/device_manager/src/sl_device_clock.c"
    "${SDK_PATH}/platform_core/platform/service/device_manager/src/sl_device_dma.c"
    "${SDK_PATH}/platform_core/platform/service/device_manager/src/sl_device_gpio.c"
    "${SDK_PATH}/platform_core/platform/service/device_manager/src/sl_device_peripheral.c"
    "${SDK_PATH}/platform_core/platform/service/hfxo_manager/src/sl_hfxo_manager.c"
    "${SDK_PATH}/platform_core/platform/service/hfxo_manager/src/sl_hfxo_manager_hal_s2.c"
    "${SDK_PATH}/platform_core/platform/service/interrupt_manager/src/sl_interrupt_manager_cortexm.c"
    "${SDK_PATH}/platform_core/platform/service/memory_manager/src/sl_memory_manager_region.c"
    "${SDK_PATH}/platform_core/platform/service/power_manager/src/common/sl_power_manager_common.c"
    "${SDK_PATH}/platform_core/platform/service/power_manager/src/common/sl_power_manager_em4.c"
    "${SDK_PATH}/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager.c"
    "${SDK_PATH}/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager_debug.c"
    "${SDK_PATH}/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager_hal_s2.c"
    "${SDK_PATH}/platform_core/platform/service/sl_main/src/sl_main_init.c"
    "${SDK_PATH}/platform_core/platform/service/sl_main/src/sl_main_init_memory.c"
    "${SDK_PATH}/platform_core/platform/service/sl_main/src/sl_main_process_action.c"
    "${SDK_PATH}/platform_core/platform/service/sleeptimer/src/sl_sleeptimer.c"
    "${SDK_PATH}/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_burtc.c"
    "${SDK_PATH}/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_sysrtc.c"
    "${SDK_PATH}/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.c"
    "${SDK_PATH}/platform_core/platform/service/udelay/src/sl_udelay.c"
    "${SDK_PATH}/platform_core/platform/service/udelay/src/sl_udelay_armv6m_gcc.S"
    "../app.c"
    "../autogen/sl_board_default_init.c"
    "../autogen/sl_event_handler.c"
    "../autogen/sl_power_manager_handler.c"
    "../autogen/sl_simple_button_instances.c"
    "../autogen/sl_simple_led_instances.c"
    "../main.c"
    "../simple_button_baremetal.c"
)

target_include_directories(slc PUBLIC
   "../config"
   "../autogen"
   "../."
    "${SDK_PATH}/platform_core/platform/Device/SiliconLabs/EFR32ZG28/Include"
    "${SDK_PATH}/platform_core/platform/common/inc"
    "${SDK_PATH}/boards/hardware/board/inc"
    "${SDK_PATH}/platform_core/platform/driver/button/inc"
    "${SDK_PATH}/platform_core/platform/service/clock_manager/inc"
    "${SDK_PATH}/platform_core/platform/service/clock_manager/src"
    "${SDK_PATH}/cmsis/Core/Include"
    "${SDK_PATH}/cmsis/Core/Include/m-profile"
    "${SDK_PATH}/cmsis/Core/Include/a-profile"
    "${SDK_PATH}/platform_core/platform/service/device_manager/inc"
    "${SDK_PATH}/platform_core/platform/service/device_init/inc"
    "${SDK_PATH}/platform_core/platform/emlib/inc"
    "${SDK_PATH}/platform_core/platform/driver/gpio/inc"
    "${SDK_PATH}/platform_core/platform/peripheral/inc"
    "${SDK_PATH}/platform_core/platform/service/hfxo_manager/inc"
    "${SDK_PATH}/platform_core/platform/service/hfxo_manager/src"
    "${SDK_PATH}/platform_core/platform/service/interrupt_manager/inc"
    "${SDK_PATH}/platform_core/platform/service/interrupt_manager/src"
    "${SDK_PATH}/platform_core/platform/service/interrupt_manager/inc/arm"
    "${SDK_PATH}/platform_core/platform/driver/leddrv/inc"
    "${SDK_PATH}/platform_core/platform/service/memory_manager/inc"
    "${SDK_PATH}/platform_core/platform/service/power_manager/inc"
    "${SDK_PATH}/platform_core/platform/service/power_manager/src/common"
    "${SDK_PATH}/platform_core/platform/service/power_manager/src/sleep_loop"
    "${SDK_PATH}/platform_core/platform/service/sl_main/inc"
    "${SDK_PATH}/platform_core/platform/service/sl_main/src"
    "${SDK_PATH}/platform_core/platform/service/sleeptimer/inc"
    "${SDK_PATH}/platform_core/platform/service/sleeptimer/src"
    "${SDK_PATH}/platform_core/platform/service/udelay/inc"
)

target_compile_definitions(slc PUBLIC
    "DEBUG_EFM=1"
    "EFR32ZG28B312F1024IM48=1"
    "SL_CODE_COMPONENT_SYSTEM=system"
    "HARDWARE_BOARD_DEFAULT_RF_BAND_868=1"
    "HARDWARE_BOARD_SUPPORTS_4_RF_BANDS=1"
    "HARDWARE_BOARD_SUPPORTS_RF_BAND_2400=1"
    "HARDWARE_BOARD_SUPPORTS_RF_BAND_868=1"
    "HARDWARE_BOARD_SUPPORTS_RF_BAND_914=1"
    "HARDWARE_BOARD_SUPPORTS_RF_BAND_924=1"
    "HFXO_FREQ=39000000"
    "SL_BOARD_NAME=\"BRD2705A\""
    "SL_BOARD_REV=\"A02\""
    "SL_CODE_COMPONENT_CLOCK_MANAGER=clock_manager"
    "SL_COMPONENT_CATALOG_PRESENT=1"
    "SL_CODE_COMPONENT_DEVICE_PERIPHERAL=device_peripheral"
    "SL_CODE_COMPONENT_GPIO=gpio"
    "SL_CODE_COMPONENT_HAL_COMMON=hal_common"
    "SL_CODE_COMPONENT_HAL_GPIO=hal_gpio"
    "SL_CODE_COMPONENT_HAL_SYSRTC=hal_sysrtc"
    "SL_CODE_COMPONENT_INTERRUPT_MANAGER=interrupt_manager"
    "CMSIS_NVIC_VIRTUAL=1"
    "CMSIS_NVIC_VIRTUAL_HEADER_FILE=\"cmsis_nvic_virtual.h\""
    "SL_CODE_COMPONENT_POWER_MANAGER=power_manager"
    "SL_CODE_COMPONENT_CORE=core"
    "SL_CODE_COMPONENT_SLEEPTIMER=sleeptimer"
)

target_link_libraries(slc PUBLIC
    "-Wl,--start-group"
    "gcc"
    "c"
    "m"
    "nosys"
    "-Wl,--end-group"
)
target_compile_options(slc PUBLIC
    $<$<COMPILE_LANGUAGE:C>:-mcpu=cortex-m33>
    $<$<COMPILE_LANGUAGE:C>:-mthumb>
    $<$<COMPILE_LANGUAGE:C>:-mfpu=fpv5-sp-d16>
    $<$<COMPILE_LANGUAGE:C>:-mfloat-abi=hard>
    $<$<COMPILE_LANGUAGE:C>:-mcmse>
    $<$<COMPILE_LANGUAGE:C>:-Wall>
    $<$<COMPILE_LANGUAGE:C>:-Wextra>
    $<$<COMPILE_LANGUAGE:C>:-Os>
    $<$<COMPILE_LANGUAGE:C>:-fdata-sections>
    $<$<COMPILE_LANGUAGE:C>:-ffunction-sections>
    $<$<COMPILE_LANGUAGE:C>:-fomit-frame-pointer>
    $<$<COMPILE_LANGUAGE:C>:-g>
    $<$<COMPILE_LANGUAGE:C>:--specs=nano.specs>
    $<$<COMPILE_LANGUAGE:C>:-fno-lto>
    $<$<COMPILE_LANGUAGE:CXX>:-mcpu=cortex-m33>
    $<$<COMPILE_LANGUAGE:CXX>:-mthumb>
    $<$<COMPILE_LANGUAGE:CXX>:-mfpu=fpv5-sp-d16>
    $<$<COMPILE_LANGUAGE:CXX>:-mfloat-abi=hard>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-rtti>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-exceptions>
    $<$<COMPILE_LANGUAGE:CXX>:-mcmse>
    $<$<COMPILE_LANGUAGE:CXX>:-Wall>
    $<$<COMPILE_LANGUAGE:CXX>:-Wextra>
    $<$<COMPILE_LANGUAGE:CXX>:-Os>
    $<$<COMPILE_LANGUAGE:CXX>:-fdata-sections>
    $<$<COMPILE_LANGUAGE:CXX>:-ffunction-sections>
    $<$<COMPILE_LANGUAGE:CXX>:-fomit-frame-pointer>
    $<$<COMPILE_LANGUAGE:CXX>:-g>
    $<$<COMPILE_LANGUAGE:CXX>:--specs=nano.specs>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-lto>
    $<$<COMPILE_LANGUAGE:ASM>:-mcpu=cortex-m33>
    $<$<COMPILE_LANGUAGE:ASM>:-mthumb>
    $<$<COMPILE_LANGUAGE:ASM>:-mfpu=fpv5-sp-d16>
    $<$<COMPILE_LANGUAGE:ASM>:-mfloat-abi=hard>
    "$<$<COMPILE_LANGUAGE:ASM>:SHELL:-x assembler-with-cpp>"
)

set(post_build_command )
set_property(TARGET slc PROPERTY C_STANDARD 17)
set_property(TARGET slc PROPERTY CXX_STANDARD 17)
set_property(TARGET slc PROPERTY CXX_EXTENSIONS OFF)

target_link_options(slc INTERFACE
    -mcpu=cortex-m33
    -mthumb
    -mfpu=fpv5-sp-d16
    -mfloat-abi=hard
    "-T${CMAKE_CURRENT_LIST_DIR}/../autogen/linkerfile.ld"
    --specs=nano.specs
    -Wl,-Map=$<TARGET_FILE_DIR:the-specious-flash>/the-specious-flash.map
    -fno-lto
    -Wl,--gc-sections
)

# BEGIN_SIMPLICITY_STUDIO_METADATA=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=END_SIMPLICITY_STUDIO_METADATA