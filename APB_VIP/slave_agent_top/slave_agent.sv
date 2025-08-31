

class apb_vip_slave_agent extends uvm_agent;

	`uvm_component_utils(apb_vip_slave_agent)
	
	function new(string name = "apb_vip_slave_agent",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	apb_vip_slave_monitor apb_vip_slave_mon;
	apb_vip_slave_driver apb_vip_slave_drv;
	apb_vip_slave_sequencer apb_vip_slave_seqr;
	
	slave_config config_h;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db#(slave_config)::get(this,"","slave_config",config_h))
			`uvm_fatal("SLAVE AGENT","CONFIG FAILED")
			
		apb_vip_slave_mon = apb_vip_slave_monitor::type_id::create("apb_vip_slave_mon",this);
		
		if(config_h.is_active == UVM_ACTIVE)
		begin
			apb_vip_slave_drv = apb_vip_slave_driver::type_id::create("apb_vip_slave_drv",this);
			apb_vip_slave_seqr = apb_vip_slave_sequencer::type_id::create("apb_vip_slave_seqr",this);
		end
		
	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		if(config_h.is_active == UVM_ACTIVE)
		begin
			apb_vip_slave_drv.seq_item_port.connect(apb_vip_slave_seqr.seq_item_export);
		end
		
	endfunction
	
endclass

