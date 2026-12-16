module tb();
reg clk,rst,x;
wire z;

mealy dut (.*);

initial begin 

clk = 1'b0;
forever #1 clk = ~clk;
end 

initial begin 
rst = 1'b1;
#2;
rst = 1'b0;
#2;

@(negedge clk) x = 1;
@(negedge clk) x = 0;
@(negedge clk) x = 1;
@(negedge clk) x = 0;
  
$display ("z = %b",z);

@(negedge clk) x = 1;
@(negedge clk) x = 0;
@(negedge clk) x = 1;
@(negedge clk) x = 1;
  
$display ("z = %b",z);
  
@(negedge clk) x = 1;
@(negedge clk) x = 0;
@(negedge clk) x = 1;
@(negedge clk) x = 0;
  
$display ("z = %b",z);
  
  #75;
  
  $finish;
  end

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb);
end

endmodule
