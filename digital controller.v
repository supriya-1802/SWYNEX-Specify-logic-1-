module counter(
    input clk,
    input reset,
    input a,
    input b,
    input enable,
    output reg expected_output
);

always @(posedge clk)
begin
    if (reset)
        expected_output <= 1'b0;
    else
        expected_output <= a & b & enable;
end

endmodule