

class slave_config extends uvm_object;

	`uvm_object_utils(slave_config)
	
	function new(string name = "slave_config");
		super.new(name);
	endfunction
	
	virtual apb_vip_if vif;
	uvm_active_passive_enum is_active;
	
endclass