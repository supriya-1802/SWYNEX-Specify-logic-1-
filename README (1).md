# Digital Controller

## 1. Project Overview

This project implements a simple synchronous digital controller using
Verilog HDL. The controller generates a registered output based on two
data inputs (`a` and `b`), an enable signal, and an active-high reset
signal.

The output becomes `1` only when reset is inactive and both data inputs
and enable are `1`. In every other input condition, the output is `0`.

## 2. Objective

-   Design a synchronous digital controller using Verilog HDL.
-   Implement the required Boolean logic.
-   Verify the design using a Verilog testbench.
-   Exercise all 16 combinations of the four control/data inputs.
-   Compare expected and observed outputs using the supplied validation
    data.

## 3. Boolean Logic

The required output equation is:

\[ expected_output = (`\sim `{=tex}reset) `\land `{=tex}input_a
`\land `{=tex}input_b `\land `{=tex}enable \]

In Verilog notation:

``` verilog
expected_output = (~reset) & input_a & input_b & enable;
```

The RTL uses a clocked `always` block and a non-blocking assignment.
Therefore, the output is updated only on the rising edge of `clk`.

Equivalent sequential behaviour:

``` verilog
always @(posedge clk)
begin
    if (reset)
        expected_output <= 1'b0;
    else
        expected_output <= a & b & enable;
end
```

**Reset behaviour:** Reset is synchronous and active-high. When `reset`
is `1` at a rising clock edge, the output is set to `0`. When reset is
`0`, the output is the AND of `a`, `b`, and `enable` at that rising
edge.

## 4. Truth Table

The following table contains all 16 combinations from the supplied
`practice-data.csv`. The output shown is the value loaded at the active
clock edge.

  Case     Reset   Enable   Input A   Input B   Expected Output
  ------ ------- -------- --------- --------- -----------------
  T01          0        0         0         0                 0
  T02          0        0         0         1                 0
  T03          0        0         1         0                 0
  T04          0        0         1         1                 0
  T05          0        1         0         0                 0
  T06          0        1         0         1                 0
  T07          0        1         1         0                 0
  T08          0        1         1         1                 1
  T09          1        0         0         0                 0
  T10          1        0         0         1                 0
  T11          1        0         1         0                 0
  T12          1        0         1         1                 0
  T13          1        1         0         0                 0
  T14          1        1         0         1                 0
  T15          1        1         1         0                 0
  T16          1        1         1         1                 0

### Truth Table Observation

The output is `1` only for the combination:

-   Reset = `0`
-   Enable = `1`
-   Input A = `1`
-   Input B = `1`

For all other combinations, the expected output is `0`.

## 5. Data Dictionary

The following definitions are based on the supplied
`data-dictionary.csv`.

  Field                 Example Meaning / Unit
  ------------------- --------- -------------------------------------------
  `case_id`               `T01` Synthetic identifier; preserve as text
  `reset`                   `0` Reset; fictional practice value
  `enable`                  `0` Enable; fictional practice value
  `input_a`                 `0` Input a; fictional practice value
  `input_b`                 `0` Input b; fictional practice value
  `expected_output`         `0` Expected output; fictional practice value

### Additional fields in the validation file

The supplied `complete_validation.csv` also contains these verification
fields:

  -----------------------------------------------------------------------
  Field                               Meaning
  ----------------------------------- -----------------------------------
  `observed_output`                   Output observed from the design or
                                      recorded during validation

  `status`                            Validation result, such as `PASS`
  -----------------------------------------------------------------------

## 6. Verilog Design Code

Save the design module as `counter.v`.

``` verilog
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
```

