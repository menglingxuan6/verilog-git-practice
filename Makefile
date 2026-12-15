VERILATOR ?= verilator
YOSYS     ?= yosys

# 这台 Mac 默认选中的 macOS 27 SDK 与当前链接器不兼容，
# 若本机存在 26.5 SDK，则仅在本工程的仿真构建中显式使用它。
SIM_SDKROOT ?= $(shell if [ -d /Library/Developer/CommandLineTools/SDKs/MacOSX26.5.sdk ]; then printf '%s' /Library/Developer/CommandLineTools/SDKs/MacOSX26.5.sdk; else xcrun --show-sdk-path 2>/dev/null; fi)

.PHONY: lint sim synth clean

lint:
	$(VERILATOR) --lint-only -Wall --top-module up_down_counter rtl/up_down_counter.v

sim:
	@mkdir -p build
	SDKROOT="$(SIM_SDKROOT)" $(VERILATOR) --binary --timing -Wall --top-module tb_up_down_counter \
		--Mdir build/sim -o Vcounter rtl/up_down_counter.v tb/tb_up_down_counter.sv
	./build/sim/Vcounter

synth:
	$(YOSYS) -q -p "read_verilog rtl/up_down_counter.v; synth -top up_down_counter; check -assert"

clean:
	rm -rf build
