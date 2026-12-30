
BLINKY := blinky
BLINKY_FILE := blinky.sv


$(BLINKY): $(BLINKY)
	mkdir -p build
	yosys -p 'read_verilog -sv $(BLINKY_FILE); synth_gowin -top $(BLINKY) -json build/$(BLINKY).json'
