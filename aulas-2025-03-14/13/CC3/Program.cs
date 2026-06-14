using System;
using System.Collections.Generic;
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
            Console.WriteLine("Olá " + nome + " é um prazer telo conosco no Banco Pedrosa.\n\n");
            saldo += valor;
            Console.WriteLine("Depósito realizado com sucesso! Novo saldo: R$ " + saldo+ "\n\n");

            return saldo;
        }

        public double sacar(double saque)
        {
            if (saque <= saldo)
            {
                saldo -= saque;
                Console.WriteLine("Saque realizado com sucesso! Novo saldo: R$ " + saldo + "\n");
                return saldo;
            }
            else
            {
                Console.WriteLine("Saldo insuficiente, utilizaremos o limite de crédito.\n");
                negativado = true;
                Console.WriteLine("Negativado!!!\n");
                saldo -= saque;
                return saldo;
            }

        }

        public void verSaldo()
        {
            Console.WriteLine("Olá " + nome + " seu saldo foi atualizado!\n");
            Console.WriteLine("O saldo atual da conta é: R$ " + saldo + "\n");
        }


        public double ccredito(double limite, double gasto)
        {
            limiteCredito = limite;
            limiteCredito -= gasto;

            Console.WriteLine("Você gastou R$ "+gasto+"do seu limite de crédito.\nSeu limite atualizado é de: R$" + limiteCredito + "\n");
            return limiteCredito;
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

            Console.WriteLine("Digite o valor que deseja sacar:\n");
            double saque = Convert.ToDouble(Console.ReadLine());

            Console.WriteLine("Digite o valor que vai passar no cartão de crédito:\n");
            double gasto = Convert.ToDouble(Console.ReadLine());

            double limite = cc1.limiteCredito;

            cc1.depositar(valor);
            cc1.sacar(saque);
            cc1.verSaldo();

            cc1.ccredito(limite, gasto);

        }
    }
}