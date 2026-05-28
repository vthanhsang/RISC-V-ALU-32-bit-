# RISC-V-ALU-32-bit
RISC-V ALU 32bit base on Ibex and in this project i use 2 main tool is Icarus-Verilog and GTKwave


## Run it
```bash
git clone https://github.com/vthanhsang/VKU-RISC-V-ALU.git

./run_simulation.bat
./run_convert.bat

```
## Requirement

link tool compile: https://github.com/xpack-dev-tools/riscv-none-elf-gcc-xpack/releases?utm_source=chatgpt.com

choose : xpack-riscv-none-elf-gcc-15.2.0-1-win32-x64.zip (if windown)

## Flow
program.s
    ↓ gcc
program.elf
    ↓ objcopy
program.mem
    ↓ $readmemh
instruction memory


## Waveform

![Waveform](images/waveform.png)

## RTL Diagram

![RTL](images/RTL_view.png)



