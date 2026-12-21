module led_blink(
    input rst_n,
    input clk,
    input [7:0] cnt_max,
    output reg led
);
reg [7:0] cnt;
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        cnt <= 0;
        led <= 0;
    end
    else if(cnt == cnt_max) begin
        cnt <= 0;
        led <= ~led;
    end
    else begin
        cnt <= cnt + 1;
    end
end
endmodule