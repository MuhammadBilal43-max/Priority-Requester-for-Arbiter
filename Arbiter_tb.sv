module Arbiter_tb;

  logic clk, reset;
  logic r0, r1, r2, r3;
  logic g0, g1, g2, g3;

  int i;   



  Arbiter dut(
    .clk(clk), .reset(reset),
    .r0(r0), .r1(r1), .r2(r2), .r3(r3),
    .g0(g0), .g1(g1), .g2(g2), .g3(g3)
  );
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  initial begin
    reset = 1;
    r0 = 0; r1 = 0; r2 = 0; r3 = 0;
    @(posedge clk);
    reset = 0;
    //Testing 16 combinations

    $display("Testing all 16 combinations");

    for (i = 0; i < 16; i++) begin
      {r0,r1,r2,r3} = i[3:0];      
      @(posedge clk);              
      @(posedge clk);              

      $display("Req=%b -> g0=%b g1=%b g2=%b g3=%b",{r0,r1,r2,r3}, g0,g1,g2,g3);
    end
     // Testing Persistent Requent r0=1 for 10 clock cycles
     {r0,r1,r2,r3} = 4'b1000; 
    #100;
    $display("Req=%b -> g0=%b g1=%b g2=%b g3=%b",
              {r0,r1,r2,r3}, g0,g1,g2,g3);
    // Request Dropping r0=1 for Cycle 1 and after 5 cycle r0=0
    {r0,r1,r2,r3} = 4'b1000;  
    @(posedge clk);
    $display("Cycle 1: r0=1 -> g0=%b g1=%b g2=%b g3=%b (Expected: g0=1)", g0,g1,g2,g3);
    
    repeat(3) begin
    @(posedge clk);
    $display("Cycle (r0 stays 1): g0=%b (Expected: g0=1)", g0);
end

r0 = 0;

@(posedge clk);
@(posedge clk);
$display("Cycle 5: r0=0 -> g0=%b g1=%b g2=%b g3=%b (Expected: all 0, state=IDLE)", g0,g1,g2,g3);
  //Competing Requests (Multiple Requests at once) r1=1,r2=1,r3=1 then expected priority g1=1
     
{r0,r1,r2,r3} = 4'b0111;  
    @(posedge clk);
    @(posedge clk);
    $display("Cycle 1: r0=0,r1=1,r2=1,r3=1 -> g0=%b g1=%b g2=%b g3=%b (Expected: g1=1)", g0,g1,g2,g3);
    
r1 = 0;
r2 = 1;
r3 = 0;
@(posedge clk);
@(posedge clk);
$display("Cycle 2: r1=0,r2=1,r3=0 -> g0=%b g1=%b g2=%b g3=%b", g0,g1,g2,g3);  
  //Requests appear while another being served suppose in Cycle 1 r2=1 expected s2 in Cycle 3 r0=1 must jump to s0
   {r0,r1,r2,r3} = 4'b0010;  
   @(posedge clk);
   $display("Cycle 1: r2=1 -> g0=%b g1=%b g2=%b g3=%b (Expected: g2=1)", g0,g1,g2,g3); 
   
   repeat (1) begin
   @(posedge clk);
   $display("Cycle (stays r2=1): r2=1 -> g0=%b g1=%b g2=%b g3=%b (Expected: g2=1)", g0,g1,g2,g3);
   end 
r0=1;
@(posedge clk);
@(posedge clk);
$display("Cycle 3: r0=1 -> g0=%b g1=%b g2=%b g3=%b (Expected: g0=1)", g0,g1,g2,g3); 
  //All requests high for 10 cycles r0=1,r1=1,r2=1,r3=1
   {r0,r1,r2,r3} = 4'b1111; 
    #100;
    $display("Req=%b -> g0=%b g1=%b g2=%b g3=%b",
              {r0,r1,r2,r3}, g0,g1,g2,g3);
    //Toggling Requests
     {r0,r1,r2,r3} = 4'b1000; 
     @(posedge clk);
     $display("Cycle 1: r0=1 -> g0=%b g1=%b g2=%b g3=%b", g0,g1,g2,g3); 
     
     
     
 r0=0;
@(posedge clk);
@(posedge clk);
$display("Cycle 2: r0=0 -> g0=%b g1=%b g2=%b g3=%b", g0,g1,g2,g3); 

r0=1;
@(posedge clk);
@(posedge clk);
$display("Cycle 2: r0=1 -> g0=%b g1=%b g2=%b g3=%b", g0,g1,g2,g3); 
//Mid operation reset
r0 = 0; r1 = 0; r2 = 0; r3 = 1;
reset=0;
@(posedge clk);
@(posedge clk);
$display("Cycle 1: r3=1 -> g0=%b g1=%b g2=%b g3=%b", g0,g1,g2,g3); 
@(posedge clk);  
reset = 1;       

@(posedge clk);
$display("Cycle 3: reset=1 -> g0=%b g1=%b g2=%b g3=%b (Expected: all 0, state=IDLE)",
         g0, g1, g2, g3);
  
   $finish;
  end

endmodule

