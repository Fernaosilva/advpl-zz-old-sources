#INCLUDE "Protheus.ch"
#INCLUDE "GCPA011.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCPA011  ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa para gerar os pedidos de compra do Edital         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GCP - Gestão de Compras Publicas                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GCPA011(cEtapa)
Local aArea		:= GetArea()
Local aResiduos := {}
Local aParam    := {}
Local aRetParam := {}
Local aDados    := {}
Local aRatCTB	:= {}
Local aRatAux	:= {}
Local aCTBEnt	:= If(FindFunction("CTBEntArr"),CTBEntArr(),{})
Local cFileLog  := ""
Local cPath     := ""
Local cCondPag  := ""
Local cTes      := ""
Local cFornec   := ""
Local cLoja     := ""
Local cCodpro   := ""
Local cCodEdt   := ""
Local cNumProc  := ""
Local cFilEnt	:= ""
Local cQuebra   := ""
Local cNumPed   := ""
Local cPedidos  := ""
Local cNumSC 	:= ""
Local cItemSC 	:= ""
Local cFilBkp	:= cFilAnt
Local cFilPC	:= xFilial("SC7")
Local cCadastro := STR0002 //-- Pedido de Compra
Local cSep      := STR0003 //-- Pedidos de Compra Gerados:
Local cObs      := STR0001+Alltrim(CO1->CO1_CODEDT) //-- Ref. Edital
Local nItem		:= 1
Local nCampos	:= 0
Local nQuant    := 0
Local nVlUnit   := 0
Local nX		:= 0
Local nY		:= 0
Local lRet      := .F.                               
Local cTpCto  	:= ''
Local cQuery 	:= ""
Local nIndxItens:= 1
Local cAliasNw 	:= "TRB_SC1"
Local lRatItens	:= SuperGetMV("MV_GCPRATP",.F.,.F.)	//-- Rateio do pedido por edital
Local cGCPFiAP	:= SuperGetMV("MV_GCPFIAP",.F.,"C")		//-- Filial que administrara o pedido de compra
Local lPrjCni 	:= FindFunction("ValidaCNI") .And. ValidaCNI()
Local aPedAux	:= {} 
Local aPedCom	:= {} 
Local nPosPC	:= 0
Local lHlpSld	:= .T.
Local aAreaCO3:= CO3->(GetArea())
Local dDtEntreg	:= CTOD("  /  /  ")

Private lMsErroAuto := .F.
Private lMsHelpAuto := .T.

If	CO1->CO1_COPC == "C"
    MsgAlert(STR0008)						//"Este edital originou a geração de um Contrato, e não pode ser substituido para uma PC"
	lRet := .F.
Else
	lRet := .T.
EndIf

If	lRet
	//-- GCPA009. Retorna array com os fornecedores e dados dos pedidos a gerar
	MsgRun(STR0006,,{|| aDados := GCPA009()}) //"Verificando ganhadores..."
	If	Len(aDados) == 0
		lRet := .F.
	Endif	
EndIf

