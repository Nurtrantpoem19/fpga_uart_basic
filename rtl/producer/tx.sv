module tx (
    input clk,
    input reset_bit,
    input tvalid_bit,
    input [7:0] data,
    output tx
);

reg tready_bit;

always @(posedge clk) begin

	if(!reset_bit) begin
		tready_bit = 1'b1;
		tx = 1'b1; 
	end

	if(reset_bit) begin
		
		//idle mode
		tx = 1'b1;
		tready_bit = 1'b1;


	end 



endmodule


