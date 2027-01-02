module tx (
    input clk,
    input reset_bit,
    input tvalid_bit,
    input [7:0] data,
    output tx
);

reg tready_bit;

typedef enum logic [1:0]{
	IDLE,
	START,
	DATA,
	PARITY,
	STOP

	}state_t;

state_t state = IDLE;
tready_bit <= 1'b1;

always_ff @(posedge clk) begin

	if(!reset_bit) begin
		tready_bit = 1'b1;
		tx = 1'b1; 
	end

	else begin
		case(state)
			IDLE: begin
				if(tvalid_bit && tready_bit) begin
					state <= START;
					tready_bit <= 1'b0;
				end
			end

		
		tx = 1'b1;
		tready_bit = 1'b1;


	endcase
	end 



endmodule


