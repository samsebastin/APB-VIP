

class apb_vip_environment extends uvm_env;

	`uvm_component_utils(apb_vip_environment)
	
	function new(string name = "apb_vip_environment",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	apb_vip_master_agent_top apb_vip_master_agt_top;
	apb_vip_slave_agent_top apb_vip_slave_agt_top;
	apb_vip_scoreboard apb_vip_sb;
	
	env_config config_h;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db#(env_config)::get(this,"","env_config",config_h))
			`uvm_fatal("ENVIRONMENT","CONFIG FAILED")
			
		apb_vip_master_agt_top = apb_vip_master_agent_top::type_id::create("apb_vip_master_agt_top",this);
		apb_vip_slave_agt_top = apb_vip_slave_agent_top::type_id::create("apb_vip_slave_agt_top",this);
		
		if(config_h.has_sb == 1)
		begin
			apb_vip_sb = apb_vip_scoreboard::type_id::create("apb_vip_sb",this);
		end
		
	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		foreach(config_h.master_cfg[i])
		begin
			apb_vip_master_agt_top.apb_vip_master_agt[i].apb_vip_master_mon.master_mon_to_sb.connect(apb_vip_sb.master_mon_to_sb.analysis_export);
		end
		
		foreach(config_h.slave_cfg[i])
		begin
			apb_vip_slave_agt_top.apb_vip_slave_agt[i].apb_vip_slave_mon.slave_mon_to_sb.connect(apb_vip_sb.slave_mon_to_sb.analysis_export);
		end
		
	endfunction
	
endclass

