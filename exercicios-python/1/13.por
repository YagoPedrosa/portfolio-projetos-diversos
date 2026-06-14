programa
{
	
	funcao inicio()
	{
		real altura, pesoH=72.7, pesoIdealH, pesoIdealM, pesoM=62.1

		escreva("Digite aqui a sua altura: ")
		leia(altura)

		pesoIdealH = (pesoH*altura)-58
		pesoIdealM = (pesoM*altura)-44.7

		escreva("Se homem seu peso ideal é: "+pesoIdealH+"kg\n")
		escreva("Se mulher seu peso ideal é: "+pesoIdealM+"kg")
	}
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 343; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */