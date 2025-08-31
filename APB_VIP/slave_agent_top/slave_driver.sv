

class apb_vip_slave_driver extends uvm_driver#(apb_vip_slave_transaction);

	`uvm_component_utils(apb_vip_slave_driver)
	
	function new(string name = "apb_vip_slave_driver",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	virtual apb_vip_if.SLAVE_DRV_MP vif;
	
	slave_config config_h;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db#(slave_config)::get(this,"","slave_config",config_h))
			`uvm_fatal("SLAVE DRIVER","CONFIG FAILED")
			
	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		this.vif = config_h.vif;
		
	endfunction
	
	task run_phase(uvm_phase phase);
	
		forever
		begin
			
			seq_item_port.get_next_item(req);
			data_to_apb(req);
			seq_item_port.item_done();
			
		end 
		
	endtask
		
	task data_to_apb (apb_vip_slave_transaction xtn);
	
		@(vif.slave_drv_cb);
		
		while(vif.slave_drv_cb.PSEL !== 1)
			@(vif.slave_drv_cb);
		
		while(vif.slave_drv_cb.PENABLE !== 1)
			@(vif.slave_drv_cb);
			
		req.PADDR = vif.slave_drv_cb.PADDR;
		
		if(vif.slave_drv_cb.PWRITE == 0 && req.PADDR == vif.slave_drv_cb.PADDR)
		begin
			vif.slave_drv_cb.PRDATA <= xtn.PRDATA;
		end
		
		vif.slave_drv_cb.PREADY <= 1;
		
		@(vif.slave_drv_cb);
		
		vif.slave_drv_cb.PREADY <= 0;
		vif.slave_drv_cb.PRDATA <= 0;
		
	endtask
	
endclass
