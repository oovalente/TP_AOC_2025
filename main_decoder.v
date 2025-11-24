// main_decoder.v
module main_decoder (
    input  wire [5:0] opcode,

    output reg        RegDst,
    output reg        RegWrite,
    output reg        ALUSrc,
    output reg        MemRead,
    output reg        MemWrite,
    output reg        MemToReg,
    output reg        BranchEQ,
    output reg        BranchNE,
    output reg        Jump,
    output reg [1:0]  ALUOp,
    output reg        UseFPALU
);

    localparam OP_RTYPE = 6'b000000;
    localparam OP_ADDI  = 6'b001000;
    localparam OP_LW    = 6'b100011;
    localparam OP_SW    = 6'b101011;
    localparam OP_BEQ   = 6'b000100;
    localparam OP_BNE   = 6'b000101;
    localparam OP_J     = 6'b000010;
    localparam OP_FP    = 6'b010100; // FP-R

    always @(*) begin
        // defaults
        RegDst   = 1'b0;
        RegWrite = 1'b0;
        ALUSrc   = 1'b0;
        MemRead  = 1'b0;
        MemWrite = 1'b0;
        MemToReg = 1'b0;
        BranchEQ = 1'b0;
        BranchNE = 1'b0;
        Jump     = 1'b0;
        ALUOp    = 2'b00;
        UseFPALU = 1'b0;

        case (opcode)
            OP_RTYPE: begin
                RegDst   = 1'b1;
                RegWrite = 1'b1;
                ALUSrc   = 1'b0;
                MemToReg = 1'b0;
                ALUOp    = 2'b10;
            end

            OP_ADDI: begin
                RegDst   = 1'b0;
                RegWrite = 1'b1;
                ALUSrc   = 1'b1;
                ALUOp    = 2'b00;
            end

            OP_LW: begin
                RegDst   = 1'b0;
                RegWrite = 1'b1;
                ALUSrc   = 1'b1;
                MemRead  = 1'b1;
                MemToReg = 1'b1;
                ALUOp    = 2'b00;
            end

            OP_SW: begin
                RegWrite = 1'b0;
                ALUSrc   = 1'b1;
                MemWrite = 1'b1;
                ALUOp    = 2'b00;
            end

            OP_BEQ: begin
                ALUSrc   = 1'b0;
                BranchEQ = 1'b1;
                ALUOp    = 2'b01;
            end

            OP_BNE: begin
                ALUSrc   = 1'b0;
                BranchNE = 1'b1;
                ALUOp    = 2'b01;
            end

            OP_J: begin
                Jump     = 1'b1;
            end

            OP_FP: begin
                RegDst   = 1'b1;
                RegWrite = 1'b1;
                ALUSrc   = 1'b0;
                MemToReg = 1'b0;
                UseFPALU = 1'b1;
                ALUOp    = 2'b00; // não usado pela ALU inteira
            end

            default: begin
                // tudo zerado
            end
        endcase
    end

endmodule
