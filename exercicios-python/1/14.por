programa
{
	
	funcao inicio()
	{
		real pesoPeixes, excesso, multa
		
		escreva("Digite aqui o peso dos peixes: ")
		leia(pesoPeixes)

		

		se(pesoPeixes > 50){
			excesso = pesoPeixes - 50
			multa = excesso * 4
			escreva("O excesso de peso foi de: "+excesso+"kg\n")
			escreva("O valor da multa que deverá ser paga é de R$ "+multa)
		}senao{
			escreva("O peso foi de: "+pesoPeixes+"kg\n")
		}

	}
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 404; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */