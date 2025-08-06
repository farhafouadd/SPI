vlib work
vlog SPI.v RAM.v RAM_tb.v SPI_tb.v SPI_RAM.v 
vsim -voptargs=+acc work.SPI_tb
add wave *
run -all
#quit -sim