If	lRet
	//-- Solicita condicao de pagamento e tes para geracao do pedido de compra
	aPedCom := {}
	For nX := 1 To Len(aDados)
		lRet := .T.
		cFilEnt := xFilial("SC7",If(Empty(aDados[nX,14]),cFilAnt,aDados[nX,14]))
		//-- Formato do vetor aPedAux
		//-- [01] = Fornecedor
		//-- [02] = Loja
		//-- [03] = Filial de Entrega
		//-- [04] = Condicao de Pagamento
		//-- [05] = TES
		nPosPC := ASCan(aPedAux,{|x| x[1]+x[2]+x[3]==aDados[nX,1]+aDados[nX,2]+cFilEnt })
		
		If	nPosPC > 0
			cCondPag := aPedAux[nPosPC,4]
			cTes     := aPedAux[nPosPC,5]
		Else
			aRetParam:= {}
			aParam   := {}
			cCondPag := Space(3)
			cTes     := Space(3)
			//-- array com o retorno do parambox
			aAdd(aRetParam,cCondPag)  // Condicao de pagamento
			aAdd(aRetParam,cTes)      // TES
			//-- array com a configuracao do parambox
			aAdd(aParam,{1,STR0004,aRetParam[1],"@!","ExistCpo('SE4')","SE4","",50,.T.})						//"Cond.Pagto."
			aAdd(aParam,{1,STR0005,aRetParam[2],"@9","ExistCpo('SF4') .And. mv_par02<='500'","SF4","",50,.T.})	//"TES"
			
			If cGCPFiAP == "E" .And. PadR(cFilAnt,Len(AllTrim(cFilEnt))) # AllTrim(cFilEnt)
				SM0->(dbSetOrder(1))
				SM0->(dbSeek(cEmpAnt+AllTrim(cFilEnt)))
				cFilAnt := FWCodFil()
			EndIf
						
			//-- chamada da funcao parambox()
			lRet := ParamBox(aParam,cCadastro + " - " + Alltrim(aDados[nX,1]) + " - " + AllTrim(Posicione("SA2",1,xFilial("SA2") + aDados[nX,1],"A2_NOME")),@aRetParam,,,.T.,80,3)
			
			If	!lRet
				MsgAlert(STR0009)	//"Operacao cancelada pelo usuario"			
				lHlpSld := .F.
			EndIf

			If cFilAnt # cFilBkp
				SM0->(dbSeek(cEmpAnt+cFilBkp))
				cFilAnt := FWCodFil()
			EndIf
			
			If	lRet
				AAdd(aPedAux,{aDados[nX,1],aDados[nX,2],cFilEnt,aRetParam[1],aRetParam[2]})
				cCondPag := aRetParam[1]
				cTes     := aRetParam[2]
			EndIf
		EndIf
		
		If	lRet
			AAdd(aPedCom,{cCondPag,cTes})
		Else
			Exit
		EndIf
		
	Next

EndIf

//Verifica se é processo remanescente, busca o saldo do pedido de venda
If	lRet .And. CO1->CO1_REMAN        
	aResiduos := LimpRes(CO1->CO1_COPC,aDados)
	lRet      := Iif(Empty(aResiduos),.F.,aResiduos[1,1])
EndIf

If	!lRet .And. CO1->CO1_COPC == "P" .And. lHlpSld
    MsgAlert(STR0007)						//"Existe Pedido de Compra em aberto, deverá encerra-lo para gerar o remanescente"
	lRet := .F.
EndIf

DbSelectArea('CO3')
CO3->(DbSetOrder(1))
CO3->(DbGoTop())

