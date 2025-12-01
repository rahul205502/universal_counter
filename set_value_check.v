
module set_value_check (
        input  wire [3:0] set_state,
        input  wire [2:0] sel,
        output reg valid
    );
    
    always @ (*) begin
        case (sel)
            3'b000: valid = 1;
            3'b001: valid = 1;
            3'b010: valid = set_state[0];
            3'b011: valid = set_state[0];
            3'b100: valid = ~set_state[0];
            3'b101: valid = ~set_state[0];
            3'b110: valid = ~set_state[3] | (~set_state[2] & ~set_state[1]);
            3'b111: valid = ~set_state[3] | ~set_state[2];
            default: valid = 1'b1;
        endcase
    end
endmodule
