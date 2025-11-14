#INCLUDE "XMLXFUN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#DEFINE MAXJOBNOAR 20
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LOCNFE_WF ³ Autor ³ Rafael Iaquinto       ³ Data ³21.06.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Biblioteca dos jobs do projeto SPED                          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Materiais                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LOCWF()

Local aRotina   := {}
Local aEntidades:= {}
Local aEmpresas := {}
Local nX        := 0
Local nY        := 0
Local nW        := 0
Local nZ        := 0
Local nJobs     := 1
Local nSleepJob := 0
Local cHoraIni  := ""
Local cHoraFim  := ""
Local cAtivo    := ""
Local lOk       := .F.
Local lStartUp  := .T.
Local nStartUp  := Val(GetSrvProfString("NFELOC_WFDELAY","10")) * 1000
Local cNFeSPED_WF := GetSrvProfString("NFELOC_WF","0")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processamento das Rotinas                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PtInternal(1,"WF DA AFIP")
If GetSrvProfString("NFELOC_WFENTIDADES","")<>""
	aEmpresas := StrTokArr(GetSrvProfString("NFELOC_WFENTIDADES",""),"-")
	If Len(aEmpresas) <> 2
		aEmpresas := {}
	Else
		PtInternal(1,"WF DA AFIP ("+aEmpresas[1]+"-"+aEmpresas[2]+")")
	EndIf
EndIf
If GetSrvProfString("NFELOC_WFNFE","1")=="1"
	aadd(aRotina,{"LOCWFNFE",0}) 
Else
	aadd(aRotina,{"LOCWFNFE",Val(GetSrvProfString("NFESPED_WFNFE","0"))})
EndIf                                                                     
/*
If GetSrvProfString("NFESPED_WFSMTP","1")=="1"
	aadd(aRotina,{"LOCWFNFE",4})
EndIf 
*/
//If GetSrvProfString("NFESPED_WFPOP","1")=="1"
//	aadd(aRotina,{"LOCWFNFE",5})
//EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para Jobs                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIdJobs   := AllTrim(GetSrvProfString("NFESPED_WORKFLOW","X"))
If cIdJobs<>"X"
	nx := 1 
	aRotina:={}
	Do While  nx == 1
		If AT( "," , cIdJobs ) == 0
			cResul	 := SUBSTR( cIdJobs ,1 )
			nx:=0
	    Else
			cResul	:= SUBSTR( cIdJobs ,1 , AT( "," , cIdJobs ) -1 ) 
		    cIdJobs := SUBSTR( cIdJobs , AT( "," , cIdJobs ) + 1 )          
		EndIf
		If !Empty(cResul)                              
			aadd(aRotina,{"LOCWFNFE",Val(cResul)}) 
		Else
			nx:=0
	    EndIf
	EndDo               
	               
EndIf               

InitSped()
dbSelectArea("SPED001L")
dbSetOrder(1)
dbGotop()
While !Eof()
	If Empty(aEmpresas)
		lOk := .T.
	Else
		lOk := SPED001L->ID_ENT >= aEmpresas[1] .And. SPED001L->ID_ENT <= aEmpresas[2]
	EndIf
	
	// Verifica se extidade está ativa
	If lOk .and. SPED001L->(FieldPos("ENTATIV"))<>0 .And. AllTrim(SPED001L->ENTATIV) == "N"
		lOk := .F.
	Endif
	
	If lOk
		aadd(aEntidades,SPED001L->ID_ENT)
		InitNfeLoc()
	EndIf
	dbSelectArea("SPED001L")
	DbSkip()
