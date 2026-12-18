module logic_spec( 
    input input_a,
    input input_b,
    input reset,
    input enable,
    output output_y
);
assign output_y= (reset) ? 1'b0 : (enable) ? (input_a & input_b) : 1'b0;
endmodule

