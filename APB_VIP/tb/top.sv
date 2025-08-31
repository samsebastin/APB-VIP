

module top;

	import uvm_pkg::*;
	
	import apb_vip_pkg::*;
	
	bit PCLK;
	
	apb_vip_if intf(PCLK);

initial
begin
	forever #5 PCLK = ~PCLK;
end

initial
begin

	`ifdef Questa
    $fsdbDumpvars(0, top);
    `endif

	uvm_config_db#(virtual apb_vip_if)::set(null,"*","apb_vip_if",intf);
	run_test();

end

	//assertions

	property to_reset;
		@(posedge PCLK) 
		$rose(intf.PRESETN) |-> (!intf.PSEL && !intf.PWRITE && !intf.PENABLE);
	endproperty

	property set_up_state;
		@(posedge PCLK) disable iff (intf.PRESETN)
		$rose(intf.PSEL && intf.PWRITE) |-> (!intf.PENABLE);
	endproperty

	property access_state;
		@(posedge PCLK) disable iff (intf.PRESETN)
		(intf.PSEL && intf.PWRITE && !intf.PENABLE) |=> (intf.PENABLE);
	endproperty

	property for_pready_1;
		@(posedge PCLK) disable iff (intf.PRESETN)
		$rose(intf.PENABLE) |=> intf.PREADY;
	endproperty

	property for_pready_2;
		@(posedge PCLK) disable iff (intf.PRESETN)
		(!intf.PENABLE) |-> (!intf.PREADY);
	endproperty	
	
	property illegal_enable_without_psel;
		@(posedge PCLK) disable iff (intf.PRESETN)
		!(intf.PENABLE && !intf.PSEL); 
	endproperty

	assertion_to_reset  :	assert property (to_reset)
					$info("assertion to_reset passed");
				else
					$error("assertion to_reset failed");

	assertion_for_set_up_state  :	assert property (set_up_state)
						$info("assertion set_up_state passed");
					else
						$error("assertion set_up_state failed");

	assertion_for_access_state  :	assert property (access_state)
						$info("assertion access_state passed");
					else
						$error("assertion access_state failed");

	assertion_for_pready_1  :	assert property (for_pready_1)
					$info("assertion for_pready_1 passed");
				else
					$error("assertion for_pready_1 failed");

	assertion_for_pready_2  :	assert property (for_pready_2)
					$info("assertion for_pready_2 passed");
				else
					$error("assertion for_pready_2 failed");
				
	assertion_illegal_enable_without_psel  :  assert property (illegal_enable_without_psel)
					$info("assertion illegal_enable_without_psel passed");
				else
					$error("assertion illegal_enable_without_psel failed");
	
endmodule