//-- gera pedido para os primeiros colocados de cada produto
If	lRet .And. (CO1->CO1_COPC == "P" .Or. CO1->CO1_COPC == " ")

	Begin Transaction

	For nX := 1 To Len(aDados)			
		cFornec := aDados[nX,1]
		cLoja   := aDados[nX,2]
		cCodpro := aDados[nX,3]
		nQuant  := aDados[nX,4]
		nVlUnit := aDados[nX,5]
		cCodEdt := aDados[nX,6]
		cNumProc:= aDados[nX,7]    
		cFilEnt := xFilial("SC7",If(Empty(aDados[nX,14]),cFilAnt,aDados[nX,14]))
		cCondPag:= aPedCom[nX,1]
		cTes	:= aPedCom[nX,2]
			
    	// Posiciona no Edital
		CO1->(dbSetOrder(1))
		CO1->(MsSeek(xFilial("CO1")+cCodEdt+cNumProc))					

		If (cGCPFiAP := SuperGetMV("MV_GCPFIAP")) == "E"
			cFilPC := xFilial("SC7",cFilEnt)
		EndIf
			
		// Posiciona no Produto
		SB1->(dbSetOrder(1))
		If !SB1->(MsSeek(xFilial("SB1",cFilPC)+cCodPro))
			cGCPFiAP := "C"
		EndIf
	
		// Posiciona no SA2
		SA2->(dbSetOrder(1))
		If !SA2->(MsSeek(xFilial("SA2",cFilPC)+cFornec+cLoja))
			cGCPFiAP := "C"
		EndIf
		
		// Posiciona no particante
		dDtEntreg	:= CTOD("  /  /  ")
		If CO3->(MsSeek(xFilial('CO3')+cCodEdt+cNumProc+cCodPro+'2'+cFornec+cLoja))
			dDtEntreg	:= CO3->CO3_PRZENT
		Elseif CO3->(MsSeek(xFilial('CO3')+cCodEdt+cNumProc+cCodPro))
			While CO3->(!Eof()) .And. ;
			xFilial('CO3')+cCodEdt+cNumProc+cCodPro == CO3_FILIAL+CO3_CODEDT+CO3_NUMPRO+CO3_CODPRO
				If CO3->(CO3_TIPO) == '1' .And. Posicione('CO6',1,xFilial('CO6')+CO3->CO3_CODIGO,'CO6_FORNEC') == cFornec
					dDtEntreg	:= CO3->CO3_PRZENT
					Exit
				Endif
				CO3->(dbSkip())
			EndDo
		Endif
		
		// Verifica se ha data de entrega do participante
		dDtEntreg := Iif(!Empty(dDtEntreg),dDtEntreg,dDataBase)
			
		If cGCPFiAP == "C"
			cFilPC := xFilial("SC7")
		EndIf
	
		If cFilPC+cFornec+cLoja+cFilEnt <> cQuebra
			cQuebra := cFilPC+cFornec+cLoja+cFilEnt
				
			//-- Se filial administradora do PC for a solicitante, troca filial
			If cGCPFiAP == "E" .And. PadR(cFilAnt,Len(AllTrim(cFilEnt))) # AllTrim(cFilEnt)
				SM0->(dbSetOrder(1))
				SM0->(dbSeek(cEmpAnt+AllTrim(cFilEnt)))
				cFilAnt := FWCodFil()
			EndIf			
			
			//-- Preenche cabecalho
			aCab    := {}
	
			AAdd(aCab,{"C7_EMISSAO", dDataBase			,NIL})
			AAdd(aCab,{"C7_FORNECE", cFornec   			,NIL})
			AAdd(aCab,{"C7_LOJA"   , cLoja      		,NIL})
			AAdd(aCab,{"C7_CONTATO", SA2->A2_CONTATO	,NIL})
			AAdd(aCab,{"C7_COND"   , cCondPag   		,NIL})
			AAdd(aCab,{"C7_FILENT" , cFilEnt     		,NIL})
		
			aItens := {}
			aRatCTB	:= {}
	    Endif
	    	
		cC7Item := StrZero(nItem,TamSX3("C7_ITEM")[1])

		//Verifica se é processo remanescente, busca o saldo do pedido de compra  
		If CO1->CO1_REMAN
			nPos := aScan(aResiduos,{|x| x[2] == cCodPro .And. If(!Empty(aDados[nX,12]),x[4] == aDados[nX,12]+aDados[nX,13],.T.)})
			If Empty(nPos) //-- Se nao tem saldo para remanescente, pula
				nQuant := 0
			Else
				nQuant := aResiduos[nPos,3]
			EndIf
		EndIf
		
		
		If	nQuant > 0
			//-- Preenche itens
			aAdd(aItens,{})
			aAdd(aTail(aItens), {"C7_ITEM"		, cC7Item  		, Nil} ) 
			aAdd(aTail(aItens), {"C7_PRODUTO"	, cCodPro		, Nil} ) 
			aAdd(aTail(aItens), {"C7_FISCORI"	, xFilial("SC7",cFilBkp), Nil} )
			aAdd(aTail(aItens), {"C7_NUMSC"		, aDados[nX,12]	, NIL} )
			aAdd(aTail(aItens), {"C7_ITEMSC"	, aDados[nX,13]	, NIL} )
			aAdd(aTail(aItens), {"C7_QUANT"		, nQuant		, Nil} ) 
			aAdd(aTail(aItens), {"C7_PRECO"		, nVlUnit		, Nil} ) 
			aAdd(aTail(aItens), {"C7_DATPRF"	, dDtEntreg	, Nil} ) 
			aAdd(aTail(aItens), {"C7_TES"		, cTes			, Nil} ) 
			aAdd(aTail(aItens), {"C7_FLUXO"		, "S"			, Nil} ) 
			aAdd(aTail(aItens), {"C7_OBS"		, cObs			, Nil} ) 
			aAdd(aTail(aItens), {"C7_LOCAL"		, SB1->B1_LOCPAD, Nil} ) 
			aAdd(aTail(aItens), {"C7_CODED"		, cCodEdt		, Nil} )	
			aAdd(aTail(aItens), {"C7_NUMPR" 	, cNumProc		, Nil} ) 
			aAdd(aTail(aItens), {"C7_CC"		, aDados[nX,8]	, Nil} )
			aAdd(aTail(aItens), {"C7_CONTA"		, aDados[nX,9]	, Nil} )
			aAdd(aTail(aItens), {"C7_ITEMCTA"	, aDados[nX,10] , Nil} )
			aAdd(aTail(aItens), {"C7_CLVL"		, aDados[nX,11]	, Nil} )
			For nY := 1 To Len(aCTBEnt)
				If Len(aDados[nX])>14 .And. SC7->(FieldPos("C7_EC" +aCTBEnt[nY] +"CR")) > 0 
					aAdd(aTail(aItens),{"C7_EC"+aCTBEnt[nY]+"CR", aDados[nX,13 + (nY * 2)],Nil})
					aAdd(aTail(aItens),{"C7_EC"+aCTBEnt[nY]+"DB", aDados[nX,14 + (nY * 2)],Nil})   
				EndIf
			Next nY
			
			If lRatItens .And. Len(aDados[nX]) > 7 .And. AliasInDic("SCH") .And. !Empty(aRatAux := GCPA011RAT(cC7Item,cCodPro))
				aTail(aItens)[aScan(aTail(aItens),{|x| x[1] == "C7_CC"}),2] := CriaVar("C7_CC",.F.)
				aAdd(aRatCTB,{cC7Item,aRatAux})
			EndIf
			
			nItem	+= 1
		EndIf
			
		//-- Se ainda a itens a gerar, avalia a quebra de acordo com a filial de adm do pedido
		If nX < Len(aDados)
			If (cGCPFiAP := SuperGetMV("MV_GCPFIAP")) == "E"
				cFilPC := xFilial("SC7",If(Empty(aDados[nX+1,14]),cFilAnt,aDados[nX+1,14]))
			EndIf
				
			// Posiciona no Produto
			SB1->(dbSetOrder(1))
			If !SB1->(MsSeek(xFilial("SB1",cFilPC)+aDados[nX+1,3]))
				cGCPFiAP := "C"
			EndIf
		
			// Posiciona no SA2
			SA2->(dbSetOrder(1))
			If !SA2->(MsSeek(xFilial("SA2",cFilPC)+aDados[nX+1,1]+aDados[nX+1,2]))
				cGCPFiAP := "C"
			EndIf
				
			If cGCPFiAP == "C"
				cFilPC := xFilial("SC7",cFilBkp)
			EndIf
		EndIf
		
		If nX == Len(aDados) .Or. cFilPC+aDados[nX+1,1]+aDados[nX+1,2]+xFilial("SC7",If(Empty(aDados[nX+1,14]),cFilAnt,aDados[nX+1,14])) <> cQuebra
			If cGCPFiAP == "E" .And. Substr(cQuebra,1,FwSizeFilial()) # cFilAnt
				SM0->(dbSetOrder(1))
				SM0->(dbSeek(cEmpAnt+AllTrim(Substr(cQuebra,1,FwSizeFilial()))))
				cFilAnt := FWCodFil()
			EndIf
			nItem	:= 1                                       
	        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	        //³ Ponto de entrada para tratamento de campos ³
    	    //³ especificos na geracao do pedido de compra ³
        	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	        If	ExistBlock("GCP011PED")
	            aRet := ExecBlock("GCP011PED",.f.,.f.,{aCab,aItens,aRatCTB})    
				If	Valtype(aRet) == "A"
					aCab := aRet[1]
					aItens := aRet[2]
					aRatCTB := aRet[3]
				EndIf
	        EndIf				
			lMsErroAuto := .F.
			lMsHelpAuto := .T.
		    MSExecAuto({|v,x,y,z,w,a| MATA120(v,x,y,z,w,a)},1,aCab,aItens,3,.F.,aRatCTB)  
			
			If lMsErroAuto
				DisarmTransaction()
				lMsErroAuto := .F.
				lRet := .F.
			Else
				cPedidos += cSep + cNumPed
				cSep := ","	
			Endif
		EndIf
		//-- Restaura filial
		If cFilAnt # cFilBkp
			SM0->(dbSetOrder(1))
			SM0->(dbSeek(cEmpAnt+cFilBkp))
			cFilAnt := FWCodFil()
		EndIf
	Next nX

	End Transaction
