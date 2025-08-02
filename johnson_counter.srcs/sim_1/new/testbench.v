module testbench;
reg clk;
reg rst;
wire [3:0] q;
johnson_counter uut(.clk(clk),.rst(rst),.q(q));
initial clk=0;
always #5 clk = ~clk;
initial begin
$monitor("%0t,%b,%b,%b",$time,clk,rst,q);
rst = 1;clk=0;
#10 rst = 0;
#100;
$finish;
end
endmodule
