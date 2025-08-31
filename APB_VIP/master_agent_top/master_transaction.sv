

class apb_vip_master_transaction extends uvm_sequence_item;

	`uvm_object_utils(apb_vip_master_transaction)
	
	function new(string name = "apb_vip_master_transaction");
		super.new(name);
	endfunction
	
	bit PRESETN;
	bit PSEL;
	bit PENABLE;
	rand bit PWRITE;
	rand bit [31:0] PADDR;
	rand bit [31:0] PWDATA;
	bit [31:0] PRDATA;
	bit PREADY;
	
	function void do_print(uvm_printer printer);
		super.do_print(printer);
		
		printer.print_field("PRESETN",this.PRESETN,$bits(PRESETN),UVM_DEC);
		printer.print_field("PSEL",this.PSEL,$bits(PSEL),UVM_DEC);
		printer.print_field("PENABLE",this.PENABLE,$bits(PENABLE),UVM_DEC);
		printer.print_field("PWRITE",this.PWRITE,$bits(PWRITE),UVM_DEC);
		printer.print_field("PADDR",this.PADDR,$bits(PADDR),UVM_HEX);
		printer.print_field("PWDATA",this.PWDATA,$bits(PWDATA),UVM_HEX);
		printer.print_field("PRDATA",this.PRDATA,$bits(PRDATA),UVM_HEX);
		printer.print_field("PREADY",this.PREADY,$bits(PREADY),UVM_DEC);			
		
	endfunction
	
endclass

