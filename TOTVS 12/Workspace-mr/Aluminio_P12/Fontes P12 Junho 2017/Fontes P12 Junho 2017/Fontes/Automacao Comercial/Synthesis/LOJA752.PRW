#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOJA752.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA752
Grava o cliente enviado pelo POS

@param cWebService	WebService para a importacao                 
@param cMetodo 		Metodo para a importacao                         
@param cXML 		XML que ira gerar o cadastro
@param aMatriz 		Array com os campos para processamento
@param cXML 		String XML de processamento
@param cMensagem	Mensagem de erro no processo.                  

@author Leandro.Moura
@since 19/03/2014
@version P11.80
*/
//-------------------------------------------------------------------		
Function LOJA752(cWebService, cMetodo, oXML, aMatriz,cXML, cMensagem)

Local aArea			:= GetArea()	// Armazena ultima area utilizada
Local aCliente		:= {}			// Array com os dados da ExecAuto
Local aImpCli		:= {}			// Array com os Impostos
Local aKeyImpCli	:= {}			// Array contendo a chave dos Impostos
Local cKeyImp		:= ""			// Chave do registro da SFH
Local cFilSFH		:= ""
Local cCodCli		:= ""			// Cod. do cliente
Local cLjCli		:= ""			// Loja do cliente
Local cDDI			:= ""  
Local cPais			:= ""
Local lAchou		:= .T.			// Informa se encontrou o cliente
Local lRet			:= .T.			// Variavel de retorno
Local nFor			:= 0           	// Contador do For
Local nCount		:= 0			// Contador do For
Local nPos			:= 0			// Contador do For

Private lMsErroAuto	:= .F.			// Variavel utilizada pela ExecAuto

Default cWebService := ""        
Default cMetodo     := ""
Default oXML        := Nil
Default aMatriz     := {}
Default cXML        := ""
Default cMensagem   := ""

ConOut("[LOJA752] - " + STR0001 ) 	// "Iniciando processamento..."

