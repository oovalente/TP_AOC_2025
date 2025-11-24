// alu.v
module alu (
    input  wire [31:0] A,
    input  wire [31:0] B,
    input  wire [3:0]  ALUControl,
    output reg  [31:0] Result,
    output wire        Zero
);

    localparam ALU_AND = 4'b0000;
    localparam ALU_OR  = 4'b0001;
    localparam ALU_ADD = 4'b0010;
    localparam ALU_SUB = 4'b0110;
    localparam ALU_SLT = 4'b0111;

    always @(*) begin
        case (ALUControl)
            ALU_AND: Result = A & B;
            ALU_OR : Result = A | B;
            ALU_ADD: Result = A + B;
            ALU_SUB: Result = A - B;
            ALU_SLT: Result = ($signed(A) < $signed(B)) ? 32'd1 : 32'd0;
            default: Result = 32'd0;
        endcase
    end

    assign Zero = (Result == 32'd0);

endmodule
