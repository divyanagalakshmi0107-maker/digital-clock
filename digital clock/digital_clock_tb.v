```verilog
`timescale 1ns/1ps

module digital_clock_tb;

    reg clk;
    reg reset;

    wire [4:0] hours;
    wire [5:0] minutes;
    wire [5:0] seconds;

    // 10 clock cycles = 1 simulated second
    digital_clock #(
        .CLK_FREQ(10)
    ) uut (
        .clk(clk),
        .reset(reset),
        .hours(hours),
        .minutes(minutes),
        .seconds(seconds)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;

        #20;
        reset = 0;

        // Run simulation
        #6500;

        $finish;
    end

    // Display time
    always @(posedge clk) begin
        $display(
            "Time = %02d:%02d:%02d",
            hours,
            minutes,
            seconds
        );
    end

endmodule
```