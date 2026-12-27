`timescale 1ns/1ps

module digital_controller_tb;

    reg reset, enable, input_a, input_b;
    wire actual_output;

    reg expected_output;
    integer i;
    integer errors;

    digital_controller DUT (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .actual_output(actual_output)
    );

    initial begin
        $dumpfile("controller.vcd");
        $dumpvars(0, digital_controller_tb);

        errors = 0;

        $display("Digital Controller Verification");
        $display("--------------------------------");

        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i;

            case (i)
                7: expected_output = 1'b1;
                default: expected_output = 1'b0;
            endcase

            #10;

            if (actual_output === expected_output) begin
                $display("PASS: Case=%0d Expected=%b Observed=%b",
                         i, expected_output, actual_output);
            end else begin
                $display("FAIL: Case=%0d Expected=%b Observed=%b",
                         i, expected_output, actual_output);
                errors = errors + 1;
            end
        end

        $display("--------------------------------");

        if (errors == 0)
            $display("ALL 16 TESTS PASSED");
        else
            $display("%0d TESTS FAILED", errors);

        $finish;
    end

endmodule
