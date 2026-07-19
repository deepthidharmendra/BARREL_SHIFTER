`timescale 1ns/1ps

module barrel_shifter_tb;

parameter WIDTH = 8;

reg  [WIDTH-1:0] data_in;
reg  [$clog2(WIDTH)-1:0] shift_amount;
reg  direction;
reg  shift_type;
wire [WIDTH-1:0] data_out;

// DUT Instantiation
barrel_shifter #(
    .WIDTH(WIDTH)
) dut (
    .data_in(data_in),
    .shift_amount(shift_amount),
    .direction(direction),
    .shift_type(shift_type),
    .data_out(data_out)
);

// Dump waveform
initial begin
    $dumpfile("barrel_shifter.vcd");
    $dumpvars(0, barrel_shifter_tb);
end

// Test Stimulus
initial begin

    //--------------------------------------------------
    // Logical Left Shift
    //--------------------------------------------------
    $display("\n===== Logical Left Shift =====");

    data_in     = 8'b10110011;
    direction   = 1'b0;
    shift_type  = 1'b0;     // Ignored for Left Shift

    shift_amount = 3'd0;
    #10;
    $display("Input=%b Shift=%0d Output=%b", data_in, shift_amount, data_out);

    shift_amount = 3'd1;
    #10;
    $display("Input=%b Shift=%0d Output=%b", data_in, shift_amount, data_out);

    shift_amount = 3'd3;
    #10;
    $display("Input=%b Shift=%0d Output=%b", data_in, shift_amount, data_out);

    shift_amount = 3'd7;
    #10;
    $display("Input=%b Shift=%0d Output=%b", data_in, shift_amount, data_out);

    //--------------------------------------------------
    // Logical Right Shift
    //--------------------------------------------------
    $display("\n===== Logical Right Shift =====");

    data_in     = 8'b10010010;
    direction   = 1'b1;
    shift_type  = 1'b0;

    shift_amount = 3'd0;
    #10;
    $display("Input=%b Shift=%0d Output=%b", data_in, shift_amount, data_out);

    shift_amount = 3'd1;
    #10;
    $display("Input=%b Shift=%0d Output=%b", data_in, shift_amount, data_out);

    shift_amount = 3'd3;
    #10;
    $display("Input=%b Shift=%0d Output=%b", data_in, shift_amount, data_out);

    shift_amount = 3'd7;
    #10;
    $display("Input=%b Shift=%0d Output=%b", data_in, shift_amount, data_out);

    //--------------------------------------------------
    // Arithmetic Right Shift
    //--------------------------------------------------
    $display("\n===== Arithmetic Right Shift =====");

    data_in     = 8'b10010010;    // Negative number
    direction   = 1'b1;
    shift_type  = 1'b1;

    shift_amount = 3'd0;
    #10;
    $display("Input=%b Shift=%0d Output=%b", data_in, shift_amount, data_out);

    shift_amount = 3'd1;
    #10;
    $display("Input=%b Shift=%0d Output=%b", data_in, shift_amount, data_out);

    shift_amount = 3'd3;
    #10;
    $display("Input=%b Shift=%0d Output=%b", data_in, shift_amount, data_out);

    shift_amount = 3'd7;
    #10;
    $display("Input=%b Shift=%0d Output=%b", data_in, shift_amount, data_out);

    //--------------------------------------------------
    // Additional Edge Case
    //--------------------------------------------------
    $display("\n===== Edge Case : Shift by 5 =====");

    data_in     = 8'b10010010;
    direction   = 1'b1;
    shift_type  = 1'b0;

    shift_amount = 3'd5;
    #10;
    $display("Input=%b Shift=%0d Output=%b", data_in, shift_amount, data_out);

    $finish;

end

endmodule