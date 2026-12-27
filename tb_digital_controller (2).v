`timescale 1ns/1ps
module tb_digital_controller;
    reg reset, enable, input_a, input_b;
    wire output_y;

    digital_controller dut (
        .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b), .output_y(output_y)
    );

    initial begin
        $dumpfile("digital_controller.vcd");
        $dumpvars(0, tb_digital_controller);

        $display("case | reset enable input_a input_b | output_y");
        // Normal case: expected output 1
        reset=0; enable=1; input_a=1; input_b=1; #10;
        $display("NORMAL |   %b     %b       %b       %b   |    %b", reset,enable,input_a,input_b,output_y);
        if (output_y !== 1'b1) $fatal(1, "Normal case failed");

        // Missing/unknown input: output should propagate X
        reset=0; enable=1'bx; input_a=1; input_b=1; #10;
        $display("MISSING |   %b     %b       %b       %b   |    %b", reset,enable,input_a,input_b,output_y);
        if (output_y !== 1'bx) $fatal(1, "Missing-input case failed");

        // Constraint violation: Z is not an allowed binary input level
        reset=0; enable=1; input_a=1'bz; input_b=1; #10;
        $display("INVALID |   %b     %b       %b       %b   |    %b", reset,enable,input_a,input_b,output_y);
        if (output_y !== 1'bx) $fatal(1, "Constraint-violation case failed");

        // Reset priority check
        reset=1; enable=1; input_a=1; input_b=1; #10;
        $display("RESET  |   %b     %b       %b       %b   |    %b", reset,enable,input_a,input_b,output_y);
        if (output_y !== 1'b0) $fatal(1, "Reset case failed");

        $display("All testbench checks passed.");
        $finish;
    end
endmodule