EndDo
While !KillApp()
	cHoraIni   := "00:00:01"
	cHoraFim   := "23:59:59"
	nSleepJob  := Val(GetSrvProfString("NFESPED_WF_SLEEPJOB","30"))
	cAtivo     := "ON"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a Rotina deve ser executada                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	For nX := 1 To Len(aRotina)
		If cAtivo == "ON"
			For nY := 1 To nJobs
				For nW := 1 To Len(aEntidades)
					If Select("SPED001L")==0	
						InitSped()
					EndIf
					StartJob(aRotina[nX][1],GetEnvServer(),.F.,aEntidades[nW],aRotina[nX][2])
					If nX == 1 .And. lStartup
						Sleep(nStartUp)
					Else
						Sleep(1000)
					EndIf
				Next nW
			Next nY
		EndIf
	Next nX
	lStartUp := .F.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Espera                                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nZ := 0 To nSleepJob
		Sleep(1000)
		If KillApp()
			Exit
		EndIf
	Next nZ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Recarga das tabelas                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If Select("SPED001L")<>0	
		aEntidades:= {}
		dbSelectArea("SPED001L")
		dbSetOrder(1)
		DbGoto(0)
		dbGotop()
		While !Eof()
			If Empty(aEmpresas)
				lOk := .T.
			Else
				lOk := SPED001L->ID_ENT >= aEmpresas[1] .And. SPED001L->ID_ENT <= aEmpresas[2]
			EndIf

			If lOk
				aadd(aEntidades,SPED001L->ID_ENT)
				If GetSrvProfString("NFELOC_WF","0")>="1"
					ConOut("REFRESH ("+SPED001L->ID_ENT+") ")
				EndIf
			EndIf
			dbSelectArea("SPED001L")
			DbSkip()
		EndDo
	EndIf
	If KillApp()
		Exit
	EndIf
