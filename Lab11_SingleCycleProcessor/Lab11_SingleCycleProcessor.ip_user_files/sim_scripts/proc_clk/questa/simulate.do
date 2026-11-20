onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib proc_clk_opt

do {wave.do}

view wave
view structure
view signals

do {proc_clk.udo}

run -all

quit -force
