module clk_gen_o(
    input rst_n,
    output reg clk
);
parameter PERIOD = 20;
initial begin
    clk = 0;
end
always #(PERIOD/2) clk = ~clk;
endmodule