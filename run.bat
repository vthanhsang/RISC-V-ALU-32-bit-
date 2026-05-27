@echo off

@REM g++ .\Compile\gen.cpp -o .\Compile\gen.exe

@REM @REM thiếu runtime DLL của MinGW/GCC.
@REM g++ .\Compile\convert.cpp -static -o .\Compile\convert.exe

@REM echo Generating assembly...
@REM .\Compile\gen.exe

@REM echo Compiling RISC-V...

@REM D:\risc-v-toolchain\xpack-riscv-none-elf-gcc-15.2.0-1\bin\riscv-none-elf-gcc.exe ^
@REM -march=rv32i ^
@REM -mabi=ilp32 ^
@REM -nostdlib ^
@REM -Ttext=0x0 ^
@REM .\Compile\program.s ^
@REM -o .\Compile\program.elf

@REM echo Generating raw mem...

@REM D:\risc-v-toolchain\xpack-riscv-none-elf-gcc-15.2.0-1\bin\riscv-none-elf-objcopy.exe ^
@REM -O verilog ^
@REM .\Compile\program.elf ^
@REM .\Compile\raw.mem

@REM echo Converting mem...
@REM .\Compile\convert.exe

echo Running simulation...

iverilog -o ./wave/cpu.vvp tb_riscv.v cpu_core.v ALU.v Control_Unit.v regfile.v imem.v dmem.v datapath.v ImmGen.v pc.v

vvp ./wave/cpu.vvp 

gtkwave ./wave/dump.vcd 
echo Done.
pause