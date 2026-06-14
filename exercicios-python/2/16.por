programa
{
    funcao inicio()
    {
        real nota1, nota2, media
        caracter conceito

        // Entrada das duas notas parciais
        escreva("Digite a primeira nota: ")
        leia(nota1)
        escreva("Digite a segunda nota: ")
        leia(nota2)

        // Cálculo da média
        media = (nota1 + nota2) / 2

        // Atribuição de conceito de acordo com a média
        se(media >= 9.0 e media <= 10.0)
        {
            conceito = 'A'
        }
        senao se(media >= 7.5 e media < 9.0)
        {
            conceito = 'B'
        }
        senao se(media >= 6.0 e media < 7.5)
        {
            conceito = 'C'
        }
        senao se(media >= 4.0 e media < 6.0)
        {
            conceito = 'D'
        }
        senao
        {
            conceito = 'E'
        }

        // Exibição do resultado
        escreva("Média: ", media, "\n")
        escreva("Conceito: " + conceito)
    }
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 623; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */