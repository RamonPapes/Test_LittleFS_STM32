################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Core/Src/littlefs/bd/lfs_filebd.c \
../Core/Src/littlefs/bd/lfs_rambd.c \
../Core/Src/littlefs/bd/lfs_testbd.c 

OBJS += \
./Core/Src/littlefs/bd/lfs_filebd.o \
./Core/Src/littlefs/bd/lfs_rambd.o \
./Core/Src/littlefs/bd/lfs_testbd.o 

C_DEPS += \
./Core/Src/littlefs/bd/lfs_filebd.d \
./Core/Src/littlefs/bd/lfs_rambd.d \
./Core/Src/littlefs/bd/lfs_testbd.d 


# Each subdirectory must supply rules for building sources it contributes
Core/Src/littlefs/bd/%.o Core/Src/littlefs/bd/%.su Core/Src/littlefs/bd/%.cyclo: ../Core/Src/littlefs/bd/%.c Core/Src/littlefs/bd/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DUSE_PWR_LDO_SUPPLY -DUSE_NUCLEO_64 -DUSE_HAL_DRIVER -DSTM32H753xx -c -I../Core/Inc -I../Drivers/STM32H7xx_HAL_Driver/Inc -I../Drivers/STM32H7xx_HAL_Driver/Inc/Legacy -I../Drivers/BSP/STM32H7xx_Nucleo -I../Drivers/CMSIS/Device/ST/STM32H7xx/Include -I../Drivers/CMSIS/Include -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Core-2f-Src-2f-littlefs-2f-bd

clean-Core-2f-Src-2f-littlefs-2f-bd:
	-$(RM) ./Core/Src/littlefs/bd/lfs_filebd.cyclo ./Core/Src/littlefs/bd/lfs_filebd.d ./Core/Src/littlefs/bd/lfs_filebd.o ./Core/Src/littlefs/bd/lfs_filebd.su ./Core/Src/littlefs/bd/lfs_rambd.cyclo ./Core/Src/littlefs/bd/lfs_rambd.d ./Core/Src/littlefs/bd/lfs_rambd.o ./Core/Src/littlefs/bd/lfs_rambd.su ./Core/Src/littlefs/bd/lfs_testbd.cyclo ./Core/Src/littlefs/bd/lfs_testbd.d ./Core/Src/littlefs/bd/lfs_testbd.o ./Core/Src/littlefs/bd/lfs_testbd.su

.PHONY: clean-Core-2f-Src-2f-littlefs-2f-bd

