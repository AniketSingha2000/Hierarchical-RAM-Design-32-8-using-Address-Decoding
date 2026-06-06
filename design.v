module ram_8_8 (
    input clk,
    input rst,
    input we,
    input oe,
    input cs,
    input [4:0] addr,
    inout [7:0] data
);

integer i;

// 8x8 RAM
reg [7:0] mem [7:0];

// Temporary output register
reg [7:0] temp_data;

// Sequential logic
always @(posedge clk) begin

    if(rst) begin
        for(i = 0; i < 8; i = i + 1)
            mem[i] <= 8'b00000000;
    end

    // Write operation
    else if(we && cs) begin
        mem[addr] <= data;
    end

    // Read operation
    else if(!we && cs) begin
        temp_data <= mem[addr];
    end
end

// Tri-state buffer for read
assign data = (oe && !we && cs) ? temp_data : 8'bz;

endmodule
