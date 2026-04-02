
 import uvm_pkg::*;
`include "uvm_macros.svh"

 //Include all files
 `include"design.sv"
 `include"interface.sv"
`include "transaction.sv"
`include "sequence.sv"
`include "sequencer.sv"
`include "driver.sv"
`include "monitor.sv"
`include "agent.sv"
`include "scoreboard.sv"
`include "env.sv"
`include "test.sv"



module tb;


 apb_if pif();

  apb_ram dut (.presetn(pif.presetn),
               .pclk(pif.pclk), 
               .psel(pif.psel), 
               .penable(pif.penable), 
               .pwrite(pif.pwrite), 
               .paddr(pif.paddr), 
               .pwdata(pif.pwdata), 
               .prdata(pif.prdata), 
               .pready(pif.pready), 
               .pslverr(pif.pslverr));

 initial begin
 pif.pclk <= 0;
 end
 always #10 pif.pclk <= ~pif.pclk;


 initial begin
   uvm_config_db#(virtual apb_if)::set(null, "*", "intf", pif);
   run_test("apb_test");
 end


 initial begin
 $dumpfile("dump.vcd");
 $dumpvars;
 end

endmodule
