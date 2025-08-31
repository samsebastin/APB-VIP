

class apb_vip_slave_monitor extends uvm_monitor;

	`uvm_component_utils(apb_vip_slave_monitor)
	
	function new(string name = "apb_vip_slave_monitor",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	virtual apb_vip_if.SLAVE_MON_MP vif;
	apb_vip_slave_transaction slave_xtn;
	
	uvm_analysis_port#(apb_vip_slave_transaction) slave_mon_to_sb;
	
	slave_config config_h;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db#(slave_config)::get(this,"","slave_config",config_h))
			`uvm_fatal("SLAVE MONITOR","CONFIG FAILED")
			
		slave_mon_to_sb = new("slave_mon_to_sb",this);
			
	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		this.vif = config_h.vif;
		
	endfunction

	task run_phase(uvm_phase phase);
	
		forever
		begin
			slave_xtn = apb_vip_slave_transaction::type_id::create("slave_xtn");
			data_from_apb();
			slave_mon_to_sb.write(slave_xtn);
		end
		
	endtask
	
	task data_from_apb();
	
		@(vif.slave_mon_cb);
		
		while(vif.slave_mon_cb.PSEL !== 1)
			@(vif.slave_mon_cb);
				
		slave_xtn.PSEL = vif.slave_mon_cb.PSEL;
		slave_xtn.PWRITE = vif.slave_mon_cb.PWRITE;
		slave_xtn.PADDR = vif.slave_mon_cb.PADDR;						

		while(vif.slave_mon_cb.PREADY !== 1)
			@(vif.slave_mon_cb);
			
		if(slave_xtn.PWRITE == 1 && slave_xtn.PADDR == vif.slave_mon_cb.PADDR)
		begin
			slave_xtn.PWDATA = vif.slave_mon_cb.PWDATA;
		end
		
		if(slave_xtn.PWRITE == 0 && slave_xtn.PADDR == vif.slave_mon_cb.PADDR)
		begin
			slave_xtn.PRDATA = vif.slave_mon_cb.PRDATA;
		end
		
	endtask
	
endclass
