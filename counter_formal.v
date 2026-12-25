module counter_formal #(
    parameter WIDTH = 8
)(
    input wire clk,
    input wire rst,
    input wire enable,
    input wire direction,

    output wire [WIDTH-1:0] count,
    output reg  [WIDTH-1:0] expected,

    output wire ok
);

    localparam [WIDTH-1:0] ONE = 1;

    counter DUT (
        .clk(clk),
        .rst(rst),
        .enable(enable),
        .direction(direction),
        .count(count)
    );

    // Independent reference model
    always @(posedge clk) begin

        if (rst)
            expected <= 0;

        else if (!enable)
            expected <= count;

        else if (direction)
            expected <= count + ONE;

        else
            expected <= count - ONE;

    end

    // Verification property
    assign ok = (count == expected);

endmodule