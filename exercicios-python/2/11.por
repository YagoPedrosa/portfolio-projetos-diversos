programa
{
    funcao inicio()
    {
        real salario, novoSalario, percentual

        escreva("Digite o salário do colaborador: ")
        leia(salario)

        se(salario <= 280)
        {
            percentual = 20
        }
        senao se(salario <= 700)
        {
            percentual = 15
        }
        senao se(salario <= 1500)
        {
            percentual = 10
        }
        senao
        {
            percentual = 5
        }

        novoSalario = salario + (salario * percentual / 100)

        escreva("Salário antes do reajuste: R$", salario)
        escreva("\nPercentual aplicado: ", percentual, "%")
        escreva("\nValor do aumento: R$", salario * percentual / 100)
        escreva("\nNovo salário: R$", novoSalario)
    }
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 769; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */