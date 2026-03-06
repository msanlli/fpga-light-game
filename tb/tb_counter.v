module tb_counter ();

    localparam T = 20;               // clock period
    localparam MODULO = 8;            // modulus for test

    reg CLK, RSTn, ENABLE, UP_DOWN;
    wire [2:0] COUNT;                // log2(8) = 3
    wire TC;

    // Instantiate the counter
    counter #(.modulo(MODULO)) duv (
        .CLK(CLK),
        .RSTn(RSTn),
        .ENABLE(ENABLE),
        .UP_DOWN(UP_DOWN),
        .COUNT(COUNT),
        .TC(TC)
    );

    // Clock generation
    always #(T/2) CLK = ~CLK;

    initial begin
        // Initialize
        CLK = 0;
        RSTn = 0;          // active low reset
        ENABLE = 0;
        UP_DOWN = 1;

        // Release reset after a few clocks
        #(T*2) RSTn = 1;
        $display("Time %0t: Reset released", $time);

        // 1) Count up with enable
        #T ENABLE = 1;
        #(T * (MODULO+2));

        // 2) Change direction to down while counting
        UP_DOWN = 0;
        #(T * (MODULO+4));
		  
		  // 3) Reset mid count
		  RSTn = 0;
		  #T RSTn = 1; 
		  #(T*5)

        // 4) Disable counting (enable low) and change count
        ENABLE = 0;
		  UP_DOWN = 1;
        #(T*2);

        // 5) Re‑enable, counting up
        ENABLE = 1;
        #(T * (MODULO+2));

        // 6) Edge case – force ENABLE low exactly when TC is high
        wait (TC == 1);
        #1;
        $display("Time %0t: Forcing ENABLE low at TC", $time);
        ENABLE = 0;
        #(T*2);
        ENABLE=1;
		  #(T*4);
		  
        $display("Test finished");
        $stop;
    end

endmodule
