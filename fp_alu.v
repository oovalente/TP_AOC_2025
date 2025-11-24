// fp_alu.v
// Wrapper para operadores FloPoCo FADD e FMUL

module fp_alu (
    input  wire       clk,
    input  wire [1:0] op,   // 00=FADD.S , 01=FSUB.S (placeholder), 10=FMUL.S
    input  wire [31:0] A,
    input  wire [31:0] B,
    output wire [31:0] R
);

    // FloPoCo usa 34 bits: 2 bits de exceção + sinal + expoente + fração
    wire [33:0] A34 = {2'b00, A};
    wire [33:0] B34 = {2'b00, B};
    wire [33:0] add_res;
    wire [33:0] mul_res;

    // Instância da soma FloPoCo
    FPAdd_8_23_comb_uid2 u_add (
        .X (A34),
        .Y (B34),
        .R (add_res)
    );

    // Instância da multiplicação FloPoCo
    FPMult_8_23_uid13_comb_uid14 u_mul (
        .X (A34),
        .Y (B34),
        .R (mul_res)
    );

    // Seleção do resultado
    assign R = (op == 2'b00) ? add_res[31:0] :   // FADD
               (op == 2'b01) ? add_res[31:0] :   // FSUB (placeholder)
               (op == 2'b10) ? mul_res[31:0] :   // FMUL
                               32'h00000000;

endmodule
