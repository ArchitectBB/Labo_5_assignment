`timescale 1ns / 1ps

module ground_y (
    input  wire [9:0] iX,
    output reg  [9:0] oGroundY
);
    always @(*) begin
        if (iX < 160)
            oGroundY = 380 - (iX / 4);
        else if (iX < 320)
            oGroundY = 340 + ((iX - 160) / 4);
        else if (iX < 480)
            oGroundY = 380 - ((iX - 320) / 4);
        else
            oGroundY = 340 + ((iX - 480) / 4);
    end
endmodule