EndIf

cFileLog := NomeAutoLog()

If !Empty(cFileLog) .And. !lRet
	MostraErro(cPath,cFileLog)
	Help(" ",1,"GCP11EDT")//"Não foi possível gerar o pedido para o Edital "
Endif

RestArea(aAreaCO3)
RestArea(aArea)

Return({lRet,cPedidos})

                
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GCPA011RATº Autor ³      Totvs         º Data ³  02/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa para obter o centro de custo solicitante do item  º±±
±±º          ³ e sua percentagem baseada na quantidade total daquele item,º±± 
±±º          ³ de acordo com as solicitações de compra                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GCP - Gestão de Compras Publicas                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
                
Function GCPA011RAT(cC7Item,cProduto)
Local cQry	  := ""
Local cInd	  := ""
Local nli	  := 0
Local nAux	  := 0
Local nSoma	  := 0
Local aAux	  := {} 
Local aRet	  := {}
Local aCTBEnt := If(FindFunction("CTBEntArr"),CTBEntArr(),{})
Local nItem	  := 1

cQry:="SELECT C1.C1_CC,"+char(13)+char(10) 	
cQry+="		C1.C1_CONTA,"+char(13)+char(10)  	
cQry+="		C1.C1_ITEMCTA,"+char(13)+char(10)  	
cQry+="		C1.C1_CLVL,"+char(13)+char(10)
For nAux := 1 To Len(aCTBEnt)
	If SC1->(FieldPos("C1_EC"+aCTBEnt[nAux]+"CR")) > 0
		cQry+="	C1.C1_EC"+aCTBEnt[nAux]+"CR, "
		cQry+="	C1.C1_EC"+aCTBEnt[nAux]+"DB, "
	EndIf