Begin Sequence

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o cod. e loja do cliente ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nFor := 1 to Len(aMatriz)
	
		If  (aMatriz[nFor][1] == "SA1") 
		
		    For nCount := 1 to Len(aMatriz[nFor][3])
		    
				If (aMatriz[nFor][3][nCount][1] == "A1_COD")
					cCodCli := PadR(aMatriz[nFor][3][nCount][2],TamSX3("A1_COD")[1]) //poe o PadR senao na alteracao o registro nao eh encontrado
		    		aMatriz[nFor][3][nCount][2] := cCodCli
		    	ElseIf (aMatriz[nFor][3][nCount][1] == "A1_LOJA")
		    		cLjCli := aMatriz[nFor][3][nCount][2]
		    	ElseIf (aMatriz[nFor][3][nCount][1] == "A1_DDI")
		    		cDDI := aMatriz[nFor][3][nCount][2]
		    	ElseIf (aMatriz[nFor][3][nCount][1] == "A1_PAIS")
		    		cPais := aMatriz[nFor][3][nCount][2]		    				    		
		    	EndIf	
		    	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso encontre, sai do For ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    	If !Empty(cCodCli) .AND. !Empty(cLjCli) .AND. !Empty(cDDI) .AND. !Empty(cPais)
		    		Exit    	
		    	EndIf
			
			Next nCount	
	
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso encontre, sai do For ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cCodCli) .AND. !Empty(cLjCli) .AND. !Empty(cDDI) .AND. !Empty(cPais)
	    	Exit
		EndIf
	
	Next nFor
	
	If Empty(cCodCli) .OR. Empty(cLjCli) 
		cMensagem := "[LOJA752] - " + STR0002	//"Cod. do cliente nao enviado no XML."
		Break
	EndIf

	ConOut("[LOJA752] - " + STR0003 + AllTrim(cCodCli) + STR0004 + AllTrim(cLjCli) ) 	// "Processando cliente: "#" loja: "
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no cliente ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA1")
	SA1->( dbSetOrder(1) )	//A1_FILIAL+A1_COD+A1_LOJA
   	lAchou	:= SA1->( dbSeek( FWXFilial("SA1") + cCodCli + cLjCli  ) )
	cFilSFH	:= FWXFilial("SFH")
	
	
	DbSelectArea("ACJ")
	ACJ->( dbSetOrder(1) )	
   	If !ACJ->(dbSeek(FWXFilial("ACJ") + cDDI ) )
	
		DbSelectArea("SYA")
		SYA->( dbSetOrder(1) )	
		SYA->(dbSeek(FWXFilial("SYA") + cPais ) )
	
		RecLock("ACJ",.T.)
	  
	  	ACJ->ACJ_FILIAL 	:= FWXFilial("MF1")
	  	ACJ->ACJ_DDI 		:= cDDI
	  	ACJ->ACJ_PAIS		:= SYA->YA_DESCR
	  	ACJ->ACJ_PAIS_I		:= SYA->YA_DESCR
	  	ACJ->ACJ_PAIS_E		:= SYA->YA_DESCR
	  
	  	ACJ->(MsUnLock())
	
	EndIf
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Preenche array de acordo com o aMatriz ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nFor := 1 to Len(aMatriz)
		
		If (aMatriz[nFor][1] == "SA1")
		    For nCount := 1 to Len(aMatriz[nFor][3])
				LJ752AddCp(aCliente, aMatriz[nFor][3][nCount][1], aMatriz[nFor][3][nCount][2], (aMatriz[nFor][3][nCount][4]=="1") )
			Next nCount

		ElseIf (aMatriz[nFor][1] == "SFH")
		    For nCount := 1 to Len(aMatriz[nFor][3])
				cKeyImp := cFilSFH
				
				nPos := Ascan( aMatriz[nFor][3] ,{|x| Trim(x[1])== "FH_CLIENTE"})
				cKeyImp += PadR(aMatriz[nFor][3][nPos][2],TamSX3("A1_COD")[1])

				nPos := Ascan( aMatriz[nFor][3] ,{|x| Trim(x[1])== "FH_LOJA"})
				cKeyImp += aMatriz[nFor][3][nPos][2]
				
				nPos := Ascan( aMatriz[nFor][3] ,{|x| Trim(x[1])== "FH_IMPOSTO"})
				 //Valida esse campo pois se ele estiver em branco não foi enviado nenhum imposto do cliente
				If Empty(AllTrim(aMatriz[nFor][3][nPos][2]))
				   Loop
				Else
					cKeyImp += aMatriz[nFor][3][nPos][2]
				EndIf
				
				nPos := Ascan( aMatriz[nFor][3] ,{|x| Trim(x[1])== "FH_ZONFIS"})
				cKeyImp += aMatriz[nFor][3][nPos][2]
				
				LJ752AddCp(aImpCli, aMatriz[nFor][3][nCount][1], aMatriz[nFor][3][nCount][2], (aMatriz[nFor][3][nCount][4]=="1") )
				
				If Ascan(aKeyImpCli, {|x| x == cKeyImp}) == 0
					//Faco a validacao do cadastro do imposto pelo indice 3 da Tabela SFH - FH_FILIAL+FH_CLIENTE+FH_LOJA+FH_IMPOSTO+FH_ZONFIS
					AAdd(aKeyImpCli , cKeyImp )
				EndIf
			Next nCount
		EndIf

	Next nFor
	
	ConOut("[LOJA752] - " + STR0005 ) 	// "Rotina automatica para gravacao"
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chama ExecAuto de Clientes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAchou
		Mata030(aCliente,4)
	Else
		Mata030(aCliente,3)
	EndIf

	If lMsErroAuto
		cMensagem := "[LOJA752] - " + CRLF + MostraErro()
		Break
	Else
   		ConOut("[LOJA752] - " + STR0006 ) 	// "Cliente processado com sucesso" 
   		
   		//Inclui SFH
   		For nCount:= 1 to Len(aKeyImpCli)
			dbSelectArea("SFH")
			SFH->(dbSetOrder(3))	//FH_FILIAL+FH_CLIENTE+FH_LOJA+FH_IMPOSTO+FH_ZONFIS
		   	lAchou := SFH->(dbSeek(aKeyImpCli[nCount]))
		   	
		   	If lAchou
		   		Mata999(aImpCli,4)
		   	Else
		   		Mata999(aImpCli,3)
		   	EndIf
		   	
	   		If lMsErroAuto
				cMensagem := "[LOJA752] - " + CRLF + MostraErro()
				Break
			EndIf
		Next nCount
	EndIf

Recover

	lRet := .F.	
	
	ConOut(cMensagem)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera log de erro na tabela MEZ ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LJ741LgEr(.T., AllTrim(cWebService), AllTrim(cMetodo), "", cMensagem)

End Sequence

ConOut("[LOJA752] - " + STR0007 ) 	// "Fim de execucao." 

RestArea(aArea)

Return lRet           

//-------------------------------------------------------------------
/*{Protheus.doc} LJ752AddCp
Adiciona o campo para gravacao. 

@param aGrva	Array com os dados para adicionar
@param cCampo 	Campo para gravacao
@param xValor 	Valor de gravacao
@param lObgt 	Informa se o campo eh obrigatorio

@author Leandro.Moura
@since 19/03/2014
@version P11.80
*/
//-------------------------------------------------------------------
Static Function LJ752AddCp(aGrva, cCampo, xValor, lObgt)

Local aArea := SX3->(GetArea())
Local cTipo := ""
Local xNewValor

Default aGrva	     := {}
Default cCampo       := ""
Default xValor       := "" 
Default lObgt		 := .F.

If  lObgt .OR. !Empty(xValor)

	cTipo := TamSX3(PadR(cCampo,10))[3]
	
	If !(cTipo == ValType(xValor))
		If cTipo == "C"
			xNewValor := " "
		ElseIf cTipo == "D"
			xNewValor := Stod("")
		ElseIf cTipo == "N"
			xNewValor := 0
		EndIf
	Else
		xNewValor := xValor		
	EndIf

	aadd(aGrva,{cCampo,xNewValor,Nil})
EndIf

RestArea(aArea)
Return