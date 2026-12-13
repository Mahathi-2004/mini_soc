module mux2x1(input [1:0]a, input [1:0]b, input sel, output[1:0]y);
assign y = sel ? a:b;
endmodule
