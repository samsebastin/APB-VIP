

class apb_vip_master_monitor extends uvm_monitor;

	`uvm_component_utils(apb_vip_master_monitor)
	
	function new(string name = "apb_vip_master_monitor",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	virtual apb_vip_if.MASTER_MON_MP vif;
	apb_vip_master_transaction master_xtn;
	
	uvm_analysis_port#(apb_vip_master_transaction) master_mon_to_sb;
	
	master_config config_h;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db#(master_config)::get(this,"","master_config",config_h))
			`uvm_fatal("MASTER MONITOR","CONFIG FAILED")
			
		master_mon_to_sb = new("master_mon_to_sb",this);
			
	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		this.vif = config_h.vif;
		
	endfunction
	
	task run_phase(uvm_phase phase);
	
		forever
		begin
			master_xtn = apb_vip_master_transaction::type_id::create("master_xtn");
			data_from_master();
			master_mon_to_sb.write(master_xtn);
		end
		
	endtask
	
	task data_from_master();
	
		@(vif.master_mon_cb);
					
		while(vif.master_mon_cb.PSEL !== 1)
			@(vif.master_mon_cb);
		
		master_xtn.PRESETN = vif.master_mon_cb.PRESETN;		
		master_xtn.PSEL = vif.master_mon_cb.PSEL;
		master_xtn.PWRITE = vif.master_mon_cb.PWRITE;
		master_xtn.PADDR = vif.master_mon_cb.PADDR;
			
		while(vif.master_mon_cb.PREADY !== 1)
			@(vif.master_mon_cb);
		
		if(master_xtn.PWRITE == 1 && master_xtn.PADDR == vif.master_mon_cb.PADDR)
		begin
			master_xtn.PWDATA = vif.master_mon_cb.PWDATA;
		end
		
		if(master_xtn.PWRITE == 0 && master_xtn.PADDR == vif.master_mon_cb.PADDR)
		begin
			master_xtn.PRDATA = vif.master_mon_cb.PRDATA;
		end
		
	endtask
	
endclass
