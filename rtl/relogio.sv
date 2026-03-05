module Relogio (
    input  logic clk_50mhz,
    input  logic reset,
    output logic [5:0] segundos,
    output logic [5:0] minutos,
    output logic [4:0] horas,
    // Saídas para os displays de 7 segmentos
    output logic [6:0] seg_seg_unid,    // segundos unidade
    output logic [6:0] seg_seg_dez,     // segundos dezena
    output logic [6:0] seg_min_unid,    // minutos unidade
    output logic [6:0] seg_min_dez,     // minutos dezena
    output logic [6:0] seg_hor_unid,    // horas unidade
    output logic [6:0] seg_hor_dez,      // horas dezena
	 output logic [3:0] bcd_seg_unid, bcd_seg_dez,
    output logic [3:0] bcd_min_unid, bcd_min_dez,
    output logic [3:0] bcd_hor_unid, bcd_hor_dez
);
    // Sinais internos
    logic pulso_1hz;
    logic carry_s, carry_m;
    
    // Sinais BCD para cada dígito
    
    
    divisor_clk DIV (
        .clk(clk_50mhz),
        .reset(reset),
        .pulso_1hz(pulso_1hz)
    );
    
    contador_segundos SEG (
        .clk(clk_50mhz),
        .reset(reset),
        .habilita(pulso_1hz),
        .valor(segundos),
        .carry(carry_s)
    );
    
    contador_minutos MIN (
        .clk(clk_50mhz),
        .reset(reset),
        .habilita(carry_s),
        .valor(minutos),
        .carry(carry_m)
    );
    
    contador_horas HOR (
        .clk(clk_50mhz),
        .reset(reset),
        .habilita(carry_m),
        .valor(horas)
    );
    
    // Conversão binário para BCD
    // Segundos
    assign bcd_seg_unid = segundos % 10;
    assign bcd_seg_dez  = segundos / 10;
    
    // Minutos
    assign bcd_min_unid = minutos % 10;
    assign bcd_min_dez  = minutos / 10;
    
    // Horas
    assign bcd_hor_unid = horas % 10;
    assign bcd_hor_dez  = horas / 10;
    
    bcd_7seg SEG_UNID (
        .bcd(bcd_seg_unid),
        .seg(seg_seg_unid)
    );
    
    bcd_7seg SEG_DEZ (
        .bcd(bcd_seg_dez),
        .seg(seg_seg_dez)
    );
    
    bcd_7seg MIN_UNID (
        .bcd(bcd_min_unid),
        .seg(seg_min_unid)
    );
    
    bcd_7seg MIN_DEZ (
        .bcd(bcd_min_dez),
        .seg(seg_min_dez)
    );
    
    bcd_7seg HOR_UNID (
        .bcd(bcd_hor_unid),
        .seg(seg_hor_unid)
    );
    
    bcd_7seg HOR_DEZ (
        .bcd(bcd_hor_dez),
        .seg(seg_hor_dez)
    );
    
endmodule


