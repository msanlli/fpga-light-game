// --------------------------------------------------------------------
// Universitat Politècnica de València
// Escuela Técnica Superior de Ingenieros de Telecomunicación
// --------------------------------------------------------------------
// Sistemas Digitales Programables
// Curso 2025-26
// --------------------------------------------------------------------
// Nombre del archivo: led_game.v
//
// Descripción: Juego de LEDs que simula una luz que rebota.
//              Utiliza un contador como divisor de frecuencia para
//              generar un tick cada 0.25s (con 50 MHz) y un registro
//              de desplazamiento configurado como contador Johnson
//              de 7 bits (14 estados). La entrada serie del Johnson
//              se obtiene de la salida serie negada del shiftreg.
//              Un decodificador convierte el estado Johnson en la
//              activación one-hot de los 8 LEDs (LEDG7...LEDG0).
//
// Entradas y salidas:
//   CLK  : reloj de 50 MHz activo alto
//   RSTn : reset asíncrono activo bajo
//   LED  : salida de 8 bits (LED[7]=LEDG7, LED[0]=LEDG0)
//
// --------------------------------------------------------------------
// Versión: v1.0 | Fecha Modificación: 27/02/2026
//
// Autor: Marc Sanchis Llinares
// --------------------------------------------------------------------

module luces #(
    parameter DIVISOR = 12500000 // para 0.25s con 50 MHz
) (
    input wire CLK,
	 input wire ENABLE,
    input wire RSTn,
    output wire [7:0] LED
);

    // Señales internas
    wire tick;                // pulso de 0.25s
    wire [6:0] johnson_out;   // salida paralelo del Johnson counter (7 bits)
    wire serial_feedback;     // entrada serie = ~SHIFT_OUT

    // Divisor de frecuencia con el contador bidireccional
    counter #(.modulo(DIVISOR)) freq_div (
        .CLK(CLK),
        .RSTn(RSTn),
        .ENABLE(ENABLE),        // siempre habilitado
        .UP_DOWN(1'b1),       // cuenta ascendente
        .COUNT(),             // no usado
        .TC(tick)
    );

    // Registro de desplazamiento de 7 bits Johnson counter
    // La entrada serie es la negación de la salida serie (MSB)

    // Wire para la salida serie.
    wire shift_out_w;

    shiftreg #(.ancho(7)) johnson (
        .CLK(CLK),
        .RSTn(RSTn),
        .ENABLE(tick),
        .SHIFT_IN(~shift_out_w),   // realimentación invertida
        .SHIFT_OUT(shift_out_w),
        .OUT_P(johnson_out)
    );

    // Decodificador: mapea los 14 estados del Johnson a los LEDs
    reg [7:0] led_reg;
    always @(*) begin
        case (johnson_out)
            7'b0000000: led_reg = 8'b10000000; // LED7
            7'b0000001: led_reg = 8'b01000000; // LED6
            7'b0000011: led_reg = 8'b00100000; // LED5
            7'b0000111: led_reg = 8'b00010000; // LED4
            7'b0001111: led_reg = 8'b00001000; // LED3
            7'b0011111: led_reg = 8'b00000100; // LED2
            7'b0111111: led_reg = 8'b00000010; // LED1
            7'b1111111: led_reg = 8'b00000001; // LED0
            7'b1111110: led_reg = 8'b00000010; // LED1
            7'b1111100: led_reg = 8'b00000100; // LED2
            7'b1111000: led_reg = 8'b00001000; // LED3
            7'b1110000: led_reg = 8'b00010000; // LED4
            7'b1100000: led_reg = 8'b00100000; // LED5
            7'b1000000: led_reg = 8'b01000000; // LED6
            default:    led_reg = 8'b00000000; // nunca ocurre
        endcase
    end

    assign LED = led_reg;

endmodule
