programa
{
    funcao inicio()
    {
        real valorHora, horasTrabalhadas, salarioBruto, ir, inss, fgts, salarioLiquido
        real totalDescontos

        // Entrada do valor da hora e quantidade de horas trabalhadas
        escreva("Digite o valor da sua hora: ")
        leia(valorHora)
        escreva("Digite a quantidade de horas trabalhadas no mês: ")
        leia(horasTrabalhadas)

        // Cálculo do salário bruto
        salarioBruto = valorHora * horasTrabalhadas

        // Cálculo do desconto de IR
        se(salarioBruto <= 900)
        {
            ir = 0
        }
        senao se(salarioBruto <= 1500)
        {
            ir = salarioBruto * 0.05
        }
        senao se(salarioBruto <= 2500)
        {
            ir = salarioBruto * 0.10
        }
        senao
        {
            ir = salarioBruto * 0.20
        }

        // Cálculo do desconto do INSS
        inss = salarioBruto * 0.10

        // Cálculo do FGTS (não é descontado, é depositado pela empresa)
        fgts = salarioBruto * 0.11

        // Cálculo do total de descontos
        totalDescontos = ir + inss

        // Cálculo do salário líquido
        salarioLiquido = salarioBruto - totalDescontos

        // Exibição das informações
        escreva("Salário Bruto: R$ ", salarioBruto, "\n")
        escreva("(-) IR (", ir/salarioBruto*100, "%)                   : R$ ", ir, "\n")
        escreva("(-) INSS (10%)                          : R$ ", inss, "\n")
        escreva("FGTS (11%)                              : R$ ", fgts, "\n")
        escreva("Total de descontos                      : R$ ", totalDescontos, "\n")
        escreva("Salário Líquido                         : R$ ", salarioLiquido)
    }
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 1452; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */