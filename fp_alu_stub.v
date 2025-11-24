// fp_alu_stub.v
// Stub simplificado da FPALU.

module fp_alu_stub (
    input  wire       clk,
    input  wire [1:0] op,   // 00 = add, 01 = sub, 10 = mul
    input  wire [31:0] A,
    input  wire [31:0] B,
    output reg  [31:0] R
);

    always @(*) begin
        case (op)
            2'b00: R = A + B; // FADD.S
            2'b01: R = A - B; // FSUB.S
            2'b10: R = A * B; // FMUL.S (overflow ignorado)
            default: R = 32'd0;
        endcase
    end

endmodule
