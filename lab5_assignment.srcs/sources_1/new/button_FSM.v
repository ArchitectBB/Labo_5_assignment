`timescale 1ns / 1ps

module button_FSM #(
    parameter CLK_FREQ = 25_000_000
    )
    (
    input  wire iClk, iRst, 
    input  wire iPushUp, iPushDown, iPushLeft, iPushRight,
    output wire [2:0] oFSM
    );
    
  // 0. State definition
  localparam sInit    = 3'b000;
  localparam sIdle    = 3'b001;
  localparam sPushUp    = 3'b010;
  localparam sPushDown  = 3'b011;
  localparam sPushLeft    = 3'b100;
  localparam sPushRight  = 3'b101;
  
  reg[2:0] rFSM_current, wFSM_next;
  
  // 1. State register
  //  - with synchronous reset
  always @(posedge iClk)
  begin
    if (iRst == 1)
      rFSM_current <= sInit;
    else
      rFSM_current <= wFSM_next;
  end
  
  // 2. Next state logic
  //  - only defines the value of wFSM_next
  //  - in function of inputs and rFSM_current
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
  // In this case, we need a register to keep track of the toggling
  assign oFSM = rFSM_current;

  
endmodule

