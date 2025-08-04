module clock_12hrTb();

    reg clk;
    reg reset;
    reg ena;
    wire [7:0] ss, mm, hh;
    wire pm;

    // Instantiate the Unit Under Test (UUT)
    clock_12hr uut (
        .clk(clk),
        .reset(reset),
        .ena(ena),
        .ss(ss),
        .mm(mm),
        .hh(hh),
        .pm(pm)
    );

    initial begin
        $dumpfile("clock_12hr.vcd");
        $dumpvars(0, clock_12hrTb);
    end

    // Clock generation
    always #5 clk = ~clk;

    initial begin 
        clk = 0;
        ena = 0;
        reset = 1;

        #10;
        reset = 0; ena = 1;         // Enable counting

        // Run simulation for a while
    #10000;
        $finish;
    end

endmodule
