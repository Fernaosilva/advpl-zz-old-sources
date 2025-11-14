#INCLUDE "XMLXFUN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TSSNFSEOperation.CH"
#DEFINE MAXJOBNOAR 	20

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CLE_WF    ³ Autor ³ RENATO NAGIB          ³ Data ³19.01.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Biblioteca dos jobs do projeto SPED                          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Materiais                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Main Function CLE_WF()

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
	Local nStartUp  := Val(GetSrvProfString("CLE_WFDELAY","10")) * 1000
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processamento das Rotinas                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PtInternal(1,"WFCLE")
	
	If GetSrvProfString("CLE_WF_ENTIDADES","")<>""
		aEmpresas := StrTokArr(GetSrvProfString("CLE_WF_ENTIDADES",""),"-")
		If Len(aEmpresas) <> 2
			aEmpresas := {}
		Else
			PtInternal(1,"WFCLE ("+aEmpresas[1]+"-"+aEmpresas[2]+")")
		EndIf
	EndIf                                                                   
	
	If GetSrvProfString("CLE_WORKFLOW_1","0")=="1" //TRANSMISSAO
		aadd(aRotina,{"WFCLE",1}) 
	EndIf                                                                     
	                                                                          
	If GetSrvProfString("CLE_WORKFLOW_2","0")=="1" //CANCELAMENTO
		aadd(aRotina,{"WFCLE",2}) 
	EndIf                                                                     
	     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para Jobs                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cIdJobs   := AllTrim(GetSrvProfString("CLE_WORKFLOW","X"))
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
				aadd(aRotina,{"WFCLE",Val(cResul)}) 
			Else
				nx:=0
		    EndIf
		EndDo               
	EndIf               
	
	If Empty(aRotina)
		aadd(aRotina,{"WFCLE",0}) 	
	EndIf
	               
	InitSped()
	
	dbSelectArea("SPED001")
	dbSetOrder(1)
	dbGotop()
	While !Eof()
		If Empty(aEmpresas)
			lOk := .T.
		Else
			lOk := SPED001->ID_ENT >= aEmpresas[1] .And. SPED001->ID_ENT <= aEmpresas[2]
		EndIf
		
		// Verifica se entidade está ativa
		If lOk .And. AllTrim(SPED001->ENTATIV) <> "N"
			aadd(aEntidades,SPED001->ID_ENT)
			InitNfeSped()
		EndIf
	
		dbSelectArea("SPED001")
		DbSkip()
	EndDo
	
	While !KillApp()
		cHoraIni   := "00:00:01"
		cHoraFim   := "23:59:59"
		nSleepJob  := Val(GetSrvProfString("CLE_WF_SLEEP","30"))
		cAtivo     := "ON"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a Rotina deve ser executada                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		For nX := 1 To Len(aRotina)
			If cAtivo == "ON"
				For nY := 1 To nJobs
					For nW := 1 To Len(aEntidades)
						If Select("SPED001")==0	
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
		If Select("SPED001")<>0	
			aEntidades:= {}
			dbSelectArea("SPED001")
			dbSetOrder(1)
			DbGoto(0)
			dbGotop()
			While !Eof()
				If Empty(aEmpresas)
					lOk := .T.
				Else
					lOk := SPED001->ID_ENT >= aEmpresas[1] .And. SPED001->ID_ENT <= aEmpresas[2]
				EndIf
				
				If lOk .And. AllTrim(SPED001->ENTATIV) <> "N"
					aadd(aEntidades,SPED001->ID_ENT)
					ConOut("[CLE] REFRESH ("+SPED001->ID_ENT+") ")
				EndIf
				dbSelectArea("SPED001")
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
±±³Funcao    ³WFCLE     ³ Autor ³    RENATO NAGIB       ³ Data ³19.01.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³           WF de processamento da CLe                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo da Entidade                                   ³±±
±±³          ³ExpN2: Codigo do Job, utilizado no controle de execucao     ³±±
±±³          ³      [0] Tudo                                              ³±±
±±³          ³      [1] Transmissao                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Status do SPED094                                           ³±±
±±³          ³Status CLe                                                  ³±±
±±³          ³      [1] CLe Recebida                                      ³±±
±±³          ³      [2] CLe autorizada                                    ³±±
±±³          ³      [3] NFe com falha no schema XML                       ³±±
±±³          ³      [4] NFe com problemas                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Main Function WFCLe(cIdEnt,nIDJob)

	Local cAlias		:= GetNextAlias()
	Local lContinua		:= .T.
	Local nTimes		:= 0
	Local nMemory		:= 0
	Local nTotalCount	:= 0
	Local cCLE_WF		:= GetSrvProfString("CLE_WF_DEBUG","0")
	Local nSleepJob   	:= Val(GetSrvProfString("NFESPED_WF_SLEEPJOB","30"))
	Local cArqLck		:= GetPathSemaforo()+"CLE"+cIdEnt+StrZero(nIDJob,2)+".LCK"
	Local cDirMail		:= IIf(IsSrvUnix(),"/mailtemplate/", "\mailtemplate\")
	Local nCount		:= 0
	Local cDirSchema	:= TSSDirSchema()
	Local cPrefixo		:= "CLe_v"
	Local nAmbiente   
	Local cTimeSPEDWF 	:= Time()
	Local cErro:=""
	Local cAviso:=""      
	Local nx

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
		If Val(SpedGetMv("MV_AMBCLE",cIdEnt,"0")) == 0 .OR. Val(SpedGetMv("MV_VERCLE",cIdEnt,"0")) == 0 .OR. Select("SPED094") == 0 
			lContinua := .F.
		EndIf
    EndIf
	If lContinua                                                     
	
		nAmbiente   := Val(SubStr(SpedGetMv("MV_AMBCLE",cIdEnt),1,1))
		cVersao		:= SpedGetMv("MV_VERCLE",cIdEnt)
		While (nTimes <= MAXJOBNOAR .And. nMemory <= MAXJOBNOAR) .And. !KillApp() .And. nTotalCount <= 100		
			PtInternal(1,"WF CLE - Emp: "+cIdEnt+" - Job: "+StrZero(nIdJob,2)+" - Times: "+StrZero(nTimes,2)+" - Total: "+StrZero(nTotalCount,3))
			If cCLE_WF == "1"
				ConOut("[CLE] JOB ("+cIdEnt+"): "+AllTrim(Str(nIdJob,10))+" Times: "+AllTrim(Str(nTimes,10))+" Memory: "+AllTrim(Str(nMemory,10))+ " Time: "+cTimeSPEDWF)
			EndIf
			nTimes++
			nMemory++

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Transmissao                                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nIDJob == 0 .Or. nIDJob == 1

	  			nCount := 0
				cTime  := Time()
				BeginSql Alias cAlias
					SELECT R_E_C_N_O_
					FROM SPED094
					WHERE 
					ID_ENT = %Exp:cIdEnt% AND
					STATUS = 1 AND
					%NOTDEL%
					ORDER BY R_E_C_N_O_
				EndSql
				DbSelectArea(cAlias)
				DbGotop()                                            

				setOperation(ENVIAR)			

				While !(cAlias)->(Eof()) .And. !KillApp()				
					DbSelectArea("SPED094")
					DbGoto((cAlias)->R_E_C_N_O_)
	
					If SPED094->STATUS == 1
						nCount ++
						nTotalCount++
						oXml := TSSXmlParser(SPED094->XML_ERP,"_",@cErro,@cAviso)
						If Empty(@cErro) .And. Empty(@cAviso)			
							If File(TSSChkSchemaFile( cDirSchema+cPrefixo+cVersao+".xsd" ))
								If TSSValidSchema(SPED094->XML_ERP,cDirSchema+cPrefixo+cVersao+".xsd",@cErro,@cAviso)								
									cXmlCabec:='<cabecMsg  xmlns="http://www.portalfiscal.inf.br/nfe"><versaoDados>'+cVersao+'</versaoDados></cabecMsg>'
									cXmlDados:='<enviCLe versao="'+cVersao+'" xmlns="http://www.portalfiscal.inf.br/nfe">'
							   		cXmlDados+='<tpAmb>'+Alltrim(Str(nAmbiente))+'</tpAmb>'
							   		cXmlDados+=SPED094->XML_ERP
							   		cXmlDados+='</enviCLe>'
 									If RecLock("SPED094")
										SPED094->XML_CONVER:=cXmlDados
									EndIf
									oWs:= WSCleCadastro():New()
								 	oWs:ccleCabecMsg:=cXmlCabec
									oWs:ccleDadosMsg:=cXmlDados
									If nAmbiente == 2
										oWs:_URL:="https://homnfe.sefaz.am.gov.br/WSCadastroCLeHomologacao/CleCadastro"
									ElseIf nAmbiente == 1
										oWs:_URL:="https://homnfe.sefaz.am.gov.br/WSCadastroCLe/CleCadastro"										
									EndIf
									TSSConfigSSL(cIdEnt, @cErro, oWs)
									oWs:cleCadastroLote()
								Else
									If RecLock("SPED094")
										SPED094->STATUS:=3    	
								    	SPED094->DESCRICAO:=cErro+cAviso
								    	SPED094->(MsUnLock())
									EndIf
								EndIf
							EndIf
						EndIf
						If Type("oWs:ccleCadastroLoteResult") <> "U"
							oXmlResul:= TSSXmlParser(EncodeUTF8(oWs:ccleCadastroLoteResult),"_",@cErro,@cAviso)
							If Empty(@cErro+@cAviso)
								If RecLock("SPED094")
									If Type("oXmlResul:_RETCADCLE:_CSTAT") <> "U" 
										If Val(oXmlResul:_RETCADCLE:_CSTAT:TEXT) == 129 .And. Type("oXmlResul:_RETCADCLE:_CHVCLE") <> "U"
											SPED094->STATUS:=2    	
											SPED094->STATUS_SEF	:=Val(oXmlResul:_RETCADCLE:_CSTAT:TEXT)
											SPED094->DESCRICAO	:=oXmlResul:_RETCADCLE:_XMOTIVO:TEXT
											SPED094->CHV_CLE	:=Val(oXmlResul:_RETCADCLE:_CHVCLE:TEXT)
											SPED094->DATA_CLE	:=DATE()
										Else
											SPED094->STATUS:=4
											SPED094->STATUS_SEF	:=Val(oXmlResul:_RETCADCLE:_CSTAT:TEXT)
									 		SPED094->DESCRICAO:=oXmlResul:_RETCADCLE:_XMOTIVO:TEXT
									 	EndIf
									EndIf
							    	SPED094->(MsUnLock())
								EndIf
							EndiF	
						EndIf
					EndIf
					DbSelectArea(cAlias)
					(cAlias)->(DbSkip())
				End
				If  cCLE_WF == "1"
					ConOut("[CLE] Transmissao de CLe ("+cIdEnt+"-"+cTime+" a "+Time()+"): "+AllTrim(Str(nCount,10)))
				EndIf
				(cAlias)->(DbCloseArea())				
			EndIf
		
			For nx :=1 To nSleepJob 
				Sleep(1000)
			Next	
		End
	EndIf	
Return                
