module divisor_clk (
    input  logic clk,      // clock de 50 MHz
    input  logic reset,    
    output logic pulso_1hz
);
	
	 // Para simulação: contar apenas alguns ciclos
    // Para síntese: usar 49_999_999
    parameter SIMULACAO = 1;  // 1 para simulação, 0 para síntese
    localparam MAX_CONT = (SIMULACAO) ? 5 : 49_999_999;

    logic [25:0] cont_1hz;  // 50M ciclos ~ 1s

    always_ff @(posedge clk or negedge reset) begin
        if (!reset) begin
            cont_1hz   <= 0;
            pulso_1hz  <= 0;
        end 
        else if (cont_1hz == MAX_CONT) begin
            cont_1hz  <= 0;
            pulso_1hz <= 1;
        end 
        else begin
            cont_1hz  <= cont_1hz + 1;
            pulso_1hz <= 0;
        end
    end
endmodule
