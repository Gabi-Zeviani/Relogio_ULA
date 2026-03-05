module contador_horas (
    input  logic clk,
    input  logic reset,
    input  logic habilita,     // vem do carry dos minutos
    output logic [4:0] valor   
);
    always_ff @(posedge clk or negedge reset) begin
        if (!reset) begin
            valor <= 0;
        end else if (habilita) begin
            if (valor == 23) begin
                valor <= 0;
            end else begin
                valor <= valor + 1;
            end
        end
    end
endmodule
