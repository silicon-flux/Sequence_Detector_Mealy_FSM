module mealy (clk,rst,x,z);
input clk,rst,x;
output z;

parameter s0 = 1'b0;
parameter s1 = 1'b1;
parameter s2 = 2'b10;
parameter s3 = 3'b101;

reg [3:0] state, next_state;

// reset logic 

always@(posedge clk or posedge rst) begin 

	if (rst) 
		state <= s0;
	else 
		state <= next_state;
end 

// next state logic

always@(*) begin 
	case(state)
		s0 : begin 
		if (x == 1) begin
			next_state = s1;
		end 
		else begin 
			next_state = s0;
		end 
	end 

	s1 : begin 
	if (x == 0) begin 
		next_state = s2;
	end 
	else begin 
		next_state = s1;
	end 
end 

       s2 : begin 
       if (x == 1) begin
	       next_state = s3;
       end 
       else begin
	       next_state = s0;
       end 
       end 

       s3 : begin 
       if (x == 0) begin 
	       next_state = s0;
       end 
       else begin 
	       next_state = s1;
       end 
       end 

       default : next_state = s0;

       endcase
       end 

       // next state logic 

       /*always@(*) begin 
	       case(state)

		       s0 : next_state = (x == 1)? s1:s0;
		       s1 : next_state = (x == 0)? s2:s1;
		       s2 : next_state = (x == 1)? s3:s0;
		       s3 : next_state = (x == 0)? s0:s1;
		       default : next_state = s0;
	       endcase 
       end */

       // output logic 
       assign z = (state == s3 && x == 0)? 1'b1 : 1'b0;
       endmodule 
