
module mux_2x1 (
        input  wire [3:0] I1, I2,
        input  wire       sel,
        output wire [3:0] A
    );
    
    assign A = (sel) ? I2 : I1;
    
endmodule