module mmu_top(

    input clk,
    input rst,

    input [31:0] virtual_addr,

    input access_read,
    input access_write,
    input access_exec,

    input privilege,

    output [31:0] physical_addr,

    output page_fault,
    output protection_fault,
    output execute_fault
);

wire [19:0] vpn;
wire [11:0] offset;

assign vpn    = virtual_addr[31:12];
assign offset = virtual_addr[11:0];

wire tlb_hit;
wire [19:0] tlb_ppn;

wire pV,pR,pW,pX,pU;

tlb TLB(

    .clk(clk),
    .rst(rst),

    .vpn(vpn),

    .hit(tlb_hit),
    .ppn(tlb_ppn),

    .pV(pV),
    .pR(pR),
    .pW(pW),
    .pX(pX),
    .pU(pU),

    .refill(1'b0)
);

assign physical_addr = {tlb_ppn,offset};

wire allow;

perm_check PERM(

    .priv(privilege),

    .acc_load(access_read),
    .acc_store(access_write),
    .acc_ifetch(access_exec),

    .pV(pV),
    .pR(pR),
    .pW(pW),
    .pX(pX),
    .pU(pU),

    .allow(allow),

    .pfault(protection_fault),
    .xfault(execute_fault)

);

assign page_fault = ~pV;

endmodule