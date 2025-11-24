// alu_decoder.v
module alu_decoder (
    input  wire [1:0] ALUOp,
    input  wire [5:0] funct,
    input  wire       UseFPALU,

    output reg  [3:0] ALUControl,
    output reg  [1:0] FPOp
);

    localparam ALU_AND = 4'b0000;
    localparam ALU_OR  = 4'b0001;
    localparam ALU_ADD = 4'b0010;
    localparam ALU_SUB = 4'b0110;
    localparam ALU_SLT = 4'b0111;

    localparam FUNCT_ADD = 6'b100000;
    localparam FUNCT_SUB = 6'b100010;
    localparam FUNCT_AND = 6'b100100;
    localparam FUNCT_OR  = 6'b100101;
    localparam FUNCT_SLT = 6'b101010;

    localparam FUNCT_FADD = 6'b000000;
    localparam FUNCT_FSUB = 6'b000001;
    localparam FUNCT_FMUL = 6'b000010;

    always @(*) begin
        ALUControl = ALU_ADD;
        FPOp       = 2'b00;

        if (UseFPALU) begin
            case (funct)
                FUNCT_FADD: FPOp = 2'b00;
                FUNCT_FSUB: FPOp = 2'b01;
                FUNCT_FMUL: FPOp = 2'b10;
                default:    FPOp = 2'b00;
            endcase
            ALUControl = ALU_ADD;
        end else begin
            case (ALUOp)
                2'b00: ALUControl = ALU_ADD; // ADDI, LW, SW
                2'b01: ALUControl = ALU_SUB; // BEQ, BNE
                2'b10: begin
                    case (funct)
                        FUNCT_ADD: ALUControl = ALU_ADD;
                        FUNCT_SUB: ALUControl = ALU_SUB;
                        FUNCT_AND: ALUControl = ALU_AND;
                        FUNCT_OR : ALUControl = ALU_OR;
                        FUNCT_SLT: ALUControl = ALU_SLT;
                        default:   ALUControl = ALU_ADD;
                    endcase
                end
                default: ALUControl = ALU_ADD;
            endcase
            FPOp = 2'b00;
        end
    end

endmodule
