module alu(input wire[1:0]a,input wire[1:0]b, input wire sel, output reg [1:0]res);
always @(*) begin
	case(sel)
		1'b0 : res = a+b;
		1'b1 : res = a-b;
		default: res = 2'b00;
	endcase
end
endmodule
