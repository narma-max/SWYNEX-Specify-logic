module tb_logic_spec;

reg reset, enable, input_a, input_b;
wire output_y;
reg expected;
integer i;

logic_spec uut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial begin
    $dumpfile("tb_logic_spec.vcd");
    $dumpvars(0, tb_logic_spec);

    $display("R E A B | Expected Observed");

    for (i = 0; i < 16; i = i + 1)
     begin
        {reset, enable, input_a, input_b} = i;
        #10;

        expected = (~reset) & enable & input_a & input_b;

        $display("%b %b %b %b | %b %b",
            reset, enable, input_a, input_b,
            expected, output_y);

        if (expected !== output_y)
            $display("FAIL");
        else
            $display("PASS");
    end

   
    $display("---- MISSING INPUT TEST ----");

    reset = 0;
    enable = 1;
    input_a = 1'bx;
    input_b = 1;
    #10;

    if (output_y === 1'bx)
        $display("T02 MISSING INPUT: PASS");
    else
        $display("T02 MISSING INPUT: FAIL");

    $display("---- INVALID STATE TEST ----");

    reset = 0;
    enable = 1;
    input_a = 1'bz;
    input_b = 1;
    #10;

    if (output_y === 1'bx)
        $display("T03 INVALID STATE: PASS");
    else
        $display("T03 INVALID STATE: FAIL");

    $finish;
end

endmodule