using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Security.Cryptography.X509Certificates;
using System.Text;
using System.Threading.Tasks;

namespace ContaCorrente
{
    public class ContaCorrente
    {
        public string nome;
        public string cpf;
        public double limiteCredito;
        public double saldo;
        public bool negativado;

        //Método especifico da classe
        public double depositar(double valor)
        {
            //Console.WriteLine("Olá " + nome + " é um prazer telo conosco no Banco do Eli.Javinha.\n");
            saldo += valor;

            Console.WriteLine("Olá " + nome + " seu saldo foi atualizado!\n");
            Console.WriteLine("O saldo atual da conta é: R$ " + saldo);
            return valor;
        }

        public double sacar(double saque)
        {
            saldo -= saque;

            Console.WriteLine("Você sacou: R$ " + saldo);
            return saque;

        }

        public void verSaldo()
        {
            Console.WriteLine("Olá " + nome + " seu saldo foi atualizado!\n");
            Console.WriteLine("O saldo atual da conta é: R$ " + saldo);
        }


        public static void Main(string[] args)
        {

            ContaCorrente cc1 = new ContaCorrente();

            Console.WriteLine("Digite o nome da cc1:\n");
            cc1.nome = Console.ReadLine();
            Console.WriteLine("Digite seu CPF:\n");
            cc1.cpf = Console.ReadLine();
            cc1.limiteCredito = 5000.00;
            cc1.saldo = 0;
            cc1.negativado = false;

            Console.WriteLine("Digite o valor que deseja depositar:\n");
            double valor = Convert.ToDouble(Console.ReadLine());

            cc1.depositar(valor);
            cc1.sacar(500);
            cc1.verSaldo();

        }
    }
}