Next nAux
cQry+="		((C1.C1_QUANT/CO2.CO2_QUANT)*100) PERC"+char(13)+char(10) 
		
cQry+="	FROM "+RetSqlName("SC1")+" C1"+char(13)+char(10) 	
cQry+="	INNER JOIN "+RetSqlName("CO2")+" CO2"+char(13)+char(10) 
	
cQry+="	ON("+char(13)+char(10) 
cQry+="		C1.C1_CODED			= CO2.CO2_CODEDT"+char(13)+char(10) 
cQry+="		AND	C1.C1_NUMPR		= CO2.CO2_NUMPRO"+char(13)+char(10) 
cQry+="		AND	C1.C1_PRODUTO	= CO2.CO2_CODPRO"+char(13)+char(10) 
cQry+="		AND C1.C1_FILIAL	= CO2.CO2_FILIAL"+char(13)+char(10) 
cQry+="		AND C1.D_E_L_E_T_	= ' '"+char(13)+char(10)  	
cQry+="	)"+char(13)+char(10) 

cQry+="	WHERE CO2.CO2_CODEDT	= '"+CO1->CO1_CODEDT+"'"+char(13)+char(10) 
cQry+="	AND CO2.CO2_NUMPRO		= '"+CO1->CO1_NUMPRO+"'"+char(13)+char(10) 
cQry+="	AND CO2.CO2_CODPRO		= '"+cProduto+"'"+char(13)+char(10) 
cQry+="	AND CO2.CO2_FILIAL		= '"+xFilial("CO2")+"'"+char(13)+char(10) 
cQry+="	AND CO2.D_E_L_E_T_		= ' '"+char(13)+char(10) 
cQry+="	ORDER BY C1.C1_CC,"+char(13)+char(10) 
cQry+="				C1.C1_CONTA,"+char(13)+char(10) 
cQry+="				C1.C1_ITEMCTA,"+char(13)+char(10) 
cQry+="				C1.C1_CLVL"+char(13)+char(10) 

