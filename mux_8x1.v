
module mux_8x1 (
        input  wire [3:0] I1, I2, I3, I4, I5, I6, I7, I8,
        input  wire [2:0] sel,
        output reg  [3:0] A
    );

    always @ (*) begin
        case (sel)
            3'b000: A = I1;
            3'b001: A = I2;
            3'b010: A = I3;
            3'b011: A = I4;
            3'b100: A = I5;
            3'b101: A = I6;
            3'b110: A = I7;
            3'b111: A = I8;
        endcase
    end                           
endmodule
