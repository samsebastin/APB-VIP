

class apb_vip_scoreboard extends uvm_scoreboard;

	`uvm_component_utils(apb_vip_scoreboard)
	
	uvm_tlm_analysis_fifo#(apb_vip_master_transaction) master_mon_to_sb;
	uvm_tlm_analysis_fifo#(apb_vip_slave_transaction) slave_mon_to_sb;

	apb_vip_master_transaction master_xtn;
	apb_vip_slave_transaction slave_xtn;
	
	covergroup apb_vip_cg();
	
		option.per_instance = 1;
		
		PWRITE : coverpoint master_xtn.PWRITE;
		
		PADDR : coverpoint master_xtn.PADDR {
												bins bin0  = {[32'h0000_0000 : 32'h1555_5554]}; 
												bins bin1  = {[32'h1555_5555 : 32'h2AAA_AAAA]}; 
												bins bin2  = {[32'h2AAA_AAAB : 32'h3FFF_FFFF]}; 
												bins bin3  = {[32'h4000_0000 : 32'h5555_5554]};
												bins bin4  = {[32'h5555_5555 : 32'h6AAA_AAAA]};
												bins bin5  = {[32'h6AAA_AAAB : 32'h7FFF_FFFF]};
												bins bin6  = {[32'h8000_0000 : 32'h9555_5554]};
												bins bin7  = {[32'h9555_5555 : 32'hAAAA_AAAA]};
												bins bin8  = {[32'hAAAA_AAAB : 32'hBFFF_FFFF]};
												bins bin9  = {[32'hC000_0000 : 32'hD555_5554]};
												bins bin10 = {[32'hD555_5555 : 32'hEAAA_AAAA]};
												bins bin11 = {[32'hEAAA_AAAB : 32'hFFFF_FFFF]};
											}
											
		PWDATA : coverpoint master_xtn.PWDATA 	{
													bins bin0  = {[32'h0000_0000 : 32'h1555_5554]}; 
													bins bin1  = {[32'h1555_5555 : 32'h2AAA_AAAA]}; 
													bins bin2  = {[32'h2AAA_AAAB : 32'h3FFF_FFFF]}; 
													bins bin3  = {[32'h4000_0000 : 32'h5555_5554]};
													bins bin4  = {[32'h5555_5555 : 32'h6AAA_AAAA]};
													bins bin5  = {[32'h6AAA_AAAB : 32'h7FFF_FFFF]};
													bins bin6  = {[32'h8000_0000 : 32'h9555_5554]};
													bins bin7  = {[32'h9555_5555 : 32'hAAAA_AAAA]};
													bins bin8  = {[32'hAAAA_AAAB : 32'hBFFF_FFFF]};
													bins bin9  = {[32'hC000_0000 : 32'hD555_5554]};
													bins bin10 = {[32'hD555_5555 : 32'hEAAA_AAAA]};
													bins bin11 = {[32'hEAAA_AAAB : 32'hFFFF_FFFF]};
												}
		
		PRDATA : coverpoint slave_xtn.PRDATA 	{
													bins bin0  = {[32'h0000_0000 : 32'h1555_5554]}; 
													bins bin1  = {[32'h1555_5555 : 32'h2AAA_AAAA]}; 
													bins bin2  = {[32'h2AAA_AAAB : 32'h3FFF_FFFF]}; 
													bins bin3  = {[32'h4000_0000 : 32'h5555_5554]};
													bins bin4  = {[32'h5555_5555 : 32'h6AAA_AAAA]};
													bins bin5  = {[32'h6AAA_AAAB : 32'h7FFF_FFFF]};
													bins bin6  = {[32'h8000_0000 : 32'h9555_5554]};
													bins bin7  = {[32'h9555_5555 : 32'hAAAA_AAAA]};
													bins bin8  = {[32'hAAAA_AAAB : 32'hBFFF_FFFF]};
													bins bin9  = {[32'hC000_0000 : 32'hD555_5554]};
													bins bin10 = {[32'hD555_5555 : 32'hEAAA_AAAA]};
													bins bin11 = {[32'hEAAA_AAAB : 32'hFFFF_FFFF]};
												}

	endgroup
	
	function new(string name = "apb_vip_scoreboard",uvm_component parent);
		super.new(name,parent);
		apb_vip_cg = new();
	endfunction
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		master_mon_to_sb = new("master_mon_to_sb",this);
		slave_mon_to_sb =  new("slave_mon_to_sb",this);
		
	endfunction
	
	task run_phase(uvm_phase phase);
	
		forever
		begin
			master_mon_to_sb.get(master_xtn);
			slave_mon_to_sb.get(slave_xtn);
			apb_vip_cg.sample();
			`uvm_info("SCOREBOARD","DATA FROM MASTER MONITOR",UVM_NONE)
			master_xtn.print();
			`uvm_info("SCOREBOARD","DATA FROM SLAVE MONITOR",UVM_NONE)
			slave_xtn.print();
			task_to_check();
		end
		
	endtask
	
	task task_to_check();
	
		$display("");
		$display("MASTER PWDATA = %0h         SLAVE PWDATA = %0h",master_xtn.PWDATA,slave_xtn.PWDATA);
		$display("MASTER PRDATA = %0h         SLAVE PRDATA = %0h",master_xtn.PRDATA,slave_xtn.PRDATA);
		$display("");
		
		if(master_xtn.PWRITE == 1)
		begin
			if(master_xtn.PWDATA == slave_xtn.PWDATA)
			begin
				$display("#########################################################");
				$display("");
				$display("      MASTER WRITE AND SLAVE ACK TEST CASE PASSED      ");
				$display("");
				$display("#########################################################");
			end
			else
			begin
				$display("#########################################################");
				$display("");
				$display("      MASTER WRITE AND SLAVE ACK TEST CASE FAILED      ");
				$display("");
				$display("#########################################################");
			end
		end
		
		else 
		begin
			if(slave_xtn.PRDATA == master_xtn.PRDATA)
			begin
				$display("#########################################################");
				$display("");
				$display("    MASTER READ AND SLAVE RESPONSE TEST CASE PASSED    ");
				$display("");
				$display("#########################################################");
			end
			else
			begin
				$display("#########################################################");
				$display("");
				$display("    MASTER READ AND SLAVE RESPONSE TEST CASE FAILED    ");
				$display("");
				$display("#########################################################");
			end
		end
		
	endtask
	
endclass
