programa
{
    funcao inicio()
    {
        inteiro numero, raiz
        escreva("Digite um número inteiro: ")
        leia(numero)

        raiz = raizQuadrada(numero)

        se(raiz * raiz == numero)
        {
            escreva("O número é um quadrado perfeito.")
        }
        senao
        {
            escreva("O número não é um quadrado perfeito.")
        }
    }

    funcao inteiro raizQuadrada(inteiro n)
    {
        inteiro i = 0
        enquanto(i * i <= n)
        {
            se(i * i == n)
            {
                retorne i
            }
            i = i + 1
        }
        retorne -1
    }
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 632; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */