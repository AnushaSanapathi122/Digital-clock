module clock_12hr (
    input clk,
    input reset,       // synchronous reset
    input ena,         // 1Hz enable pulse
    output reg [7:0] ss,  // seconds in BCD
    output reg [7:0] mm,  // minutes in BCD
    output reg [7:0] hh,  // hours in BCD (01 to 12)
    output reg pm         // 0 for AM, 1 for PM
);

    always @(posedge clk) begin
        if (reset) begin
            ss <= 8'h00;
            mm <= 8'h00;
            hh <= {4'd1, 4'd2};  // BCD 12
            pm <= 1'b0;         // AM
        end
        else if (ena) begin
            // Increment seconds
            if (ss[3:0] == 4'd9) begin
                ss[3:0] <= 4'd0;
                if (ss[7:4] == 4'd5) begin
                    ss[7:4] <= 4'd0;

                    // Seconds rolled over to 00 – increment minutes
                    if (mm[3:0] == 4'd9) begin
                        mm[3:0] <= 4'd0;
                        if (mm[7:4] == 4'd5) begin
                            mm[7:4] <= 4'd0;

                            // Minutes rolled over to 00 – increment hours
                            if (hh == {4'd1, 4'd1}) begin  // 11
                                hh <= {4'd1, 4'd2};  // 12
                                pm <= ~pm;  // toggle AM/PM
                            end
                            else if (hh == {4'd1, 4'd2}) begin  // 12
                                hh <= {4'd0, 4'd1};  // 01
                            end
                            else begin
                                if (hh[3:0] == 4'd9) begin
                                    hh[3:0] <= 4'd0;
                                    hh[7:4] <= hh[7:4] + 1;
                                end
                                else begin
                                    hh[3:0] <= hh[3:0] + 1;
                                end
                            end
                        end
                        else begin
                            mm[7:4] <= mm[7:4] + 1;
                        end
                    end
                    else begin
                        mm[3:0] <= mm[3:0] + 1;
                    end

                end
                else begin
                    ss[7:4] <= ss[7:4] + 1;
                end
            end
            else begin
                ss[3:0] <= ss[3:0] + 1;
            end
        end
    end
endmodule
