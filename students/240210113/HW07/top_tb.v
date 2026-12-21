module top_tb;
reg rst_n;
wire clk;
wire led_fast;
wire led_slow;

clk_gen_o u_clk(rst_n, clk);

led_blink u_fast(rst_n, clk, 8'd4, led_fast);
led_blink u_slow(rst_n, clk, 8'd49, led_slow);

initial begin
    rst_n = 0;
    #10 rst_n = 1;
    #4000 $finish;
end

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, top_tb);
end
endmodule