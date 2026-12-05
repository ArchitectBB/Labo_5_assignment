`timescale 1ns / 1ps

module shapeFSM #(
    parameter CLK_FREQ = 25_000_000
    )
    (
    input  wire iClk, iRst, 
    input  wire iPushUp, iPushDown, iPushLeft, iPushRight,
    output wire [9:0] oShapeX, oShapeY
    );
    
  // 0. State definition
  localparam sInit    = 3'b000;
  localparam sIdle    = 3'b001;
  localparam sPushUp    = 3'b010;
  localparam sPushDown  = 3'b011;
  localparam sPushLeft    = 3'b100;
  localparam sPushRight  = 3'b101;
  
  localparam [9:0] increase = 1;
  
  reg[2:0] rFSM_current, wFSM_next;
  

  always @(posedge iClk)
  begin
    if (iRst == 1)
      rFSM_current <= sInit;
    else
      rFSM_current <= wFSM_next;
  end
  

  always @(*)
  begin
    case (rFSM_current)
    
      sInit:    wFSM_next <= sIdle;
      sIdle:      begin
                    if (iPushUp == 1)
                      wFSM_next <= sPushUp;
                    else if (iPushDown == 1)
                      wFSM_next <= sPushDown;
                    else if (iPushLeft == 1)
                      wFSM_next <= sPushLeft;
                    else if (iPushRight == 1)
                      wFSM_next <= sPushRight;
                    else
                      wFSM_next <= sIdle;
                  end
                  
                  
      sPushUp:    if (iPushUp == 1)
                    wFSM_next <= sPushUp;
                  else
                    wFSM_next <= sIdle; // Of naar een sToggleUp state indien nodig
                    
      sPushDown:  if (iPushDown == 1)
                    wFSM_next <= sPushDown;
                  else
                    wFSM_next <= sIdle;
                    
      sPushLeft:  if (iPushLeft == 1)
                    wFSM_next <= sPushLeft;
                  else
                    wFSM_next <= sIdle;
                    
      sPushRight: if (iPushRight == 1)
                    wFSM_next <= sPushRight;
                  else
                    wFSM_next <= sIdle;
   
      default:  wFSM_next <= sInit;
    endcase
  end
  
  // 3. Output logic


  wire wPulse;
  wire wTimerEn = (rFSM_current == sPushUp)   ||
                  (rFSM_current == sPushDown) ||
                  (rFSM_current == sPushLeft) ||
                  (rFSM_current == sPushRight);
                  
  timer_1s #(
    .CLK_FREQ(800 * 525) // for updating once per frame each, one pixel per clock cyle => H_TOT*V_TOT = total amount of cycles per frame
  ) timer_inst (
    .iClk(iClk),
    .iRst(iRst),
    .iEn(wTimerEn),
    .oQ(wPulse)
  );
  
  
  reg [9:0] r_oShapeX, r_oShapeY;
  always @(posedge iClk)
  begin
    
    if (rFSM_current == sInit) begin
        r_oShapeX <= 290;
        r_oShapeY <= 210;
    end
   
   else if (wPulse) begin
    if (rFSM_current == sIdle) begin
        r_oShapeX <= r_oShapeX;
        r_oShapeY <= r_oShapeY;
    end
    else if (rFSM_current == sPushUp) begin
        r_oShapeY <= (r_oShapeY >= 4 + increase) ? r_oShapeY - increase : 10'd4; // reversed from intuition because y is counted from the top
        
    end
    else if (rFSM_current == sPushDown) begin
            r_oShapeY <= (r_oShapeY + increase <= 416) ? r_oShapeY + increase : 10'd416;
    end
    else if (rFSM_current == sPushLeft) begin

            r_oShapeX <= (r_oShapeX >= 4 + increase) ? r_oShapeX - increase : 10'd4;
    end
    else if (rFSM_current == sPushRight) begin
  
            r_oShapeX <= (r_oShapeX + increase <= 576) ? r_oShapeX + increase : 10'd576;
    end

    end
    
  end

    assign oShapeX = r_oShapeX;
    assign oShapeY = r_oShapeY;
  
endmodule

