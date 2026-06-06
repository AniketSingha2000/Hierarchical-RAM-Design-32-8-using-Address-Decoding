module ram_32_8_tb;

reg clk, rst, we, oe;
reg [4:0] addr;

reg [7:0] data_temp;
wire [7:0] data;

reg cs1, cs2, cs3, cs4;


// Drive bus during write
assign data = (we) ? data_temp : 8'bz;


// RAM 1
ram_8_8 dut1 (
    .clk(clk),
    .rst(rst),
    .we(we),
    .oe(oe),
    .cs(cs1),
    .addr(addr[2:0]),
    .data(data)
);

// RAM 2
ram_8_8 dut2 (
    .clk(clk),
    .rst(rst),
    .we(we),
    .oe(oe),
    .cs(cs2),
    .addr(addr[2:0]),
    .data(data)
);

// RAM 3
ram_8_8 dut3 (
    .clk(clk),
    .rst(rst),
    .we(we),
    .oe(oe),
    .cs(cs3),
    .addr(addr[2:0]),
    .data(data)
);

// RAM 4
ram_8_8 dut4 (
    .clk(clk),
    .rst(rst),
    .we(we),
    .oe(oe),
    .cs(cs4),
    .addr(addr[2:0]),
    .data(data)
);


// Decoder for chip select
always @(*) begin

    cs1 = 0;
    cs2 = 0;
    cs3 = 0;
    cs4 = 0;

    case(addr[4:3])

        2'b00: cs1 = 1;
        2'b01: cs2 = 1;
        2'b10: cs3 = 1;
        2'b11: cs4 = 1;

    endcase
end


// Clock
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end


// Test
initial begin

    rst = 1;
    we = 0;
    oe = 0;
    addr = 0;
    data_temp = 0;

    #10 rst = 0;

    // WRITE to address 17
    #10;
    we = 1;
    addr = 5'b10001;
    data_temp = 8'hC3;

    #10;

    // READ
    we = 0;
    oe = 1;
    addr = 5'b10001;

    #20;

    $finish;
end


initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, ram_32_8_tb);
end

endmodule
