module video_timings #(
    parameter WIDTH = 640,
    parameter H_FP = 16,
    parameter H_PW = 96,
    parameter H_BP = 48,
    parameter H_TOT = WIDTH + H_FP + H_PW + H_BP,
    parameter H_bits = $clog2(H_TOT), // $clog2 returns the ceiling of log_2

    parameter HEIGHT = 480,
    parameter V_FP = 10,
    parameter V_PW = 2,
    parameter V_BP = 33,
    parameter V_TOT = HEIGHT + V_FP + V_PW + V_BP,
    parameter V_bits = $clog2(V_TOT)
    )
    (
    input wire iClk, iRst,
    output wire [H_bits-1:0] oCountH,
    output wire [V_bits-1:0] oCountV,
    output wire oHS, oVS
    );

    //horizontal counter
    counter_en #(.LIM(H_TOT))
    counter_H(.iClk(iClk), .iRst(iRst), .iEn(1'b1), .oQ(oCountH));

    //vertical counter
    counter_en #(.LIM(V_TOT))
    counter_V(.iClk(iClk), .iRst(iRst), .iEn(oCountH==H_TOT-1), .oQ(oCountV));
    
    reg r_oHS, r_oVS;
    
    always @(posedge iClk) begin
        // check if at the end of horizontal line
        if ((WIDTH + H_FP <= oCountH) & (oCountH < (WIDTH + H_FP + H_PW))) begin
            r_oHS <= 0;
        end
        else begin
            r_oHS <= 1;
        end
        // check when the end of the screen is met
        if ((HEIGHT + V_FP <= oCountV) & (oCountV < (HEIGHT + V_FP + V_PW))) begin
            r_oVS <= 0;
        end
        else begin
            r_oVS <= 1;
        end
   
        
    end
    
    assign oVS = r_oVS;
    assign oHS = r_oHS;

endmodule
