
`timescale 1ns / 1ps

module univ_count_tb ();

    reg        clk_tb, reset_tb, set_en_tb;
    reg  [3:0] set_state_tb;
    reg  [3:0] target_tb; 
    reg  [2:0] sel_tb;
    reg        hold_tb;
    
    wire [3:0] Q_tb;
    wire       alarm_tb;
    
    wire       valid_tb;
    
    univ_count dut (
            .clk (clk_tb),
            .reset (reset_tb),
            .set (set_en_tb),
            .set_state (set_state_tb),
            .target (target_tb),
            .sel (sel_tb),
            .hold (hold_tb),
            .Q (Q_tb),
            .alarm (alarm_tb)
    );
        
    set_value_check check (
        .set_state (set_state_tb),
        .sel (sel_tb),
        .valid (valid_tb)
    );
        
    always #5 clk_tb = ~clk_tb;
    
    initial begin
        clk_tb = 1'b0;
        hold_tb = 1'b0;
        set_en_tb = 1'b0;
        target_tb = 4'b0000;
        
        $display("*** UP counter ***");
        $display("--- normal count check ---");
        
        sel_tb =3'b000;
        target_tb = 4'b1101;
        set_state_tb = $random % 16;
        $display("sel = %3b, target = %4b", sel_tb, target_tb);
        reset_tb = 1'b1; #15; reset_tb = 1'b0;
        #155;
        
        $display("--- set and hold check ---");
        $display("set_state = %4b, target = %4b", set_state_tb, target_tb);
        set_en_tb = 1'b1; #15; set_en_tb = 1'b0;
        #50;
        hold_tb =1'b1; #15; hold_tb = 1'b0;
        
        $display("\n*** DOWN counter ***");
        $display("--- normal count check ---");
        
        sel_tb =3'b001;
        set_state_tb = $random % 16;
        $display("sel = %3b, target = %4b", sel_tb, target_tb);
        reset_tb = 1'b1; #15; reset_tb = 1'b0;
        #155;
        $display("--- set and hold check ---");
        $display("set_state = %4b, target = %4b", set_state_tb, target_tb);
        set_en_tb = 1'b1; #15; set_en_tb = 1'b0;
        #50;
        hold_tb =1'b1; #15; hold_tb = 1'b0;
        
        $display("*** ODD (UP) counter ***");
        $display("--- normal count check ---");
        sel_tb =3'b010;
        $display("sel = %3b, target = %4b", sel_tb, target_tb);
        reset_tb = 1'b1; #15; reset_tb = 1'b0;
        #80;
        
        $display("--- set and hold check ---");
        
        set_state_tb = {$random % 8, 1'b1};
        $display("--- valid set check ---"); #1;                 
        $display("set_state = %4b, valid = %0b, target = %4b", set_state_tb, valid_tb, target_tb);
        set_en_tb = 1'b1; #15; set_en_tb = 1'b0;
        #50;
        
        set_state_tb = {$random % 8, 1'b0};
        $display("--- invalid set check ---"); #1;
        $display("set_state = %4b, valid = %0b, target = %4b", set_state_tb, valid_tb, target_tb);
        set_en_tb = 1'b1; #15; set_en_tb = 1'b0;
        #50;
        
        hold_tb =1'b1; #15; hold_tb = 1'b0;

        $display("*** ODD (DOWN) counter ***");
        $display("--- normal count check ---");
        sel_tb =3'b011;
        $display("sel = %3b, target = %4b", sel_tb, target_tb);
        reset_tb = 1'b1; #15; reset_tb = 1'b0;
        #80;
        
        $display("--- set and hold check ---");
        
        set_state_tb = {$random % 8, 1'b1};
        $display("--- valid set check ---"); #1;                 
        $display("set_state = %4b, valid = %0b, target = %4b", set_state_tb, valid_tb, target_tb);
        set_en_tb = 1'b1; #15; set_en_tb = 1'b0;
        #50;
        
        set_state_tb = {$random % 8, 1'b0};
        $display("--- invalid set check ---"); #1;
        $display("set_state = %4b, valid = %0b, target = %4b", set_state_tb, valid_tb, target_tb);
        set_en_tb = 1'b1; #15; set_en_tb = 1'b0;
        #50;
        
        hold_tb =1'b1; #15; hold_tb = 1'b0;     
        
        $display("*** EVEN (UP) counter ***");
        $display("--- normal count check ---");
        sel_tb =3'b100;
        target_tb = 4'b1100;
        $display("sel = %3b, target = %4b", sel_tb, target_tb);
        reset_tb = 1'b1; #15; reset_tb = 1'b0;
        #80;
         
        $display("--- set and hold check ---");
        
        set_state_tb = {$random % 8, 1'b0};
        $display("--- valid set check ---"); #1;
        $display("set_state = %4b, valid = %0b, target = %4b", set_state_tb, valid_tb, target_tb);
        set_en_tb = 1'b1; #15; set_en_tb = 1'b0;
        #50;
         
        set_state_tb = {$random % 8, 1'b1};
        $display("--- invalid set check ---"); #1;
        $display("set_state = %4b, valid = %0b, target = %4b", set_state_tb, valid_tb, target_tb);
        set_en_tb = 1'b1; #15; set_en_tb = 1'b0;
        #50;
         
        hold_tb =1'b1; #15; hold_tb = 1'b0;
        
        $display("*** EVEN (DOWN) counter ***");
        $display("--- normal count check ---");
        sel_tb =3'b101;
        $display("sel = %3b, target = %4b", sel_tb, target_tb);
        reset_tb = 1'b1; #15; reset_tb = 1'b0;
        #80;
        
        $display("--- set and hold check ---");
        
        set_state_tb = {$random % 8, 1'b0};
        $display("--- valid set check ---"); #1;
        $display("set_state = %4b, valid = %0b, target = %4b", set_state_tb, valid_tb, target_tb);
        set_en_tb = 1'b1; #15; set_en_tb = 1'b0;
        #50;
        
        set_state_tb = {$random % 8, 1'b1};
        $display("--- invalid set check ---"); #1;
        $display("set_state = %4b, valid = %0b, target = %4b", set_state_tb, valid_tb, target_tb);
        set_en_tb = 1'b1; #15; set_en_tb = 1'b0;
        #50;
        
        hold_tb =1'b1; #15; hold_tb = 1'b0;
            
        $display("*** MOD 10 counter ***");
        $display("--- normal count check ---");
        sel_tb =3'b110;
        target_tb = 4'b0101;
        $display("sel = %3b, target = %4b", sel_tb, target_tb);
        reset_tb = 1'b1; #15; reset_tb = 1'b0;
        #140;
        
        $display("--- set and hold check ---");
        
        set_state_tb = $random % 10;
        $display("--- valid set check ---"); #1;
        $display("set_state = %4b, valid = %0b, target = %4b", set_state_tb, valid_tb, target_tb);
        set_en_tb = 1'b1; #15; set_en_tb = 1'b0;
        #50;
        
        set_state_tb = 4'b1110;
        $display("--- invalid set check ---"); #1;
        $display("set_state = %4b, valid = %0b, target = %4b", set_state_tb, valid_tb, target_tb);
        set_en_tb = 1'b1; #15; set_en_tb = 1'b0;
        #50;
        
        hold_tb =1'b1; #15; hold_tb = 1'b0;

        $display("*** MOD 12 counter ***");
        $display("--- normal count check ---");
        sel_tb =3'b111;
        $display("sel = %3b, target = %4b", sel_tb, target_tb);
        reset_tb = 1'b1; #15; reset_tb = 1'b0;
        #140;
        
        $display("--- set and hold check ---");
        
        set_state_tb = $random % 12;
        $display("--- valid set check ---"); #1;
        $display("set_state = %4b, valid = %0b, target = %4b", set_state_tb, valid_tb, target_tb);
        set_en_tb = 1'b1; #15; set_en_tb = 1'b0;
        #50;
        
        set_state_tb = 4'b1110;
        $display("--- invalid set check ---"); #1;
        $display("set_state = %4b, valid = %0b, target = %4b", set_state_tb, valid_tb, target_tb);
        set_en_tb = 1'b1; #15; set_en_tb = 1'b0;
        #50;
        
        hold_tb =1'b1; #15; hold_tb = 1'b0;        
        $finish;
    end
    
    always @ (posedge clk_tb) begin
        #1;
        $display("reset = %0b, set = %0b, hold = %0b, Q = %4b, alarm = %0b", reset_tb, set_en_tb, hold_tb, Q_tb, alarm_tb); 
    end
    
endmodule
