programa
{
	funcao inicio()
	{
		inteiro cont, x, res
		escreva("Informe o número que deseja obter a tabuada da divisão: \n")
		leia(x)
		escreva("TABUADA DO ",x, "\n")
		para(cont = x; cont <= 10*x; cont+=x){
			res = cont / x
			escreva(cont," / ",x," = ",res,"\n") 
			}		
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 280; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */