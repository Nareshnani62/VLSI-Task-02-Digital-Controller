`timescale 1ns/1ps

module digital_controller_tb;

reg reset, enable, input_a, input_b;
reg expected;
wire output_y;

integer passed;
integer failed;

digital_controller uut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

task check_case;
    input integer test_id;
    input reg r, e, a, b, exp;
    begin
        reset = r;
        enable = e;
        input_a = a;
        input_b = b;
        expected = exp;
        #10;

        if (output_y === expected) begin
            $display("T%02d: PASS Expected=%b Observed=%b",
                     test_id, expected, output_y);
            passed = passed + 1;
        end
        else begin
            $display("T%02d: FAIL Expected=%b Observed=%b",
                     test_id, expected, output_y);
            failed = failed + 1;
        end
    end
endtask

initial begin
    $dumpfile("evidence/waveform.vcd");
    $dumpvars(0, digital_controller_tb);

    passed = 0;
    failed = 0;

    $display("Digital Controller - 16 CSV Record Tests");

    check_case(1, 0,0,0,0,0);
    check_case(2, 0,0,0,1,0);
    check_case(3, 0,0,1,0,0);
    check_case(4, 0,0,1,1,0);
    check_case(5, 0,1,0,0,0);
    check_case(6, 0,1,0,1,0);
    check_case(7, 0,1,1,0,0);
    check_case(8, 0,1,1,1,1);
    check_case(9, 1,0,0,0,0);
    check_case(10,1,0,0,1,0);
    check_case(11,1,0,1,0,0);
    check_case(12,1,0,1,1,0);
    check_case(13,1,1,0,0,0);
    check_case(14,1,1,0,1,0);
    check_case(15,1,1,1,0,0);
    check_case(16,1,1,1,1,0);
    check_case(17, 0, 1, 1'bx, 1, 1'bx);
    check_case(18, 0, 1, 1, 1'bz, 1'bx);
    $display("-----------------------------");
    $display("Passed = %0d", passed);
    $display("Failed = %0d", failed);
    $display("Simulation Completed");

    $finish;
end

endmodule
