module ptw(

    input [19:0] vpn,

    output reg [19:0] ppn,

    output reg V,
    output reg R,
    output reg W,
    output reg X,
    output reg U

);

always @(*) begin

    case(vpn)

    20'h012:
    begin
        ppn = 20'h0A2;
        V=1; R=1; W=1; X=1; U=1;
    end

    20'h034:
    begin
        ppn = 20'h222;
        V=1; R=1; W=1; X=0; U=1;
    end

    default:
    begin
        ppn=0;
        V=0;R=0;W=0;X=0;U=0;
    end

    endcase

end

endmodule