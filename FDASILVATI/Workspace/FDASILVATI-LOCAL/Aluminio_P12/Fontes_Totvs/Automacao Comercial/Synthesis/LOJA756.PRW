#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOJA756.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA756
Grava Informacoes da abertura/fechamento de caixa

@param cWebService	WebService para a importacao                 
@param cMetodo 		Metodo para a importacao                         
@param cXML 		XML que ira gerar o cadastro
@param aMatriz 		Array com os campos para processamento
@param cXML 		String XML de processamento
@param cMensagem	Mensagem de erro no processo.                  

@author Leandro.Moura
@since 03/04/2014
@version P11.80
*/
//-------------------------------------------------------------------		
Function LOJA756(cWebService, cMetodo, oXML, aMatriz,cXML, cMensagem)

Local aArea			:= GetArea()   		// Armazena ultima area utilizada
Local aInfMov		:= {}				// Array com as informacoes para abertura/fechamento
Local cCaixa		:= ""				// Cod. do caixa	
Local cEstac		:= ""				// Cod. da estacao
Local cPDV			:= ""				// Cod. do PDV
Local cSerie		:= ""				// Serie do PDV
Local cTipo			:= ""				// Tipo "A" Abre ou "F" Fecha
Local cDoc  		:= ""				// Codigo do documento 
Local cHrMov		:= ""				// Hora da movimentacao
Local dDtMov		:= CtoD("")			// Data da movimentacao
Local lGrvMov		:= .F.				// Informa se gravou a abertura/fechamento de caixa
Local lOk			:= .T.

ConOut("[LOJA756] - " + STR0001 ) 	// "Iniciando processamento..." 

cCaixa := aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "LW_OPERADO"} )][2]

If AllTrim(cMetodo) == "OPENCASH"
	cTipo	:= "A"
	cDoc 	:= aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "LW_NUMINI"} )][2] 
	dDtMov	:= aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "LW_DTABERT"} )][2] 
	cHrMov	:= aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "LW_HRABERT"} )][2] 
	cSerie	:= aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "LW_SERIE"} )][2] 
Else
	cTipo	:= "F"
	cDoc 	:= aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "LW_NUMFIM" } )][2] 
	dDtMov	:= aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "LW_DTFECHA"} )][2] 
	cHrMov	:= aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "LW_HRFECHA"} )][2] 
EndIf

cEstac 	:= aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "LW_ESTACAO"} )][2] 
cPDV	:= Pad(aMatriz[1][3][aScan(aMatriz[1][3],{ |x| x[1] == "LW_PDV"} )][2],TamSX3("LW_PDV")[1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta array com as informacoes da abertura/fechamento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aInfMov :={	dDtMov	,;	// Data da Abertura/Fechamento
		   	cHrMov	,;	// Hora da Abertura/Fechamento
		   	cCaixa	,;	// Cod. do caixa
		   	cEstac	,;	// Estacao
		   	cSerie	,;	// Serie
		   	cPDV	,;	// PDV
		   	cDoc	 }	// Num. Inicial/Final

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no banco (SA6)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA6")
SA6->( dbSetOrder(1) )	//A6_FILIAL+A6_COD+A6_AGENCIA+A6_NUMCON
If !SA6->( dbSeek( FWXFilial("SA6") + cCaixa ) )  
	cMensagem := ("Cajero: "+cCaixa+" no localizado.") 
	lOk := .F.
EndIf

SetFunName("LOJA260")

ConOut("[LOJA756] - " + STR0002 + Iif( cTipo == "A" , STR0003  , STR0004 ) + STR0005 )		//"Realizando "#"a abertura"#"o fechamento "#" do caixa."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rotina para efetuar a abertura/fechamento do caixa³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOk
	lGrvMov := Cx_Abre_Fecha(cCaixa,cTipo,,,,,aInfMov)

	If !lGrvMov
	
		cMensagem := STR0006 + Iif( cTipo == "A" , STR0003  , STR0004 ) + STR0005		//"Nao foi possivel realizar "#"a abertura"#"o fechamento"#" do caixa."
	
		ConOut("[LOJA756] - " + cMensagem )
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera log de erro na tabela MEZ ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		LJ741LgEr(.T., AllTrim(cWebService), AllTrim(cMetodo), "", cMensagem)
	
	Else
		ConOut("[LOJA756] - " + Iif( cTipo == "A" , STR0007  , STR0008  ) + STR0009 )	//"Abertura"#"Fechamento"#" realizado com sucesso." 
	EndIf

EndIf

ConOut("[LOJA756] - " + STR0010 ) 	// "Fim de processamento." 

RestArea(aArea)

Return