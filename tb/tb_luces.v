module tb_luces ();

    localparam T = 20;                      // clock period 20 ns
    localparam SIM_DIVISOR = 5;              // small divisor for fast simulation

    reg CLK, RSTn, ENABLE;
    wire [7:0] LED;

    // Instantiate DUT
    luces #(.DIVISOR(SIM_DIVISOR)) dut (
        .CLK(CLK),
        .RSTn(RSTn),
        .ENABLE(ENABLE),
        .LED(LED)
    );

    // Clock generation
    always #(T/2) CLK = ~CLK;

    // Monitor LED changes
    always @(LED) begin
        $display("Time %0t ns: LED = %b", $time, LED);
    end

    // Monitor TC pulses
    always @(posedge dut.freq_div.TC) begin
        $display("Time %0t ns: TC pulse detected (tick)", $time);
    end

    // Main stimulus
    initial begin
        CLK   = 0;
        RSTn  = 0;
        ENABLE = 1;
        #(T*2) RSTn = 1;                     // release reset after 2 clocks
        $display("Time %0t ns: Reset released", $time);

        // Run normally for 4ns to observe the bouncing pattern
        #3800;
		  
		  // Reset test
		  RSTn  = 0;
		  #(T*2) RSTn = 1;
		  
		  #500
		  
        // Now demonstrate the edge case: disable counter's enable exactly when TC is high
        $display("--- Edge case test: forcing counter ENABLE low at TC ---");
        // Wait for the next TC pulse
        wait (dut.freq_div.TC == 1);
        // Small delay to avoid race conditions (observe the exact moment)
        #1;
        $display("Time %0t ns: TC is high, now forcing ENABLE to 0", $time);
        ENABLE = 0;

        // Let it run for a few clock cycles while TC is still high
        #114;
        $display("Time %0t ns: Releasing ENABLE", $time);
        ENABLE = 1;
		  
		  #369
		  ENABLE = 0;
		  #100
		  ENABLE = 1;
		  #500
		  
        
        $display("Test finished at time %0t ns", $time);
        $stop;
    end

endmodule