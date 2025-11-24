// data_mem.v
module data_mem (
    input  wire        clk,
    input  wire [31:0] addr,
    input  wire        write_en,
    input  wire        read_en,
    input  wire [31:0] write_data,
    output reg  [31:0] read_data
);

    reg [31:0] mem [0:255];

    integer i;
    initial begin
        for (i = 0; i < 256; i = i + 1)
            mem[i] = 32'd0;
      
      	// Constantes float
        mem[0] = 32'h3FC00000; // 1.5
        mem[1] = 32'h40100000; // 2.25
        // mem[2] e mem[3] começam em 0 e vão receber o resultado
    end

    // leitura combinacional
    always @(*) begin
        if (read_en)
            read_data = mem[addr[9:2]];
        else
            read_data = 32'd0;
    end

    // escrita síncrona
    always @(posedge clk) begin
        if (write_en)
            mem[addr[9:2]] <= write_data;
    end

endmodule
