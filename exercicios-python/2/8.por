programa
{
    funcao inicio()
    {
        real preco1, preco2, preco3
        escreva("Digite o preço do primeiro produto: ")
        leia(preco1)
        escreva("Digite o preço do segundo produto: ")
        leia(preco2)
        escreva("Digite o preço do terceiro produto: ")
        leia(preco3)

        se(preco1 <= preco2 e preco1 <= preco3)
        {
            escreva("Você deve comprar o primeiro produto.")
        }
        senao se(preco2 <= preco1 e preco2 <= preco3)
        {
            escreva("Você deve comprar o segundo produto.")
        }
        senao
        {
            escreva("Você deve comprar o terceiro produto.")
        }
    }
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 670; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */