`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/28/2026 09:44:29 AM
// Design Name: 
// Module Name: video_timings_TB
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module video_timings_TB( );
    parameter WIDTH = 20;
    parameter H_FP = 2;
    parameter H_PW = 3;
    parameter H_BP = 2;
    parameter H_TOT = WIDTH + H_FP + H_PW + H_BP;
    parameter H_bits = $clog2(H_TOT);

    parameter HEIGHT = 15;
    parameter V_FP = 2;
    parameter V_PW = 3;
    parameter V_BP = 2;
    parameter V_TOT = HEIGHT + V_FP + V_PW + V_BP;
    parameter V_bits = $clog2(V_TOT);
    
    parameter CLK_FREQ = 25_000_000;
    
    reg r_iClk, r_iRst;
    wire [H_bits-1:0] w_oCountH;
    wire [V_bits-1:0] w_oCountV;
    wire w_oHS, w_oVS;    
    video_timings #(
    .WIDTH(WIDTH),
    .H_FP(H_FP),
    .H_PW(H_PW),
    .H_BP(H_BP),
    .H_TOT(H_TOT),
    .H_bits(H_bits),
    .HEIGHT(HEIGHT),
    .V_FP(V_FP),
    .V_PW(V_PW),
    .V_BP(V_BP),
    .V_TOT(V_TOT),
    .V_bits(V_bits))
    
    video_timings_inst(.iClk(r_iClk), .iRst(r_iRst), .oCountH(w_oCountH),.oCountV(w_oCountV), .oHS(w_oHS), .oVS(w_oVS));
   
    localparam T = 1_000_000_000/CLK_FREQ; // <== gevolg van tijdsunit  1ns / 1ps 
    always
    begin
    r_iClk = 1;
    #(T/2);
    r_iClk = 0;
    #(T/2);
    end
    
    // test stimulus:
    initial 
    begin
    r_iRst = 1;
    #50; // 50 timeunits wachten
    r_iRst = 0;
    
    #(1); // counter 16 T's laten runnen
    
    r_iRst = 1;
    #50; // 50 timeunits wachten
    r_iRst = 0;
    
    $stop;
end 
    
    
    
    
    
    
    
   
endmodule
