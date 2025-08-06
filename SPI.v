module SPI (MOSI,SS_n,
MISO,rx_data,rx_valid,tx_data,tx_valid,clk,rstn);
localparam IDLE=0;
localparam READ_DATA=1;
localparam READ_ADD=2;
localparam CHK_CMD=3;
localparam WRITE=4;
input MOSI,SS_n;
input [7:0] tx_data;
input tx_valid,clk,rstn;
output reg [9:0]rx_data;
output reg rx_valid, MISO;
reg internal ;
reg [4:0]cs,ns;

//Next State 
always @(cs or SS_n or MOSI) begin 
case (cs)
IDLE:
if (SS_n)
ns=IDLE;
else 
ns=CHK_CMD;
CHK_CMD:
if (SS_n)
ns=IDLE;
else begin 
if (MOSI==1&&internal==0)
ns=READ_DATA;
else if (MOSI==1&&internal==1)
ns=READ_ADD;
else if (MOSI==0)
ns = WRITE;
end
WRITE:
if (SS_n)
ns=IDLE;
else 
ns=WRITE;
READ_ADD:
if (SS_n)
ns=IDLE;
else 
ns=READ_ADD;
READ_DATA:
if (SS_n)
ns=IDLE;
else 
ns=READ_DATA;
default : ns = IDLE;
endcase
end

//state memory 
always @(posedge clk) begin 
if (~rstn)
cs<=0;
else cs<=ns;  
end 


 //output 
 reg [4:0] counter;
 always @(posedge clk) begin 
if (~rstn) begin 
counter<=0;
MISO<=0;
rx_data<=0;
rx_valid<=0;
internal<=0;
end
if (cs!=IDLE&&cs!=CHK_CMD) begin 
if (cs==READ_ADD)
internal<=1;
else if (cs==READ_DATA)
internal<=0;
if (counter<9)
rx_data<={MOSI,rx_data[9:1]};
if (counter==9)
rx_valid<=1;
if (counter==11||counter==0)
rx_valid<=0;
if (tx_valid) begin 
case (counter)
11:MISO <= tx_data [0];
12:  MISO <= tx_data [1];
13: MISO <= tx_data [2];
14:MISO <= tx_data [3];
15:MISO <= tx_data [4];
16:MISO <= tx_data [5];
17:MISO <= tx_data [6];
18:MISO <= tx_data [7];
endcase
end
counter <=counter+1;
end
else counter<=0;

 end 
endmodule 