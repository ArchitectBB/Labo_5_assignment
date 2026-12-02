`timescale 1ns / 1ps

module video_decoder #(
    parameter WIDTH = 1280,
    parameter V_bits = $clog2(WIDTH),             // 10 bits
    parameter HEIGHT = 1280,
    parameter H_bits = $clog2(HEIGHT)
)(
    input  wire iClk,      // connected to PixelClk 
    input  wire iRst,      
    input  wire iVDE,      // connected vid_pVDE, if active (1) then we are in the active drawing region, if = 0 we are not in active region
    input  wire iVSync,    // connected vid_pVSync     
    input  wire [23:0] iData,     // connect to dvi2rgb_0/vid_pData
    output reg oPushUp,  // important the outputs are registers because one cycle = 1 pixel ==> so it takes multiple clk cyles to read a whole frame => so we need to hold the already read in values!
    output reg oPushDown,
    output reg oPushLeft,
    output reg oPushRight
    );
    
    localparam [V_bits-1:0] ARROW_V = 60;  // row 1 => V = 1*40 + 20
    localparam [H_bits-1:0] UP_H    = 100; // col 2 => H = 2*40 + 20
    localparam [H_bits-1:0] DOWN_H  = 140; // col 3 => H = 3*40 + 20
    localparam [H_bits-1:0] LEFT_H  = 180; // col 4 => H = 4*40 + 20
    localparam [H_bits-1:0] RIGHT_H = 220; // col 5 => H = 5*40 + 20
    
    reg [V_bits-1:0] rCountH;
    reg [H_bits-1:0] rCountV;
    reg iVDE_previous; 
    
    // reason why using falling edge of iVDE instead of ==> because 
    
    
    wire [7:0] wRed   = iData[23:16];
    wire [7:0] wBlue  = iData[15:8];
    wire [7:0] wGreen = iData[7:0];
   
   
   always @(posedge iClk) begin
        if (iRst) begin
            rCountH <= 0;
            rCountV <= 0;
            iVDE_previous <= 0;
            oPushUp <= 0;
            oPushDown <= 0;
            oPushLeft <= 0;
            oPushRight <= 0;
        end
        else begin
            if (iVSync) begin // at the end of the frame
                rCountH <= 0;
                rCountV <= 0;
            end
            else if ((iVDE==0) && (iVDE_previous == 1)) begin // why else if => because if at the same time vertical will reset countV so it should have priority
                rCountV <= rCountV +1;
                rCountH <= 0;
            end


            
            if (iVDE) begin // in active region
                rCountH <= rCountH + 1;
                if (rCountV == ARROW_V) begin
                    if      (rCountH == UP_H)    oPushUp    <= (wRed > 128); // checking if pixel is active 
                    else if (rCountH == DOWN_H)  oPushDown  <= (wRed > 128);
                    else if (rCountH == LEFT_H)  oPushLeft  <= (wRed > 128);
                    else if (rCountH == RIGHT_H) oPushRight <= (wRed > 128);
                end   
            end
           

                
            
        
        iVDE_previous <= iVDE;
        end
        
     
    
            
    end
    
endmodule
