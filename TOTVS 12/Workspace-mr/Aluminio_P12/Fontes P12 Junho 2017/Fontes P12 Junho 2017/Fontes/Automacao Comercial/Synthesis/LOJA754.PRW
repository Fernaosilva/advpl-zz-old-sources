#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOJA754.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA754
Grava cabecalho do Promo enviado pelo POS

@param cWebService	WebService para a importacao                 
@param cMetodo 		Metodo para a importacao                         
@param cXML 		XML que ira gerar o cadastro
@param aMatriz 		Array com os campos para processamento
@param cXML 		String XML de processamento
@param cMensagem	Mensagem de erro no processo.                  

@author Carlos.Gorgulho
@since 01/04/2014
@version P11.80
*/
//-------------------------------------------------------------------		
Function LOJA754(cWebService, cMetodo, oXML, aMatriz,cXML, cMensagem)

Local aArea			:= GetArea()			// Armazena ultima area utilizada
Local aCposMEI		:= {}					// Array com os campos para gravacao da MEI
Local cMacro		:= ""					// Macro para gravacao do campo
Local lOk			:= .T.					// Informa se o processamento esta OK
Local nFor			:= 0					// Contador do For
Local nCount		:= 0					// Contador do For

ConOut("[LOJA754] - " + STR0001 ) 	// "Iniciando processamento..." 

ConOut("[LOJA754] - " + STR0002 ) 	// "Realizando validacao..." 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao antes da gravacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lOk := LJ754VldPrm(aMatriz,@cMensagem)

If lOK

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Preenche array de gravacao  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nFor := 1 to Len(aMatriz)
		
		If (aMatriz[nFor][1] == "MEI")
	
		    For nCount := 1 to Len(aMatriz[nFor][3])
				aADD(aCposMEI,{aMatriz[nFor][3][nCount][1], aMatriz[nFor][3][nCount][2]})
			Next nCount	
	
		EndIf
		
	Next nFor
	
	If !Empty(aCposMEI)
	
		ConOut("[LOJA754] - " + STR0003 ) 	// "Gravando a tabela MEI..."
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava campos na tabela MEI  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("MEI",.T.)

			For nFor := 1 to Len(aCposMEI)
				&(aCposMEI[nFor][1]) := aCposMEI[nFor][2]
			Next nFor

		MEI->( MsUnLock() )
	
	EndIf
	
EndIf

If !Empty(cMensagem)

	ConOut("[LOJA754] - " + cMensagem )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera log de erro na tabela MEZ ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LJ741LgEr(.T., AllTrim(cWebService), AllTrim(cMetodo), "", cMensagem)

Else
	ConOut("[LOJA754] - " + STR0004 ) 	// "Cab. Promo incluido com sucesso."
EndIf

ConOut("[LOJA754] - " + STR0005 ) 	// "Fim de processamento." 

RestArea(aArea)

Return           

//-------------------------------------------------------------------
/*{Protheus.doc} LJ754VldPrm
Valida as informacoes antes da gravacao

@param aMatriz 		Array com os campos para processamento

@author Carlos.Gorgulho
@since 02/04/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function LJ754VldPrm(aMatriz,cMensagem)

Local aArea			:= GetArea()	// Armazena ultima area utilizada
Local lRet			:= .T.	   		// Variavel de retorno 
Local lObgt			:= .F.			// Verifica se o campo eh obrigatorio
Local nFor			:= 0			// Contador do For
Local nCount		:= 0			// Contador do For

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida os campos obrigatorios  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor := 1 to Len(aMatriz)
	
	If (aMatriz[nFor][1] == "MEI")

	    For nCount := 1 to Len(aMatriz[nFor][3])
	    
	    	lObgt := aMatriz[nFor][3][nCount][4] == "1"
	    	
	    	If lObgt .AND. Empty(aMatriz[nFor][3][nCount][2])
	    		lRet := .F.
	    		cMensagem := "Campo obrigatorio: " + aMatriz[nFor][3][nCount][1] 
	    		Exit
	    	EndIf	

		Next nCount	

	EndIf

	If !lRet
		Exit	
	EndIf
	
Next nFor

RestArea(aArea)

Return lRet