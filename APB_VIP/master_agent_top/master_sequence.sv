

class apb_vip_master_base_sequence extends uvm_sequence#(apb_vip_master_transaction);

	`uvm_object_utils(apb_vip_master_base_sequence)
	
	function new(string name = "apb_vip_master_base_sequence");
		super.new(name);
	endfunction
	
endclass

//####################      MASTER WRITE SEQUENCE       ########################//

class apb_vip_master_write_sequence extends apb_vip_master_base_sequence;

	`uvm_object_utils(apb_vip_master_write_sequence)
	
	function new(string name = "apb_vip_master_write_sequence");
		super.new(name);
	endfunction
	
	env_config config_h;
	
	task body();
	
		if(!uvm_config_db#(env_config)::get(null,get_full_name(),"env_config",config_h))
			`uvm_fatal("MASTER SEQUENCE","CONFIG FAILED")
			
		repeat(config_h.no_of_transaction)
		begin
			req = apb_vip_master_transaction::type_id::create("req");
			start_item(req);
			assert(req.randomize() with { PWRITE == 1 ; } );
			finish_item(req);
		end
		
	endtask
	
endclass

//####################      MASTER READ SEQUENCE       ########################//

class apb_vip_master_read_sequence extends apb_vip_master_base_sequence;

	`uvm_object_utils(apb_vip_master_read_sequence)
	
	function new(string name = "apb_vip_master_read_sequence");
		super.new(name);
	endfunction
	
	env_config config_h;
	
	task body();
	
		if(!uvm_config_db#(env_config)::get(null,get_full_name(),"env_config",config_h))
			`uvm_fatal("MASTER SEQUENCE","CONFIG FAILED")
			
		repeat(config_h.no_of_transaction)
		begin
			req = apb_vip_master_transaction::type_id::create("req");
			start_item(req);
			assert(req.randomize() with { PWRITE == 0 ; } );
			finish_item(req);
		end
		
	endtask
	
endclass

//##############################################################################//