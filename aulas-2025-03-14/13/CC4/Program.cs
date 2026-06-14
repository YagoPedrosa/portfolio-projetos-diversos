using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography.X509Certificates;
using System.Text;
using System.Threading.Tasks;

namespace contaCorrente
{
    public class ContaCorrente
    {
        private string nome;
        private string cpf;
        private double limiteCredito;
        private double saldo;
        private bool negativado;

        //Método especifico da classe

        //get = mostra o valor inserido no principal
        public string getNome(){ return nome; }
        public string getCpf() { return cpf; }
        public double getLimiteCredito() { return limiteCredito; }
        public double getSaldo() { return saldo; }
        public bool getNegativado() { return negativado; }

        //set = recebe o valor inserido no principal
        public void setNome(string nome) { this.nome = nome; }
        public void setCpf(string cpf) { this.cpf = cpf; }
        public void setLimiteCredito(double limiteCredito) { this.limiteCredito = limiteCredito; }
        public void setSaldo(double saldo) { this.saldo = saldo; }
        public void setNegativado(bool negativado) { this.negativado = negativado; }



        public double depositar(double valor)
        {
            Console.WriteLine("Olá " + nome + " é um prazer telo conosco no Banco Pedrosa.\n\n");
            saldo += valor;
            Console.WriteLine("Depósito realizado com sucesso! Novo saldo: R$ " + saldo+ "\n\n");

            return saldo;
        }

        public double sacar(double saque, double limite)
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

                limite -= saque;
                limite += saldo;

                limiteCredito = limite;

                saldo = 0;

                return limiteCredito;
            }
        }

        public void verSaldo()
        {
            Console.WriteLine("Olá " + nome + " seu saldo foi atualizado!\n");
            Console.WriteLine("O saldo atual da conta é: R$ " + saldo);

            if(negativado == true)
            {
                Console.WriteLine(nome+"Você está Negativado!!!");
            }
            Console.WriteLine("Seu novo limite de Crédito é: R$ " + limiteCredito);
        }


        public double ccredito(double limite, double gasto)
        {
            limiteCredito = limite;
            limiteCredito -= gasto;

            Console.WriteLine("Você gastou R$ "+gasto+"do seu limite de crédito.\nSeu limite atualizado é de: R$" + limiteCredito + "\n");
            return limiteCredito;
        }
    }
}