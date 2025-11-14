#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

/*/{Protheus.doc} SmIPDV520
Rotina de envio de estoque no processo de integração PDV.

@author Antonio C Ferreira (acferreira)
@since 19/09/2014
@version 1.0
/*/

MAIN Function SmIntegEst(cSMEmpresa, cSMFilial, lJob, oLoggerPDV)
	Local aArea
	Local oWS
	Local oJSON       := Array(#)
	Local oLicense    := SmGetLicense()
	Local cEntidade
	Local cToken
	Local cIPDVEntid  := ""
	Local cIPDVToken  := ""
	Local cAux        := ""
	Local cError      := ""  //Mensagem de erro
	Local cJSON       := ""  //Estrutura JSON
	Local cPrivateKey := oLicense:GetHDSerial() + oLicense:GetCNPJ() //Chave para decriptografar o Token.
	Local lContinua   := .T.
	Local cMensagem
	Local nEstoque
	Local oEstoque
	Local cChave
	Local nA
	Local aRegs
	Local cIntegra
	Local oLogger
	Local cMsgCiaShop
	Local lHasCShop
	Local lHasPDV
	Local aFiliais
	Local cUrl
	Local cfilBusca
	Local aFiliais
	Local cFantBKP
	Local nX
	Local nI
	Local aDados     := {}
	Local cLocal     := ""
	Local cLote      := ""
	Local cSaldo     := ""
	Default oLoggerPDV := Logger():New()
	Default lJob := .T.

	//Executa como job
	If Empty(cSMEmpresa) .And. lJob .And. !Empty(cEmpAnt)
		lHasPDV    := SmPDV()
		lHasCShop := HasCShop()
	
		If !lHasPDV .And. !lHasCShop
			Return
		EndIf

		If !HasThread()
			StartJob("SmIntegEst", GetEnvServer(), .F., cEmpAnt, SubStr(cFilAnt, 3), .T.)
		EndIf
		Return
	EndIf

	If  ValType(cSMEmpresa) != "U"
		ConOut("Iniciando integração de estoque...")
		SmEnvIni(cSMEmpresa, cSMFilial, "IPDV" /*cFunName*/, "Administrador  " /*cUser*/)
	EndIf
	aFiliais   := XSELECT #(XX2_GRUPO+XX2_CODFIL), #(nil), #(nil)FROM (TAB XX2 WHERE XX2_GRUPO == ?cEmpAnt? .And. XX2_ACCESS != '2')
	cFantBKP   := cFilAnt
	lHasPDV    := SmPDV()
	lHasCShop  := HasCShop()

	If !lHasPDV .And. !lHasCShop
		Return
	EndIf

	If SmIsImporting()
		Return
	EndIf

	SmSetExporting(.T.)

	cUrl   := Alltrim(GetMV("MV_URLSAAS"))
	aArea      := GetArea()
	cEntidade  := ""
	cToken     := ""
	cMensagem  := ""
	nEstoque   := 0
	oEstoque   := nil
	cChave     := ""
	nA         := 0
	aRegs      := {}
	cIntegra   := ""
	oLogger    := Logger():New()
	oLoggerPDV := Logger():New()

	If lHasPDV
		cUrl := Alltrim(GetMV("MV_URLSAAS"))
		oWS  := WSINTEGRACAOPDV():New()
	EndIf

	If SmlastImport("CIASHOP",, .T.)
		SmImpPool(.F.)
	EndIf

	DbSelectArea("SZR")  //Estoque da integracao
	DbSetOrder(2)  //ZR_FILIAL+ZR_CODPROD+ZR_LOCAL+ZR_LOTE

	DbSelectArea("SB2")  //Estoque
	DbSetOrder(4)  //B2_FILIAL+B2_MSEXP+B2_CODPROD

	Begin Sequence
		
	If !lHasPDV ;
			.And. !lHasCShop
		//
		Break
	EndIf

	While lContinua
		dbSelectArea("SB2")
		cfilBusca := xFilial("SB2")
		dbSeek(cfilBusca)

		If Len(Alltrim(cFilBusca)) == 2 .And. lHasPDV//Verifica se é centralizado
			//TODO - Preencher aFiliais com todas as filiais que possuem token
			nFiliais:= Len(aFiliais)	
			For nX:= 1 To nFiliais
				cFilAnt:= aFiliais[nX][1]
				cJSON := SmSysGet("\system\libControl\tokenkey.dat", .T.)

				If  cJSON == nil
					cMensagem := "Arquivo de criptografia do token nao encontrado!"
					oLoggerPDV:Put("Envio Estoque:Erro - ", cMensagem)
				Else
					If  !( SmJSON2Obj(cJSON, @oJSON, @cError) )
							cMensagem := "Arquivo de criptografia do token invalido! " + cError
							oLoggerPDV:Put("Envio Estoque:Erro - ", cMensagem)
					Else
						If SmTokenPDV(oJson, @cIPDVEntid, @cIPDVToken)
							If !Empty(cIPDVToken)
								aFiliais[nX][2]:= cIPDVToken 
								aFiliais[nX][3]:= cIPDVEntid    
							EndIf 
						Else
							cMensagem := "Problema na obtencao da Entidade e do Token no arquivo de criptografia!"
							oLoggerPDV:Put("Envio Estoque:Erro - ", cMensagem)
							Break
						EndIf
					EndIf
				EndIf
			Next nX
			cFilAnt:= cFantBKP
		ElseIf  lHasPDV
			If ( Sm520IToken(@cEntidade, @cToken, @cMensagem) )
				aFiliais := { { cFilAnt,  cToken, cEntidade} }
			Else
				cMensagem := "Problema na obtencao da Entidade e do Token no arquivo de criptografia!"
				oLoggerPDV:Put("Envio Estoque:Erro - ", cMensagem)
				Break
			EndIf
		Endif

//---------------------- Atualizar a tabela de estoque da integracao ---------------------------

		While !( Eof() ) .And. B2_FILIAL == cfilBusca .And. Empty(B2_MSEXP)

			cIntegra := Posicione("SB1",1,B2_CODPROD,"B1_IPDV")
			nEstoque := SmEstSB2()

			If SB1->B1_ICSHOP == "1" .And. SB1->B1_ATVCSHP == "1" .And. lHasCShop
				SmGrvCSExp("SB2", { SB2->(Recno()) }, oLogger)
			Endif

			If  Empty(cIntegra) .Or. (cIntegra != "1") .Or. ((nEstoque == B2_QESTINT) .And. nEstoque > 0) .Or. SB1->B1_LOCAL != SB2->B2_LOCAL

				If  SimpleLock()
					SB2->B2_MSEXP := DtoS(Date())
					MsUnLock()
					dbSeek(cfilBusca)
				Else
					DbSkip()
				EndIf
                
				Loop
			EndIf

			If  !( SimpleLock() )  //Se não consigo travar o registro, neste momento, passo para o proximo
				DbSkip()
				Loop
			EndIf
        
			If  !( SZR->(DbSeek(SB2->(B2_FILIAL+B2_CODPROD+B2_LOCAL+B2_LOTE))) )
				SZR->( RecLock("SZR",.T.) )
				SZR->ZR_FILIAL  := B2_FILIAL
				SZR->ZR_CODPROD := B2_CODPROD
				SZR->ZR_LOCAL   := B2_LOCAL
				SZR->ZR_LOTE    := B2_LOTE
			Else
				nA := 0
				While (++nA <= 30) .And. !( SZR->(SimpleLock()) )
					Sleep(200)
				End
            
				If  !( SZR->(SimpleLock()) )
					DbSkip()
					Loop
				EndIf
			EndIf

			SZR->ZR_STATUS  := "1"      //Pendente
			SZR->ZR_QESTOQ  := nEstoque
			SZR->ZR_DTATUAL := Date()
			SZR->ZR_HRATUAL := Time()
			SZR->( MsUnLock() )

			SB2->B2_QESTINT  := nEstoque      //Salve o estoque backup da integracao
			SB2->B2_MSEXP     := DtoS(Date())  //Sai da selecao de atualizacao
			MsUnLock()
        
			dbSeek(cfilBusca)  //Primeiro disponivel do indice, se tiver!

		End
    
		If lHasPDV
			If !Empty(cUrl)
				If Right(cUrl, 1) != "/"
					cUrl += "/"
				EndIf
				oWS:_URL := cURL + "wspdv/INTEGRACAOPDV.apw"
			EndIf
//---------------------- Envio do estoque para o servidor de integracao ---------------------------
			dbSelectArea("SB1")
			dbSetOrder(1)

			DbSelectArea("SZR")  //Estoque da integracao
			DbSetOrder(1)  //ZR_FILIAL+ZR_STATUS+ZR_CODPROD+ZR_LOCAL+ZR_LOTE

			
	//---------------------- Envio do estoque para o servidor de integracao ---------------------------
	    
				oWS:oWSXESTOQUE:oWSESTOQUE := INTEGRACAOPDV_ARRAYOFSTRESTOQUE():New()
	    
				While !( Eof() ) .And. ZR_FILIAL == cfilBusca .And. (ZR_STATUS == "1")
	
					aRegs := {}
					aDados := {}
					For nI := 1 To Len(aFiliais)
						If Empty(aFiliais[nI, 2])
							Loop
						EndIf
						cFilAnt := aFiliais[nI, 1]							
						cEntidade := aFiliais[nI, 3]
						cToken := aFiliais[nI, 2]
						//TODO - Levantar todas as filiais que tem token e fazer o envio para cada uma
						// cFilAnt := XX2_GRUPO + XX2_FILIAL
						//Variar cFilAnt, token, código da entidade e valor do cfilBusca (xFilial("SB2")) na filial 
						
						cfilBusca := (xFilial("SB2"))
			    		DbSelectArea("SZR")  //Estoque da integracao
						dbSeek(cfilBusca)
						
						While !( Eof() ) .And. (ZR_STATUS == "1") .And. (Len(oWS:oWSXESTOQUE:oWSESTOQUE:oWSSTRESTOQUE) < 100)
	          			
							SB1->(dbSeek(xFilial("SB1") + SZR->ZR_CODPROD))
		        			cChave := SmGetPDVChv(cEntidade, "SB1")
		        			DbSelectArea("SZR")  //Estoque da integracao
		
							oEstoque := INTEGRACAOPDV_STRESTOQUE():New()
		        
							oEstoque:cORIGEM  := cEntidade
							oEstoque:cCHAVE   := cChave
							oEstoque:cARMAZEM := ZR_LOCAL
							oEstoque:cLOTE    := ZR_LOTE
							oEstoque:nESTOQUE := ZR_QESTOQ
							cChave:= Alltrim(cChave)
							cLocal:= Alltrim(ZR_LOCAL)
							cLote:= Alltrim(ZR_LOTE)
							cSaldo:= cValToChar(ZR_QESTOQ)
							aadd(oWS:oWSXESTOQUE:oWSESTOQUE:oWSSTRESTOQUE, oEstoque)
							
		            		If nI == 1 //Necessário somente 1 vezes, mesmo que possua diversas filiais centralizadas.
								aadd(aRegs, Recno())							
								aadd(aDados, "ID Integracao: " + cChave + "   " +"Saldo: " + cSaldo + "   " + "Armazem: " + cLocal + "   " + "Lote: " + cLote)
							EndIf
							
							DbSkip()  //Primeiro disponivel do indice, se tiver!
		
						EndDo
		        
						oWS:cCODIGO  := cEntidade
						oWS:cTOKEN   := cToken
		        
						If  !( oWS:ENVIARESTOQUE() )
							cMensagem := "Problema para enviar o estoque!" + CRLF
							If  !( Empty(GetWSCError(3)) )
								cMensagem += SubStr( GetWSCError(3), At(":", GetWSCError(3) ) + 1 )
								oLoggerPDV:Put("Envio Estoque:Erro - ", cMensagem)
							EndIf
							Break
						EndIf
	        			oWS:oWSXESTOQUE:oWSESTOQUE := INTEGRACAOPDV_ARRAYOFSTRESTOQUE():New()
	        		Next nI
	        		
	        		cFilAnt := cFantBKP	        		
					
	        		
					For nA := 1 to Len(aRegs)
	        		
						DbGoTo(aRegs[nA])
	        		
						If  !( SimpleLock() )  //Se não consigo travar o registro, neste momento, passo para o proximo
							Loop
						EndIf
	            	
						SZR->ZR_STATUS  := "2"  //Enviado
						SZR->ZR_DTENVIO := Date()
						SZR->ZR_HRENVIO := Time()
						MsUnLock()
	            		oLoggerPDV:Put("Estoque Enviado: ", Alltrim(aDados[nA]))
					Next nA
	        
					dbSeek(cfilBusca)  //Primeiro pendente
	            
				EndDo
			
		EndIf
		
		Sleep(2000)
		lContinua := DoAgain()
	EndDo
	End Sequence


	
	SmSetExporting(.F.)

	If lHasCShop
		SmPostEnv(oLogger)
	EndIf

	If  !( Empty(cMensagem) )
		oLogger:Put("Erro PDV", cMensagem)
		ConOut("SmIPDV520: " + cMensagem)
	EndIf

	cMensagem := oLogger:Show()

	RestArea(aArea)
	ConOut("Finalizando integração de estoque...")

	If DoAgain()
		Return SmIntegEst(cSMEmpresa, cSMFilial, lJob)
	EndIf
Return Empty(cMensagem)



/*/{Protheus.doc} Sm520IToken
Rotina para obter o Token e a Entidade no processo de integração PDV.

@author Antonio C Ferreira (acferreira)
@since 19/09/2014
@version 1.0
/*/

Function Sm520IToken(cEntidade, cToken, cMensagem)

	Local cJSON       := ""  //Estrutura JSON
	Local oJSON       := Array(#)
	Local oLicense    := SmGetLicense()
	Local cError      := ""  //Mensagem de erro

	cJSON := SmSysGet("\system\libControl\tokenkey.dat", .T.)

	If  cJSON == nil
		cMensagem := "Arquivo de criptografia do token nao encontrado!"
	Else
		If  !( SmJSON2Obj(cJSON, @oJSON, @cError) )
			cMensagem := "Arquivo de criptografia do token invalido! " + cError
		Else
			SmTokenPDV(oJson, @cEntidade, @cToken, @cMensagem)
			oJson:Finalize()
		ENdIf
	EndIf
Return Empty(cMensagem)

/*/{Protheus.doc} SmTokenPDV
Função para tratar oJson do token PDV entre filiais.
@param objeto oJson com dados do PDV
@param Entidade PDV
@param Token PDV
@param Mensagem de erro
@author Janaina Jesus
@since 22/06/2015
@version 1.0
/*/
Function SmTokenPDV(oJson, cEntidade, cToken, cMensagem)
Local aEntities
	cMensagem := ""
	If !Empty(oJSON) .And. ValType(oJSON[#"ipdv"]) == "O"
		If cFilAnt == "0101" .And. !Empty(oJSON[#"ipdv"][#"token"])
			aEntities := oJSON[#"ipdv"]
		Else
			aEntities :=  oJSON[#"ipdv"][#"entities"]
			If !Empty(aEntities)
				aEntities := aEntities[#cFilAnt]					
			EndIf
		EndIf
    	If !Empty(aEntities)
			cToken    := aEntities[#"token"]
			cEntidade := aEntities[#"entidade"]
		EndIf

		If Empty(cToken)
			cMensagem := "Token obtido do arquivo de criptografia invalido!"

		ElseIf Empty(cEntidade)
			cMensagem := "Entidade obtido do arquivo de criptografia invalido!"

		EndIf
	Else
		cMensagem := "Não há integração com o pdv"
	EndIf

Return Empty(cMensagem)



/*/{Protheus.doc} SmIPDVEndr
Rotina para desmembra o endereco entre logradouro, numero e complemento no processo de integração PDV.

@author Antonio C Ferreira (acferreira)
@since 26/09/2014
@version 1.0
/*/

Function SmIPDVEndr(cEndereco, nPos)

	Local aEnd   := &("{'" + StrTran(cEndereco,",", "','") + "'}")

Return If(nPos > Len(aEnd), "", Alltrim(aEnd[nPos]))



/*/{Protheus.doc} Sm520Estq
Rotina para obter o Estoque do produto no processo de integração PDV.

@author Antonio C Ferreira (acferreira)
@since 19/09/2014
@version 1.0
/*/

Function Sm520Estq(cProduto, cLocal)

	Local nEstoque := 0

	cProduto := PadR(cProduto, Len(SB2->B2_CODPROD))

	SB2->( DbSetOrder(1) )  //B2_FILIAL+B2_CODPROD+B2_LOCAL+B2_LOTE
	SB2->( DbSeek(xFilial("SB2") + cProduto + cLocal) )

	While  SB2->( !(Eof()) .And. (B2_FILIAL+B2_CODPROD+B2_LOCAL == xFilial("SB2")+cProduto+cLocal) )

		nEstoque += SmEstSB2()

		SB2->( DbSkip() )
	End

Return Any2STR(nEstoque)



/*/{Protheus.doc} Sm520Cond
Rotina para obter as parcelas da condicao de pagamento no processo de integração PDV.

@author Antonio C Ferreira (acferreira)
@since 30/09/2014
@version 1.0
/*/

Function Sm520Cond(aXCond)

	Local aArea      := GetArea()

	Local nA         := 0
	Local nPorc      := 0
	Local nTPorc     := 0
	Local nResto     := 0
	Local nTParcelas := 0
	Local aCond      := {}

	aXCond := {}

	Begin Sequence

//---------------- Obtem as parcelas da condicao de pagamento --------------------

		aCond := Condicao(1000, SE6->E6_CODCND,,date())
    
		nTParcelas := Len(aCond)
    
		For nA := 1 to Len(aCond)
    
			nPorc := Round((aCond[nA][2]/1000)*100,2)
        
			nTPorc += nPorc
        
			If  (nA == Len(aCond))
				nResto := 100 - nTPorc
			EndIf

        //Calcula o numero de dias e a porcentagem do valor para cada parcela
			aadd(aXCond, {StrZero(nA,2), CValToChar(aCond[nA][1] - date() + If(aCond[nA][1] > date(),1,0)), Transform(nPorc + nResto, "999.99")})

		Next nA
    
		If  (Len(aXCond) <= 0)
			Conout("SmIPDV520: Sm520Cond: Nenhuma parcela calculada para a condicao: " + SE6->E6_CODCND)
			Break
		EndIf
    
	End Sequence

	RestArea(aArea)

Return .T.



/*/{Protheus.doc} Sm520TabPreco
Rotina para obter os itens da tabela de preco no processo de integração PDV.

@author Antonio C Ferreira (acferreira)
@since 01/10/2014
@version 1.0
/*/

Function Sm520TabPreco(cIPDVEntid, aXTabela)

	Local aArea      := GetArea()

	Local cTabela    := ""
	Local cChaveProd := ""

	aXTabela := {}

	DbSelectArea("DA1")
	DbSetOrder(1)  //DA1_FILIAL+DA1_CODTAB+DA1_CODPRO+DA1_INDLOT+DA1_ITEM

	Begin Sequence

		If  Empty(cIPDVEntid)
			Conout("SmIPDV520: Sm520TabPreco: Parametro cIPDVEntid vazio!")
			Break
		EndIf

//---------------- Obtem os itens da tabela de preco --------------------

		cTabela := DA0->DA0_CODTAB
    
		DbSeek(xFilial("DA1")+cTabela)
    
		While !( Eof() ) .And. (DA1_FILIAL+DA1_CODTAB == xFilial("DA1")+cTabela)
    
			If  (Posicione("SB1", 1, DA1_CODPRO,"B1_IPDV")=="1")
				cChaveProd := cIPDVEntid + SB1->( &(IndexKey(1)) )  //B1_FILIAL+B1_CODPROD
            
				aadd(aXTabela, {cChaveProd, Transform(DA1_PRCVEN, "@E 99,999,999.99999"), DA1_ESTADO, Transform(DA1_QTDLOT, "@E 999,999.99")})
			EndIf
    
			DbSkip()
		End

		If  (Len(aXTabela) <= 0)
			Conout("SmIPDV520: Sm520TabPreco: Nenhum item encontrado na tabela: " + cTabela)
			Break
		EndIf
    
	End Sequence

	RestArea(aArea)

Return .T.

/*/{Protheus.doc} SmGetPDVChv
Função que busca chave do PDV dos cadastros.
@param Entidade do PDV
@param Tabela
@author Janaina Jesus
@since 22/06/2015
@version 1.0
/*/
Function SmGetPDVChv(cIPDVEntid, cTabela)
Local cRet
Local cPref

Default ctabela := alias()
cPref := FPrefix(cTabela)

cRet     := (cTabela)->( &(IndexKey(1)) )
If Empty((cTabela)->(cPref + "_IPDVCHV"))
	cRet     := cIPDVEntid + cRet  //Chave para a intermediaria
Else
	cRet     := (cTabela)->(&(cPref + "_IPDVCHV")) //Chave para a intermediaria
EndIf

Return cRet

Static Function DoAgain()
Local lRet := SmSysFind("\SYSTEM\DOAGAININTEGEST.DAT")

If  lRet
	SmSysDel("\SYSTEM\DOAGAININTEGEST.DAT")
EndIf

Return lRet

/*/{Protheus.doc} HasThread
Checa se já existe thread de SmIntegEst, para decidir se deve lançar outra ou criar arqivo indicando para a thread processar novamente

@author Thiago.Santos
@since 17/03/2016
@version 1.0
/*/
Static Function HasThread()
Local cEnvServer := FWEnvServer()
Local aUsers := GetUserInfoArray()
Local nxI    := 1
Local lRet := XSELECT #(.T.) FROM (ARR aUsers FOR pTab1[6] == cEnvServer .And. "SMINTEGEST" $ pTab1[5]) TOP 1

FWFreeObj(aUsers)

If !Empty(lRet)
	SmSysSet("\SYSTEM\DOAGAININTEGEST.DAT", "DO AGAIN")
EndIf

Return !Empty(lRet)