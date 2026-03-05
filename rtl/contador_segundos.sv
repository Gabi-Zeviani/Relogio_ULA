module contador_segundos (
    input  logic clk,
    input  logic reset,    // ativo baixo
    input  logic habilita,   // 1 pulso por segundo
    output logic [5:0] valor,
    output logic carry       // pulso combinacional quando passa de 59->0
);

    // registro do valor dos segundos
    always_ff @(posedge clk or negedge reset) begin
        if (!reset) begin
            valor <= 6'd0;      // ou 6'd58 se você quiser começar em 58
        end else if (habilita) begin
            if (valor == 6'd59)
                valor <= 6'd0;
            else
                valor <= valor + 6'd1;
        end
    end
    assign carry = (habilita && (valor == 6'd59));

endmodule
