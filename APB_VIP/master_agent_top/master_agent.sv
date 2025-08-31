

class apb_vip_master_agent extends uvm_agent;

	`uvm_component_utils(apb_vip_master_agent)
	
	function new(string name = "apb_vip_master_agent",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	apb_vip_master_monitor apb_vip_master_mon;
	apb_vip_master_driver apb_vip_master_drv;
	apb_vip_master_sequencer apb_vip_master_seqr;
	
	master_config config_h;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db#(master_config)::get(this,"","master_config",config_h))
			`uvm_fatal("MASTER AGENT","CONFIG FAILED")
			
		apb_vip_master_mon = apb_vip_master_monitor::type_id::create("apb_vip_master_mon",this);
		
		if(config_h.is_active == UVM_ACTIVE)
		begin
			apb_vip_master_drv = apb_vip_master_driver::type_id::create("apb_vip_master_drv",this);
			apb_vip_master_seqr = apb_vip_master_sequencer::type_id::create("apb_vip_master_seqr",this);
		end
		
	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		if(config_h.is_active == UVM_ACTIVE)
		begin
			apb_vip_master_drv.seq_item_port.connect(apb_vip_master_seqr.seq_item_export);
		end
		
	endfunction
	
endclass