EndDo
FinishSped(.T.,.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LOCWFNFE  ³ Autor ³Rafael Iaquinto        ³ Data ³21.06.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³WF de processamento da NFe                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo da Entidade                                   ³±±
±±³          ³ExpN2: Codigo do Job, utilizado no controle de execucao     ³±±
±±³          ³      [1] Assinatura da NFe                                 ³±±
±±³          ³      [2] Transmissao                                       ³±±
±±³          ³      [3] Cancelamento/Inutilizacao                         ³±±
±±³          ³      [4] Distribuicao                                      ³±±
±±³          ³      [5] Recepcao                                          ³±±
±±³          ³      [0] Tudo                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Status do SPED050L                                          ³±±
±±³          ³Status NFe                                                  ³±±
±±³          ³      [1] NFe Recebida                                      ³±±
±±³          ³      [2] NFe Assinada                                      ³±±
±±³          ³      [3] NFe com falha no schema XML                       ³±±
±±³          ³      [4] NFe transmitida                                   ³±±
±±³          ³      [5] NFe com problemas                                 ³±±
±±³          ³      [6] NFe autorizada                                    ³±±
±±³          ³      [7] Cancelamento                                      ³±±
±±³          ³Status Cancelamento/inutilizacao                            ³±±
±±³          ³      [1] NFe Recebida                                      ³±±
±±³          ³      [2] NFe Cancelada                                     ³±±
±±³          ³      [3] NFe com falha de cancelamento/inutilizacao        ³±±
±±³          ³Status Mail                                                 ³±±
±±³          ³      [1] A transmitir                                      ³±±
±±³          ³      [2] Transmitido                                       ³±±
±±³          ³      [3] Bloqueio de transmissao - cancelamento/inutiliza  ³±±
±±³          ³Status do SPED052L                                          ³±±
±±³          ³      [1] Lote transmitido                                  ³±±
±±³          ³      [2] Lote recebido com sucesso                         ³±±
±±³          ³      [3] Lote com erro                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LocWfNfe(cIdEnt,nIDJob)

Local aNfe        := {}
Local aRecno      := {}
Local aMail       := {}
Local aNfeChv	  := {}
Local cAlias      := GetNextAlias()
Local cAlias2     := GetNextAlias()
Local cAlias3     := GetNextAlias()
Local lContinua   := .T.
Local lQuebra     := .F.
Local lSchema     := .F.
Local lFalhou     := .F.
Local lWS         := .F.
Local cNFeSPED_WF := GetSrvProfString("NFESPED_WF","0")
Local cTimeSPEDWF := Time()
Local cArqLck     := GetPathSemaforo()+"LocWfNfe"+cIdEnt+StrZero(nIDJob,2)+".LCK"
Local cDirSchema  := IIf(IsSrvUnix(),"/schemas/", "\schemas\")
Local cDirMail    := IIf(IsSrvUnix(),"/mailtemplate/", "\mailtemplate\")
Local cXML        := ""
Local cXmlCabMsg  := ""
Local cXmlDados   := ""
Local cXmlProt    := ""
Local cXmlLote    := ""
Local cPrefixo    := "NFe_v"
Local cModelo     := ""
Local nXmlSize    := 0
Local nCountMail  := 0
Local nAmbiente   := 0
Local nModalidade := 0
Local nMaxFor     := 0
Local cNfe        := ""
Local cIdLote     := ""
Local cErro       := "" 
Local cAviso      := ""
Local cCodSta     := ""
Local cMsgSta     := ""
Local cProtocolo  := ""
Local cAnexo      := ""
Local cAnexo2     := ""
Local cMailError  := ""
Local cTime       := ""
Local cTempoMedio := ""
Local nHandle     := 0
Local nHdlXml     := 0
Local nHdlXml2    := 0
Local nLote       := 0
Local nX          := 0
Local nY          := 0
Local nCount      := 0
Local nTotalCount := 0
Local nTimes      := 0
Local nMemory     := 0
Local nSleepJob   := Val(GetSrvProfString("NFESPED_WF_SLEEPJOB","30"))
Local nEspera     := 0
Local oWs
Local cEmailDest  :=""
Local cXmlRPS     := ""
Local cXmlErros   := ""
Local nRefLote	  :=Val(GetSrvProfString("REFLOTE","50"))			
Local lIssNet     := .F.
Local lContrEnv   := .F.
Local lWsFex	  := .T.	
Local cURLNFSe    := ""
Local cAssunto    := "" 
Private oXmlResult
Private oXmlNota

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Controle de execucao. Nao permite que o mesmo JOB seja inicializado mais³
//³de uma vez                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MakeDir(GetPathSemaforo())
MakeDir(cDirMail)
MakeDir(cDirSchema)
If File(cArqLck)
   	If (nHandle := FOpen(cArqLck,16)) < 0
		lContinua := .F.
	EndIf
Else
	If ( nHandle := FCreate(cArqLck)) < 0
		lContinua := .F.
	EndIf
EndIf
InitSped()

If lContinua
 	
 	While (nTimes <= MAXJOBNOAR .And. nMemory <= MAXJOBNOAR) .And. !KillApp() .And. nTotalCount<=100
		PtInternal(1,"WF DO SPED - Emp: "+cIdEnt+" - Job: "+StrZero(nIdJob,2)+" - Times: "+StrZero(nTimes,2)+" - Total: "+StrZero(nTotalCount,3))
		cNFeSPED_WF := GetSrvProfString("NFESPED_WF","0")
		If cNFeSPED_WF>="1"
			ConOut("JOB ("+cIdEnt+"): "+AllTrim(Str(nIdJob,10))+" Times: "+AllTrim(Str(nTimes,10))+" Memory: "+AllTrim(Str(nMemory,10))+ " Time: "+cTimeSPEDWF)
		EndIf
		nTimes++
		nMemory++
		DbSelectArea("SPED001L")
		DbSetOrder(1)
		MsSeek(cIdEnt)
 		If nIDJob == 2 .Or. nIdJob == 0
			nCount := 0
			cTime  := Time()
			BeginSql Alias cAlias
				SELECT R_E_C_N_O_,AMBIENTE,MODALIDADE,MODELO
				FROM SPED050L
				WHERE 
				ID_ENT = %Exp:cIdEnt% AND
				STATUS = 2  AND
				%NOTDEL%
				ORDER BY MODELO,AMBIENTE
			EndSql
			DbSelectArea(cAlias)
			DbGotop()
  			While !(cAlias)->(Eof()) .And. !KillApp()
				nTimes     := 0			
				lQuebra    := .F.
				nLote      := 0
				nAmbiente  := (cAlias)->AMBIENTE
				nModalidade:= (cAlias)->MODALIDADE				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Obtem o proximo numero de lote de transmissao                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cIdLote := LocGetMv("MV_NFEIDLT",cIdEnt)
				DEFAULT cIdLote := "0"
				If Val(cIdLote) == 0        
					BeginSql Alias "MAXLOTE"
						SELECT MAX(LOTE) AS LOTE
						FROM SPED052L
						WHERE 
						ID_ENT = %Exp:cIdEnt% AND
						%NOTDEL%
					EndSql
					cIdLote:=  StrZero(MAXLOTE->LOTE,15)
					MAXLOTE->(dbCloseArea())
				EndIF		
				cIdLote := StrZero(Val(cIdLote)+1,15)
				LocPutMV("MV_NFEIDLT",cIdEnt,cIdLote)
				Begin Transaction
					aRecno := {}
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualizacao do tabela de lotes                               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
					dbSelectArea("SPED052L")
					dbSetOrder(1)
					While MsSeek(cIdEnt+cIdLote) .And. !KillApp()
						cIdLote := StrZero(Val(LocGetMv("MV_NFEIDLT",cIdEnt))+1,15)
						LocPutMV("MV_NFEIDLT",cIdEnt,cIdLote)
						Sleep(1000)
					EndDo
					RecLock("SPED052L",.T.)
					SPED052L->ID_ENT    := cIdEnt
					SPED052L->LOTE      := Val(cIdLote)
					SPED052L->DATE_LOTE := Date()
					SPED052L->TIME_LOTE := Time()
					SPED052L->STATUS    := 1
					SPED052L->AMBIENTE  := nAmbiente
					SPED052L->MODALIDADE:= nModalidade
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Montagem do XML de NFe                                       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cXmlDados := ""
					While !(cAlias)->(Eof()) .And. !lQuebra .And. !KillApp()
						DbSelectArea("SPED050L")
						MsGoto((cAlias)->R_E_C_N_O_)

						lEmiteOk := .T.
						aAut     := {}
						nSaldo   := 0
						cPedido  := ""	
						If nXmlSize + Len(EncodeUtf8(AllTrim(SPED050L->XML_ERP))) <= 400000 .And. lEmiteOk
							If SPED050L->(SimpleLock())	.And. !Empty(SPED050L->XML_ERP) 
								nLote++								
								RecLock("SPED050L")
								SPED050L->STATUS := 4
								aadd(aRecno,SPED050L->(Recno()))
								
								RecLock("SPED054L",.T.)
								SPED054L->ID_ENT    := cIdEnt
								SPED054L->LOTE      := SPED052L->LOTE
								SPED054L->NFE_ID    := SPED050L->NFE_ID						        
								cXmlDados += AllTrim(SPED050L->XML_ERP)
								nXmlSize  += Len(EncodeUtf8(AllTrim(SPED050L->XML_ERP)))
							EndIf
							SPED050L->(MsUnLock())
							SPED054L->(MsUnLock())
							MsUnLockAll()
							DbSelectArea(cAlias)
							dbSkip()
							lQuebra := !(nLote < 50)
							nCount++
							nTotalCount++
							//Se for Modelo Serviço só um RPS por Lote
							If lWsFex
							 Exit
							EndIf
						Else
							lQuebra := .T.
						EndIf
						If !lQuebra .And. (SPED050L->AMBIENTE <> nAmbiente)
							lQuebra := .T.
						EndIf
					EndDo
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Montagem da mensagem                                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aLocAuth:= GetAutInfo(cIdEnt)					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Transmite o lote                                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If aLocAuth[4]
						oWs:= WSArgFacturaExport():New()	
						oWs:_URL         	:= LocGetUrl(Alltrim(Str(nAmbiente)),"FacEleEx","ARG")
						oWs:OWSAUTH:CSIGN	:= aLocAuth[3]
						oWs:OWSAUTH:CTOKEN  := aLocAuth[2] 
						oWs:OWSAUTH:NCUIT	:= Val(aLocAuth[1])
						oWs:CWSCMP:= cXmlDados
					
						lWs :=oWs:FEXAuthorize()
					
						If lws<> Nil .And. lWs
							oXmlPermis := oWs:OWSFEXAUTHORIZERESULT
							If Type("oXmlPermis:OWSFEXRESULTAUTH") <> "U" .AND. Type("oXmlPermis:OWSFEXRESULTAUTH:CCAE") <> "U"
								SPED052L->STATUS 	:= 2
								SPED052L->CSTAT_ERR	:= 0000
								SPED052L->XMOT_ERR	:= "Lote Autorizado"
								For nX := 1 To Len(aRecno)
									SPED050L->(MsGoto(aRecno[nX]))
									RecLock("SPED050L")
									SPED050L->STATUS 	:= 6
									SPED050L->NFE_PROT	:= oXmlPermis:OWSFEXRESULTAUTH:CCAE
									SPED050L->(MsUnLock())
								Next nX
							Else	
								If Type("oXmlPermis:OWSFEXERR") <> "U"                   										
									SPED052L->STATUS 	:= 3		
									SPED052L->CSTAT_ERR	:= oXmlPermis:OWSFEXERR:NERRCODE
									SPED052L->XMOT_ERR	:= oXmlPermis:OWSFEXERR:CERRMSG
								EndIF
								If Type("oXmlPermis:OWSFEXEVENTS") <> "U"
			                        SPED052L->STATUS 	 := 3
			                        SPED052L->CSTAT_EVEN := oXmlPermis:OWSFEXEVENTS:NEVENTCODE
									SPED052L->XMOT_EVEN  := oXmlPermis:OWSFEXEVENTS:CEVENTMSG
								Endif
								RecLock("SPED050L")
								SPED050L->STATUS := 3					
								SPED050L->(MsUnLock())
							EndIF							
						Else              
							//Caso falhe e seja devolvido um SoapFaut deve ser gravado como rejeitado
							cCodErr:= GetWscError(2)
							cErro  := GetWscError(3)
							DEFAULT cErro   := "Erro indeterminado com o WSAA"
							DEFAULT cCodErr := "9999"
							SPED052L->STATUS 		:= 3		
							SPED052L->CSTAT_EVEN	:= Val(cCodErr)
							SPED052L->XMOT_EVEN		:= cErro					
							SPED050L->STATUS := 5
						EndIF
						dbSelectArea("SPED054L")
						dbSetOrder(1)               
						dbSeek(cIdent+STR(SPED052L->LOTE,15)+SPED050L->NFE_ID)
						If SPED054L->(SimpleLock())
				 			RecLock("SPED054L")
							SPED054L->CSTAT_SEFR:= Iif(Empty(SPED052L->CSTAT_ERR),SPED052L->CSTAT_EVEN,SPED052L->CSTAT_ERR)
							SPED054L->XMOT_SEFR	:= Iif(Empty(SPED052L->XMOT_ERR),SPED052L->XMOT_EVEN,SPED052L->XMOT_ERR)
							If SPED052L->CSTAT_ERR == 0000  .And. SPED052L->STATUS == 2                
								SPED054L->NFE_PROT	:= oXmlPermis:OWSFEXRESULTAUTH:CCAE
								SPED054L->FCH_VENC	:= oXmlPermis:OWSFEXRESULTAUTH:CFCH_VENC_CAE
								SPED054L->FCH_CBTE	:= oXmlPermis:OWSFEXRESULTAUTH:CFCH_CBTE
								SPED054L->AUTH_ID	:= oXmlPermis:OWSFEXRESULTAUTH:NID
								SPED054L->MOTI_OBS	:= oXmlPermis:OWSFEXRESULTAUTH:CMOTIVOS_OBS
								SPED054L->REPROCESO	:= oXmlPermis:OWSFEXRESULTAUTH:CREPROCESO
								SPED054L->RESULTADO	:= oXmlPermis:OWSFEXRESULTAUTH:CRESULTADO
							Else
								If !Empty (SPED052L->CSTAT_EVEN) .And. !Empty(SPED052L->XMOT_EVEN)
									SPED054L->XML_ERRO	:= '<Erro><FEXErr><ErrCode>'+Alltrim(Str(SPED052L->CSTAT_ERR))+'</ErrCode><ErrMsg>'+SPED052L->XMOT_ERR+'</ErrMsg></FEXErr><FEXEvents><EventCode>'+Alltrim(Str(SPED052L->CSTAT_EVEN))+'</EventCode><EventMsg>'+SPED052L->XMOT_EVEN+'</EventMsg></FEXEvents></Erro>'
								Else	                                                                                                                                                   
									SPED054L->XML_ERRO	:= '<Erro><FEXErr><ErrCode>'+Alltrim(Str(SPED052L->CSTAT_ERR))+'</ErrCode><ErrMsg>'+SPED052L->XMOT_ERR+'</ErrMsg></FEXErr></Erro>'
								EndIf
							EndIf
						EndIf												
       					SPED054L->(MsUnLock())			 														 								
						SPED050L->(MsUnLock())								
						SPED052L->(MsUnLock())								
					EndIf		
				End Transaction
				SPED050L->(MsUnLock())	
	        EndDo
		EndIf
		dbSelectArea(cAlias)
		dbCloseArea()
		DbSelectArea("SPED050L")
		If cNFeSPED_WF=="1" .Or. (cNFeSPED_WF=="2" .And. nCount>0 )
			ConOut("Transmissão ("+cIdEnt+"-"+cTime+" a "+Time()+"): "+AllTrim(Str(nCount,10)))
		EndIf		
	EndDo	
EndIf
oXmlResult := Nil
DelClassIntf()
FinishSped(.T.,.T.)
Return(.T.)

Static Function NfeReadMail(cIdEnt,cFile)

Local cID        := ""
Local cProtocolo := ""
Local cErro      := ""
Local cAviso     := ""
Local cXml       := ""
Local cCNPJ      := ""
Local cCPF       := ""
Local cIE        := ""
Local cUF        := ""
Local lBreak     := .F.
Local lRetorno   := .F.
Local bErro
Private oXml       := XmlParserFile(cFile,"_",@cErro,@cAviso)

DbSelectArea("SPED001L")
DbSetOrder(1)
MsSeek(cIdEnt)	

If Empty(cErro) .And. Empty(cAviso)
	bErro := ErrorBlock({|| lBreak := .T.})
	Begin Sequence
		cID        := oXml:_nfeProc:_ProtNFe:_InfProt:_chNFe:TEXT
		cProtocolo := Val(oXml:_nfeProc:_ProtNFe:_InfProt:_nProt:TEXT)
		If Type("oXml:_nfeProc:_NFe:_infNFe:_dest:_CNPJ:TEXT")<>"U"
			cCNPJ      := oXml:_nfeProc:_NFe:_infNFe:_dest:_CNPJ:TEXT
		Else
			cCNPJ      := SPED001L->CNPJ
		EndIf
		If Type("oXml:_nfeProc:_NFe:_infNFe:_dest:_CPF:TEXT")<>"U"
		   	cCPF       := oXml:_nfeProc:_NFe:_infNFe:_dest:_CPF:TEXT
		Else
			cCPF       := SPED001L->CPF
		EndIf
		cIE        := oXml:_nfeProc:_NFe:_infNFe:_dest:_IE:TEXT
		cUF        := oXml:_nfeProc:_NFe:_infNFe:_dest:_enderDest:_UF:TEXT
		cXml       := NfeLoadTXT(cFile)
	Recover
	
	End Sequence
	ErrorBlock(bErro)	
	If !lBreak
		Begin Transaction
			If ((Empty(SPED001L->CNPJ) .Or. AllTrim(cCNPJ) == AllTrim(SPED001L->CNPJ)) .Or.;
				(Empty(SPED001L->CPF) .Or. AllTrim(cCPF) == AllTrim(SPED001L->CPF))) .And.;
				AllTrim(cIE) == AllTrim(SPED001L->IE) .And.;
				AllTrim(cUF) == AllTrim(SPED001L->UF)
				
				dbSelectArea("SPED060")
				dbSetOrder(1)
				If MsSeek(cIdEnt+cID)
					RecLock("SPED060",.F.)
				Else
					RecLock("SPED060",.T.)
				EndIf
				If SPED060->STATUS <> 2
					SPED060->ID_ENT  := cIDEnt
					SPED060->NFE_CHV := cID
					SPED060->DATE_NFE:= Date()
					SPED060->TIME_NFE:= Time()
					SPED060->XML     := cXml
					SPED060->STATUS  := 1
					lRetorno := .T.
				EndIf
			EndIf
		End Transcation
	EndIf
EndIf
Return(lRetorno)