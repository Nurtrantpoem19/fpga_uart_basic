module top (
    input  logic       clk,
    output logic [5:0] led     // just a name, no pin numbers here
);
    assign led = 6'b111110;    // led[0] = 0, so LED1 on, rest off
endmodule



always @(*)
begin
	wire hello;
	assign wire out = in

end
