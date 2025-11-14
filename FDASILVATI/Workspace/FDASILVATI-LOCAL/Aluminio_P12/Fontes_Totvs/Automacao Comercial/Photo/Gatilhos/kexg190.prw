# Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ KEXG190	³ Autor ³ Danilo Calil          ³ Data ³ 17/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Altera o vendedor do item do orcamento, quando eh um item  ³±±
±±³          ³ de envelope (*) executado por gatilho no LR_PRODUTO		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Chamada   ³ Gatilho no LR_PRODUTO  									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Kexg190()									              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGALOJA 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Function Kexg190()

Local aArea     	:= GetArea()											//Utilizado para o RestArea
Local aAreaPA1  	:= PA1->(GetArea())									//Realiza o RestArea do PA1
Local nPEnvelo  	:= Ascan(aHeaderDet,{|x|Alltrim(x[2]) == "LR_ENVELO"})	//Busca a posicao no aHeaderDet do LR_ENVELO
Local nPVend    	:= Ascan(aHeader,{|x|Alltrim(x[2]) == "LR_VEND"})    	//Busca a posicao no aHeader o LR_VEND
Local nPProd    	:= Ascan(aHeader,{|x|Alltrim(x[2]) == "LR_PRODUTO"}) 	//Busca a posicao no aHeader o LR_PRODUTO
Local cEnveCli  	:= ""                                                   //Dados do Envelope/Cliente
Local cReturn		:= SPACE(TamSx3("L1_VEND")[1])							//Retorna a funcao que o chamou
Local nX																	//Contador
Local lMv_KVenCap	:= SuperGetMV("MV_KVENCAP",,.F.)                       //MV_KVENCAP

If lMv_KVenCap
	If !PA1->(EOF())
		cEnveCli := PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI   	//Ordem 1
	EndIf
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona no ultimo Envelope, caso existem outros³
	//³cancelamento                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If !Empty(cEnveCli)
	
		DbSelectArea("PA1")
		DbSetOrder(1)
		Do While !EOF() .AND. PA1->PA1_FILIAL + PA1->PA1_ENVELO + PA1->PA1_CODCLI == cEnveCli
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Precificacao ou Orcamento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
			If PA1->PA1_FLGSTA $ "P|O" 
				Exit		
			EndIf
			DbSkip()
		
		End
	
		If nPEnvelo > 0 .AND. nPVend > 0
		
			For nX := 1 to Len(aCols) // nContIte
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se esta deletado no aCols³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
				If (aCols[nX][Len(aCols[nX])])
					Loop			
				Endif	    		
	
				If Alltrim(aColsDet[nX,nPEnvelo]) == Alltrim(PA1->PA1_ENVELO)		
					aCols[nX,nPVend] := PA1->PA1_VEND		
				EndIf
			
			Next nX
		
		EndIf
		
		cReturn := PA1->PA1_VEND
	
	EndIf
Else
	If nPVend > 0
		cReturn := aCols[n,nPVend]
    EndIf
EndIf

RestArea(aAreaPA1)
RestArea(aArea)

Return(cReturn)