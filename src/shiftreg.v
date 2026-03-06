// --------------------------------------------------------------------
// Universitat Politècnica de València
// Escuela Técnica Superior de Ingenieros de Telecomunicación
// --------------------------------------------------------------------
// Sistemas Digitales Programables
// Curso 2025-26
// --------------------------------------------------------------------
// Nombre del archivo: shiftreg.v
//
// Descripción: Registro de desplazamiento SISO / SIPO parametrizable.
//
// Entradas y salidas:
//    CLK         : Reloj activo por flanco de subida
//    RSTn        : Reset asíncrono activo por flanco de bajada
//    ENABLE      : Enable activo a nivel alto
//    SHIFT_IN    : Salida en serie
//    SHIFT_OUT   : Salida en paralelo
//
// --------------------------------------------------------------------
// Versión: v1.0 | Fecha Modificación: 26/02/2026
//
// Autor: Marc Sanchis Llinares
//
// --------------------------------------------------------------------
module shiftreg #(
   parameter ancho = 8
) (
   input  wire             CLK,
   input  wire             RSTn,
   input  wire             ENABLE,
   input  wire             SHIFT_IN,
   output wire             SHIFT_OUT,
   output wire [ancho-1:0] OUT_P
);

   // Internal shift register
   reg [ancho-1:0] SR;

   // Shift operation
   always @(posedge CLK or negedge RSTn) begin
      if (!RSTn)
         SR <= {ancho{1'b0}};           // Clear all stages
      else if (ENABLE)
         // Shift right: new bit enters LSB, old bits move towards MSB
         SR <= {SR[ancho-2:0], SHIFT_IN};
   end

   // Output assignments
   assign SHIFT_OUT = SR[ancho-1];      // MSB is the last stage
   assign OUT_P     = SR;                // All stages available in parallel

endmodule
