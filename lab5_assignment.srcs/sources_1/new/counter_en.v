
module counter_en#(
    parameter LIM = 150, // tot hoeveel tellen
    parameter N = $clog2(LIM)
    )
    (
    input wire iClk, iRst, iEn,
    output wire [N-1:0] oQ
    );
    
    reg [N-1:0] r_CntCurr;
    wire [N-1:0] w_CntNext;
    wire w_Rst;
    
    always @(posedge iClk)
    begin
        if (iRst == 1) 
                r_CntCurr <= 0;
        else if (iEn)
            begin
                if (r_CntCurr == LIM-1)
                    r_CntCurr <= 0;
                else
                    r_CntCurr <= w_CntNext;
            end
    end
    assign w_CntNext = r_CntCurr + 1;
    assign oQ = r_CntCurr;
    
endmodule
