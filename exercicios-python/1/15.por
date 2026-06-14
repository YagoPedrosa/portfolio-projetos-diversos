programa
{
	
	funcao inicio()
	{
		real valorHora, horasTrabalhadas, salBruto, ir, inss, sindicato, salLiquido

		escreva("Digite o quanto você ganha por hora: ")
		leia(valorHora)

		escreva("Quantas horas trabalhou no mês: ")
		leia(horasTrabalhadas)

		salBruto = valorHora*horasTrabalhadas
		ir = salBruto*0.11
		inss = salBruto*0.08
		sindicato = salBruto*0.05
		salLiquido = salBruto - ir - inss - sindicato
		
		escreva("+ Salário Bruto: R$ "+salBruto+"\n")
		escreva("- IR (11%) : R$ "+ir+"\n")
		escreva("- INSS (8%) : R$ "+inss+"\n")
		escreva("- Sindicato ( 5%) : R$ "+sindicato+"\n")
		escreva("= Salário Liquido : R$ "+salLiquido+"\n")
	}
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 629; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */