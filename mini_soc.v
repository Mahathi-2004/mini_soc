//Integrates counter, alu, mux
module mini_soc(input clk, input rst, input alu_sel, mux_sel, output [1:0]soc_out);
wire [3:0] count;
wire [1:0] alu_out;
up_counter u_counter(.clk(clk), .rst(rst), .count(count));
alu u_alu (.a(count[3:2]), .b(count[1:0]), .sel(alu_sel), .res(alu_out));
mux2x1 u_mux(.a(count[3:2]), .b(alu_out), .sel(mux_sel), .y(soc_out));
endmodule










