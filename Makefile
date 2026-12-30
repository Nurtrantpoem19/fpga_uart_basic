
BLINKY := blinky
BLINKY_FILE := blinky.sv
BUILD_DIR := build
CST_FILE := blinkyT9k.cst
FAMILY := GW1N-9C 
BOARD := tangnano9k

JSON_FILE := $(BUILD_DIR)/$(BLINKY).json
PNR_FILE := $(BUILD_DIR)/pnr_$(BLINKY).json
BITSTREAM := $(BUILD_DIR)/bitstream_$(BLINKY).fs

.PHONY: all clean 
.PHONY: prog
all: $(BITSTREAM)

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
$(BITSTREAM): $(PNR_FILE)
	gowin_pack -d $(FAMILY) \
		-o $(BITSTREAM) \
		$(PNR_FILE) \

prog: $(BITSTREAM)
	openFPGALoader -b $(BOARD) $<
clean:
	rm -rf $(BUILD_DIR)

