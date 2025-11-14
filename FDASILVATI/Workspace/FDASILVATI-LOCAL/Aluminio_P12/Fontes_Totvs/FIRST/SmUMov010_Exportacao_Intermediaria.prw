#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Function Sm010Integra(cAlias, aRecno, lRPC, lShowMsg, lShowSuccess)
Local cP := FPrefix(cAlias)
Local nPos
Local uRet

If	(cAlias)->(Pos(cP + "_MSEXP", @nPos) .And. Empty(FieldGet(nPos)) ;
	 .And. ((Pos(cP + "_UMOVME", @nPos) .And. FieldGet(nPos) == "1") .Or.;
   			(Pos(cP + "_IPDV", @nPos) .And. FieldGet(nPos) == "1") .Or.;
   			(Pos(cP + "_ICSHOP", @nPos) .And. FieldGet(nPos) == "1")))
	   //
	uRet := integra(cAlias, aRecno, lRPC, lShowMsg, lShowSuccess)
EndIf

Return uRet

Static Function Pos(cField, nPos)

nPos := FieldPos(cField)

Return nPos > 0

Static Function integra(cAlias, aRecno, lRPC, lShowMsg, lShowSuccess)
	Local oLicense    := SmGetLicense()
	Local cMsg        := ""
	Local oActions    := nil
	Local cDir        := "\system\libControl\"
	Local cArqConf    := cDir + "tokenkey.dat"
	Local cJSON       := ""
	Local oJSON       := Array(#)
	Local cError      := ""
	Local cAux        := ""
	Local cMensagem   := ""

	Local cCNPJ       := oLicense:GetCNPJ()
	Local cIPDVEntid  := ""
	Local cIPDVToken  := ""
	Local cUMovToken  := ""
	Local aFiliais    := XSELECT #(XX2_GRUPO+XX2_CODFIL), #(nil), #(nil)FROM (TAB XX2 WHERE XX2_GRUPO == ?cEmpAnt? .And. XX2_ACCESS != '2')
	Local cFantBKP   := cFilAnt
	Local oLogger
	Local nX
	Local nFiliais

	Default lRPC     := .F.
	Default lShowMsg := .T.

	Begin Sequence

		cJSON := SmSysGet(cArqConf, .T.)
		If  cJSON == nil
			Break
		EndIf

		If  !( SmJSON2Obj(cJSON, @oJSON, @cError) )
			cMensagem := "Problema no arquivo de configuracao do token! " + CRLF + If(Empty(cError), "", cError)
			ConOut(cMensagem)
			Break
		EndIf

		//TODO - Obter token de todas as integra็๕es para todas as filiais	
		nFiliais := Len(aFiliais)	
		For nX := 1 To nFiliais
			cFilAnt := aFiliais[nX][1]
			cIPDVEntid := ""
			cIPDVToken := ""
			SmTokenPDV(oJson, @cIPDVEntid, @cIPDVToken)
			If !Empty(cIPDVToken)
				aFiliais[nX][2]:= cIPDVToken
				aFiliais[nX][3]:= cIPDVEntid
			EndIf 
		Next nX
		
		cFilAnt := cFantBKP
		cUMovToken := oJSON[#"token"]
		

		If  lRPC

			Default cAlias := Alias()
			Default aRecno := { (cAlias)->(Recno()) }

			StartJob("SmuMovExpTr", GetEnvServer(), .F., cAlias, aRecno, cIPDVEntid, cIPDVToken, cUMovToken, Left(cFilAnt, 2), SubStr(cFilAnt, 3, 2), , , aFiliais)

		Else
			oLogger := Logger():New("Exporta็ใo")
			Processa({|| cMsg := SmuMovExpTr(cAlias, aRecno, cIPDVEntid, cIPDVToken, cUMovToken, nil, nil, .T., oLogger, aFiliais) }, "Integrando com servi็o de integracao. Por favor aguarde...")

			If  lShowMsg
				If  !( Empty(cMsg) )
					oActions   := SmActions():New()
                //Abaixo insira em aActions a็๕es sugeridas, de acordo com o contexto
					If  (cMsg == "xxxmsgxxx")
						cMsg := "Ocorreu uma falha de conexใo. Isso pode ter ocorrido por um problema com sua Internet ou o servi็o estแ temporariamente indisponํvel. Verifique sua conexใo ou force o envio de itens pendentes mais tarde."
					ElseIf !IsInCallStack("SmUMov060E")
                    //TODO - Tratar para que a op็ใo seja exibida apenas se o usuแrio tiver permissใo para acessar a tela de Log de Exporta็ใo 
						oActions:addAction("Acessar Mobilidade - Log de exporta็ใo", {|| SmUMov060E() })
					EndIf
					oActions:Execute("INTEGRAวรO"+CRLF+"Nem todos os registros puderam ser integrados. " + CRLF + ;
						"Talvez seja necessแrio uma intera็ใo manual para concluir a exporta็ใo" + CRLF + ;
						"Confira abaixo os problemas detectados:" + CRLF + ;
						cMsg)
				ElseIf !Empty(lShowSuccess)
					If Empty(oLogger:Show())
						MsgInfo("Nโo foram exportados nenhum registro")
					EndIf
				EndIf
			EndIf

		EndIf

	End Sequence

	If  !( Empty(cMensagem) )
		ConOut("Sm010Integra: " + cMensagem)
	EndIf

Return cMsg



Function SmuMovExpTr(cAlias, aRecno, cIPDVEntid, cIPDVToken, cUMovToken, cSMEmpresa, cSMFilial, lInterface, oLogger, aFiliais)
	Local oLicense   := SmGetLicense()
	Local aArea       := {}
	Local lError      := .F.
	Local cTabName    := SmTbName(cAlias)
	Local lConnection := .F.
	Local nLen
	Local cRegistro
	Local aArea
	Local nCount      := 0
	Local lRet        := .F.
	Local nI          := 0
	Local cMensagem   := ""
	Local cXAlias     := Right(Alltrim(cAlias),2)
	Local cCmpExp     := cXAlias+'_MSEXP'
	Local cCmpUMov    := cXAlias+'_UMOVME'
	Local cCmpIPDV    := cXAlias+'_IPDV'
	Local lHasCShop   := HasCShop()
	Local lIntegr     := .F.
	Local lLogPar     := ValType(oLogger) == "O"
	Local lRPC        := .F.
	Local cFantBKP    := cFilAnt
	Local nX
	Local nFiliais

	Default lInterface := .F.
	Default oLogger := Logger():New()

	Begin Sequence

		If  (Len(aRecno) <= 0)
			cMensagem := "Registros nao enviados para processamento!"
			Break
		EndIf

		If  ValType(cSMEmpresa) != "U"
			lRPC := .T.
			SmEnvIni(cSMEmpresa, cSMFilial, "uMovme" /*cFunName*/, "Administrador  " /*cUser*/)
	
			ConOut("SmUMov010: " + "Iniciando Empresa/Filial: " + cSMEmpresa + "/" + cSMFilial + " - " + Time())
	
			If  (Select("XX1") < 0)
				cMensagem := "Problema para abrir a Empresa/Filial: " + cSMEmpresa + "/" + cSMFilial
            
				ConOut("SmUMov010: " + cMensagem)
				Break
			EndIf
		Else
			Default cAlias := Alias()
			Default aRecno := { (cAlias)->(Recno()) }
		EndIf

		aArea := GetAreas({ cAlias })
    
		dbSelectArea (cAlias)

		If  (FieldPos(cCmpExp) <= 0)
			cCmpExp   := Alltrim(cAlias)+'_MSEXP'  //Campo referente ao campo de exportacao no registro da tabela a ser exportada
    
			If  (FieldPos(cCmpExp) <= 0)
				cCmpExp   := cXAlias+'_MSEXP'
				cMensagem := "Campo " + cCmpExp + " nao existente na tabela: " + cAlias
				Break
			EndIf
        
			cXAlias   := Alltrim(cAlias)  //Assum pelo alias completo a raiz dos campos
        
			cCmpUMov  := cXAlias+'_UMOVME'
			cCmpIPDV  := cXAlias+'_IPDV'
		EndIf
		nLen := Len(aRecno)
		If lInterface
			ProcRegua(nLen)
		EndIf
		For nI := 1 To nLen
			lIntegr := .F.
			dbSelectArea (cAlias)
			dbGoto(aRecno[nI])
			cRegistro := (cAlias)->(&(IndexKey(1)))
        	
        	If lInterface
				IncProc("Enviando " + cRegistro + " (" + cValTOChar(nI) + "/" + cValTOChar(nLen) + ")")
			EndIf
        	
			lRet := .F.
			//TODO - Rodar as filiais usando o token que for o correto para ela e ignorando caso nใo haja integra็ใo nela
			//Para cada volta, vc muda o valor de cFilAnt.
			//Guardar backup do valor real para corrigir quando o loop acabar
			//No come็o do la็o, preencher cIPDVToken com o token da filial
			//------------------------------------------------------
			//Integra็ใo PDV
			//------------------------------------------------------
			
			If  (FieldPos(cCmpIPDV) > 0) .And. (FieldGet(FieldPos(cCmpIPDV)) == "1") .And. aScan(aFiliais, {|aF| !Empty(aF[2])}) > 0  //Integracao Generica (PDV)
				cMensagem := ""

				lRet := XSELECT #(ExpoSZN(cXAlias, cIPDVEntid, aFiliais, @cMensagem)) ;
					FROM (TAB SZN ;
					WHERE ZN_TABELA == ?cAlias? .And. ZN_STATUS == "A" ;
					ORDER 2 ;
					FOR &(SZN->ZN_UCONDIC) ;
					) ;
					PARAMS {{"cAlias", cAlias}} ;
					COUNT TO nCount ;
					TOP 1

				lIntegr := (nCount > 0) .Or. lIntegr

				If nCount == 0
					oLogger:Put("PDV: Sucesso "+cTabName, "Registro: " + cRegistro)
				ElseIf lRet //Incluir log de erro
					oLogger:Put("PDV: Sucesso "+cTabName, "Registro: " + cRegistro)
				ElseIf Empty(cMensagem)
					lConnection := .T.
					oLogger:Put("PDV: Falha de conexใo "+cTabName, "Registro: " + cRegistro + CRLF + "Mensagem: Falha na conexใo com o servidor. Verifique sua Internet ou tente mais tarde")
				Else
					lError := .T.
					oLogger:Put("PDV: Erros "+cTabName, "Registro: " + cRegistro + CRLF + "Mensagem: " + cMensagem)
				EndIf
            
			EndIf
			
			//------------------------------------------------
			//Integra็ใo uMov-me
			//------------------------------------------------
			//Exporta็ใo s๓ envolve cadastros, portanto, GetMaxMobi verifica apenas se hแ integra็ใo na empresa
			If  oLicense:GetMaxMobi(cEmpAnt) > 0 .And. (FieldPos(cCmpUMov) > 0) .And. (FieldGet(FieldPos(cCmpUMov)) == "1") .And. !( Empty(cUMovToken) )  //uMov-me
				cMensagem := ""
            
				lRet := XSELECT #(ExpoSZD(@cMensagem)) ;
					FROM (TAB SZD ;
					WHERE ZD_TABELA == ?cAlias? .And. ZD_STATUS == "1" ;
					ORDER 2 ;
					FOR fVerSZD(cAlias) ;
					) ;
					PARAMS {{"cAlias", cAlias}} ;
					COUNT TO nCount ;
					TOP 1

				lIntegr := (nCount > 0) .Or. lIntegr

				If nCount == 0
					//oLogger:Put("Mobibilidade: Sucesso "+cTabName, "Registro: " + cRegistro)
				ElseIf lRet //Incluir log de erro
					oLogger:Put("Mobibilidade: Sucesso "+cTabName, "Registro: " + cRegistro)
				ElseIf Empty(cMensagem)
					lConnection := .T.
					oLogger:Put("Mobibilidade: Falha de conexใo " + cTabName, "Registro: " + cRegistro + CRLF + "Mensagem: Falha na conexใo com o servidor. Verifique sua Internet ou tente mais tarde")
				Else
					lError := .T.
					oLogger:Put("Mobibilidade: Erros "+cTabName, "Registro: " + cRegistro + CRLF + "Mensagem: " + cMensagem)
				EndIf
            
			EndIf

			If lHasCShop .And. !SmExpPost(cAlias, { aRecno[nI] }, .F., oLogger, @lIntegr)
				lError := .T.
			EndIf

			dbSelectArea (cAlias)
			dbGoto(aRecno[nI])
        
			If  lIntegr .And. SimpleLock()
				FieldPut(FieldPos(cCmpExp), DtoS(Date()))      //Tira o registro do indice de exportacao.
			EndIf
        
			MsUnLockAll()
            
		Next nI
        
		If  lError
			cMensagem := oLogger:ToString()
		ElseIf lConnection
			cMensagem := "xxxconnxxx"
		Else
			cMensagem := ""
		EndIf

	End Sequence

	If !lLogPar
		oLogger:Finalize()
	EndIf

	If  !( Empty(aArea) )
		RestAreas(aArea)
	EndIf

	If lRPC
		ReleaseProgs() //Limpa mem๓ria pois executou em segundo plano
	EndIf
Return cMensagem



Static Function fVerSZD(cAlias)
	Local lRet

	dbSelectArea(cAlias)
	dbSetOrder(SZD->ZD_INDUMOV)
	lRet := &(IndexKey()) = &(SZD->ZD_UBUSCA)

	If lRet
		lRet := &(SZD->ZD_UCONDIC)
	EndIf

Return lRet



Static Function ExpoSZD(cMensagem)

	Local aArea          := GetArea()
	Local cEntidade      := ZD_CODIGO  //Codigo da configuracao/Entidade.
	Local cVersao        := ZD_VERSAO  //Caso repita o codigo da entidade deve mudar a versao (A,B,C)
	Local cAlias         := ZD_TABELA  //Tabela que esta sendo exportada.
	Local nIndUMov       := ZD_INDUMOV   //Indice para obter os dados a serem exportados
	Local nIndice        := ZD_INDICE   //Indice para ser gravado na intermediaria para localiza็ใo do registro a ser exportado.
	Local cSeek          := &(ZD_UBUSCA)  //Chave para posicionar no primeiro registro
	Local cCondicao      := ZD_UCONDIC  //Condi็ใo para o loop da obten็ใo dos dados
	Local cVChave        := ""  //Chave obtido pelo registro a ser exportado.
	Local cIntermediaria := ""  //Codigo obtido na inclusao de registro na tabela intermediaria
	Local cOpManut       := ""  //Opcoes de manutencao existente para esta entidade.
	Local lRegistro      := .T. //Se esta executando para o registro atual
	Local lRet
	Local nRecno

	Begin Sequence

		If  !(lRet := Sm010Opcoes(cEntidade, @cOpManut, @cMensagem))
			Sm010Log(cIntermediaria, cEntidade, cVersao, cAlias, nIndice, cVChave, cMensagem)
		ElseIf !(lRet := Sm010Varrer(lRegistro, cEntidade, cVersao, cAlias, nIndUMov, nIndice, cSeek, cCondicao, cOpManut, @cVChave, @cIntermediaria, @cMensagem, @nRecno))
			Sm010Log(cIntermediaria, cEntidade, cVersao, cAlias, nIndice, cVChave, cMensagem)
		Else
			lRet := Sm020Expor(nRecno, @cMensagem)
		EndIf

	End Sequence
    
	RestArea(aArea)

Return lRet



Static Function ExpoSZN(cXAlias, cIPDVEntid, aFiliais, cMensagem)

Local aArea          := GetArea()
Local cCmpID         := Left(cXAlias + "_IPDVID",10)   //Campo que identifica o codigo de exportacao gerado pelo servidor SAAS.
Local cFantBKP       := cFilAnt
Local nX

Begin Sequence

	If ValType(aFiliais) == "A"
		nFiliais:= Len(aFiliais)
		For nX:= 1 To nFiliais
			cFilAnt:= aFiliais[nX][1]
			If aFiliais[nX][2] != NIL
    			//Gera a Intermediaria
				If  !( fInterSZN(aFiliais[nX, 3], cXAlias, cCmpID, @cMensagem) )
					Break
				EndIf
    
    			//Exportacao para o SaaS
				SmExporSZP(aFiliais[nX, 3], aFiliais[nX, 2], @cMensagem)
			EndIf
		Next
	Endif
End Sequence

cFilAnt:= cFantBKP  
 
RestArea(aArea)
Return Empty(cMensagem)



Static Function fInterSZN(cIPDVEntid, cXAlias, cCmpID, cMensagem)

	Local aArea          := GetArea()

	Local nA             := 0
	Local nB             := 0
	Local cEntidade      := ZN_CODIGO             //Codigo da configuracao/Entidade.
	Local cVersao        := ZN_VERSAO             //Caso repita o codigo da entidade deve mudar a versao (A,B,C)
	Local cAlias         := ZN_TABELA             //Tabela que esta sendo exportada.
	Local nIndice        := ZN_INDICE             //Indice para ser gravado na intermediaria para localiza็ใo do registro a ser exportado.
	Local cVChave        := ""                    //Valor da chave de indice.
	Local cITAG          := StrTran(Alltrim(ZN_TAG),"</","<")  //Tag inicial do xml.
	Local cFTAG          := Alltrim(ZN_TAG)       //Codigo obtido na inclusao de registro na tabela intermediaria
	Local cTAG           := ""                    //Tag de cada campo do XML.
	Local nTAG           := 0                     //Controla o inicio e fim de um grupo de Tags
	Local aTAG           := {}                    //Grupo de TAGs a ser processado com a matriz aXDados
	Local cValor         := ""                    //Valor de cada campo do XML.
	Local bValor         := nil                   //CodeBlock da expressao para processar o valor do campo do XML.
	Local cXML           := ""                    //XML da exportacao.
	Local cCmpInter      := Left(cXAlias + "_IPDVINT",10)  //Campo que relaciona o registro com a intermediaria.
	Local cManutencao    := ""                    //Manutencao da exportacao (1=Inclusao;2=Alteracao;3=Exclusao)
	Local cIntermediaria := ""                    //Codigo da intermediaria
	Local lCancelado     := .F.                   //Se esta exportacao foi cancelada por ter uma anterior.
	Local lPendente      := .F.                   //Se esta exportacao ja foi registrada por uma intermediaria anterior.
	Local cMsg           := ""
	Local cXChave        := ""
	Local aXDados        := {}                    //Matriz de utilizacao geral para a geracao do XML.

	DbSelectArea(cAlias)

	cManutencao := If(Deleted(), "3", "1")

	cVChave     := (cAlias)->( &(IndexKey(1)) )
	If Empty((cAlias)->(&(cXAlias + "_IPDVCHV")))
		cXChave     := cIPDVEntid + cVChave  //Chave para a intermediaria
	Else
		cXChave     := (cAlias)->(&(cXAlias + "_IPDVCHV")) //Chave para a intermediaria
	EndIf

	Begin Sequence

//------------------------------------ Verificar a existencia da intermediaria -------------------------------------------------    

		cIntermediaria := FieldGet(FieldPos(cCmpInter))
    
    //Caso encontre alguma intermediaria...
		DbSelectArea("SZP")
		DbSetOrder(3) //ZP_FILIAL+ZP_TABELA+ZP_VCHAVE
		DbSeek(xFilial("SZP")+cAlias+cVChave)
            
		Do  While !( Eof() ) .And. (Alltrim(ZP_FILIAL+ZP_TABELA+ZP_VCHAVE) == Alltrim(xFilial("SZP")+cAlias+cVChave))
                
        //Registro de inclusao na intermediaria que nao foi exportado ainda.
		If  (cManutencao == "3"/*Exclusao*/) .And. Empty(ZP_EXPID) .And. (ZP_STATUS == "1") .And. (ZP_MANUTEN == "1"/*Inclusao/Alteracao*/) .And. SoftLock("SZP")
                    
			SZP->ZP_STATUS  := "3" //Cancelado
			SZP->ZP_DPROCES := Date()
			SZP->ZP_HPROCES := Time()
			MsUnLock()
                    
			lCancelado     := .T.
			cIntermediaria := ZP_CODIGO  //Passa o codigo da intermediaria cancelada para este registro excluido.
                    
		ElseIf  (ZP_STATUS == "1")
	        
			If  (cManutencao == SZP->ZP_MANUTEN)
	
				lPendente      := .T.  //Ja existe intermediaria pendente, nao deve criar outra.
				cIntermediaria := ZP_CODIGO  //Passa o codigo da intermediaria para este registro a ser exportado.
	                
				Conout("...")
				Conout("SmUMov010: fInterSZN: Intermediaria ja gerada! Entidade: " + cEntidade + " Versao: " + cVersao + " Chave: " + cAlias + " - " + cVChave)
				Conout("...")
	
			EndIf
			                
			ElseIf (ZP_STATUS == "9") //Cadastros que deram erro sใo retirados para serem enviados novamente
				If SoftLock("SZP")
					SZP->(dbDelete())
					SZP->( MsUnLock())
				EndIf
		EndIf
            
		DbSkip()
	EndDo
            
//------------------------------------ Montar o XML -------------------------------------------------    

	If  !( lPendente ) .And. !( lCancelado )
    
		DbSelectArea("SZO")
		DbSetOrder(1) //ZO_FILIAL+ZO_ENTIDAD+ZO_ORDEM
    
		DbSeek(xFilial("SZO")+cEntidade)
    
		Do  While !( Eof() ) .And. (ZO_FILIAL+ZO_ENTIDAD == xFilial("SZO")+cEntidade)
    
		If  (ZO_STATUS != "A") .Or.;
				!(cManutencao $ ZO_OPMANUT)
			DbSkip()
			Loop
		EndIf
        
		If  (ZO_TPCAMPO == "1") //Campo

			If  Empty(ZO_FCAMPO)
				cMsg := "Campo nao configurado para a geracao do valor do XML! Entidade: " + ZO_ENTIDAD + " Ordem: " + ZO_ORDEM
				Break
			EndIf

			cValor := (cAlias)->( Alltrim(CValToChar(FieldGet(FieldPos(SZO->ZO_FCAMPO)))) )
			cValor := Alltrim(cValor)
			cValor := StrTran(cValor, "&", "&amp;")
			cValor := StrTran(cValor, "<", "&lt;")
			cValor := StrTran(cValor, ">", "&gt;")
			cValor := StrTran(cValor, "'", "&apos;")
			cValor := StrTran(cValor, '"', "&quot;")
			cValor := StrTran(cValor, '#', "&#35;")
			cValor := StrTran(cValor, 'ช', "&#170;")
			cValor := StrTran(cValor, 'บ', "&#186;")
			cValor := StrTran(cValor, '$', "&#36;")
			cValor := StrTran(cValor, '%', "&#37;")
			cValor := StrTran(cValor, '(', "&#40;")
			cValor := StrTran(cValor, ')', "&#41;")
			cValor := StrTran(cValor, '*', "&#42;")
			cValor := StrTran(cValor, '[', "&#91;")
			cValor := StrTran(cValor, ']', "&#93;")
			cValor := StrTran(cValor, '_', "&#95;")
			cValor := StrTran(cValor, '|', "&#124;")
			cValor := StrTran(cValor, 'ฒ', "&#178;")
            
		ElseIf (ZO_TPCAMPO == "2") //Expressao
        
			If  Empty(ZO_EXPRESS)
				cMsg := "Expressao nao configurada para a geracao do valor do XML! Entidade: " + ZO_ENTIDAD + " Ordem: " + ZO_ORDEM
				Break
			EndIf

			bValor := &("{|xChave, xIPDVEntid| " + Alltrim(SZO->ZO_EXPRESS) + " }")
			cValor := (cAlias)->( Eval(bValor, cXChave, cIPDVEntid) )  //Passa a chave da integracao.
			cValor := Alltrim(cValor)
			cValor := StrTran(cValor, "&", "&amp;")
			cValor := StrTran(cValor, "<", "&lt;")
			cValor := StrTran(cValor, ">", "&gt;")
			cValor := StrTran(cValor, "'", "&apos;")
			cValor := StrTran(cValor, '"', "&quot;")
			cValor := StrTran(cValor, '#', "&#35;")
			cValor := StrTran(cValor, 'ช', "&#170;")
			cValor := StrTran(cValor, 'บ', "&#186;")
			cValor := StrTran(cValor, '$', "&#36;")
			cValor := StrTran(cValor, '%', "&#37;")
			cValor := StrTran(cValor, '(', "&#40;")
			cValor := StrTran(cValor, ')', "&#41;")
			cValor := StrTran(cValor, '*', "&#42;")
			cValor := StrTran(cValor, '[', "&#91;")
			cValor := StrTran(cValor, ']', "&#93;")
			cValor := StrTran(cValor, '_', "&#95;")
			cValor := StrTran(cValor, '|', "&#124;")
			cValor := StrTran(cValor, 'ฒ', "&#178;")
                
			DbSelectArea("SZO")  //Nao pode ser RestArea() pois posso ter a inten็ใo de mudar de registros na SZO.
            
			If  (ValType(cValor) == "U")
				cMsg := "Expressao com valor indefinido! Entidade: " + ZO_ENTIDAD + " Ordem: " + ZO_ORDEM
				Break
			EndIf
            
			cValor := Alltrim(CValToChar(cValor))

		ElseIf (ZO_TPCAMPO == "8") //TAG: Abre e Fecha / Grupo de TAGs / Populado pela matriz aXDados.
            
			nTAG := 0
			aTAG := {}
                
			If  (Len(aXDados) <= 0)
				cMsg := "aXDados vazio! Entidade: " + cEntidade
				Break
			EndIf
                
		Do  While !( Eof() ) .And. (ZO_FILIAL+ZO_ENTIDAD == xFilial("SZO")+cEntidade)
    
			If  (ZO_STATUS != "A") .Or.;
					!(cManutencao $ ZO_OPMANUT)
				DbSkip()
				Loop
			EndIf
                    
			If     (ZO_TPCAMPO == "8")  //Obtem o grupo de Tags para processar com aXDados.
				aadd(aTAG, {"8", Alltrim(ZO_UTAG), ""})
				++nTAG
				If  (nTAG >= 2)
					DbSkip()
					Exit
				EndIf
			ElseIf (ZO_TPCAMPO == "2")
				aadd(aTAG, {"2", Alltrim(ZO_UTAG), Alltrim(ZO_EXPRESS)})
			EndIf
                    
			DbSkip()
		EndDo
        
		If  (nTAG < 2)
			cMsg := "Problema para obter o Grupo de TAGs! Entidade: " + cEntidade
			Break
		EndIf

		For nA := 1 to Len(aXDados)  //Processa o XML atraves da Matriz aXDados
			For nB := 1 to Len(aTAG)

				If  (aTAG[nB][1] == "8")
					cXML += aTAG[nB][2]
				Else
					bValor := &("{|xx| " + aTAG[nB][3] + " }")
                            
					cValor := Eval(bValor, nA)
					cValor := If(Empty(cValor), "", cValor)  //caso seja valor nulo ou em branco, garantir branco.
                            
					cXML += StrTran(aTAG[nB][2],"</","<") + Alltrim(CValToChar(cValor)) + aTAG[nB][2]
                            
					DbSelectArea("SZO")  //Nao pode ser RestArea() pois posso ter a inten็ใo de mudar de registros na SZO.
				EndIf
                        
			Next nB
		Next nA
                
		Loop
            
	ElseIf (ZO_TPCAMPO == "9") //TAG: Abre e Fecha.
            
		If  !( Empty(ZO_EXPRESS) )
                    
			bValor := &("{|xChave, xIPDVEntid| " + Alltrim(SZO->ZO_EXPRESS) + " }")
			Eval(bValor, cXChave, cIPDVEntid)  //Passa a chave da integracao e a entidade de integracao.
                    
			DbSelectArea("SZO")  //Nao pode ser RestArea() pois posso ter a inten็ใo de mudar de registros na SZO.
            
		EndIf
            
		cXML += Alltrim(ZO_UTAG)
                
		DbSkip()
                   
		Loop
        
	EndIf
        
	cTAG := Alltrim(ZO_UTAG)
        
	cXML += StrTran(cTAG,"</","<") + cValor + cTAG
    
	DbSkip()
        
EndDo
    
If  Empty(cXML)
	cMsg := "Campos nao definidos para a cria็ใo do XML! Entidade: " + cEntidade
	Break
EndIf
    
cXML := cITAG + cXML + cFTAG

//------------------------------------ Gerar a Intermediaria -------------------------------------------------    

DbSelectArea(cAlias)
    
cIntermediaria := GetSX8Num("SZP","ZP_CODIGO")
ConfirmSX8()
        
SZP->( RecLock("SZP", .T.) )      //Gera a intermediaria de exportacao.
SZP->ZP_FILIAL  := xFilial("SZP")
SZP->ZP_CODIGO  := cIntermediaria
SZP->ZP_STATUS  := "1"            //1=Pendente;2=Exportado;3=Cancelado;9=Erro
SZP->ZP_DATA    := Date()
SZP->ZP_HORA    := Time()
SZP->ZP_ENTIDAD := cEntidade
SZP->ZP_VERSAO  := cVersao
SZP->ZP_TABELA  := cAlias
SZP->ZP_INDICE  := nIndice
SZP->ZP_CCHAVE  := IndexKey(nIndice)
SZP->ZP_VCHAVE  := cVChave
SZP->ZP_MANUTEN := cManutencao    //1=Inclusao/Alteracao;3=Exclusao
SZP->ZP_XML     := SmNoAcento(cXML)
SZP->( MsUnLock() )
        
EndIf
    
//--------------------------------- Registrar a Intermediaria no registro origem ----------------------------    

DbSelectArea(cAlias)
If  SimpleLock()
	FieldPut(FieldPos(cCmpInter), cIntermediaria)  //Grava o codigo correspondente da intermediaria.
EndIf

End Sequence

If  !( Empty(cMsg) )
	cMensagem += cMsg + CRLF + CRLF
        
	Sm010LogPDV("", cEntidade, cVersao, cAlias, nIndice, cVChave, cMsg)
EndIf
    
If Empty(cMensagem)
	If Empty((cAlias)->(&(cXAlias + "_IPDVCHV")))
		RecLock(cAlias)		
		(cAlias)->(&(cXAlias + "_IPDVCHV")) := cXChave
		MSUnlock()
	EndIf
EndIf
    
RestArea(aArea)

Return Empty(cMensagem)



Function SmExporSZP(cIPDVEntid, cIPDVToken, cMensagem)

	Local aArea     := GetArea()
	Local oWS       := WSINTEGRACAOPDV():New()
	Local cUrl       := Alltrim(GetMV("MV_URLSAAS"))
	Local cAlias    := ""
	Local cCmpID    := ""

	Local nIndice   := 0
	Local cVChave   := ""
	Local cClasse   := ""
	Local cExpID    := ""
	Local lAchou    := .F.
	Local cMsg      := ""
	Local lTravou   := .F.
	Local nTentativa := GETMV("MV_PDVTENT")
	
	nTentativa := IIF(nTentativa > 0, nTentativa, 1)
	
	DbSelectArea("SZP")
	DbSetOrder(2)  //ZP_FILIAL+ZP_STATUS+ZP_CODIGO

	DbSeek(xFilial("SZP")+"1")
    
	Do  While !( Eof() ) .And. (ZP_FILIAL+ZP_STATUS == xFilial("SZP")+"1")
    
		If  !( SimpleLock() )
			DbSkip()
			Loop
		EndIf
	    
		lTravou   := .F.
	    
		cMsg  := ""  //Zera mensagem de erro para esta integracao.
	
		Begin Sequence
	            
			cAlias  := ZP_TABELA
			cCmpID := Left(FPrefix(cAlias) + "_IPDVID",10)   //Campo que identifica o codigo de exportacao gerado pelo servidor SAAS.
			nIndice := ZP_INDICE
			cVChave := RTrim(ZP_VCHAVE)
	        
			(cAlias)->( DbSetOrder(nIndice) )
	
			If  (ZP_MANUTEN == "3") //Exclusao
				SET DELETE OFF  //Habilita visualizar os excluidos
			EndIf
	        
			lAchou := (cAlias)->(DbSeek(cVChave))
	        
			SET DELETE ON   //Desabilita visualizar os excluidos
	    
			If  !( lAchou )
				cMsg := "Registro origem nao encontrado da Intermediaria: " + ZP_CODIGO + " da tabela : " + cAlias + " - chave: " + cVChave
				Break
			EndIf
	        
			If  !( (cAlias)->(SimpleLock()) )
				Break
			EndIf
	        
	        //Obtem a classe de exportacao.
			cClasse := Alltrim(Posicione("SZN",2,ZP_ENTIDAD+ZP_VERSAO,"ZN_CLASSE"))
	
			If !Empty(cUrl)
				If Right(cUrl, 1) != "/"
					cUrl += "/"
				EndIf
				oWS:_URL := cURL + "wspdv/INTEGRACAOPDV.apw"
			EndIf
			
			oWS:cCODIGO     := cIPDVEntid
			oWS:cTOKEN      := cIPDVToken
			oWS:cCLASSE     := cClasse
			oWS:cVCHAVE     := cIPDVEntid + cVChave   //Chave no SaaS sempre vai comecar com a entidade da integracao.
			oWS:cMANUTENCAO := ZP_MANUTEN
			oWS:cXML        := Encode64(ZP_XML)  //Converte para base64.
			TrtWS(oWS)
			While nTentativa > 0
				If  !( oWS:ENVIARDADOS() )
					If nTentativa == 1
						cMsg := "ENVIARDADOS: Problema no envio dos dados! Entidade: " + ZP_ENTIDAD + " Versao: " + ZP_VERSAO + " Classe: " + cClasse + CRLF
						cMsg += SmWSCError()
			
						SZP->ZP_STATUS  := "9"  //Erro
						MsUnLock()
						Break
					Else
						nTentativa--
						Sleep(1000)
					EndIf
				Else
					Exit
				EndIf
	        EndDo
			cExpID := oWS:cENVIARDADOSRESULT
	            
			(cAlias)->( FieldPut(FieldPos(cCmpID) , cExpID) )
			(cAlias)->( MsUnLock() )
	    
			SZP->ZP_EXPID   := cExpID
			SZP->ZP_DPROCES := Date()
			SZP->ZP_HPROCES := Time()
			SZP->ZP_STATUS  := "2"  //Exportado
			MsUnLock()
			lTravou := .T.
		End Sequence
	    
	    //Para garantir que o simplelock foi desfeito
	    dbUnlock()
	    (cAlias)->( dbUnlock() )
	    
		If  !( Empty(cMsg) )
			cMensagem += cMsg + CRLF + CRLF
	        
			Sm010LogPDV(ZP_CODIGO, ZP_ENTIDAD, ZP_VERSAO, cAlias, nIndice, cVChave, cMsg)
		EndIf

		If  lTravou
			DbSeek(xFilial("SZP")+"1")  //Proximo pendente
		Else
			DbSkip()       //Em casos de nao conseguir travar o registro, passa para a proxima intermediaria.
		EndIf
        
	EndDo

RestArea(aArea)

Return Empty(cMensagem)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmUMov010 บ Autor ณ Antonio C Ferreira บ Data ณ  29/05/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Processamento de job para gerar intermediaria de Exportacaoบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณlSMJob - Se esta executando via Job ou pelo Protheus.       บฑฑ
ฑฑบ          ณcSMEmpresa - Codigo da Empresa para a preparacao do ambienteบฑฑ
ฑฑบ          ณcSMFilial - Codigo da Filial para a preparacao do ambiente  บฑฑ
ฑฑบ          ณcSMTarefa - Grupo de tarefa de execucao dos webservices.    บฑฑ
ฑฑบ          ณcSMJob - Nome do Job que esta executando a rotina.          บฑฑ
ฑฑบ          ณcSMIntervalo - Intervalo para a execucao da rotina.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function SmUMov010(lSMJob, cSMEmpresa, cSMFilial, cSMJob, cSMIntervalo)

	Local lOk        := .T.      //Retorna falso caso ocorra algum erro na execucao.
	Local cArq       := ""       //Nome do arquivo que ira gerar no diretorio system do Protheus para o controle do tempo de execucao

	Local lDepurar   := (Type("cFilAnt") == "U")   //Se esta sendo depurado pelo DevStudio ou esta executando pelo Protheus.

	DEFAULT lSMJob     	:= "F"
	DEFAULT cSMEmpresa 	:= "01"
	DEFAULT cSMFilial  	:= "01"
	DEFAULT cSMJob     	:= "JOB01"
	DEFAULT cSMIntervalo:= "02:00"
                
	cArq   := cSMJob+".tmp"

	lSMJob := (lSMJob == "T")  //Passa para valor logico.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se o intervalo venceu para poder executar o job.                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If  lSMJob .And. !( SM010UExec(cArq, cSMIntervalo) )
		Return .T.  //Cancela a execucao antes de preparar o ambiente.
	EndIf

	ConOut("SmUMov010: " + "Iniciando processamento de Exportacao ")
	ConOut("SmUMov010: " + "Gerando a intermediaria!" + " Job: " + cSMJob + " - " + Time())    //##

	Begin Sequence
	
		If  lSMJob .Or. lDepurar

			SmEnvIni(cSMEmpresa, cSMFilial, "uMovme" /*cFunName*/, "Administrador  " /*cUser*/)

			ConOut("SmUMov010: " + "Iniciando Empresa/Filial: " + cSMEmpresa + "/" + cSMFilial + " - " + Time())
        
			If  (Select("XX1") < 0)
				ConOut("SmUMov010: " + "Problema para abrir a Empresa/Filial: " + cSMEmpresa + "/" + cSMFilial)
				Break
			EndIf
		EndIf
	
		Sm010Inter()

	End Sequence

	If  lSMJob .Or. lDepurar
	//RpcClearEnv()
          
		If  lSMJob .And. lOk
			SmSysSet(cArq,DtoS(Date())+','+Time())
		EndIf
	EndIf

	ConOut("SmUMov010: " + "Finalizando o processo da intermediaria de exportacao " + " - " + Time())  //

Return lOk

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSM010UExecบ Autor ณ Antonio C Ferreira บ Data ณ  29/05/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se o intervalo do Job venceu para executa-lo.     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcArq - Nome do arquivo criado no system.                    บฑฑ
ฑฑบ          ณcSMIntervalo - Intervalo para a execucao da rotina.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function SM010UExec(cArq, cSMIntervalo)

	Local lOk      := .T.     //Retorna .T. caso seja o momento de executar a rotina conforme a ultima execucao e o parametro cSMIntervalo
	Local cTempAnt := ""      //Obtem o a data e hora do ultimo processamento do arquivo gravado na pasta system do Protheus.
	Local dDataAtu := Date()  //Data atual
	Local cHoraAtu := Time()  //Hora atual
	Local dData    := CtoD(Space(8))   //Data da ultima execucao
	Local cHora    := ""      //Hora da ultima execucao
	Local nRs      := 0       //Resultado fracionado da subtracao da data e hora atual com a data e hora da ultima execucao
	Local cMinuto  := ""      //Resulta do nRS onde a fracao eh multiplicada 60 para converter a fracao em minutos
	Local aTemp    := {}     //Obtem a data e hora da ultima execucao no vetor.

	Default cArq         := ""
	Default cSMIntervalo := ""

	set date format "dd/mm/yy"
               
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se o Arquivo da ultima execucao do job ja existe.                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cTempAnt := SmSysGet(cArq) //Le os Dados do Tempo do Final da ultima execucao deste job no arquivo .tmp
	If  cTempAnt != nil
		aTemp    := &("{'" + StrTran(cTempAnt,",","','") + "'}")
	EndIf
     
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Calcula os minutos passados desde a ultima execucao.                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If  !( Empty(cTempAnt) )
		dData := StoD(aTemp[1])
		cHora := aTemp[2]
                
		nRs := SubtHoras(dData, cHora, dDataAtu, cHoraAtu)
		cMinuto := StrTran(StrZero(int(nRs) + (((nRs - int(nRs)) * 60)/100),5,2),'.',':')
                
		If  (dData >= Date()) .And. (cSMIntervalo > cMinuto)
			lOk := .F.
		EndIf
	EndIf
	
Return lOk


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm010Inter บ Autor ณ Antonio C Ferreira บ Data ณ  29/05/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao responsavel pela geracao da tabela intermediaria de บฑฑ
ฑฑบ          ณ Exportacao.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

STATIC Function Sm010Inter(cMsgRet, lConnection, lError)

	Local cEntidade      := ""  //Codigo da configuracao/Entidade.
	Local cVersao        := ""  //Caso repita o codigo da entidade deve mudar a versao (A,B,C)
	Local cAlias         := ""  //Tabela que esta sendo exportada.
	Local nIndUMov       := 0   //Indice para obter os dados a serem exportados
	Local nIndice        := 0   //Indice para ser gravado na intermediaria para localiza็ใo do registro a ser exportado.
	Local cSeek          := ""  //Chave para posicionar no primeiro registro
	Local cCondicao      := ""  //Condi็ใo para o loop da obten็ใo dos dados
	Local cVChave        := ""  //Chave obtido pelo registro a ser exportado.
	Local cIntermediaria := ""  //Codigo obtido na inclusao de registro na tabela intermediaria
	Local cOpManut       := ""  //Opcoes de manutencao existente para esta entidade.
	Local lRegistro      := .F. //Se esta executando para o registro atual
	Local cMensagem      := ""  //Os retornos logicos das funcoes serao baseadas nesta variavel.

	cMsgRet := ""

	ChkFile("SZD")

	DbSelectArea("SZD")
	DbSetOrder(1) //ZD_FILIAL+ZD_ORDEM+ZD_CODIGO

	DbGoTop()

//Nivel dos cadastros
	Do  While !( Eof() )

	If  (ZD_STATUS != "1")
		DbSkip()  //Proximo registro caso o atual nao esteja ativo.
		Loop
	EndIf
    
	cMensagem := ""          //Zera para o novo processo de exportacao.

	cEntidade := ZD_CODIGO     //Codigo da configuracao/Entidade.
	cVersao   := ZD_VERSAO     //Caso repita o codigo da entidade deve mudar a versao (A,B,C)
	cAlias    := ZD_TABELA     //Tabela a ser exportada
	nIndUMov  := ZD_INDUMOV    //Indice para obter os dados a serem exportados
	nIndice   := ZD_INDICE     //Indice para ser gravado na intermediaria para localiza็ใo do registro a ser exportado.
	cSeek     := &(ZD_UBUSCA)  //Chave para posicionar no primeiro registro
	cCondicao := ZD_UCONDIC    //Condi็ใo para o loop da obten็ใo dos dados
    
	If  !( Sm010Opcoes(cEntidade, @cOpManut, @cMensagem) )
		Sm010Log(cIntermediaria, cEntidade, cVersao, cAlias, nIndice, cVChave, cMensagem)
		If !Empty(cMsgRet)
			cMsgRet += CRLF
		EndIf
		cMsgRet += cMensagem
		lError := .T.
	ElseIf  !( Sm010Varrer(lRegistro, cEntidade, cVersao, cAlias, nIndUMov, nIndice, cSeek, cCondicao, cOpManut, @cVChave, @cIntermediaria, @cMensagem) )
		Sm010Log(cIntermediaria, cEntidade, cVersao, cAlias, nIndice, cVChave, cMensagem)
		If !Empty(cMsgRet)
			cMsgRet += CRLF
		EndIf
		If Empty(cMensagem)
			lConnection := .T.
			cMsgRet += "Ocorreu uma falha de conexใo. Isso pode ter ocorrido por um problema com sua Internet ou o servi็o estแ temporariamente indisponํvel. Verifique sua conexใo ou force o envio de itens pendentes mais tarde."
		Else
			lError := .T.
			cMsgRet += cMensagem
		EndIf
	EndIf
    
	DbSkip()  //Proximo cadastro.

EndDo

Return Empty(cMsgRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm010Opcoesบ Autor ณ Antonio C Ferreira บ Data ณ  09/06/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Obter as op็๕es de manutencao da entidade no uMov-me.      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

STATIC Function Sm010Opcoes(cEntidade, cOpManut, cMensagem)

	Local aArea   := GetArea()
	Local nA      := 0
	Local cOpcoes := ""
	Local aOpcoes := {}

	DbSelectArea("SZE")  //Campos da integracao da exportacao
	DbSetOrder(1) //ZE_FILIAL+ZE_ENTIDAD+ZE_ORDEM

	DbSeek(xFilial("SZE")+cEntidade)

//Nivel dos cadastros
	Do  While !( Eof() ) .And. (ZE_FILIAL+ZE_ENTIDAD == xFilial("SZE")+cEntidade)

	If  (ZE_STATUS != "1")
		DbSkip()  //Proximo registro caso o atual nao esteja ativo.
		Loop
	EndIf
    
	cOpcoes := Alltrim(ZE_OPMANUT)  //Obtem as op็๕es de manuten็ใo
    
	If  Empty(Ascan(aOpcoes, cOpcoes))
		aadd(aOpcoes, cOpcoes)
	EndIf

	DbSkip()
EndDo

cOpManut := ""
For nA := 1 to Len(aOpcoes)
	If  !(aOpcoes[nA] $ cOpManut)
		cOpManut += aOpcoes[nA]
	EndIf
Next nA

If  Empty(cOpManut)
	cMensagem := "Entidade " + cEntidade + " sem opcoes de manutencao uMov-me cadastrado!"
EndIf

RestArea(aArea)

Return Empty(cMensagem)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSm010Varrerบ Autor ณ Antonio C Ferreira บ Data ณ  29/05/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Varrer o cadastro para obter os dados e gerar a tabela     บฑฑ
ฑฑบ          ณ intermediaria de Exportacao.                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

STATIC Function Sm010Varrer(lRegistro, cEntidade, cVersao, cAlias, nIndUMov, nIndice, cSeek, cCondicao, cOpManut, cVChave, cIntermediaria, cMensagem, nRecno)

	Local nCont       := 0
	Local aArea       := GetArea()
	Local bCondicao   := nil
	Local cXAlias     := Right(Alltrim(cAlias),2)
	Local cCmpExp     := cXAlias+'_MSEXP'
	Local bOldError   := ErrorBlock( {|x| SM010VErro(x, @cMensagem) } ) // controla o erro de execucao.
	Local cManutencao := ""
	Local lPendente   := .F. //Caso ja exista uma intermediaria pendente para o registro nao ira incluir uma nova.
	Local lCancelado  := .F. //Caso esteja excluindo um registro que nao foi exportado ainda, cancela a intermediaria de inclusao.

	ConOut("SmUMov010: Sm010Varrer: Processando tabela: " + cAlias)

	cCondicao := If(Empty(cCondicao), ".T.", Alltrim(cCondicao))
	bCondicao := &("{|| " + cCondicao + " }") //Condicao de filtro da exportacao

	ChkFile("SZH")

	DbSelectArea("SZH")
	DbSetOrder(3) //ZH_FILIAL+ZH_TABELA+ZH_VCHAVE

	Begin Sequence

		If  Empty(cCondicao)
			cMensagem := "Condi็ใo de Filtro em branco para a entidade: " + cEntidade + " alias: " + cAlias + " versao: " + cVersao
			Break
		EndIf

    //Na geracao da intermediaria a origem dos dados ้ a tabela a ser exportada e nao SZH.
		ChkFile(cAlias)
    
		DbSelectArea(cAlias)
		DbSetOrder(nIndUMov)

		If  (FieldPos(cCmpExp) <= 0)
			cCmpExp   := Alltrim(cAlias)+'_MSEXP'  //Campo referente ao campo de exportacao no registro da tabela a ser exportada
    
			If  (FieldPos(cCmpExp) <= 0)
				cCmpExp   := cXAlias+'_MSEXP'
				cMensagem := "Campo " + cCmpExp + " nao existente na tabela: " + cAlias
				Break
			EndIf
        
			cXAlias   := Alltrim(cAlias)  //Assum pelo alias completo a raiz dos campos
		EndIf
    
		cCmpInter := cXAlias+"_UMOVINT"  //Campo referente a intermediaria no registro da tabela a ser exportada

		If  (FieldPos(cCmpInter) <= 0)
			cMensagem := "Campo " + cCmpInter + " nao existente na tabela: " + cAlias
			Break
		EndIf

		cCmpID := cXAlias+"_UMOVID"  //Campo referente ao codigo gerado no uMov-me.

		If  (FieldPos(cCmpID) <= 0)
			cMensagem := "Campo " + cCmpID + " nao existente na tabela: " + cAlias
			Break
		EndIf

    //Desativa o filtro de registros excluํdos, para processar os excluidos.
    //Cuidado quando for mudar de registros da tabela origem para sempre desativar e ativar novamente o filtro de exclusao. 
		If  !( lRegistro )
			SET DELETED OFF
			DbSeek(cSeek)
			SET DELETED ON
		EndIf

    //Nivel dos registros da tabela a serem exportados.
		Do  While !( Eof() ) .And. Eval(bCondicao)

			If  !( SoftLock(cAlias) )  //Matem travado at้ finalizar a gera็ใo da intermediแria.
				SET DELETED OFF
				DbSkip()  //Caso nao consiga travar o registro passa para o proximo.
				SET DELETED ON
				Loop
			EndIf
	        
			lCancelado     := .F.
			cVChave        := &(IndexKey(nIndice))
			cIntermediaria := FieldGet(FieldPos(cCmpInter))
	        
			cManutencao    := If(Deleted(), "5", If(Empty(FieldGet(FieldPos(cCmpID))), "3", "4"))
	    
	        //Caso encontre alguma intermediaria...
			DbSelectArea("SZH")
			DbSetOrder(3) //ZH_FILIAL+ZH_TABELA+ZH_VCHAVE
			DbSeek(xFilial("SZH")+cAlias+cVChave)
	            
			Do  While !( Eof() ) .And. (Alltrim(ZH_FILIAL+ZH_TABELA+ZH_VCHAVE) == Alltrim(xFilial("SZH")+cAlias+cVChave))
	                
		        //Registro de inclusao na intermediaria que nao foi exportado ainda.
				If  (cManutencao == "5") .And. Empty(ZH_UMOVID) .And. (ZH_STATUS == "1") .And. (ZH_MANUTEN == "3") .And. SoftLock("SZH")
		                    
					SZH->ZH_STATUS  := "3" //Cancelado
					SZH->ZH_DPROCES := Date()
					SZH->ZH_HPROCES := Time()
					MsUnLock()
		                    
					lCancelado     := .T.
					cIntermediaria := ZH_CODIGO  //Passa o codigo da intermediaria cancelada para este registro excluido.
           
				ElseIf  (ZH_STATUS $ "19")
		                    
					If  (SZH->ZH_MANUTEN $ "34") .And. (cManutencao $ "34") .Or. (cManutencao == SZH->ZH_MANUTEN)
		
						lPendente      := .T.        //Ja existe intermediaria pendente, nao deve criar outra.
						cIntermediaria := ZH_CODIGO  //Passa o codigo da intermediaria para este registro a ser exportado.
						If ZH_STATUS == "9"
							SZH->( RecLock("SZH", .F.) )
							SZH->ZH_STATUS  := "1" //Marca registro com erro como pendente
							SZH->( MsUnLock() )
						EndIf
		                
					EndIf
		                    
				EndIf
		            
				DbSkip()
			EndDo
	            
			DbSelectArea(cAlias)
	            
	        //Caso nao tenha a manutencao cadastrada, nao inclui a intermediaria!
			If  !( lPendente ) .And. !(cManutencao $ cOpManut)
				lCancelado := .T.
				ConOut("...")
				ConOut("Cancelamento da integracao da entidade: " + cEntidade + " versใo: " + cVersao + " por nao ter manutencao de " +;
					cManutencao + "-" + If(cManutencao=="3","Inclusao",If(cManutencao=="4","Alteracao",If(cManutencao=="5","Exclusao","nao definido"))))
				ConOut("...")
			EndIf
		
			If  !( lPendente ) .And. !( lCancelado )
				cIntermediaria := GetSX8Num("SZH","ZH_CODIGO")
				ConfirmSX8()
		        
				SZH->( RecLock("SZH", .T.) )      //Gera a intermediaria de exportacao.
				SZH->ZH_FILIAL  := xFilial("SZH")
				SZH->ZH_CODIGO  := cIntermediaria
				SZH->ZH_STATUS  := "1"
				SZH->ZH_DATA    := Date()
				SZH->ZH_HORA    := Time()
				SZH->ZH_ENTIDAD := cEntidade
				SZH->ZH_VERSAO  := cVersao
				SZH->ZH_TABELA  := cAlias
				SZH->ZH_INDICE  := nIndice
				SZH->ZH_CCHAVE  := IndexKey(nIndice)
				SZH->ZH_VCHAVE  := cVChave
				SZH->ZH_MANUTEN := cManutencao
				SZH->( MsUnLock() )
		            
				nRecno := SZH->(Recno())
			EndIf
		    
			DbSelectArea(cAlias)
		        //FieldPut(FieldPos(cCmpExp), If(lCancelado, "20010101", DtoS(Date())))      //Tira o registro do indice de exportacao.
			If  !( lCancelado )
				FieldPut(FieldPos(cCmpInter), cIntermediaria)  //Grava o codigo correspondente da intermediaria.
			EndIf
			MsUnLock()
		        
			++nCont
		    
			If  lRegistro
				Exit
			Else
				SET DELETED OFF
				DbSeek(cSeek) //Como desposiciona na gravacao do campo de exportacao acima, reposicionar no primeiro do indice.
				SET DELETED ON
			EndIf
		
		EndDo
    
End Sequence

If  (nCont <= 0)
	ConOut("SmUMov010: Sm010Varrer: Tabela: " + cAlias + " teve nenhum registro processado!")
Else
	ConOut("SmUMov010: Sm010Varrer: Tabela: " + cAlias + " - processou " + Alltrim(Str(nCont)) + " registro(s)!")
EndIf

RestArea(aArea)

Return Empty(cMensagem)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSM010VErroบ Autor ณ Antonio C Ferreira บ Data ณ  29/05/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao para processar o erro de execucao das rotinas.      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ oErro - Objeto com a mensagem de erro de execucao          บฑฑ
ฑฑบ          ณ cMensagem - Mensagem de erro do processo, ira gerar Log.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function SM010VErro(oErro, cMensagem)
Local lRet       := .F.
Default oErro     := nil
Default cMensagem := ""

If SmErrChkFile(oErro)
	lRet := .T.
Else
	If  (ValType(oErro) != "O") .Or. (oErro:gencode <= 0)
		cMensagem := "Processo de geracao da intermediaria de exportacao interrompido por erro desconhecido!"
	Else
		cMensagem += "CODIGO DO ERRO:" + oErro:ERRORSTACK + CRLF        //
		cMensagem += "DESCRICAO DO ERRO:" + oErro:DESCRIPTION              //
	EndIf
	Break
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Sm010Log  บ Autor ณ Antonio C Ferreira บ Data ณ  29/05/14  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Log de erro da integracao                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

STATIC Function Sm010Log(cIntermediaria, cEntidade, cVersao, cAlias, nIndice, cVChave, cMensagem)

	Local aArea     := GetArea()
	Local cLogErro  := ""

	ConOut("SmUMov010: Sm010Log: Mensagem: " + cMensagem)

	ChkFile("SZI")

	Begin Sequence
          
		DbSelectArea("SZI")
		DbSetOrder(2) //ZI_FILIAL+ZI_STATUS+ZI_TABELA+ZI_VCHAVE
	
		If  DbSeek(xFilial("SZI")+"1"+cAlias+cVChave)
			Conout("...")
			Conout("SmUMov010: Sm010Log: " + "Log encontrado e nใo gerado novamente na SZI...")     //
			ConOut(cMensagem)
			Conout("...")
			Break
		EndIf

		DbSetOrder(1) //ZI_FILIAL+ZI_CODIGO

		Conout("...")
		ConOut(cMensagem)
		Conout("...")
        	       
		cLogErro  := GetSX8Num("SZI","ZI_CODIGO")
		ConfirmSX8()
      
		SZI->( RecLock("SZI", .T.) )    //Gera a intermediaria de exportacao.
		SZI->ZI_FILIAL  := xFilial("SZI")
		SZI->ZI_STATUS  := "1"  //Pendente
		SZI->ZI_CODIGO  := cLogErro
		SZI->ZI_INTERME := cIntermediaria
		SZI->ZI_DATA    := Date()
		SZI->ZI_HORA    := Time()
		SZI->ZI_ENTIDAD := cEntidade
		SZI->ZI_VERSAO  := cVersao
		SZI->ZI_TABELA  := cAlias
		SZI->ZI_INDICE  := nIndice
		SZI->ZI_VCHAVE  := (cAlias)->( &(IndexKey(nIndice)) )
		SZI->ZI_MENSAG  := cMensagem
		SZI->( MsUnLock() )
    
		If  !( Empty(cIntermediaria) )
			SZH->ZH_STATUS  := "9"       //Erro
			SZH->ZH_LOGERRO := cLogErro  //Relaciona o log de erro na intermediaria.
			SZH->ZH_DPROCES := Date()
			SZH->ZH_HPROCES := Time()
			SZH->( MsUnLock() )
		EndIf

	End Sequence

	RestArea(aArea)

Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Sm010LogPDV บ Autor ณ Antonio C Ferreira บ Data ณ 12/09/14 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Log de erro da integracao PDV                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

STATIC Function Sm010LogPDV(cIntermediaria, cEntidade, cVersao, cAlias, nIndice, cVChave, cMensagem)

	Local aArea     := GetArea()
	Local cLogErro  := ""

	ConOut("SmUMov010: Sm010LogPDV: Mensagem: " + cMensagem)

	ChkFile("SZQ")

	Begin Sequence
          
		DbSelectArea("SZQ")
		DbSetOrder(2) //ZQ_FILIAL+ZQ_STATUS+ZQ_TABELA+ZQ_VCHAVE
	
		If DbSeek(xFilial("SZQ")+"1"+cAlias+cVChave)
			Conout("...")
			Conout("SmUMov010: Sm010LogPDV: " + "Log encontrado e nใo gerado novamente na SZQ...")     //
			ConOut(cMensagem)
			Conout("...")
			Break
		EndIf

		DbSetOrder(1) //ZQ_FILIAL+ZQ_CODIGO

		Conout("...")
		ConOut(cMensagem)
		Conout("...")
        	       
		cLogErro  := GetSX8Num("SZQ","ZQ_CODIGO")
		ConfirmSX8()
      
		SZQ->( RecLock("SZQ", .T.) )    //Gera a intermediaria de exportacao.
		SZQ->ZQ_FILIAL  := xFilial("SZQ")
		SZQ->ZQ_STATUS  := "1"  //Pendente
		SZQ->ZQ_CODIGO  := cLogErro
		SZQ->ZQ_INTERME := cIntermediaria
		SZQ->ZQ_DATA    := Date()
		SZQ->ZQ_HORA    := Time()
		SZQ->ZQ_ENTIDAD := cEntidade
		SZQ->ZQ_VERSAO  := cVersao
		SZQ->ZQ_TABELA  := cAlias
		SZQ->ZQ_INDICE  := nIndice
		SZQ->ZQ_VCHAVE  := (cAlias)->( &(IndexKey(nIndice)) )
		SZQ->ZQ_MENSAG  := cMensagem
		SZQ->( MsUnLock() )
    
		SZP->( RecLock("SZP", .T.) )    
		If  !( Empty(cIntermediaria) )
			SZP->ZP_STATUS  := "9"       //Erro
			SZP->ZP_LOGERRO := cLogErro  //Relaciona o log de erro na intermediaria.
			SZP->ZP_DPROCES := Date()
			SZP->ZP_HPROCES := Time()
			SZP->( MsUnLock() )
		EndIf

	End Sequence

	RestArea(aArea)

Return .T.

Static Function TrtWS(oWS)
Local cUrl      := Alltrim(GetMV("MV_URLSAAS"))

If !Empty(cUrl)
	If Right(cUrl, 1) != "/"
		cUrl += "/"
	EndIf
	oWS:_URL := cURL + "wspdv/INTEGRACAOPDV.apw"
EndIf

Return

Function SmWSCError()
Local cMsg := ""
Local cAux

If  !( Empty(cAux := GetWSCError()) )
	cMsg += cAux + CRLF
EndIf
If  !( Empty(cAux := GetWSCError(2)) )
	cMsg += cAux + CRLF
EndIf
If  !( Empty(cAux := GetWSCError(3)) )
	cMsg += cAux + CRLF
EndIf

Return cMsg

Static Function GetFiliais()

Return //TODO = retornar asfiliais ATIVAS da empresa