If Select("QRAT") > 0
	 QRAT->(DbCloseArea())
EndIf
cQry := ChangeQuery(cQry)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"QRAT",.T.,.T.) 

While QRAT->(!EOF()) 
	If !Empty(AllTrim(QRAT->C1_CC+QRAT->C1_CONTA+QRAT->C1_ITEMCTA+QRAT->C1_CLVL))
		If cInd == QRAT->C1_CC+QRAT->C1_CONTA+QRAT->C1_ITEMCTA+QRAT->C1_CLVL
			aRet[Len(aRet),3,2]+=NOROUND(QRAT->PERC,2)	
		Else 
			aAdd(aAux,{"CH_ITEMPD"	, cC7Item	   			   				, nil})
			aAdd(aAux,{"CH_ITEM"	, StrZero(nItem,TamSX3("CH_ITEM")[1])	, nil})
			aAdd(aAux,{"CH_PERC"	, NOROUND(QRAT->PERC,2)	  				, nil})
			aAdd(aAux,{"CH_CC"		, QRAT->C1_CC	   		  				, nil})
			aAdd(aAux,{"CH_CONTA"	, QRAT->C1_CONTA  		 				, nil})
			aAdd(aAux,{"CH_ITEMCTA"	, QRAT->C1_ITEMCTA 		 				, nil})
			aAdd(aAux,{"CH_CLVL" 	, QRAT->C1_CLVL			  				, nil})
			For nAux := 1 To Len(aCTBEnt)
				If SC1->(FieldPos("C1_EC"+aCTBEnt[nAux]+"CR")) > 0
					aAdd(aAux,{"CH_EC"+aCTBEnt[nAux]+"CR", QRAT->&("C1_EC"+aCTBEnt[nAux]+"CR"), nil})
					aAdd(aAux,{"CH_EC"+aCTBEnt[nAux]+"DB", QRAT->&("C1_EC"+aCTBEnt[nAux]+"DB"), nil})
				EndIf
			Next nAux
			aAdd(aRet,aAux)
			aAux := {}
			nItem += 1		
		EndIf
	EndIf 
	cInd:=QRAT->C1_CC+QRAT->C1_CONTA+QRAT->C1_ITEMCTA+QRAT->C1_CLVL
	QRAT->(DbSkip())
EndDo
If !Empty(aRet)
	
	For nli:=1 To Len(aRet)
		nSoma	+= aRet[nli,3,2]
		nAux	:= nli
	Next nli	
	
	If nSoma < 100
		aRet[nAux,3,2]	+= (100 - nSoma)
	ElseIf nSoma > 100
		aRet[nAux,3,2]	+= (nSoma - 100)
	End
EndIf
QRAT->(DbCloseArea())
Return aRet     
