`timescale 1ns/1ps

module tb_digital_controller;

    reg clk;
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;
    wire y;

    integer r, e, a, b;
    integer errors;
    reg expected;

    digital_controller dut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .y(y)
    );

    // 10 ns clock period.
    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("digital_controller.vcd");
        $dumpvars(0, tb_digital_controller);

        errors = 0;
        reset = 1'b1;
        enable = 1'b0;
        input_a = 1'b0;
        input_b = 1'b0;

        // Check synchronous reset.
        @(posedge clk);
        #1;
        if (y !== 1'b0) begin
            $display("FAIL: reset should set y to 0");
            errors = errors + 1;
        end else begin
            $display("PASS: synchronous reset");
        end

        // Test all 16 binary input combinations.
        for (r = 0; r < 2; r = r + 1) begin
            for (e = 0; e < 2; e = e + 1) begin
                for (a = 0; a < 2; a = a + 1) begin
                    for (b = 0; b < 2; b = b + 1) begin
                        @(negedge clk);
                        reset   = r;
                        enable  = e;
                        input_a = a;
                        input_b = b;
                        expected = ((!r) && e && a && b);

                        @(posedge clk);
                        #1;
                        if (y !== expected) begin
                            $display("FAIL: R=%0d E=%0d A=%0d B=%0d expected=%0d got=%0d",
                                     r, e, a, b, expected, y);
                            errors = errors + 1;
                        end else begin
                            $display("PASS: R=%0d E=%0d A=%0d B=%0d Y=%0d",
                                     r, e, a, b, y);
                        end
                    end
                end
            end
        end

        // Check output holds between rising edges.
        @(negedge clk);
        reset = 0;
        enable = 1;
        input_a = 1;
        input_b = 1;
        @(posedge clk);
        #1;
        if (y !== 1'b1) begin
            $display("FAIL: expected y=1 after rising edge");
            errors = errors + 1;
        end
        #2;
        enable = 0; // Change input between edges; registered y must hold.
        #1;
        if (y !== 1'b1) begin
            $display("FAIL: output did not hold between clock edges");
            errors = errors + 1;
        end else begin
            $display("PASS: output holds between rising edges");
        end

        if (errors == 0)
            $display("\nALL TESTS PASSED");
        else
            $display("\nTESTS FAILED: %0d error(s)", errors);

        #10;
        $finish;
    end

endmodule
