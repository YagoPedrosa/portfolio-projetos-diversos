programa
{
	funcao inicio()
	{
		inteiro cont, x, dobro, triplo
		escreva("Informe um número: \n")
		leia(x)
		escreva("VALOR \t DOBRO \t TRIPLO\n")
		para(cont = x; cont >= 1; cont --){
			dobro = cont*2
			triplo = cont*3
			escreva(cont," \t ",dobro," \t ",triplo,"\n") 
			}		
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 285; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */