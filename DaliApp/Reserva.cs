using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DaliApp.Models
{
    public class Reserva
    {
        public string Dia { get; set; }
        public string Hora { get; set; }
        public int NumeroDeMesas { get; set; }
        public int NumeroDeLugares { get; set; }
    }
}
