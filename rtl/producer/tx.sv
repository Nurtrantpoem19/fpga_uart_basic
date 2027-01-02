module tx (
    input clk,
    input reset_bit,
    input tvalid_bit,
    input tready_bit,
    input [7:0] data,
    output [7:0] tx
);

always @(posedge clk) begin

	if(!reset_bit) begin
		tready_bit = 1'b1;
		tx = {8{1'b1}}; 
	end



endmodule


