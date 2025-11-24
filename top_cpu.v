// cpu.v
// CPU MIPS 32 bits monociclo com FP ALU stub

module cpu (
    input  wire clk,
    input  wire reset
);

    // ===== PC e instruções =====
    reg  [31:0] PC;
    wire [31:0] instr;

    wire [5:0] opcode = instr[31:26];
    wire [4:0] rs     = instr[25:21];
    wire [4:0] rt     = instr[20:16];
    wire [4:0] rd     = instr[15:11];
    wire [15:0] imm   = instr[15:0];
    wire [5:0] funct  = instr[5:0];
    wire [25:0] jaddr = instr[25:0];

    // ===== Sinais de controle =====
    wire       RegDst;
    wire       RegWrite;
    wire       ALUSrc;
    wire       MemRead;
    wire       MemWrite;
    wire       MemToReg;
    wire       BranchEQ;
    wire       BranchNE;
    wire       Jump;
    wire [3:0] ALUControl;
    wire       UseFPALU;
    wire [1:0] FPOp;

    // ===== Banco de registradores =====
    wire [4:0] WriteReg = (RegDst) ? rd : rt;
    wire [31:0] RegData1;
    wire [31:0] RegData2;
    wire [31:0] WriteData;

    regfile u_regfile (
        .clk       (clk),
        .we        (RegWrite),
        .ra1       (rs),
        .ra2       (rt),
        .wa        (WriteReg),
        .wd        (WriteData),
        .rd1       (RegData1),
        .rd2       (RegData2)
    );

    // ===== Extensor de sinal e ALU src =====
    wire [31:0] SignImm = {{16{imm[15]}}, imm};
    wire [31:0] srcA    = RegData1;
    wire [31:0] srcB    = (ALUSrc) ? SignImm : RegData2;

    // ===== ALU inteira =====
    wire [31:0] ALUResult;
    wire        Zero;

    alu u_alu (
        .A          (srcA),
        .B          (srcB),
        .ALUControl (ALUControl),
        .Result     (ALUResult),
        .Zero       (Zero)
    );

    // ===== FP ALU (stub por enquanto) =====
    wire [31:0] FPResult;

    fp_alu u_fp (
        .clk (clk),
        .op  (FPOp),       // 00 FADD.S, 01 FSUB.S, 10 FMUL.S
        .A   (RegData1),   // fs
        .B   (RegData2),   // ft
        .R   (FPResult)
    );

    // MUX entre ALU inteira e FP
    wire [31:0] ALU_or_FP_Result = (UseFPALU) ? FPResult : ALUResult;

    // ===== Memória de dados =====
    wire [31:0] ReadData;

    data_mem u_dmem (
        .clk      (clk),
        .addr     (ALUResult),   // endereço vem da ALU inteira
        .write_en (MemWrite),
        .read_en  (MemRead),
        .write_data (RegData2),
        .read_data  (ReadData)
    );

    // MUX MemToReg: escolhe o que vai pro registrador
    assign WriteData = (MemToReg) ? ReadData : ALU_or_FP_Result;

    // ===== Memória de instruções =====
    instr_mem u_imem (
        .addr  (PC),
        .instr (instr)
    );

    // ===== Unidade de controle =====
    control u_ctrl (
        .opcode     (opcode),
        .funct      (funct),
        .RegDst     (RegDst),
        .RegWrite   (RegWrite),
        .ALUSrc     (ALUSrc),
        .MemRead    (MemRead),
        .MemWrite   (MemWrite),
        .MemToReg   (MemToReg),
        .BranchEQ   (BranchEQ),
        .BranchNE   (BranchNE),
        .Jump       (Jump),
        .ALUControl (ALUControl),
        .UseFPALU   (UseFPALU),
        .FPOp       (FPOp)
    );

    // ===== Lógica de PC (branch + jump) =====
    wire [31:0] PCPlus4       = PC + 32'd4;
    wire [31:0] SignImmShift  = SignImm << 2;
    wire [31:0] BranchAddr    = PCPlus4 + SignImmShift;

    wire takeBranch_EQ = BranchEQ &  Zero;
    wire takeBranch_NE = BranchNE & ~Zero;
    wire takeBranch    = takeBranch_EQ | takeBranch_NE;

    wire [31:0] PCBranch = (takeBranch) ? BranchAddr : PCPlus4;
    wire [31:0] JumpAddr = { PCPlus4[31:28], jaddr, 2'b00 };

    wire [31:0] PCNext   = (Jump) ? JumpAddr : PCBranch;

    // ===== Registrador de PC =====
    always @(posedge clk or posedge reset) begin
        if (reset)
            PC <= 32'd0;
        else
            PC <= PCNext;
    end

endmodule
