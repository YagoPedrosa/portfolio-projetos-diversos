using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using contaCorrente;

namespace CC3
{
    public class Principal
    {
        public static void Main(string[] args)
        {

            ContaCorrente cc1 = new ContaCorrente();

            Console.WriteLine("Digite o nome da cc1:\n");
            cc1.setNome(Console.ReadLine());
            Console.WriteLine("Digite seu CPF:\n");
            cc1.setCpf(Console.ReadLine());
            cc1.setLimiteCredito(5000.00);
            cc1.setSaldo(0);
            cc1.setNegativado(false);


            Console.WriteLine("Digite o valor que deseja depositar:\n");
            double valor = Convert.ToDouble(Console.ReadLine());

            Console.WriteLine("Digite o valor que deseja sacar:\n");
            double saque = Convert.ToDouble(Console.ReadLine());

            //Console.WriteLine("Digite o valor que vai passar no cartão de crédito:\n");
            //double gasto = Convert.ToDouble(Console.ReadLine());

            double limite = cc1.getLimiteCredito();

            cc1.depositar(valor);
            cc1.sacar(saque, limite);
            cc1.verSaldo();

            //cc1.ccredito(limite, gasto);

        }
    }
}
