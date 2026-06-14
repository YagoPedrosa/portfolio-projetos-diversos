programa
{
    funcao inicio()
    {
        // Variáveis
        real area, litros, litros_com_folga
        inteiro latas, galoes, latas_misto, galoes_misto
        real custo_latas, custo_galoes, custo_misto
        
        // Entrada
        escreva("Digite o tamanho da área em metros quadrados: ")
        leia(area)

        // Cálculo da quantidade de tinta com folga de 10%
        litros = area / 6
        litros_com_folga = litros * 1.1

        // Situação 1: Apenas latas de 18 litros
        latas = (litros_com_folga / 18) + 0.9999 // Arredonda para cima
        custo_latas = latas * 80

        // Situação 2: Apenas galões de 3,6 litros
        galoes = (litros_com_folga / 3.6) + 0.9999 // Arredonda para cima
        custo_galoes = galoes * 25

        // Situação 3: Mistura de latas e galões
        latas_misto = (litros_com_folga / 18) // Quantidade inteira de latas
        galoes_misto = ((litros_com_folga - (latas_misto * 18)) / 3.6) + 0.9999 // Arredonda para cima
        custo_misto = (latas_misto * 80) + (galoes_misto * 25)

        // Saída
        escreva("Quantidade e custo (somente latas de 18L): ", latas, " latas - R$ ", custo_latas, "\n")
        escreva("Quantidade e custo (somente galões de 3,6L): ", galoes, " galões - R$ ", custo_galoes, "\n")
        escreva("Quantidade e custo (mistura de latas e galões): ", latas_misto, " latas e ", galoes_misto, " galões - R$ ", custo_misto, "\n")
    }
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 499; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */