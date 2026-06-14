programa
{
    funcao inicio()
    {
        caracter turno
        escreva("Digite o turno que você estuda (M-matutino, V-Vespertino ou N-Noturno): ")
        leia(turno)

        se(turno == 'M' ou turno == 'm')
        {
            escreva("Bom Dia!")
        }
        senao se(turno == 'V' ou turno == 'v')
        {
            escreva("Boa Tarde!")
        }
        senao se(turno == 'N' ou turno == 'n')
        {
            escreva("Boa Noite!")
        }
        senao
        {
            escreva("Valor Inválido!")
        }
    }
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 549; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */