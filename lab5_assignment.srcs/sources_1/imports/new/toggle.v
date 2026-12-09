`timescale 1ns / 1ps

module toggle #(
parameter CLK_FREQ = 25_000_000
)
(
input wire iClk, iRst, iEn,
output reg oToggle
);

localparam N = $clog2(CLK_FREQ);

wire [N-1:0] wCntOut;

counter #( .LIM(CLK_FREQ) )
counter_inst (.iClk(iClk), .iRst(iRst), .oQ(wCntOut), .iEn(iEn));

always @(posedge iClk) begin

if (iRst == 1)
    oToggle <= 0;
else if (wCntOut==CLK_FREQ-1) begin
    oToggle <= ~oToggle;
end

end



    
endmodule
