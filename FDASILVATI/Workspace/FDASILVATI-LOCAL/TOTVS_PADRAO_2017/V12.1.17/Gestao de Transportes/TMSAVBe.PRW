#Include 'Protheus.ch'

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMSAVBe
Executa averbacao eletronica.
@type function
@author Marcelo Radulski Nunes.
@version 12.1.17
@since 26/09/2017
/*/
//-------------------------------------------------------------------------------------------------
Function TMSAVBe(cTipo, cFildoc, cDoc, cSerie)
Local aDocs := {}
Local aRetAvbe
Local nX
Default	cTipo := " "	

	aDocs := AvbeSelCte(cTipo, cFildoc, cDoc, cSerie)
	
	If !Empty(aDocs)
		For nX := 1 To Len(aDocs)	
			aRetAvbe := AvbeIntWs(aDocs[nX])
			If !Empty(aRetAvbe)
				AvbeGrvInt(aRetAvbe) 
			EndIF
		Next nX		
	EndIF	

Return .T.

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Scheddef
Permite a execucao da rotina via Scheddef.
@type function
@author Marcelo Radulski Nunes.
@version 12.1.17
@since 28/09/2017
/*/
//-------------------------------------------------------------------------------------------------
Static Function Scheddef()
Local aParam

aParam := {"P",;  	//Tipo R para relatorio P para processo   
		   ,;		// Pergunte do relatorio, caso nao use passar ParamDef            
		   "DL5",;  // Alias            
		   ,;   	//Array de ordens   
		   'Schedule - Averbação Eletrônica'} //--> Schedule - Averbação Eletrônica    

