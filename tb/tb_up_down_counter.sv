`timescale 1ns/1ps

module tb_up_down_counter;

    localparam WIDTH = 4;

    logic             clk;
    logic             rst_n;
    logic             enable;
    logic             up;
    logic [WIDTH-1:0] count;

    up_down_counter #(
        .WIDTH(WIDTH)
    ) dut (
        .clk    (clk),
        .rst_n  (rst_n),
        .enable (enable),
        .up     (up),
        .count  (count)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk;

    task automatic check_count(input logic [WIDTH-1:0] expected);
        if (count !== expected) begin
            $display("FAIL: expected count=%0d, got %0d at time %0t", expected, count, $time);
            $fatal(1, "Counter check failed");
        end
    endtask

    task automatic step(
        input logic             enable_i,
        input logic             up_i,
        input logic [WIDTH-1:0] expected
    );
        @(negedge clk);
        enable = enable_i;
        up = up_i;
        @(posedge clk);
        #1;
        check_count(expected);
    endtask

    initial begin
        rst_n = 1'b0;
        enable = 1'b0;
        up = 1'b1;

        #2;
        check_count(4'd0);
        rst_n = 1'b1;

        // 未使能时，计数器保持不变。
        step(1'b0, 1'b1, 4'd0);

        // 向上计数。
        step(1'b1, 1'b1, 4'd1);
        step(1'b1, 1'b1, 4'd2);

        // 向下计数，并验证 0 下溢回绕到 15。
        step(1'b1, 1'b0, 4'd1);
        step(1'b1, 1'b0, 4'd0);
        step(1'b1, 1'b0, 4'd15);

        // 验证 15 上溢回绕到 0。
        step(1'b1, 1'b1, 4'd0);

        // 验证异步复位：无需等待时钟沿，计数立即清零。
        step(1'b1, 1'b1, 4'd1);
        #1;
        rst_n = 1'b0;
        #1;
        check_count(4'd0);
        rst_n = 1'b1;

        $display("PASS: all up/down counter checks passed");
        $finish;
    end

endmodule
