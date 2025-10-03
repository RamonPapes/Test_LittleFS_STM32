################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Core/Src/flash/flash.c 

OBJS += \
./Core/Src/flash/flash.o 

C_DEPS += \
./Core/Src/flash/flash.d 


# Each subdirectory must supply rules for building sources it contributes
Core/Src/flash/%.o Core/Src/flash/%.su Core/Src/flash/%.cyclo: ../Core/Src/flash/%.c Core/Src/flash/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DUSE_PWR_LDO_SUPPLY -DUSE_NUCLEO_64 -DUSE_HAL_DRIVER -DSTM32H753xx -c -I../Core/Inc -I../Drivers/STM32H7xx_HAL_Driver/Inc -I../Drivers/STM32H7xx_HAL_Driver/Inc/Legacy -I../Drivers/BSP/STM32H7xx_Nucleo -I../Drivers/CMSIS/Device/ST/STM32H7xx/Include -I../Drivers/CMSIS/Include -I"C:/Users/ramon.papes/STM32CubeIDE/pcd_demonstracao/test_littlefs/Core/Src/flash" -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Core-2f-Src-2f-flash

clean-Core-2f-Src-2f-flash:
	-$(RM) ./Core/Src/flash/flash.cyclo ./Core/Src/flash/flash.d ./Core/Src/flash/flash.o ./Core/Src/flash/flash.su

.PHONY: clean-Core-2f-Src-2f-flash

