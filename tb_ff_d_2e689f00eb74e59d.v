// Testbench para Flip-Flop D
// Nome do arquivo: tb_ff_d_2e689f00eb74e59d.v

`timescale 1ns/1ps

module tb_ff_d_2e689f00eb74e59d;

    // Sinais de teste
    reg clk;
    reg rst_n;
    reg d;
    wire q;
    wire q_n;

    // Instância do Flip-Flop D
    ff_d uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q),
        .q_n(q_n)
    );

    // Geração de clock (período de 20ns = 50MHz)
    initial begin
        clk = 0;
        forever #10 clk = ~clk;
    end

    // Sequência de teste
    initial begin
        // Inicialização
        $display("========================================");
        $display("Início da simulação - Testbench FF-D");
        $display("========================================");
        
        // Reset inicial
        rst_n = 0;
        d = 0;
        #30;
        
        $display("[%0t] Liberando reset", $time);
        rst_n = 1;
        
        // Teste 1: Escrever 1
        #20;
        d = 1;
        $display("[%0t] D = 1", $time);
        #20;
        
        // Teste 2: Escrever 0
        d = 0;
        $display("[%0t] D = 0", $time);
        #20;
        
        // Teste 3: Manter estado (D = 1)
        d = 1;
        $display("[%0t] D = 1 (teste de manutenção)", $time);
        #40;
        
        // Teste 4: Reset durante operação
        $display("[%0t] Acionando reset", $time);
        rst_n = 0;
        #20;
        
        // Liberar reset e continuar
        rst_n = 1;
        $display("[%0t] Reset liberado", $time);
        #20;
        
        // Teste 5: Alternar valores
        d = 0;
        #20;
        d = 1;
        #20;
        d = 0;
        #20;
        
        $display("========================================");
        $display("Fim da simulação");
        $display("========================================");
        
        $finish;
    end

    // Monitoramento de sinais
    initial begin
        $monitor("Tempo=%0t | rst_n=%b | clk=%b | d=%b | q=%b | q_n=%b", 
                 $time, rst_n, clk, d, q, q_n);
    end

    // Geração de waveform (VCD)
    initial begin
        $dumpfile("tb_ff_d_2e689f00eb74e59d.vcd");
        $dumpvars(0, tb_ff_d_2e689f00eb74e59d);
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
