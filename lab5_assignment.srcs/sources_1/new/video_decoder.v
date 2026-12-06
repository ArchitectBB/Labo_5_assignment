`timescale 1ns / 1ps

module video_decoder #(
    parameter WIDTH = 1280,
    parameter V_bits = $clog2(WIDTH),             // 10 bits
    parameter HEIGHT = 720,
    parameter H_bits = $clog2(HEIGHT)
)(
    input  wire iClk,      // connected to PixelClk 
    input  wire iRst,      
    input  wire iVDE,      // connected vid_pVDE, if active (1) then we are in the active drawing region, if = 0 we are not in active region
    input  wire iVSync,    // connected vid_pVSync     
    input  wire [23:0] iData,     // connect to dvi2rgb_0/vid_pData
    // important the outputs are registers because one cycle = 1 pixel ==> so it takes multiple clk cyles to read a whole frame => so we need to hold the already read in values!
    output reg oP1Up, oP1Down, oP1Left, oP1Right, oP1Shoot, 
    output reg oP2Up, oP2Down, oP2Left, oP2Right, oP2Shoot  
    );
    
    localparam [V_bits-1:0] KEY_V      = 20;  
    localparam [H_bits-1:0] P2_UP_H    = 20;  
    localparam [H_bits-1:0] P2_DOWN_H  = 60;  
    localparam [H_bits-1:0] P2_LEFT_H  = 100; 
    localparam [H_bits-1:0] P2_RIGHT_H = 140; 
    localparam [H_bits-1:0] P2_SHOOT_H = 180; 
    localparam [H_bits-1:0] P1_UP_H    = 220; 
    localparam [H_bits-1:0] P1_DOWN_H  = 260; 
    localparam [H_bits-1:0] P1_LEFT_H  = 300; 
    localparam [H_bits-1:0] P1_RIGHT_H = 340; 
    localparam [H_bits-1:0] P1_SHOOT_H = 380; 
    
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
                    if (rCountV == KEY_V) begin
                        if      (rCountH == P2_UP_H)    oP2Up    <= (wRed > 128);
                        else if (rCountH == P2_DOWN_H)  oP2Down  <= (wRed > 128);
                        else if (rCountH == P2_LEFT_H)  oP2Left  <= (wRed > 128);
                        else if (rCountH == P2_RIGHT_H) oP2Right <= (wRed > 128);
                        else if (rCountH == P2_SHOOT_H) oP2Shoot <= (wRed > 128);
                        else if (rCountH == P1_UP_H)    oP1Up    <= (wRed > 128);
                        else if (rCountH == P1_DOWN_H)  oP1Down  <= (wRed > 128);
                        else if (rCountH == P1_LEFT_H)  oP1Left  <= (wRed > 128);
                        else if (rCountH == P1_RIGHT_H) oP1Right <= (wRed > 128);
                        else if (rCountH == P1_SHOOT_H) oP1Shoot <= (wRed > 128);
                    end
                end   
            end
           

                
            
        
        iVDE_previous <= iVDE;
        end
        
     
    
            
    end
    
endmodule
