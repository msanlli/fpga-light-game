module tb_shiftreg ();
    localparam T = 20;
    
    reg CLK, RSTn, ENABLE, SHIFT_IN;
    wire SHIFT_OUT;
    wire [3:0] OUT_P;   // assuming WIDTH=4
    
    shiftreg #(.ancho(4)) duv (
        .CLK(CLK),
        .RSTn(RSTn),
        .ENABLE(ENABLE),
        .SHIFT_IN(SHIFT_IN),
        .SHIFT_OUT(SHIFT_OUT),
        .OUT_P(OUT_P)
    );
    
    always
        begin
            #(T/2) CLK = ~CLK;
        end
        
    initial
        begin
            CLK = 0;
            RSTn = 0;
            ENABLE = 0;
            SHIFT_IN = 0;
            
            #(T*2)
            RSTn = 1;
            
            #T
            ENABLE = 1;
            #T SHIFT_IN = 1;
            #T SHIFT_IN = 0;
            #T SHIFT_IN = 1;
            #T SHIFT_IN = 1;
            #T ENABLE = 0;
            #T SHIFT_IN = 1;
            #T SHIFT_IN = 0;
            #T SHIFT_IN = 1;
            #T SHIFT_IN = 1;
            ENABLE = 1;
            #T SHIFT_IN = 1;
            #T SHIFT_IN = 0;
            RSTn = 0;
            #T RSTn = 1;
            #T SHIFT_IN = 1;
            #T SHIFT_IN = 1;
            #(T*3) 
            
            $display("Test finished");
            $stop;
        end
endmodule