module pipeline_register #(
    parameter int DATA_WIDTH = 32
) (
    input  logic                    clk,
    input  logic                    rst_n,
    
    input  logic                    in_valid,
    output logic                    in_ready,
    input  logic [DATA_WIDTH-1:0]   in_data,
    
    output logic                    out_valid,
    input  logic                    out_ready,
    output logic [DATA_WIDTH-1:0]   out_data
);
    logic [DATA_WIDTH-1:0] data_reg;
    logic                  valid_reg; // valid_reg = 1'b0 data_reg accepts data or empty , valid_reg = 1'b1 data_reg holds data 
    
    assign in_ready  = !valid_reg || out_ready; // here in_ready is enabled when register is empty or when transferring to output
    assign out_valid = valid_reg; // when data is stored, valid is asserted
    assign out_data  = data_reg; 
    
  always_ff @(posedge clk or negedge rst_n) 
    begin
        if (!rst_n) begin
            valid_reg <= 1'b0;  
            data_reg  <= '0;
        end else begin
            if (in_valid && in_ready) begin
                data_reg  <= in_data;
                valid_reg <= 1'b1; // since we are storing data we are making valid_reg as 1 
            end else if (out_ready) begin
                valid_reg <= 1'b0; // since we are transfering to output we are making valid_reg as 0
            end
        end
    end
endmodule
