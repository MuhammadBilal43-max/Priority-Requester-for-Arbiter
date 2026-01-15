module Arbiter(
  input  logic clk,
  input  logic reset,
  input  logic r0,r1,r2,r3,
  output logic g0,g1,g2,g3
);

  typedef enum logic [2:0] {
    IDLE = 3'b000,
    S0   = 3'b001,
    S1   = 3'b010,
    S2   = 3'b011,
    S3   = 3'b100
  } state_t;

  state_t current_state, next_state;

  always_ff @(posedge clk or posedge reset) begin
    if(reset)
      current_state <= IDLE;
    else
      current_state <= next_state;
  end
  always_comb begin
    next_state = current_state;

    unique case(current_state)

      
      IDLE: begin
        if (r0)        next_state = S0;
        else if (r1)   next_state = S1;
        else if (r2)   next_state = S2;
        else if (r3)   next_state = S3;
        else           next_state = IDLE;
      end

      S0: begin
        if (r0)        next_state = S0;  
        else if (r1)   next_state = S1;
        else if (r2)   next_state = S2;
        else if (r3)   next_state = S3;
        else           next_state = IDLE;
      end

     
      S1: begin
        if (r0)        next_state = S0;   
        else if (r1)   next_state = S1;
        else if (r2)   next_state = S2;
        else if (r3)   next_state = S3;
        else           next_state = IDLE;
      end

     
      S2: begin
        if (r0)        next_state = S0;
        else if (r1)   next_state = S1;
        else if (r2)   next_state = S2;
        else if (r3)   next_state = S3;
        else           next_state = IDLE;
      end

      
      S3: begin
        if (r0)        next_state = S0;
        else if (r1)   next_state = S1;
        else if (r2)   next_state = S2;
        else if (r3)   next_state = S3;
        else           next_state = IDLE;
      end

    endcase
  end

  always_comb begin
    g0 = (current_state == S0);
    g1 = (current_state == S1);
    g2 = (current_state == S2);
    g3 = (current_state == S3);
  end

endmodule

