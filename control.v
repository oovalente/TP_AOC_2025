// control.v
module control (
    input  wire [5:0] opcode,
    input  wire [5:0] funct,

    output wire       RegDst,
    output wire       RegWrite,
    output wire       ALUSrc,
    output wire       MemRead,
    output wire       MemWrite,
    output wire       MemToReg,
    output wire       BranchEQ,
    output wire       BranchNE,
    output wire       Jump,
    output wire [3:0] ALUControl,
    output wire       UseFPALU,
    output wire [1:0] FPOp
);

    wire [1:0] ALUOp_internal;

    main_decoder u_main_dec (
        .opcode   (opcode),
        .RegDst   (RegDst),
        .RegWrite (RegWrite),
        .ALUSrc   (ALUSrc),
        .MemRead  (MemRead),
        .MemWrite (MemWrite),
        .MemToReg (MemToReg),
        .BranchEQ (BranchEQ),
        .BranchNE (BranchNE),
        .Jump     (Jump),
        .ALUOp    (ALUOp_internal),
        .UseFPALU (UseFPALU)
    );

    alu_decoder u_alu_dec (
        .ALUOp      (ALUOp_internal),
        .funct      (funct),
        .UseFPALU   (UseFPALU),
        .ALUControl (ALUControl),
        .FPOp       (FPOp)
    );

endmodule
