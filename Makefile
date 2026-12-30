
BLINKY := blinky
BLINKY_FILE := blinky.sv
BUILD_DIR := build
CST_FILE := blinkyT9k.cst

JSON_FILE := $(BUILD_DIR)/$(BLINKY).json
PNR_FILE := $(BUILD_DIR)/pnr_$(BLINKY).json

.PHONY: all clean
all: $(PNR_FILE)

$(JSON_FILE): $(BLINKY_FILE)
	mkdir -p $(BUILD_DIR)
	yosys -p 'read_verilog -sv $(BLINKY_FILE); synth_gowin -top $(BLINKY) -json $@'

$(PNR_FILE): $(JSON_FILE) $(CST_FILE)
	nextpnr-himbaechel --json $(JSON_FILE) \
		--top $(BLINKY) \
		--write $@ \
		--vopt family=GW1N-9C \
		--vopt cst=$(CST_FILE) \
		--freq 27 \
		--device GW1NR-LV9QN88PC6/I5 \
		--log $(BUILD_DIR)/pnr.log

clean:
	rm -rf $(BUILD_DIR)

