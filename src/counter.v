// --------------------------------------------------------------------
// Universitat Politècnica de València
// Escuela Técnica Superior de Ingenieros de Telecomunicación
// --------------------------------------------------------------------
// Sistemas Digitales Programables
// Curso 2025-26
// --------------------------------------------------------------------
// Nombre del archivo: counter.v
//
// Descripción: Contador bidireccional parametrizable.
//
// Entradas y salidas:
//    CLK      : Reloj activo flanco de subida
//    ENABLE   : Enable activo alto
//    UP_DOWN  : Direccion de cuenta nivel alto, cuenta ascendente
//    COUNT    : Cuenta en binario
//    TC       : Terminal count activo alto
//
// --------------------------------------------------------------------
// Versión: v1.0 | Fecha Modificación: 26/02/2026
//
// Autor: Marc Sanchis Llinares
//
// --------------------------------------------------------------------
module counter #(
   parameter modulo = 16,

   // Compute required bit width; handle modulo=1 as a special case
   parameter WIDTH = (modulo == 1) ? 1 : $clog2(modulo)
) (
   input wire CLK,
   input wire RSTn,
   input wire ENABLE,
   input wire UP_DOWN,          // 1 = count up, 0 = count down
   output reg [WIDTH-1:0] COUNT,
   output wire TC
);

   localparam MAX = modulo - 1;   // maximum count value (fits in WIDTH bits)

   // Counter behaviour
   always @(posedge CLK) begin
      if (!RSTn)
         COUNT <= 0;
      else if (ENABLE) begin
         if (UP_DOWN) begin                      // counting up
            if (COUNT == MAX[WIDTH-1:0])
               COUNT <= {WIDTH{1'b0}};           // sized constant 0
            else
               COUNT <= COUNT + 1'b1;            // 1-bit literal, extended automatically
         end else begin                           // counting down
            if (COUNT == {WIDTH{1'b0}})
               COUNT <= MAX[WIDTH-1:0];           // part-select gives WIDTH bits
            else
               COUNT <= COUNT - 1'b1;            // 1-bit literal
         end
      end
   end

   // Terminal count combinatorially
   assign TC = (UP_DOWN && COUNT == MAX[WIDTH-1:0]) ||
               (!UP_DOWN && COUNT == {WIDTH{1'b0}});

endmodule
