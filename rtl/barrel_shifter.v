module barrel_shifter #(
    parameter WIDTH = 8
)(
    input  [WIDTH-1:0]                 data_in,
    input  [$clog2(WIDTH)-1:0]         shift_amount,
    input                              direction,    // 0 = Left, 1 = Right
    input                              shift_type,   // 0 = Logical, 1 = Arithmetic
    output reg [WIDTH-1:0]             data_out
);

always @(*) begin
    if (direction == 1'b0) begin
        // Left Shift (Logical and Arithmetic are identical)
        data_out = data_in << shift_amount;
    end
    else begin
        case (shift_type)
            1'b0: begin
                // Logical Right Shift
                data_out = data_in >> shift_amount;
            end

            1'b1: begin
                // Arithmetic Right Shift
                data_out = $signed(data_in) >>> shift_amount;
            end

            default: begin
                data_out = data_in;
            end
        endcase
    end
end

endmodule