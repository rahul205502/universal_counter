
module univ_count (
        input  wire       clk,
        input  wire       reset, 
        input  wire       set,
        input  wire [3:0] set_state,
        input  wire [3:0] target,
        input  wire [2:0] sel,
        input  wire       hold,
        output wire [3:0] Q,
        output wire       alarm
    );

    wire [3:0] t1, t2, t3, t4, t5, t6, t7, t8;
    wire valid;
    
    assign alarm = & (~(Q ^ target));
     
    set_value_check r1 (
        .set_state (set_state), 
        .sel (sel),
        .valid (valid)
    );
    
    //up count
    assign t1[3] = Q[2] & Q[1] & Q[0] & ~hold;
    assign t1[2] = Q[1] & Q[0] & ~hold;
    assign t1[1] = Q[0] & ~hold;
    assign t1[0] = ~hold;
    
    // down count
    assign t2[3] = ~Q[2] & ~Q[1] & ~Q[0] & ~hold;
    assign t2[2] = ~Q[1] & ~Q[0] & ~hold;
    assign t2[1] = ~Q[0] & ~hold;
    assign t2[0] = ~hold;
    
    // odd count
    assign t3[3] = Q[2] & Q[1] & ~hold; 
    assign t3[2] = Q[1] & ~hold;
    assign t3[1] = ~hold;
    assign t3[0] = 1'b0;
    
    // odd down count
    assign t4[3] = ~Q[2] & ~Q[1] & ~hold; 
    assign t4[2] = ~Q[1] & ~hold;
    assign t4[1] = ~hold;
    assign t4[0] = 1'b0;
    
    // even count
    assign t5[3] = Q[2] & Q[1] & ~hold; 
    assign t5[2] = Q[1] & ~hold;
    assign t5[1] = ~hold;
    assign t5[0] = 1'b0;
    
    // even down count
    assign t6[3] = ~Q[2] & ~Q[1] & ~hold; 
    assign t6[2] = ~Q[1] & ~hold;
    assign t6[1] = ~hold;
    assign t6[0] = 1'b0;
    
    // mod 10 count
    assign t7[3] = (Q[3]&(~Q[1]) | Q[2]&Q[1]) & Q[0] & ~hold;
    assign t7[2] = Q[1] & Q[0] & ~hold;
    assign t7[1] = (~Q[3]) & Q[0] & ~hold;
    assign t7[0] = ~hold;
    
    // mod 12 count
    assign t8[3] = (Q[3] | Q[2]) & (Q[1] & Q[0]) & ~hold; 
    assign t8[2] = (~Q[3]) & Q[1] & Q[0] & ~hold;
    assign t8[1] = Q[0] & ~hold;
    assign t8[0] = ~hold;
    
    wire [3:0] T;
    
    mux_8x1 m1 (
        .I1 (t1), 
        .I2 (t2), 
        .I3 (t3), 
        .I4 (t4), 
        .I5 (t5), 
        .I6 (t6), 
        .I7 (t7), 
        .I8 (t8), 
        .sel (sel), 
        .A (T)
    );
    
    wire [3:0] reset_state;

    mux_8x1 m2 (
        .I1 (4'b0000), // up
        .I2 (4'b1111), // down
        .I3 (4'b0001), // odd
        .I4 (4'b1111), // odd down
        .I5 (4'b0000), // even
        .I6 (4'b1110), // even down
        .I7 (4'b0000), // mod 10
        .I8 (4'b0000), // mod 12
        .sel (sel), 
        .A (reset_state)
    );
        
    wire [3:0] gen_state;
    
    mux_2x1 m3 (
        .I1 (reset_state), 
        .I2 (set_state), 
        .sel ((set & valid)), 
        .A (gen_state)
    );
                        
    wire gen_reset = reset | (set & valid);
    
    tff tff1 (
        .clk (clk), 
        .reset (gen_reset), 
        .reset_state (gen_state[3]), 
        .T (T[3]), 
        .Q (Q[3])
    );
    
    tff tff2 (
        .clk (clk),
        .reset (gen_reset),
        .reset_state (gen_state[2]),
        .T (T[2]),
        .Q (Q[2])
    );
    
    tff tff3 (
        .clk (clk),
        .reset (gen_reset),
        .reset_state (gen_state[1]),
        .T (T[1]),
        .Q (Q[1])
    );
    
    tff tff4 (
        .clk (clk),
        .reset (gen_reset),
        .reset_state (gen_state[0]),
        .T (T[0]),
        .Q (Q[0])
    );
    
endmodule