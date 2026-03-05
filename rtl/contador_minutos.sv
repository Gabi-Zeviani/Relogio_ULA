module contador_minutos (
    input  logic clk,
    input  logic reset,
    input  logic habilita,     // vem do carry dos segundos
    output logic [5:0] valor,  
    output logic carry         // vai para o módulo de horas
);
    always_ff @(posedge clk or negedge reset) begin
        if (!reset) begin
            valor <= 0;
        end else if (habilita) begin
            if (valor == 59) begin
                valor <= 0;
            end else begin
                valor <= valor + 1;
            end
        end 
    end
	 
	 assign carry = (habilita && (valor == 6'd59));
endmodule
