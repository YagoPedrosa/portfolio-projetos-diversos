programa
{
    real area, litros, valorT
    inteiro latasInteiras
    
    funcao inicio()
    {
        escreva("Quantos m² serão pintados: ")
        leia(area)
        
        litros = area / 3
        latasInteiras = (litros / 18) + 0.99 

        valorT = latasInteiras * 80

        escreva("Quantidade de latas necessárias: ", latasInteiras, "\n")
        escreva("Preço total: R$ ", valorT, "\n")
    }
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 406; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */