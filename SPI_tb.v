module SPI_tb ();

reg MOSI,SS_n;
reg [7:0] tx_data;
reg tx_valid,clk,rstn;
wire [9:0]rx_data;
wire rx_valid, MISO;

SPI  DUT (MOSI,SS_n,
MISO,rx_data,rx_valid,tx_data,tx_valid,clk,rstn);

initial begin 
clk=0;
forever
#1 clk=~clk;
end 


initial begin 
  rstn = 0;
  MOSI = 0;
  SS_n = 1;
  tx_data = 8'b10101010;
  tx_valid = 0;

  @(negedge clk);
  rstn = 1;
  SS_n = 0;       
  MOSI = 1;       

  @(negedge clk); 
  tx_valid = 1;   

  repeat(18) @(negedge clk);  

  tx_valid = 0;
  SS_n = 1;       

end

endmodule 