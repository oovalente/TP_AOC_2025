// instr_mem.v
// Memória de instruções simples (ROM word-aligned)

module instr_mem (
    input  wire [31:0] addr,
    output reg  [31:0] instr
);

    // 256 palavras de 32 bits
    reg [31:0] mem [0:255];
    integer i;

    initial begin
        // zera toda a memória
        for (i = 0; i < 256; i = i + 1)
            mem[i] = 32'h00000000;

        // Programa de teste inicial
        mem[0] = 32'h8C080000; // lw  $t0, 0($zero)  ; 1.5
        mem[1] = 32'h8C090004; // lw  $t1, 4($zero)  ; 2.25
        mem[2] = 32'h51095000; // fadd.s $t2,$t0,$t1 ; 3.75
        mem[3] = 32'h51095802; // fmul.s $t3,$t0,$t1 ; 3.375
        mem[4] = 32'hAC0A0008; // sw  $t2, 8($zero)
        mem[5] = 32'hAC0B000C; // sw  $t3,12($zero)
        mem[6] = 32'h08000006; // loop: j loop
    end

    // leitura combinacional (word-aligned: ignora bits [1:0])
    always @(*) begin
        instr = mem[addr[9:2]];
    end

endmodule
