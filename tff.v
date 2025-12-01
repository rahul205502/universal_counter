
module tff (
    input  wire clk, reset, reset_state, T,
    output reg  Q
    );

    // synhronous reset
    always @ (posedge clk) begin 
        if (reset) Q <= reset_state;
        else if (T) Q <= ~Q;
    end

endmodule
