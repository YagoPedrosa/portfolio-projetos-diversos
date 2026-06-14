programa
{
    funcao inicio()
    {
        // Variáveis
        real tamanhoArquivo, velocidadeLink, tempoSegundos, tempoMinutos

        // Entrada
        escreva("Digite o tamanho do arquivo para download (em MB): ")
        leia(tamanhoArquivo)
        
        escreva("Digite a velocidade do link de Internet (em Mbps): ")
        leia(velocidadeLink)

        // Cálculo do tempo de download em segundos
        // 1 Mbps = 0.125 MB/s (conversão de bits para bytes)
        tempoSegundos = tamanhoArquivo / (velocidadeLink * 0.125)

        // Conversão de segundos para minutos
        tempoMinutos = tempoSegundos / 60

        // Saída
        escreva("O tempo aproximado de download é: ", tempoMinutos, " minutos.\n")
    }
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 587; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */