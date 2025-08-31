

class apb_vip_master_driver extends uvm_driver#(apb_vip_master_transaction);

	`uvm_component_utils(apb_vip_master_driver)
	
	function new(string name = "apb_vip_master_driver",uvm_component parent);
		super.new(name,parent);
	endfunction
	
	virtual apb_vip_if.MASTER_DRV_MP vif;
	
	master_config config_h;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		if(!uvm_config_db#(master_config)::get(this,"","master_config",config_h))
			`uvm_fatal("MASTER DRIVER","CONFIG FAILED")
			
	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		this.vif = config_h.vif;
		
	endfunction
	
	task run_phase(uvm_phase phase);
	
		task_to_reset();
		forever
		begin
		
			seq_item_port.get_next_item(req);
			data_to_apb(req);
			seq_item_port.item_done();
			
		end
		
	endtask

	task task_to_reset();
	
		@(vif.master_drv_cb);
			vif.master_drv_cb.PRESETN <= 1;
		@(vif.master_drv_cb);
			vif.master_drv_cb.PRESETN <= 0;

	endtask
	
	task data_to_apb (apb_vip_master_transaction xtn);
	
		@(vif.master_drv_cb);
		
		vif.master_drv_cb.PSEL <= 1;
		vif.master_drv_cb.PWRITE <= xtn.PWRITE;
		vif.master_drv_cb.PADDR <= xtn.PADDR;
		vif.master_drv_cb.PWDATA <= xtn.PWDATA;
		vif.master_drv_cb.PENABLE <= 0;
		
		@(vif.master_drv_cb);
		
		vif.master_drv_cb.PENABLE <= 1;
		
		while(vif.master_drv_cb.PREADY !== 1)
			@(vif.master_drv_cb);
			
		vif.master_drv_cb.PSEL <= 0;
		vif.master_drv_cb.PWRITE <= 0;
		vif.master_drv_cb.PADDR <= 0;
		vif.master_drv_cb.PWDATA <= 0;
		vif.master_drv_cb.PENABLE <= 0;
		
	endtask
				
endclass
