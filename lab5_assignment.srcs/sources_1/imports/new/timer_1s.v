`timescale 1ns / 1ps

module timer_1s#(
    parameter CLK_FREQ = 25_000_000 // = LIM 3
    )
    (
    input wire iClk, iRst,iEn,
    output wire oQ 
    );
    localparam N = $clog2(CLK_FREQ);
    
    wire [N-1:0] wCntOut;
    
    counter #( .LIM(CLK_FREQ) )
    counter_inst (.iClk(iClk), .iRst(iRst), .oQ(wCntOut), .iEn(iEn));
    
    assign oQ = (wCntOut==CLK_FREQ-1)? 1 : 0;
    
endmodule
