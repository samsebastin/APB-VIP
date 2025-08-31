

class apb_vip_base_test extends uvm_test;

	`uvm_component_utils(apb_vip_base_test)
	
	function new(string name = "apb_vip_base_test",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	int no_of_master_agents = 1;
	int no_of_slave_agents = 1;
	int no_of_transaction = 5;
	bit has_sb = 1;
	
	master_config master_cfg[];
	slave_config slave_cfg[];
	
	env_config env_cfg;
	
	apb_vip_environment apb_vip_env;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		env_cfg = env_config::type_id::create("env_cfg");
		
		env_cfg.no_of_master_agents = no_of_master_agents;
		env_cfg.no_of_slave_agents = no_of_slave_agents;
		env_cfg.no_of_transaction = no_of_transaction;
		env_cfg.has_sb = has_sb;
		
		master_cfg = new[no_of_master_agents];
		slave_cfg = new[no_of_slave_agents];
		
		env_cfg.master_cfg = new[no_of_master_agents];
		env_cfg.slave_cfg = new[no_of_slave_agents];
		
		foreach(master_cfg[i])
		begin
		
			master_cfg[i] = master_config::type_id::create($sformatf("master_cfg[%0d]",i));
			env_cfg.master_cfg[i] = master_cfg[i];
			
			if(!uvm_config_db#(virtual apb_vip_if)::get(this,"","apb_vip_if",master_cfg[i].vif))
				`uvm_fatal("TEST","INTERFACE CONFIG FAILED")
			
			if(i==0)
			begin
				master_cfg[i].is_active = UVM_ACTIVE;
				uvm_config_db#(master_config)::set(this,$sformatf("*apb_vip_master_agt[%0d]*",i),"master_config",master_cfg[i]);
			end
			
			else
			begin
				master_cfg[i].is_active = UVM_PASSIVE;
				uvm_config_db#(master_config)::set(this,$sformatf("*apb_vip_master_agt[%0d]*",i),"master_config",master_cfg[i]);
			end
			
		end
		
		foreach(slave_cfg[i])
		begin
		
			slave_cfg[i] = slave_config::type_id::create($sformatf("slave_cfg[%0d]",i));
			env_cfg.slave_cfg[i] = slave_cfg[i];
			
			if(!uvm_config_db#(virtual apb_vip_if)::get(this,"","apb_vip_if",slave_cfg[i].vif))
				`uvm_fatal("TEST","INTERFACE CONFIG FAILED")
			
			if(i==0)
			begin
				slave_cfg[i].is_active = UVM_ACTIVE;
				uvm_config_db#(slave_config)::set(this,$sformatf("*apb_vip_slave_agt[%0d]*",i),"slave_config",slave_cfg[i]);
			end
			
			else
			begin
				slave_cfg[i].is_active = UVM_PASSIVE;
				uvm_config_db#(slave_config)::set(this,$sformatf("*apb_vip_slave_agt[%0d]*",i),"slave_config",slave_cfg[i]);
			end
			
		end
		
		uvm_config_db#(env_config)::set(this,"*","env_config",env_cfg);
		apb_vip_env = apb_vip_environment::type_id::create("apb_vip_env",this);
		
	endfunction
	
	function void end_of_elaboration_phase(uvm_phase phase);
		super.end_of_elaboration_phase(phase);
		uvm_top.print_topology();
	endfunction
	
endclass

//##########       MASTER WRITE AND SLAVE READ TEST CASE       ##########//

class apb_vip_master_write_slave_ack_test_case extends apb_vip_base_test;

	`uvm_component_utils(apb_vip_master_write_slave_ack_test_case)
	
	function new(string name = "apb_vip_master_write_slave_ack_test_case",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	apb_vip_master_write_sequence master_write_seq;
	apb_vip_slave_sequence slave_seq;

	task run_phase(uvm_phase phase);
	
		master_write_seq = apb_vip_master_write_sequence::type_id::create("master_write_seq");
		slave_seq = apb_vip_slave_sequence::type_id::create("slave_seq");		
		
		phase.raise_objection(this);

			fork
				master_write_seq.start(apb_vip_env.apb_vip_master_agt_top.apb_vip_master_agt[0].apb_vip_master_seqr);
				slave_seq.start(apb_vip_env.apb_vip_slave_agt_top.apb_vip_slave_agt[0].apb_vip_slave_seqr);
			join				
		
		phase.drop_objection(this);
		
	endtask
	
endclass

//##########       SLAVE WRITE AND MASTER READ TEST CASE       ##########//
		
class apb_vip_master_read_slave_response_test_case extends apb_vip_base_test;

	`uvm_component_utils(apb_vip_master_read_slave_response_test_case)
	
	function new(string name = "apb_vip_master_read_slave_response_test_case",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	apb_vip_master_read_sequence master_read_seq;
	apb_vip_slave_sequence slave_seq;	

	task run_phase(uvm_phase phase);
	
		master_read_seq = apb_vip_master_read_sequence::type_id::create("master_read_seq");
		slave_seq = apb_vip_slave_sequence::type_id::create("slave_seq");				
		
		phase.raise_objection(this);
	
			fork
				master_read_seq.start(apb_vip_env.apb_vip_master_agt_top.apb_vip_master_agt[0].apb_vip_master_seqr);
				slave_seq.start(apb_vip_env.apb_vip_slave_agt_top.apb_vip_slave_agt[0].apb_vip_slave_seqr);				
			join

		phase.drop_objection(this);
		
	endtask
	
endclass
		
//#########################################################################//
