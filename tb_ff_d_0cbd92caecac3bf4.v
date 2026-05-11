// Testbench para Flip-Flop D
// Nome do arquivo: tb_ff_d_0cbd92caecac3bf4.v

`timescale 1ns/1ps

module tb_ff_d_0cbd92caecac3bf4;

    // Declaração de sinais
    reg clk;
    reg rst_n;
    reg d;
    wire q;
    wire q_n;

    // Instanciação do Device Under Test (DUT)
    // Supondo que o módulo do flip-flop se chama ff_d
    ff_d uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q),
        .q_n(q_n)
    );

    // Geração do clock (período de 20ns = 50MHz)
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
        #30;
        rst_n = 1;
        
        // Teste 1: Escreve 1
        #20;
        d = 1;
        
        // Teste 2: Escreve 0
        #20;
        d = 0;
        
        // Teste 3: Escreve 1 novamente
        #20;
        d = 1;
        
        // Teste 4: Mantém 1 por vários ciclos
        #60;
        d = 0;
        
        // Teste 5: Reset durante operação
        #20;
        rst_n = 0;
        #20;
        rst_n = 1;
        d = 1;
        
        // Finaliza simulação
        #40;
        $finish;
    end

    // Monitoramento da saída
    initial begin
        $monitor("Tempo=%0t | rst_n=%b | clk=%b | d=%b | q=%b | q_n=%b", 
                 $time, rst_n, clk, d, q, q_n);
    end

    // Geração de waveform (opcional, para visualização em simuladores)
    initial begin
        $dumpfile("tb_ff_d_0cbd92caecac3bf4.vcd");
        $dumpvars(0, tb_ff_d_0cbd92caecac3bf4);
    end

endmodule

// Módulo do Flip-Flop D (para referência)
module ff_d (
    input wire clk,
    input wire rst_n,
    input wire d,
    output reg q,
    output wire q_n
);

    assign q_n = ~q;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            q <= 1'b0;
        else
            q <= d;
    end

endmodule
