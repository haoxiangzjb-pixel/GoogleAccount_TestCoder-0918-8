// Testbench para Flip-Flop D
// Nome do arquivo: tb_ff_af8f7db6.v

`timescale 1ns/1ps

module d_flip_flop (
    input wire clk,
    input wire rst_n,
    input wire d,
    output reg q
);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            q <= 1'b0;
        else
            q <= d;
    end

endmodule

module tb_ff_af8f7db6;

    // Sinais de teste
    reg clk;
    reg rst_n;
    reg d;
    wire q;

    // Instanciação do DUT (Device Under Test)
    d_flip_flop uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q)
    );

    // Geração do clock (período de 20ns)
    initial begin
        clk = 0;
        forever #10 clk = ~clk;
    end

    // Sequência de teste
    initial begin
        // Inicialização
        rst_n = 0;
        d = 0;
        
        // Aplica reset
        #35;
        rst_n = 1;
        
        // Teste 1: D = 0
        #20;
        d = 0;
        
        // Teste 2: D = 1
        #20;
        d = 1;
        
        // Teste 3: D = 0 novamente
        #20;
        d = 0;
        
        // Teste 4: D = 1
        #20;
        d = 1;
        
        // Teste 5: D = 1 (mantém)
        #20;
        d = 1;
        
        // Teste 6: Reset assíncrono
        #20;
        rst_n = 0;
        
        // Libera reset
        #20;
        rst_n = 1;
        d = 1;
        
        // Finaliza simulação
        #40;
        $finish;
    end

    // Monitoramento dos sinais
    initial begin
        $monitor("Tempo=%0t | rst_n=%b | clk=%b | d=%b | q=%b", 
                 $time, rst_n, clk, d, q);
    end

    // Geração de waveform (opcional, para visualização em simuladores)
    initial begin
        $dumpfile("tb_ff_af8f7db6.vcd");
        $dumpvars(0, tb_ff_af8f7db6);
    end

endmodule
