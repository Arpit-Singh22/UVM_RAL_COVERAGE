class temp_reg extends uvm_reg;
	`uvm_object_utils(temp_reg)
	
	rand uvm_reg_field temp;
        
    covergroup temp_cov;
        coverpoint temp.value[7:0] {
            bins lower = {[0:50]};
            bins mid   = {[51:150]};
            bins upper = {[151:255]};
        }
    endgroup
	
	function void build;  
	    temp = uvm_reg_field::type_id::create("temp");   
	    // Configure
	    temp.configure(  .parent(this), 
			     .size(8), 
			     .lsb_pos(0), 
			     .access("RW"),  
			     .volatile(0), 
			     .reset(0), 
			     .has_reset(1), 
			     .is_rand(1), 
			     .individually_accessible(1));
	endfunction

	function new(string name="temp_reg");
        super.new(name, 8, UVM_CVR_FIELD_VALS);
        if(has_coverage(UVM_CVR_FIELD_VALS))
            temp_cov = new();
    endfunction

    function void sample(uvm_reg_data_t data,
                         uvm_reg_data_t byte_en,
                         bit is_read,
                         uvm_reg_map map
                         );
        temp_cov.sample();
    endfunction
endclass
