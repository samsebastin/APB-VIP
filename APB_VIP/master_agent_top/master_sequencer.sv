

class apb_vip_master_sequencer extends uvm_sequencer#(apb_vip_master_transaction);

	`uvm_component_utils(apb_vip_master_sequencer)
	
	function new(string name = "apb_vip_master_sequencer",uvm_component parent);
		super.new(name,parent);
	endfunction
	
endclass

