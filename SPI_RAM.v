module SPI_RAM (MOSI,SS_n, MISO,clk,rst_n);
 wire tx_valid, rx_valid;
    wire [9:0]rx_data;
    wire [7:0]tx_data;
input MOSI,SS_n;
output MISO; 
input clk,rst_n;

RAM #(256,8) v1 (.din(rx_data),
	.clk(clk),
	.rst_n(rst_n),
	.rx_valid(rx_valid),
	.dout(tx_data),
	.tx_valid(tx_valid));

SPI  v2 (.MOSI(MOSI),
	.SS_n(SS_n),
.MISO(MISO),
.rx_data(rx_data),
.rx_valid(rx_valid),
.tx_data(tx_data),
.tx_valid(tx_valid),
.clk(clk),
.rstn(rst_n));


endmodule 