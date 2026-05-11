`timescale 1ns/1ps

// Módulo D Flip-Flop simples para teste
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

// Testbench para o D Flip-Flop
module tb_d_flip_flop;

    // Declaração de sinais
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

    // Geração do clock (período de 20ns = 50MHz)
    initial begin
        clk = 0;
        forever #10 clk = ~clk;
    end

    // Sequência de teste
    initial begin
        // Inicialização
        $display("Início da simulação");
        $monitor("Tempo=%0t | rst_n=%b | clk=%b | d=%b | q=%b", $time, rst_n, clk, d, q);

        // Reset ativo
        rst_n = 0;
        d = 0;
        #25;

        // Libera reset
        rst_n = 1;
        #20;

        // Teste 1: d = 1
        d = 1;
        #20;

        // Teste 2: d = 0
        d = 0;
        #20;

        // Teste 3: d = 1 novamente
        d = 1;
        #20;

        // Teste 4: d = 0 novamente
        d = 0;
        #20;

        // Reset durante operação
        rst_n = 0;
        #25;
        rst_n = 1;
        #20;

        // Finalização
        $display("Fim da simulação");
        $finish;
    end

endmodule
