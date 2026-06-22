`timescale 1ns/1ps

module mmu_tb;

reg clk;
reg rst;

reg [31:0] virtual_addr;

reg access_read;
reg access_write;
reg access_exec;

reg privilege;

wire [31:0] physical_addr;

wire page_fault;
wire protection_fault;
wire execute_fault;

mmu_top DUT(

    .clk(clk),
    .rst(rst),

    .virtual_addr(virtual_addr),

    .access_read(access_read),
    .access_write(access_write),
    .access_exec(access_exec),

    .privilege(privilege),

    .physical_addr(physical_addr),

    .page_fault(page_fault),
    .protection_fault(protection_fault),
    .execute_fault(execute_fault)
);

always #5 clk=~clk;

initial begin

    clk=0;
    rst=1;

    #20;
    rst=0;

    privilege=0;

    access_read=1;
    access_write=0;
    access_exec=0;

    virtual_addr=32'h00012000;

    #50;

    virtual_addr=32'h00034000;
    access_exec=1;

    #50;
    #50;

    virtual_addr = 32'h00055000;
    access_read  = 1;
    access_write = 0;
    access_exec  = 0;

    #50;

    $finish;

end

initial begin

    $dumpfile("mmu.vcd");
    $dumpvars(0,mmu_tb);

end

endmodule