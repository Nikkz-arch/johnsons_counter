module johnson_counter(input clk,input rst,output [3:0]q);
wire [3:0] d;
assign d[0]=~q[3];
assign d[1]=q[0];
assign d[2]=q[1];
assign d[3]=q[2];
d_flipflop a(.d(d[0]),.rst(rst),.clk(clk),.q(q[0]));
d_flipflop b(.d(d[1]),.rst(rst),.clk(clk),.q(q[1]));
d_flipflop c(.d(d[2]),.rst(rst),.clk(clk),.q(q[2]));
d_flipflop e(.d(d[3]),.rst(rst),.clk(clk),.q(q[3]));
endmodule

module d_flipflop(input d,input rst,input clk,output reg q);
always@(posedge clk)begin
if(rst)
q<=1'b0;
else
q<=d;
end
endmodule
