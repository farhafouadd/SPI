module RAM_tb ();
parameter MEM_DEPTH =256;
parameter ADDR_SIZE =8; 
reg [ADDR_SIZE+1:0]din;
reg clk,rst_n,rx_valid;
wire [ADDR_SIZE-1:0] dout;
wire tx_valid;
  RAM #(256, ADDR_SIZE) DUT (
    .din(din),
    .clk(clk),
    .rst_n(rst_n),
    .rx_valid(rx_valid),
    .dout(dout),
    .tx_valid(tx_valid)
  );
 
  initial begin 
    clk = 0;
    forever 
    #1 clk = ~clk;
  end

  initial begin 
  $readmemb("mem.dat", DUT.mem);
    rst_n = 0;
    din = 0;
    rx_valid = 0;

    @(negedge clk);
    rst_n = 1;

    din = {2'b00, 8'd5};
    rx_valid = 1;
    @(negedge clk);
    rx_valid = 0;

 
    din = {2'b01, 8'b10101010};
    rx_valid = 1;
    @(negedge clk);
    rx_valid = 0;

   
    din = {2'b10, 8'd5};
    rx_valid = 1;
    @(negedge clk);
    rx_valid = 0;
    din = {2'b11, 8'd0}; 
    rx_valid = 1;
    @(negedge clk);
    rx_valid = 0;

    repeat(10) @(negedge clk);

  end


endmodule 