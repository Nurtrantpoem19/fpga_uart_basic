module blinky (
    input  logic       clk,
    input              reset_n,
    output logic [5:0] led       // just a name, no pin numbers here

);
  reg [23:0] counter;

  always @(posedge clk or negedge reset_n) begin
    if (!reset_n) counter <= 24'd0;
    else if (counter < 24'd1349_9999) counter <= counter + 1;
    else counter <= 24'd0;
  end

  always @(posedge clk or negedge reset_n) begin
    if (!reset_n) led <= 6'b111110;
    else if (counter == 24'd1349_9999) led[5:0] <= {led[4:0], led[5]};
    else led <= led;
  end



endmodule


