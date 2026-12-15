`timescale 1ns/1ps

// 4 位同步加/减计数器，带使能和高电平有效、异步低电平复位。
module up_down_counter #(
    parameter WIDTH = 4
) (
    input  wire             clk,
    input  wire             rst_n,
    input  wire             enable,
    input  wire             up,
    output reg  [WIDTH-1:0] count
);

    localparam [WIDTH-1:0] ONE = {{(WIDTH-1){1'b0}}, 1'b1};

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            count <= {WIDTH{1'b0}};
        end else if (enable) begin
            if (up) begin
                count <= count + ONE;
            end else begin
                count <= count - ONE;
            end
        end
    end

endmodule