Return aParam

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AvbeSelCte
Gera array com os CTes que devem ser averbados.
@type function
@author Marcelo Radulski Nunes.
@version 12.1.17
@since 25/09/2017
/*/
//-------------------------------------------------------------------------------------------------
Function AvbeSelCte(cTipo, cFildoc, cDoc, cSerie)
Local cAliasDL5   := GetNextAlias()
Local cQuery      := ''
Local aDocs	  := {}
Local cFilStatus  := ''
Local aNotas	  := {}
Local aXML        := {}
Local cTipoAvb    := ''

	Do Case
		Case (cTipo == "0")//Somente averbacao
			cFilStatus := " AND DL5_STATUS IN ('0','1','3') "	
		Case (cTipo == "1")//Somente cancelamento da averbacao
			cFilStatus := " AND DL5_STATUS IN ('4','5','7') "
		OtherWise //Averbacao e cancelamento
			cFilStatus := " AND DL5_STATUS IN ('0','1','3','4','5','7') "
	EndCase	 
	
	cQuery := " SELECT DISTINCT DL5_FILDOC, DL5_DOC, DL5_SERIE, DL5_STATUS, DL5_CODSEG, DL5_TPMOV "
	If DL5->(ColumnPos("DL5_DOCTMS")) > 0 
		cQuery += ", DL5_DOCTMS " 
	endif
	cQuery += " FROM " + RetSqlName("DL5") 
	cQuery += " WHERE DL5_FILIAL = '" + xFilial("DL5")  + "' "
	cQuery += cFilStatus
	If !Empty(cFildoc)
		cQuery += " AND DL5_FILDOC = '"+Padr(cFildoc,TamSx3("DL5_FILDOC")[1])+"'" 
	EndIf	
	If !Empty(cDoc)
		cQuery += " AND DL5_DOC = '"+cDoc+"'" 
	EndIf
	If !Empty(cSerie)
		cQuery += " AND DL5_SERIE = '"+cSerie+"'" 
	EndIf
	cQuery += " AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasDL5, .F., .T.)
				
	Do While !(cAliasDL5)->(Eof())
		If Val((cAliasDL5)->DL5_STATUS) < 4
			cTipoAvb := 'N'//Averbacao
		Else
			cTipoAvb := 'C'//Cancelamento da Averbacao
		EndIF
							
		aadd(aDocs,{})
		aadd(Atail(aDocs),cTipoAvb)
		aadd(Atail(aDocs),(cAliasDL5)->DL5_FILDOC)
		aadd(Atail(aDocs),(cAliasDL5)->DL5_DOC)
		aadd(Atail(aDocs),(cAliasDL5)->DL5_SERIE)
		aadd(Atail(aDocs),(cAliasDL5)->DL5_CODSEG)
		aadd(Atail(aDocs),AvbeRetXml(cTipoAvb,(cAliasDL5)->DL5_FILDOC,(cAliasDL5)->DL5_DOC,(cAliasDL5)->DL5_SERIE,Iif (DL5->(ColumnPos("DL5_DOCTMS")) > 0,(cAliasDL5)->DL5_DOCTMS," "),(cAliasDL5)->DL5_TPMOV))

		DL6->(dbSetOrder(1))
		If DL6->(MsSeek(xFilial('DL6')+(cAliasDL5)->DL5_CODSEG))		
			aadd(Atail(aDocs),AllTrim(DL6->DL6_LOGIN))
			aadd(Atail(aDocs),AllTrim(DL6->DL6_SENHA))
			aadd(Atail(aDocs),AllTrim(DL6->DL6_CODEMP))
			aadd(Atail(aDocs),AllTrim(DL6->DL6_ENDSOA))
		Else
			aadd(Atail(aDocs),'')
			aadd(Atail(aDocs),'')
			aadd(Atail(aDocs),'')
			aadd(Atail(aDocs),'')
		EndIF
		
		(cAliasDL5)->(DbSkip())
	EndDo							
	(cAliasDL5)->( DbCloseArea() )

Return aDocs

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AvbeRetXml
Retorna XML homologado do CTe.
@type function
@author Marcelo Radulski Nunes.
@version 12.1.17
@since 25/09/2017
/*/
//-------------------------------------------------------------------------------------------------
Function AvbeRetXml(cTipo,cFilDoc,cDoc, cSerie, cDocTms, cTpMov)
Local cXml := ''
Local oWS
Local cXmlCan
Local oXmlExp
Local nPosChave
Local cChaveCan
Local lOk
Local oRetEvCanc
Local aAreaSM0 := SM0->(GetArea())
Local cURL := '' 
Local lUsaColab	  := UsaColaboracao("2")	
Local oDocColab


	If cDocTms == '5'
		If cTipo == 'N'//Averbacao
			cXML:= u_XmlNFSe(cFilDoc,cDoc, cSerie, cTpMov)
		Elseif	cTipo == 'C'//Cancelamento da Averbacao
			cXML:= u_XmlNFSeC(cFilDoc, cDoc, cSerie)
		EndIF
	
	Else
		If !lUsaColab
			SM0->(MsSeek(SM0->M0_CODIGO+cFilDoc))
			cURL := PadR(GetNewPar("MV_SPEDURL","http://"),250)
			
			oWS:= WSNFeSBRA():New()
			oWS:cUSERTOKEN    := "TOTVS"
			oWS:cID_ENT       := RetIdEnti(.F.)
			oWS:_URL          := AllTrim(cURL)+"/NFeSBRA.apw"
			oWS:cIdInicial    := cSerie + cDoc
			oWS:cIdFinal      := cSerie + cDoc
			oWS:nDIASPARAEXCLUSAO := 0
			
			If oWS:RETORNAFAIXA()
				If Len(oWs:oWSRETORNAFAIXARESULT:OWSNOTAS:oWSNFES3) > 0
					If cTipo == 'N'
						cXML := AllTrim("<cteProc>")
						cXML += AllTrim(oWs:oWSRETORNAFAIXARESULT:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML)
						cXML += AllTrim(oWs:oWSRETORNAFAIXARESULT:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXMLPROT)
						cXML += AllTrim("</cteProc>")				
					EndIF
					If cTipo == 'C'
						cXmlCan	  := oWs:oWSRETORNAFAIXARESULT:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA:cXML
						nPosChave := At("<chCTe>",cXmlCan)+7
				 	    cChaveCan := SubStr(cXmlCan,nPosChave,44)
				 	    oWS:= WSNFeSBRA():New()
						oWS:cUSERTOKEN	:= "TOTVS"
						oWS:cID_ENT		:= RetIdEnti(.F.) 
						oWS:_URL		:= AllTrim(cURL)+"/NFeSBRA.apw" 
						oWS:cID_EVENTO	:= "110111"       
						oWS:cChvInicial	:= cChaveCan
						oWS:cChvFinal	:= cChaveCan
						lOk				:= oWS:NFEEXPORTAEVENTO()
						oRetEvCanc 		:= oWS:oWSNFEEXPORTAEVENTORESULT
						if lOk					 
							oXmlExp := XmlParser(oRetEvCanc:CSTRING[1],"_","","")
			 				cXML := AllTrim("<procEventoCTe>")
			 				cXML += XmlSaveStr(oXmlExp:_PROCEVENTONFE:_EVENTO:_EVENTOCTE,.F.)
			 				cXML += XmlSaveStr(oXmlExp:_PROCEVENTONFE:_RETEVENTO:_RETEVENTOCTE,.F.)
			 				cXML += AllTrim("</procEventoCTe>")				
						EndIF
					EndIF		  
				EndIf
			EndIf
			RestArea(aAreaSM0)	    
		Else //TOTVS Colaboracao		
			oDocColab 	   := ColaboracaoDocumentos():new()
			oDocColab:cModelo  := "CTE"
			oDocColab:cTipoMov := "1"
			oDocColab:cIDERP   := cSerie+cDoc+FwGrpCompany()+FwCodFil()
			oDocColab:consultar()
			cXml := oDocColab:cXMLRet	
		EndIf
	EndIf                
