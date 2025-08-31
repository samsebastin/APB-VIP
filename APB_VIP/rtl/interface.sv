

interface apb_vip_if(input bit PCLK);

	bit PRESETN;
	bit PSEL;
	bit PENABLE;
	bit PWRITE;
	bit [31:0] PADDR;
	bit [31:0] PWDATA;
	bit [31:0] PRDATA;
	bit PREADY;
	
	clocking master_drv_cb @(posedge PCLK);
	
		default input #1 output #1;
		
		output PRESETN;
		output PSEL;
		output PENABLE;
		output PWRITE;
		output PADDR;
		output PWDATA;
		input PREADY;
		
	endclocking
	
	clocking master_mon_cb @(posedge PCLK);
	
		default input #1 output #1;

		input PRESETN;
		input PSEL;
		input PENABLE;
		input PWRITE;
		input PADDR;
		input PWDATA;
		input PRDATA;
		input PREADY;
		
	endclocking
	
	clocking slave_drv_cb @(posedge PCLK);
	
		default input #1 output #1;

		input PSEL;
		input PENABLE;
		input PWRITE;
		input PADDR;
		output PRDATA;
		output PREADY;
		
	endclocking
	
	clocking slave_mon_cb @(posedge PCLK);
	
		default input #1 output #1;

		input PSEL;
		input PENABLE;
		input PWRITE;
		input PADDR;
		input PWDATA;
		input PRDATA;
		input PREADY;
		
	endclocking
	
	modport MASTER_DRV_MP (clocking master_drv_cb);
	modport MASTER_MON_MP (clocking master_mon_cb);
	modport SLAVE_DRV_MP (clocking slave_drv_cb);
	modport SLAVE_MON_MP (clocking slave_mon_cb);
	
endinterface
