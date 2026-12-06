`timescale 1ns / 1ps

module shapeFSM #(
    parameter CLK_FREQ = 25_000_000,
    parameter start_x = 290
    )
    (
    input  wire iClk, iRst, 
    input wire [5:0] iShapeSize,
    input  wire iPushUp, iPushDown, iPushLeft, iPushRight, iPushShoot,
    output wire [9:0] oShapeX, oShapeY,
    output wire [7:0] oTurretAngle,
    output wire [9:0] oTurretX, oTurretY
    );
    
  localparam sInit    = 3'b000;
  localparam sIdle    = 3'b001;
  localparam sPushUp    = 3'b010;
  localparam sPushDown  = 3'b011;
  localparam sPushLeft    = 3'b100;
  localparam sPushRight  = 3'b101;
  
  localparam [9:0] increase = 1;
  
  reg[2:0] rFSM_current, wFSM_next;
  wire wPushUp, wPushDown, wPushLeft, wPushRight, wPushShoot;

  Debounce_Switch deb_up    (.i_Clk(iClk), .i_Switch(iPushUp),    .o_Switch(wPushUp));
  Debounce_Switch deb_down  (.i_Clk(iClk), .i_Switch(iPushDown),  .o_Switch(wPushDown));
  Debounce_Switch deb_left  (.i_Clk(iClk), .i_Switch(iPushLeft),  .o_Switch(wPushLeft));
  Debounce_Switch deb_right (.i_Clk(iClk), .i_Switch(iPushRight), .o_Switch(wPushRight));
  Debounce_Switch deb_shoot (.i_Clk(iClk), .i_Switch(iPushShoot), .o_Switch(wPushShoot));
  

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
                  
                  
      sPushUp:    if (wPushUp == 1)
                    wFSM_next <= sPushUp;
                  else
                    wFSM_next <= sIdle;
                    
      sPushDown:  if (wPushDown == 1)
                    wFSM_next <= sPushDown;
                  else
                    wFSM_next <= sIdle;
                    
      sPushLeft:  if (wPushLeft == 1)
                    wFSM_next <= sPushLeft;
                  else
                    wFSM_next <= sIdle;
                    
      sPushRight: if (wPushRight == 1)
                    wFSM_next <= sPushRight;
                  else
                    wFSM_next <= sIdle;
   
      default:  wFSM_next <= sInit;
    endcase
  end
 


  wire wPulse;
  wire wTimerEn = (rFSM_current == sPushUp)   ||
                  (rFSM_current == sPushDown) ||
                  (rFSM_current == sPushLeft) ||
                  (rFSM_current == sPushRight);
  reg [9:0] r_oShapeX;
  reg [7:0] r_oTurretAngle;
  reg  [9:0] r_oTurretX, r_oTurretY;
  wire [9:0] oGroundY;
  wire [9:0] TankCenterX =  r_oShapeX + iShapeSize/2;
  
                  
  timer_1s #(
    .CLK_FREQ(800 * 525) // for updating once per frame each, one pixel per clock cyle => H_TOT*V_TOT = total amount of cycles per frame
  ) timer_inst (
    .iClk(iClk),
    .iRst(iRst),
    .iEn(wTimerEn),
    .oQ(wPulse)
  );
  
  ground_y ground_y_inst(.iX(TankCenterX), .oGroundY(oGroundY));
  
  
  
  always @(posedge iClk)
begin
    if (rFSM_current == sInit) begin
        r_oShapeX <= start_x;
        r_oTurretAngle <= 40;
    end
   
    else if (wPulse) begin
        if (rFSM_current == sIdle) begin
            r_oShapeX <= r_oShapeX;
        end
        // bordersize = 4
        
        else if (rFSM_current == sPushUp) begin
            if (r_oTurretAngle + 20 <= 180)
                r_oTurretAngle <= r_oTurretAngle + 1; // reversed from intuition because y is counted from the top, 4 ==> this is the bodrer
    
        end
        
        else if (rFSM_current == sPushDown) begin
                if (r_oTurretAngle -20 >= 0)
                    r_oTurretAngle <= r_oTurretAngle - 1;
    
        end
        
        else if (rFSM_current == sPushLeft) begin
                if (r_oShapeX >= 4 + increase)
                    r_oShapeX <= r_oShapeX - increase;
        end
        else if (rFSM_current == sPushRight) begin
                if (r_oShapeX + increase <= 576) 
                    r_oShapeX <=  r_oShapeX + increase;
        end

    end
    r_oTurretX <= TankCenterX + 18 - (r_oTurretAngle / 5);

    if (r_oTurretAngle <= 90)
        r_oTurretY <= oShapeY - (r_oTurretAngle / 5);
    else
        r_oTurretY <= oShapeY - ((180 - r_oTurretAngle) / 5);
    
end
    
    assign oShapeX = r_oShapeX;
    assign oShapeY = oGroundY - (iShapeSize / 2);
    
    assign oTurretAngle = r_oTurretAngle;
    assign oTurretX     = r_oTurretX;
    assign oTurretY     = r_oTurretY;
  
endmodule