Return cXml

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AvbeIntWs
Realiza integracao com Web Service para transmitir os documentos que devem ser averbados/cancelados.
@type function
@author Marcelo Radulski Nunes.
@version 12.1.17
@since 25/09/2017
/*/
//-------------------------------------------------------------------------------------------------
Function AvbeIntWs(aDocs)
Local aRetAvbe := {}
Local aAvbOk := {}
Local aAvbErro := {}
Local oWsdl
Local nX
Local cDataAvb
Local cHrAvb
Local cProtocolo

	oWsdl := WSATMWebSvr():New()
	oWsdl:cusuario := aDocs[7]
	oWsdl:csenha := aDocs[8]
	oWsdl:ccodatm := aDocs[9]
	oWsdl:cLinkSoap := aDocs[10]
	oWsdl:cxmlCTe := aDocs[6]	
	oWsdl:averbaCTe()	
	If !Empty(oWsdl:oWsAverbaCteResponse:oWsAverbado) .OR. !Empty(oWsdl:oWsAverbaCteResponse:oWsErros)			
	
		aadd(aRetAvbe,aDocs[1])
		aadd(aRetAvbe,aDocs[2])
		aadd(aRetAvbe,aDocs[3])
		aadd(aRetAvbe,aDocs[4])
		aadd(aRetAvbe,aDocs[5])
		IF !Empty(oWsdl:oWsAverbaCteResponse:oWsAverbado)	
			IF !Empty(oWsdl:oWsAverbaCteResponse:oWsAverbado:cdhAverbacao)
				cDataAvb := SUBSTR(oWsdl:oWsAverbaCteResponse:oWsAverbado:cdhAverbacao,9,2)
				cDataAvb += '/'+SUBSTR(oWsdl:oWsAverbaCteResponse:oWsAverbado:cdhAverbacao,6,2)
				cDataAvb += '/'+SUBSTR(oWsdl:oWsAverbaCteResponse:oWsAverbado:cdhAverbacao,1,4)					
				cHrAvb := SUBSTR(oWsdl:oWsAverbaCteResponse:oWsAverbado:cdhAverbacao,12,2)
				cHrAvb += ':'+SUBSTR(oWsdl:oWsAverbaCteResponse:oWsAverbado:cdhAverbacao,15,2) 
			EndIF
			cProtocolo := oWsdl:oWsAverbaCteResponse:oWsAverbado:cProtocolo
			For nX := 1 to Len(oWsdl:oWsAverbaCteResponse:oWsAverbado:oWSDadosSeguro)
				aAdd(aAvbOk, {cDataAvb,;
				          	cHrAvb,;
				          	cProtocolo,;
				          	oWsdl:oWsAverbaCteResponse:oWsAverbado:oWSDadosSeguro[nX]:cNumeroAverbacao,;
				          	oWsdl:oWsAverbaCteResponse:oWsAverbado:oWSDadosSeguro[nX]:cCNPJSeguradora,;
				          	oWsdl:oWsAverbaCteResponse:oWsAverbado:oWSDadosSeguro[nX]:cNomeSeguradora,;
				          	oWsdl:oWsAverbaCteResponse:oWsAverbado:oWSDadosSeguro[nX]:cNumApolice,;
				          	oWsdl:oWsAverbaCteResponse:oWsAverbado:oWSDadosSeguro[nX]:cTpMov,;
				          	oWsdl:oWsAverbaCteResponse:oWsAverbado:oWSDadosSeguro[nX]:cTpDDR,;
				          	oWsdl:oWsAverbaCteResponse:oWsAverbado:oWSDadosSeguro[nX]:cValorAverbado,;
				          	oWsdl:oWsAverbaCteResponse:oWsAverbado:oWSDadosSeguro[nX]:cRamoAverbado;
				         	})					
			Next nX
		EndIF
			
		If !Empty(oWsdl:oWsAverbaCteResponse:oWsErros)
			For nX := 1 to Len(oWsdl:oWsAverbaCteResponse:oWsErros:oWsErro)
				aAdd(aAvbErro, {oWsdl:oWsAverbaCteResponse:oWsErros:oWsErro[nX]:CCODIGO, oWsdl:oWsAverbaCteResponse:oWsErros:oWsErro[nX]:CDESCRICAO})		
			Next nX
		EndIf
			
		aadd(aRetAvbe,aAvbOk)			
		aadd(aRetAvbe,aAvbErro)			

	Else
		TMSLogMsg("ERROR","Integracao AT&M - Erro ao acessar WebService")
	EndIF
Return aRetAvbe

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AvbeGrvInt
Grava o retorno da integracao de averbacao no banco de dados.
@type function
@author Marcelo Radulski Nunes.
@version 12.1.17
@since 27/09/2017
/*/
//-------------------------------------------------------------------------------------------------
Function AvbeGrvInt(aAvbe)
Local nX
Local dDataEmi
Local cHoraEmi
Local cStatErro := ''
Local cMsgErro := ''

	//Averbacao normal
	If aAvbe[1] = 'N'
		DL5->(dbSetOrder(1))
		If DL5->(MsSeek(xFilial('DL5')+aAvbe[2]+aAvbe[3]+aAvbe[4]+aAvbe[5]))			
			
			//Erro na averbacao
			If Len(aAvbe[7]) > 0  
				For nX := 1 to Len(aAvbe[7])							
					If nX == 1
						cMsgErro := aAvbe[7][nx][1]+'-'+aAvbe[7][nx][2]
						If aAvbe[7][nx][1] $ '000/002/907/910'
							cStatErro := '1'//Falha de comunicacao 
						Else
							cStatErro := '3'//Recusado
						End
					Else  
						cMsgErro += ' / '+aAvbe[7][nx][1]+'-'+aAvbe[7][nx][2]
					EndIf			
				Next nX
				RecLock('DL5',.F.)
				DL5->DL5_STATUS := cStatErro				
				DL5->DL5_MSERRO := SubStr(cMsgErro,1,255)
				MsUnLock()		
			EndIF
			
			//Averbacao realizada com sucesso
        	
        	For nX := 1 to Len(aAvbe[6])
        		If nX == 1
        			dDataEmi := DL5->DL5_DATEMI
					cHoraEmi := DL5->DL5_HOREMI        		     	
        			RecLock('DL5',.F.)
        		Else
        			RecLock('DL5',.T.)
					DL5->DL5_FILDOC := aAvbe[2]	
					DL5->DL5_DOC := aAvbe[3]
					DL5->DL5_SERIE := aAvbe[4]
					DL5->DL5_CODSEG := aAvbe[5]
					DL5->DL5_SEQ := cValToChar(nX)		
					DL5->DL5_DATEMI := dDataEmi
					DL5->DL5_HOREMI := cHoraEmi
					DL5->DL5_STATUS := '2'//averbado        		
        		EndIF				
				DL5->DL5_STATUS := '2'//averbado
				IF !Empty(aAvbe[6][nX][1])
					DL5->DL5_DATAVB := Ctod(aAvbe[6][nX][1])//Dt Averb
				EndIF
				IF !Empty(aAvbe[6][nX][2])
					DL5->DL5_HORAVB := StrTran(aAvbe[6][nX][2],':','')//Hr Aver
				EndIF
				DL5->DL5_PROTOC := aAvbe[6][nX][3]//Protocolo
				DL5->DL5_NUMAVB := aAvbe[6][nX][4]//Nr Aver
				DL5->DL5_CNPJSE := aAvbe[6][nX][5]//Cnpj Seg
				DL5->DL5_NOMESE := aAvbe[6][nX][6]//Nome Seg
				DL5->DL5_NUMAPO := aAvbe[6][nX][7]//Nr Apolice
				DL5->DL5_TPMOV  := aAvbe[6][nX][8]//Tipo Mov
				DL5->DL5_TPDDR  := aAvbe[6][nX][9]//Tipo DDR
				IF !Empty(aAvbe[6][nX][10])
					DL5->DL5_VALAVB := Val(aAvbe[6][nX][10])//Vlr Aver
				EndIF
				DL5->DL5_RAMO   := aAvbe[6][nX][11]//Ramo					
				DL5->DL5_MSERRO := ''//Msg Erro. 
				MsUnLock()				
			Next nX							
		EndIF
	EndIF
	
	//Cancelamento Averbacao
	If aAvbe[1] = 'C'
		DL5->(dbSetOrder(1))
		If DL5->(MsSeek(xFilial('DL5')+aAvbe[2]+aAvbe[3]+aAvbe[4]+aAvbe[5]))
			
			//Erro no cancelamento da averbacao
			If Len(aAvbe[7]) > 0  
				For nX := 1 to Len(aAvbe[7])							
					If nX == 1
						cMsgErro := aAvbe[7][nx][1]+'-'+aAvbe[7][nx][2]
						If aAvbe[7][nx][1] $ '000/002/907/910'
							cStatErro := '5'//Falha de comunicacao do cancelamento 
						Else
							cStatErro := '7'//Cancelamento Recusado
						End
					Else  
						cMsgErro += ' / '+aAvbe[7][nx][1]+'-'+aAvbe[7][nx][2]
					EndIf			
				Next nX
				
				While DL5->(!EOF()) .And. xFilial("DL5")+aAvbe[2]+aAvbe[3]+aAvbe[4]+aAvbe[5] == DL5->DL5_FILIAL + DL5->DL5_FILDOC + DL5->DL5_DOC + DL5->DL5_SERIE + DL5->DL5_CODSEG
					RecLock('DL5',.F.)
					DL5->DL5_STATUS := cStatErro				
					DL5->DL5_MSERRO := SubStr(cMsgErro,1,255)
					MsUnLock()
					DL5->(dbSkip())
				EndDo		
			EndIF
			
			//Sucesso no cancelamento
			If Len(aAvbe[6]) > 0
				While DL5->(!EOF()) .And. xFilial("DL5")+aAvbe[2]+aAvbe[3]+aAvbe[4]+aAvbe[5] == DL5->DL5_FILIAL + DL5->DL5_FILDOC + DL5->DL5_DOC + DL5->DL5_SERIE + DL5->DL5_CODSEG				
					RecLock('DL5',.F.)				
					DL5->DL5_STATUS := '6'//Cancelado
					DL5->DL5_MSERRO := ''//Msg Erro.
					MsUnLock()					
					DL5->(dbSkip())
				EndDo
			EndIf
		EndIF		
	EndIf	