### Design Code Explanation

  -----------------------------------------------------------------------
  Code                                Description
  ----------------------------------- -----------------------------------
  `input clk`                         Clock input; controls when the
                                      output is updated.

  `input reset`                       Synchronous active-high reset.

  `input a`, `input b`                Two data inputs.

  `input enable`                      Enables the output condition.

  `output reg expected_output`        Registered output of the
                                      controller.

  `always @(posedge clk)`             Executes the sequential logic on
                                      each rising clock edge.

  `if (reset)`                        Checks whether reset is asserted.

  `expected_output <= 1'b0`           Clears the output when reset is
                                      high.

  `a & b & enable`                    Produces `1` only when all three
                                      signals are high.
  -----------------------------------------------------------------------

The module is named `counter` in the supplied RTL. It does not implement
a numerical counter; it implements a clocked logic controller. The
module name is retained as supplied.

## 7. Verilog Testbench Code

Save the testbench as `tb_counter.v`.

``` verilog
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
```

## 8. Testbench Explanation

1.  **Timescale:** `` `timescale 1ns/1ps `` sets the simulation time
    unit to 1 ns and precision to 1 ps.
2.  **Signal declaration:** Inputs are declared as `reg` because the
    testbench assigns values to them. The output is declared as `wire`.
3.  **DUT instantiation:** `counter uut` creates an instance of the
    design under test and connects its ports.
4.  **Clock generation:** `always #5 clk = ~clk` toggles the clock every
    5 ns, giving a 10 ns clock period.
5.  **Test cases:** T01 to T16 apply all combinations of reset, enable,
    input A, and input B.
6.  **Delay:** `#10` allows one complete clock period between successive
    test cases.
7.  **Monitor:** `$monitor` prints the simulation time, inputs, and
    output whenever a monitored value changes.
8.  **Finish:** `$finish` ends the simulation after all test cases have
    run.

## 9. Validation Results

The supplied `complete_validation.csv` contains three validation
records.

  ------------------------------------------------------------------------------
  Case        Reset    Enable   Input A   Input B   Expected   Observed Status
  ------- --------- --------- --------- --------- ---------- ---------- --------
  T01             1         1         1         1          0          0 PASS

  T02             0         1         1         1          1          1 PASS

  T03             0         0         1         1          0          0 PASS
  ------------------------------------------------------------------------------

All three supplied validation records are marked `PASS`; the expected
and observed outputs match in each record.

The complete 16-case practice input set is provided separately in
`practice-data.csv`. The validation file contains three selected cases,
not all 16 cases.

## 10. Project Files

A suggested GitHub repository structure is:

``` text
Digital-Controller/
│
├── README.md
├── counter.v
├── tb_counter.v
├── practice-data.csv
├── data-dictionary.csv
└── complete_validation.csv
```

-   `README.md` --- project description, logic, truth table, data
    dictionary, and verification details.
-   `counter.v` --- Verilog RTL design.
-   `tb_counter.v` --- simulation testbench.
-   `practice-data.csv` --- all 16 input combinations and expected
    outputs.
-   `data-dictionary.csv` --- field definitions and examples.
-   `complete_validation.csv` --- selected expected-versus-observed
    validation records.

## 11. How to Run the Simulation

1.  Create a project in a Verilog simulator such as ModelSim or Questa.
2.  Add `counter.v` and `tb_counter.v` to the project.
3.  Compile both files.
4.  Set `tb_counter` as the simulation top-level module.
5.  Run the simulation until it finishes.
6.  Check the console output or waveform for the input combinations and
    registered output.
7.  Confirm that the output is `1` only when reset is low and enable, A,
    and B are all high at the sampling clock edge.

## 12. Conclusion

The Digital Controller is a simple synchronous Verilog design that
produces a registered output based on reset, enable, and two input
signals. The design follows the required Boolean condition and uses a
synchronous active-high reset. The testbench applies all 16 possible
input combinations, while the supplied validation records show matching
expected and observed outputs for the three selected validation cases.

------------------------------------------------------------------------

**Language:** Verilog HDL\
**Project Type:** Digital Logic Design / Synchronous Controller\
**Verification:** Verilog Testbench and CSV-based test data
