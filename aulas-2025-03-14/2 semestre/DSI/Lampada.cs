using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography.X509Certificates;
using System.Text;
using System.Threading.Tasks;

namespace Lampada
{
    public class Lampada
    {
        //atributos
        //modificador de acesso
        //tipo de dado
        //nome do atributo (varíavel)
        public int lampadaNro;
        public string comodo;
        public bool status;

        //Método especifico da classe
        public void provarExistencia()
        {
            if (status == true)
            {
                Console.WriteLine("Oi, eu sou uma Lâmpada!\nE estou Ligadaaaa!");
            }
            else
            {
                Console.WriteLine("Oi, eu sou uma Lâmpada!\nE estou Desligadaaaa!");
            }
        }
        public static void Main(string[] args)
        {
            //Console.WriteLine("Fala Palhaço");

            //Método construtor
            // tipo de dado | comando new | = | comando new | método construtor()


            for(int i = 1; i < 3; i++)
            {
                Lampada lamp = new Lampada();

                //Nome da instancia.atributo = dados;
                lamp.lampadaNro = i;
                Console.WriteLine("Digite em qual comôdo deseja instalar a Lâmpada " + lamp.lampadaNro + ":");
                lamp.comodo = Console.ReadLine();
                if(lamp.lampadaNro == 2)
                {
                    lamp.status = true;
                }
                else
                {
                    lamp.status = false;
                }
                lamp.provarExistencia();
                Console.WriteLine("\n" + lamp.lampadaNro + "\n" + lamp.comodo + "\n" + lamp.status + "\n");
            }

        }
    }
}

/*
Lampada lamp1 = new Lampada();

//Nome da instancia.atributo = dados;
lamp1.lampadaNro = 1;
Console.WriteLine("Digite em qual comôdo deseja instalar a Lâmpada " + lamp1.lampadaNro + ":");
lamp1.comodo = Console.ReadLine();
lamp1.status = true;

//ivocando o método especifico da classe
//chamando o nome da instancia.metodo()
lamp1.provarExistencia();

//exibindo os dados do objeto
Console.WriteLine("\n" + lamp1.lampadaNro + "\n" + lamp1.comodo + "\n" + lamp1.status + "\n");


//usuario 2
Lampada lamp2 = new Lampada();

//Nome da instancia.atributo = dados;
lamp2.lampadaNro = 2;
Console.WriteLine("Digite em qual comôdo deseja instalar a Lâmpada " + lamp2.lampadaNro + ":");
lamp2.comodo = Console.ReadLine();
lamp2.status = false;

//ivocando o método especifico da classe
//chamando o nome da instancia.metodo()
lamp2.provarExistencia();

//exibindo os dados do objeto
Console.WriteLine("\n" + lamp2.lampadaNro + "\n" + lamp2.comodo + "\n" + lamp2.status + "\n");
*/