programa
{
    funcao inicio()
    {
        real num1, num2, num3, maior, menor

        escreva("Digite o primeiro número: ")
        leia(num1)
        escreva("Digite o segundo número: ")
        leia(num2)
        escreva("Digite o terceiro número: ")
        leia(num3)

        maior = num1
        menor = num1

        se(num2 > maior)
            maior = num2
        se(num3 > maior)
            maior = num3

        se(num2 < menor)
            menor = num2
        se(num3 < menor)
            menor = num3

        escreva("O maior número é: ", maior)
        escreva("\nO menor número é: ", menor)
    }
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 622; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */