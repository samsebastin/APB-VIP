

class apb_vip_master_agent_top extends uvm_env;

	`uvm_component_utils(apb_vip_master_agent_top)
	
	function new(string name = "apb_vip_master_agent_top",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	apb_vip_master_agent apb_vip_master_agt[];
	
	env_config config_h;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db#(env_config)::get(this,"","env_config",config_h))
			`uvm_fatal("MASTER AGENT TOP","CONFIG FAILED")
			
		apb_vip_master_agt = new[config_h.no_of_master_agents];
		
		foreach(apb_vip_master_agt[i])
		begin
			apb_vip_master_agt[i] = apb_vip_master_agent::type_id::create($sformatf("apb_vip_master_agt[%0d]",i),this);
		end
		
	endfunction
	
endclass

