module tlb #(
    parameter VPN_WIDTH = 20,
    parameter PPN_WIDTH = 20,
    parameter ENTRIES   = 16
)
(
    input clk,
    input rst,

    input [VPN_WIDTH-1:0] vpn,

    output reg hit,
    output reg [PPN_WIDTH-1:0] ppn,

    output reg pV,
    output reg pR,
    output reg pW,
    output reg pX,
    output reg pU,

    input refill,
    input [VPN_WIDTH-1:0] refill_vpn,
    input [PPN_WIDTH-1:0] refill_ppn,

    input refill_V,
    input refill_R,
    input refill_W,
    input refill_X,
    input refill_U
);

integer i;

reg [VPN_WIDTH-1:0] vpn_mem [0:ENTRIES-1];
reg [PPN_WIDTH-1:0] ppn_mem [0:ENTRIES-1];

reg valid_mem [0:ENTRIES-1];
reg read_mem  [0:ENTRIES-1];
reg write_mem [0:ENTRIES-1];
reg exec_mem  [0:ENTRIES-1];
reg user_mem  [0:ENTRIES-1];


// Lookup Logic
always @(*) begin

    hit = 0;
    ppn = 0;

    pV = 0;
    pR = 0;
    pW = 0;
    pX = 0;
    pU = 0;

    for(i=0;i<ENTRIES;i=i+1)
    begin
        if(valid_mem[i] && (vpn_mem[i] == vpn))
        begin
            hit = 1;
            ppn = ppn_mem[i];

            pV = valid_mem[i];
            pR = read_mem[i];
            pW = write_mem[i];
            pX = exec_mem[i];
            pU = user_mem[i];
        end
    end

end


// Reset + Refill Logic
always @(posedge clk)
begin

    if(rst)
    begin

        for(i=0;i<ENTRIES;i=i+1)
        begin
            valid_mem[i] <= 0;
        end

        // Entry 0
        vpn_mem[0] <= 20'h00012;
        ppn_mem[0] <= 20'h000A2;

        valid_mem[0] <= 1;
        read_mem[0]  <= 1;
        write_mem[0] <= 1;
        exec_mem[0]  <= 1;
        user_mem[0]  <= 1;

        // Entry 1
        vpn_mem[1] <= 20'h00034;
        ppn_mem[1] <= 20'h00222;

        valid_mem[1] <= 1;
        read_mem[1]  <= 1;
        write_mem[1] <= 1;
        exec_mem[1]  <= 0;   // Execute disabled
        user_mem[1]  <= 1;

    end

    else if(refill)
    begin

        vpn_mem[0] <= refill_vpn;
        ppn_mem[0] <= refill_ppn;

        valid_mem[0] <= refill_V;
        read_mem[0]  <= refill_R;
        write_mem[0] <= refill_W;
        exec_mem[0]  <= refill_X;
        user_mem[0]  <= refill_U;

    end

end

endmodule