Return .T.

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AvbeGrvCte
Grava CTe na tabela de averbacao eletronica.
@type function
@author Marcelo Radulski Nunes.
@version 12.1.17
@since 22/09/2017
/*/
//-------------------------------------------------------------------------------------------------
Function AvbeGrvCte(cFildoc, cDoc, cSerie, dDataEmi, cHoraEmi, cStatusCte, cDocTms,cCliDev,cLojDev)
Local cForSeg := SuperGetMv( "MV_FORSEG",,'' )
Local cCodSeg := ''
Local cLojaSeg := ''
Local cQuery := ''
Local cAliasQry := GetNextAlias()
Local nTamCod := TamSx3("A2_COD")[1]
Local nTamLoj := TamSx3("A2_LOJA")[1]
Local dDataIniAv := CTOD('01/11/2017') 
Local cNumApol := ''
Local cTipoMov := ''
Local cCNPJSeg := ''
Local cNomeSeg := ''
Local lDocTms  := ( DL5->(ColumnPos("DL5_DOCTMS")) > 0 ) 
			
	If cStatusCte == '100'//Aprovado
		If dDataEmi >= dDataIniAv				
			cQuery := " SELECT DV6.DV6_CODSEG, DV6.DV6_LOJSEG, DV6_APOL "
			cQuery += "   FROM " + RetSqlName("DV6") + " DV6 "
			cQuery += "   WHERE DV6.DV6_FILIAL = '" + xFilial("DV6") + "' "
			cQuery += "     AND DV6.DV6_CLIDEV = '" + cCliDev + "' "
			cQuery += "     AND DV6.DV6_LOJDEV = '" + cLojDev + "' " 
			cQuery += "     AND DV6.DV6_INIVIG <= '" + DToS(dDataBase) + "' "
			cQuery += "     AND ( DV6.DV6_FIMVIG  = ' ' OR DV6.DV6_FIMVIG >= '" + DToS(dDataBase) + "' )"
			cQuery += "     AND ( DV6.DV6_AVBE = '1' OR DV6.DV6_AVBE = ' ') "
			cQuery += "     AND DV6.D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
			If (cAliasQry)->(!Eof())
				cCodSeg :=  Padr((cAliasQry)->DV6_CODSEG,nTamCod) 	
				cLojaSeg := Padr((cAliasQry)->DV6_LOJSEG,nTamLoj)
				cNumApol := (cAliasQry)->DV6_APOL
				cTipoMov := '4'//Avb Resp Cliente				
			EndIF
					
			If !(cTipoMov == '4')
			 	cCodSeg := Substr(cForSeg,1,nTamCod)
			 	cLojaSeg := Substr(cForSeg,nTamCod+1,nTamLoj)
			 	cTipoMov := '1' 
			EndIF
			
			SA2->(DbSetOrder(1))
			If SA2->(MsSeek(xFilial("SA2")+cCodSeg+cLojaSeg))
				cCNPJSeg := SA2->A2_CGC
				cNomeSeg := SA2->A2_NOME
				If cTipoMov == '1'
					cNumApol := SA2->A2_APOLICE	
				EndIF
			EndIF
			
			DL6->(dbSetOrder(2))
			If DL6->(MsSeek(xFilial('DL6')+cCodSeg+cLojaSeg))
				If ( (!Empty(DL6->DL6_TIPDOC)) .AND.;
                 	(cDocTms $ DL6->DL6_TIPDOC .OR. AllTrim(DL6->DL6_TIPDOC) == '*') ) 
					DL5->(dbSetOrder(1))
					If !DL5->(MsSeek(xFilial('DL5')+Padr(cFildoc,TamSx3("DL5_FILDOC")[1])+cDoc+cSerie+DL6->DL6_CODSEG))
						RecLock('DL5',.T.)
						DL5->DL5_FILDOC := Padr(cFildoc,TamSx3("DL5_FILDOC")[1])	
						DL5->DL5_DOC := cDoc
						DL5->DL5_SERIE := cSerie
						DL5->DL5_CODSEG := DL6->DL6_CODSEG
						DL5->DL5_SEQ := '1'		
						DL5->DL5_DATEMI := dDataEmi
						DL5->DL5_HOREMI := cHoraEmi
						DL5->DL5_STATUS := '0'
						DL5->DL5_NUMAPO := cNumApol
						DL5->DL5_CNPJSE := cCNPJSeg 
						DL5->DL5_NOMESE := cNomeSeg					
						DL5->DL5_TPMOV 	:= cTipoMov	
						If lDocTms
							DL5->DL5_DOCTMS	:= cDocTms			
						EndIf		 
						MsUnLock()
					EndIf
				EndIF
			EndIF		
		EndIf		
	EndIf

	If cStatusCte $ '101/102'//Cancelado
		DL5->(dbSetOrder(1))
		If	DL5->(MsSeek(xFilial('DL5')+Padr(cFildoc,TamSx3("DL5_FILDOC")[1])+cDoc+cSerie))
			While DL5->(!EOF()) .And. xFilial("DL5") + Padr(cFildoc,TamSx3("DL5_FILDOC")[1]) + cDoc + cSerie == DL5->DL5_FILIAL + DL5->DL5_FILDOC + DL5->DL5_DOC + DL5->DL5_SERIE
				If ( Alltrim(DL5->DL5_STATUS) $ '0/1/3')//Averbacao ainda nao transmitida ou erro na comunicacao/averbacao
					RecLock('DL5',.F.)				
					DL5->DL5_STATUS := '8'//cancelamento antes da averbacao
					MsUnLock()				
				EndIf
				
				if DL5->DL5_STATUS = '2'//Averbado
					RecLock('DL5',.F.)				
					DL5->DL5_STATUS := '4'//Aguardando cancelamento averbacao
					MsUnLock()				
				EndIf
				
				DL5->(dbSkip())
			EndDo
		EndIf
	EndIf
Return .T.
