`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    01:25:49 11/30/2026 
// Design Name: 
// Module Name:    maquinaMealy 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module maquinaMealy(
	input clk, reset, S1, S2, L,
	output reg MS,
	output reg MB
    );
	 
	 parameter PISO_1 = 1'b0;
	 parameter PISO_2 = 1'b1;
	 
	 reg state, nextState;
	 
	 always @(posedge clk or posedge reset) begin
		if(reset) state <= PISO_1;
		else state <= nextState;
	 end
	 
	 always @(*) begin
		nextState = state;
		MS = 1'b0; MB = 1'b0;
		
		case (state)
			PISO_1: 	begin
				if(S2) begin
					nextState = PISO_2;
					MS = 1'b0;
					MB = 1'b0;
				end else if (L) begin
					nextState = PISO_1;
					MS = 1'b1;
					MB = 1'b0;
				end
			end
			
			PISO_2: begin
				if (S1) begin
					nextState = PISO_1;
					MS = 1'b0;
					MB = 1'b0;
				end else if (L) begin
					nextState = PISO_2;
					MS = 1'b0;
					MB = 1'b1;
				end
			end
			
			default: begin
				nextState = PISO_1;
				MS = 1'b0;
				MB = 1'b0;
			end
		endcase
	 end


endmodule
