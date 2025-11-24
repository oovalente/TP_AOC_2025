// tb_cpu.v
`timescale 1ns/1ps

module tb_cpu;

    reg clk   = 0;
    reg reset = 1;

    // instancia a CPU
    cpu dut (
        .clk   (clk),
        .reset (reset)
    );

    // clock: período de 10ns
    always #5 clk = ~clk;

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_cpu);

        // segura reset um pouco
        #20 reset = 0;

        // roda por alguns ciclos (ajuste conforme necessário)
        repeat (100) @(posedge clk);

        $finish;
    end

endmodule
