`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    01:03:07 11/30/2026 
// Design Name: 
// Module Name:    maquinaMoore 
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
module maquinaMoore(
	input clk, reset, S1, S2, L,
	output reg MS,
	output reg MB
    );
	 
	parameter REPOSO_P1 = 2'b00;
	parameter SUBIENDO = 2'b01;
	parameter REPOSO_P2 = 2'b10;
	parameter BAJANDO = 2'b11;
	
	reg [1:0] state, nextState;
	
	always @(posedge clk or posedge reset) begin
		if (reset) state <= REPOSO_P1;
		else state <= nextState;
	end
	
	always @(*) begin
		nextState = state;
		case (state)
			REPOSO_P1: 	begin if	(L) 	nextState = SUBIENDO; 	end
			SUBIENDO: 	begin if	(S2) 	nextState = REPOSO_P2; 	end
			REPOSO_P2:	begin if (L)	nextState = BAJANDO;		end
			BAJANDO:		begin if (S1) nextState = REPOSO_P1;	end
			default: 	begin nextState = REPOSO_P1;				end
		endcase
	end

	always @(*) begin
		MS = 1'b0;
		MB = 1'b0;
		case (state)
			REPOSO_P1:	begin MS = 1'b0; MB = 1'b0;	end
			SUBIENDO:	begin	MS = 1'b1; MB = 1'b0;	end
			REPOSO_P2:	begin	MS	= 1'b0; MB = 1'b0;	end
			BAJANDO:		begin	MS = 1'b0; MB = 1'b1;	end
			default:		begin	MS = 1'b0; MB = 1'b0;	end
		endcase
	end

endmodule
