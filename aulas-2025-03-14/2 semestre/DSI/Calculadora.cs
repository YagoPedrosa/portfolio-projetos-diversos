using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Calculadora
{
    public class Calculadora
    {
        //atributos
        //modificador de acesso
        //tipo de dado
        //nome do atributo (varíavel)
        public double n1;
        public double n2;
        public double soma;

        //Método especifico da classe
        public void somar()
        {
            soma = n1 + n2;
            Console.WriteLine(soma);
        }
        public static void Main(string[] args)
        {
            Calculadora c1 = new Calculadora();
            c1.n1 = 2;
            c1.n2 = 3;

            c1.somar();
        }
    }
}