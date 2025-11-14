#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOJA753.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA753
Grava entrada de troco/sangria realizada no POS

@param cWebService	WebService para a importacao                 
@param cMetodo 		Metodo para a importacao                         
@param cXML 		XML que ira gerar o cadastro
@param aMatriz 		Array com os campos para processamento
@param cXML 		String XML de processamento
@param cMensagem	Mensagem de erro no processo.                  

@author Leandro.Moura
@since 01/04/2014
@version P11.80
*/
//-------------------------------------------------------------------		
Function LOJA753(cWebService, cMetodo, oXML, aMatriz,cXML, cMensagem)

Local aArea			:= GetArea()	// Armazena ultima area utilizada
Local aSimbs   		:= {} 			// Localizacoes - Array com os simbolos das formas de pgto.
Local aMoedas      	:= {}     		// Array com as moedas utilizadas no sistema
Local cCodOrigem  	:= ""			// Cod. do caixa origem
Local cCodDestin  	:= ""			// Cod. do caixa destino
Local cNameMov		:= ""			// Nome da movimentacao
Local lIncMov		:= .F.			// Informa se incluiu a movimentacao
Local nTpMov		:= 0			// Tipo de Movimentacao 1-Sangria 2-Ent. Troco
Local nDinheir    	:= 0			// Valor em Dinheiro
Local nCheques    	:= 0			// Valor em Cheques
Local nCartao     	:= 0			// Valor em Cartao
Local nVlrDebi    	:= 0			// Valor em Debitos
Local nFinanc     	:= 0			// Valor Financiado
Local nConveni    	:= 0			// Valor em Convenios
Local nVales      	:= 0			// Valor em Vales
Local nOutros     	:= 0			// Outros valores
Local nFor			:= 0			// Contador do For
Local nTamLtAg		:= 0			// Tamanho de LT_AGENCIA

Private nMoedaCorr	:= 1 			// Localizacoes - Moeda Corrente
Private cMoedaCorr 	:= ""         	// Localizacoes - Nome da Moeda Corrente
Private cSimbCorr	:= ""         	// Localizacoes - Símbolo da Moeda Corrente

ConOut("[LOJA753] - " + STR0001 ) 	// "Iniciando processamento..." 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento de moedas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTamLtAg		:= TamSx3("LT_AGENCIA")[1]
nMoedaCorr		:= 1
cMoedaCorr 		:= SuperGetMV("MV_MOEDA1")
cSimbCorr		:= "." + Space(nTamLtAg-1)

If cPaisLoc <> "BRA"

	ConOut("[LOJA753] - " + STR0002 ) 	// "Realizando tratamento de moedas..."

	For nFor := 1 To MoedFin()
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta array com as moedas do sistema ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(SuperGetMV("MV_MOEDA" + Str(nFor,1,0) ) )
	     	AAdd(aMoedas, Str(nFor,1,0) + " - " + SuperGetMv("MV_MOEDA"+Str(nFor,1,0) ) )
	     	
	     	If !Empty(SuperGetMv("MV_SIMB"+Str(nFor,1,0))) 
				AAdd(aSimbs,SuperGetMv("MV_SIMB"+Str(nFor,1,0)))	     	
	     	EndIf
	     	
	  	EndIf

	Next nFor
		
	nMoedaCorr := Val( SubStr(aMoedas[1],1,1) )
	cMoedaCorr := SuperGetMV("MV_MOEDA"+Str(nMoedaCorr,1,0))    
	
	If nMoedaCorr <> 1
		cSimbCorr	:= SuperGetMv("MV_SIMB"+Str(nMoedaCorr,1,0))
	Else 
		cSimbCorr	:= "."
	EndIf
	
	cSimbCorr  := cSimbCorr+Space(nTamLtAg-Len(cSimbCorr))
	
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento para o tipo de movimentacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If AllTrim(cMetodo) == "TENDERPICKUP"
	nTpMov := 1
	cNameMov := STR0003		//"Sangria "
Else
	nTpMov := 2
	cNameMov := STR0004		//"Entrada de Troco "
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Prrenche as variaveis conforme array ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCodOrigem	:= aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "cCodOrigem"} )][2]
cCodDestin  := aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "cCodDestin"} )][2]
nDinheir    := aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "nDinheir"	 } )][2]
nCheques    := aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "nCheques"	 } )][2]
nCartao     := aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "nCartao"	 } )][2]
nVlrDebi    := aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "nVlrDebi"	 } )][2]
nFinanc     := aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "nFinanc"	 } )][2]
nConveni    := aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "nConveni"	 } )][2]
nVales      := aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "nVales"	 } )][2]
nOutros     := aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "nOutros"	 } )][2]

ConOut("[LOJA753] - " + STR0005  + cNameMov + STR0006 + "...") 	// "Incluindo a " # "no sistema"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa rotina para inclusao do movimento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lIncMov := Frt050SE5(	nTpMov, cCodOrigem, cCodDestin, nDinheir, nCheques, nCartao,;
		   				nVlrDebi,nFinanc, nConveni, nVales, nOutros, aSimbs, .F., .T.)

If !lIncMov

	cMensagem := STR0007 + cNameMov + STR0006 + "."		//"Nao foi possivel incluir a"#"no sistema"

	ConOut("[LOJA753] - " + cMensagem )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera log de erro na tabela MEZ ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LJ741LgEr(.T., AllTrim(cWebService), AllTrim(cMetodo), "", cMensagem)

Else
	ConOut("[LOJA753] - " + cNameMov + STR0008  ) 	// " incluida com sucesso."
EndIf

ConOut("[LOJA752] - " + STR0009 ) 	// "Fim de processamento." 

RestArea(aArea)

Return           