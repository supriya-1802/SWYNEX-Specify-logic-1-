`timescale 1ns/1ps

module tb_counter;

reg clk, reset, enable, input_a, input_b;
wire expected_output;

counter uut (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .a(input_a),
    .b(input_b),
    .expected_output(expected_output)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    clk = 0;

    // T01
    reset=0; enable=0; input_a=0; input_b=0;
    #10;

    // T02
    reset=0; enable=0; input_a=0; input_b=1;
    #10;

    // T03
    reset=0; enable=0; input_a=1; input_b=0;
    #10;

    // T04
    reset=0; enable=0; input_a=1; input_b=1;
    #10;

    // T05
    reset=0; enable=1; input_a=0; input_b=0;
    #10;

    // T06
    reset=0; enable=1; input_a=0; input_b=1;
    #10;

    // T07
    reset=0; enable=1; input_a=1; input_b=0;
    #10;

    // T08
    reset=0; enable=1; input_a=1; input_b=1;
    #10;

    // T09
    reset=1; enable=0; input_a=0; input_b=0;
    #10;

    // T10
    reset=1; enable=0; input_a=0; input_b=1;
    #10;

    // T11
    reset=1; enable=0; input_a=1; input_b=0;
    #10;

    // T12
    reset=1; enable=0; input_a=1; input_b=1;
    #10;

    // T13
    reset=1; enable=1; input_a=0; input_b=0;
    #10;

    // T14
    reset=1; enable=1; input_a=0; input_b=1;
    #10;

    // T15
    reset=1; enable=1; input_a=1; input_b=0;
    #10;

    // T16
    reset=1; enable=1; input_a=1; input_b=1;
    #10;

    $finish;
end

initial begin
    $monitor("Time=%0t reset=%b enable=%b A=%b B=%b Output=%b",
             $time, reset, enable, input_a, input_b, expected_output);
end

endmodule