#INCLUDE "PROTHEUS.CH"  
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "WMSA420.CH"

//-----------------------------------
/*{Protheus.doc}
Monitor Carga x WMS

@author Felipe Machado de Oliveira
@version P12
@Since	30/11/12
@obs Monitoramento da Carga x WMS
*/
//-----------------------------------
Static cAliasDAK

Function WMSA420()
Local aCoors   := FWGetDialogSize(oMainWnd)
Local oLayer
Local aCols    := {}
Local aColsSX3 := {} 
Local oPanel
Local oDlgPrinc
Local aSeek    := {}
Local aIndex   := {}
Local nTime	  := SuperGetMV('MV_WMSREFS', .F., 10) // Tempo em Segundos para Refresh da tela (Default = 10 segundos)
Local aX3Fil   := {}
Local aX3Car   := {}
Local aCamposDAK := {}
//Private cAliasDAK
Private oBrowse

// Status referente ao campo DB_STATU	
Private cStatExec  := SuperGetMV('MV_RFSTEXE', .F., '1') // DB_STATUS indicando Atividade Executada
Private cStatProb  := SuperGetMV('MV_RFSTPRO', .F., '2') // DB_STATUS indicando Atividade com Problemas
Private cStatInte  := SuperGetMV('MV_RFSTINT', .F., '3') // DB_STATUS indicando Atividade Interrompida
Private cStatAExe  := SuperGetMV('MV_RFSTAEX', .F., '4') // DB_STATUS indicando Atividade A Executar
Private cStatAuto  := SuperGetMV('MV_RFSTAUT', .F., 'A') // DB_STATUS indicando Atividade Automatica

	If SuperGetMv("MV_WMSNEW",.F.,.F.)
		Return WMSA421()
	EndIf
	
	// Cria tabelas temporárias
	CriaTemp(@aCamposDAK)
	// Carrega os dados das tabelas temporárias
	MntDados(@aCamposDAK)
		
	If GetRpoRelease("R7") .And. GetVersao(.F.) >= '11'
	
		Define MsDialog oDlgPrinc Title STR0001 From aCoors[1],aCoors[2] To aCoors[3],aCoors[4] Pixel // Monitor Carga x WMS
	
		oLayer := FWLayer():New()
		oLayer:Init(oDlgPrinc,.F.,.T.)
		oLayer:AddLine("ALL",100,.T.)
	
		oPanel := oLayer:GetLinePanel("ALL")
		
		// Colunas da Grid
		Aadd(aCols,{buscarSX3("DAK_COD",STR0004,aColsSX3)   ,"TAK_COD"    ,"C" ,aColsSX3[3],aColsSX3[4],aColsSX3[2]})
		Aadd(aCols,{buscarSX3("DAK_PESO",,aColsSX3)         ,"TAK_PESO"   ,"N" ,aColsSX3[3],aColsSX3[4],aColsSX3[2]})
		Aadd(aCols,{buscarSX3("DAK_CAPVOL",,aColsSX3)       ,"TAK_CAPVOL" ,"N" ,aColsSX3[3],aColsSX3[4],aColsSX3[2]})
		Aadd(aCols,{buscarSX3("DAK_VALOR",,aColsSX3)        ,"TAK_VALOR"  ,"N" ,aColsSX3[3],aColsSX3[4],aColsSX3[2]})
		Aadd(aCols,{buscarSX3("DAK_DATA",,aColsSX3)         ,"TAK_DATA"   ,"D" ,aColsSX3[3],aColsSX3[4],aColsSX3[2]})
		Aadd(aCols,{buscarSX3("DB_DATAFIM",STR0002,aColsSX3),"TAK_DATAFI" ,"D" ,aColsSX3[3],aColsSX3[4],aColsSX3[2]})
		Aadd(aCols,{buscarSX3("DB_HRFIM",STR0003,aColsSX3)  ,"TAK_HRFIM"  ,"C" ,aColsSX3[3],aColsSX3[4],aColsSX3[2]})
		Aadd(aCols,{buscarSX3("DB_PRIORI",,aColsSX3)        ,"TAK_PRIORI" ,"C" ,aColsSX3[3],aColsSX3[4],aColsSX3[2]})
	
		// Opção de índice da pesquisa
		buscarSX3("DAK_FILIAL",,aX3Fil)
		buscarSX3("DAK_COD",,aX3Car)
		Aadd( aSeek, { AllTrim(aX3Fil[1])+" + "+AllTrim(aX3Car[1]) , { {"","C",aX3Fil[3],aX3Fil[4],AllTrim(aX3Fil[1]),aX3Fil[2]} , {"","C",aX3Car[3],aX3Car[4],AllTrim(aX3Car[1]),aX3Car[2]} },1  } ) // Filial + Cod. Carga"
		// Campos do índice 
		Aadd( aIndex, "TAK_FILIAL+TAK_COD" )
	
		oBrowse := FWMBrowse():New()
		oBrowse:SetOwner(oPanel)
		oBrowse:SetAlias(cAliasDAK)
		oBrowse:SetQueryIndex(aIndex)
		oBrowse:SetTemporary(.T.)
		oBrowse:SetSeek(,aSeek)
		oBrowse:SetFields(aCols)
		oBrowse:SetMenuDef('WMSA420')
		oBrowse:SetDescription(STR0004) // Carga
		oBrowse:AddLegend("TAK_SITUAC == '1'" ,"RED"   ,STR0005) // Não Iniciado
		oBrowse:AddLegend("TAK_SITUAC == '2'" ,"YELLOW",STR0006) // Em Separação
		oBrowse:AddLegend("TAK_SITUAC == '3'" ,"ORANGE",STR0007) // Interrompida   
		oBrowse:AddLegend("TAK_SITUAC == '4'" ,"BLUE"  ,STR0008) // Aguardando Faturamento
		oBrowse:AddLegend("TAK_SITUAC == '5'" ,"GREEN" ,STR0009) // Finalizada
		oBrowse:ForceQuitButton()
		oBrowse:DisableFilter()
		
		oBrowse:Activate()
		
		// Função que chama o refresh de todo o browse 
		oTimer:= TTimer():New((Iif(nTime <= 0, 3600, nTime) * 1000),{|| RefreshBrw() },oDlgPrinc)
		oTimer:Activate()
		
		Activate MsDialog oDlgPrinc Center
		
		DelTabTmp(cAliasDAK)
	EndIf 
Return .T.

//-----------------------------------
/*{Protheus.doc}
MenuDef

@author Felipe Machado de Oliveira
@version P12
@Since	30/11/12
@obs
*/
//-----------------------------------
Static Function MenuDef()
Private aRotina := {}
	ADD OPTION aRotina TITLE STR0011 ACTION "WMSA420VPD" OPERATION 1 ACCESS 0 DISABLE MENU // Visualizar
	ADD OPTION aRotina TITLE STR0012 ACTION "WMSA420PRI" OPERATION 2 ACCESS 0 DISABLE MENU // Alterar Prioridade
Return aRotina
//-----------------------------------
/*{Protheus.doc}
Visualização dos pedidos da carga

@author Felipe Machado de Oliveira
@version P12
@Since	04/01/13
@obs Visualização dos pedidos da carga
*/
//-----------------------------------
Function WMSA420VPD()
Local cCod := Iif(IsInCallStack('WMSA420'),(cAliasDAK)->TAK_COD,DAK->DAK_COD)
	Processa({|| ProcRegua(0), IncProc(STR0013 + '...'), WMSA420A( cCod ), IncProc(STR0014 + '...') } , STR0015+": "+cCod, STR0016 + '...', .F.) // Aguarde // Encerrando // Visualizar carga // Buscando informações
Return .T.
//-----------------------------------
/*{Protheus.doc} 
Atualiza Browse

@author Felipe Machado de Oliveira
@version P12
@Since	03/12/12
@obs Atualiza Browse
*/
//-----------------------------------
Static Function RefreshBrw()
	RefreshSit()
	oBrowse:Refresh()
Return .T.
//-----------------------------------
/*{Protheus.doc} 
Atualiza Dados

@author Felipe Machado de Oliveira
@version P12
@Since	03/12/12
@obs Atualiza Dados
*/
//-----------------------------------
Static Function RefreshSit()
Local aAreaDAK := (cAliasDAK)->(GetArea())
	DbSelectArea(cAliasDAK)
	DbSetOrder(1)
	DbGoTop()
	While !(cAliasDAK)->(Eof())
		RecLock(cAliasDAK,.F.)
		// Atualiza data da última movimentação 
		(cAliasDAK)->TAK_DATAFI := GetMxDtHor(1,(cAliasDAK)->TAK_COD,(cAliasDAK)->TAK_SEQCAR)
		// Atualiza hora da última movimentação 
		(cAliasDAK)->TAK_HRFIM  := GetMxDtHor(2,(cAliasDAK)->TAK_COD,(cAliasDAK)->TAK_SEQCAR)
		// Atualiza situação
		(cAliasDAK)->TAK_SITUAC := WMSA420GSC((cAliasDAK)->TAK_COD,(cAliasDAK)->TAK_SEQCAR)
		// Atualiza prioridade
		(cAliasDAK)->TAK_PRIORI := GetMxPrior((cAliasDAK)->TAK_COD)
		(cAliasDAK)->(MsUnLock())
		(cAliasDAK)->(DbSkip())
	EndDo
	RestArea(aAreaDAK)
Return .T.
//-----------------------------------
/*{Protheus.doc}
Cria a tabela temporaria

@author Felipe Machado de Oliveira
@version P12
@Since	30/11/12
@obs Cria a tabela temporaria
*/
//-----------------------------------
Static Function CriaTemp(aCamposDAK)
Local aColsSX3 := {}
	//Tabela temporaria beseada na DAK
	buscarSX3("DAK_FILIAL",,aColsSX3)
	Aadd(aCamposDAK,{"TAK_FILIAL","C",aColsSX3[3],aColsSX3[4]})
	
	buscarSX3("DAK_COD",,aColsSX3)
	Aadd(aCamposDAK,{"TAK_COD","C",aColsSX3[3],aColsSX3[4]})
	
	buscarSX3("DAK_SEQCAR",,aColsSX3)
	Aadd(aCamposDAK,{"TAK_SEQCAR","C",aColsSX3[3],aColsSX3[4]})
	
	buscarSX3("DAK_PESO",,aColsSX3)
	Aadd(aCamposDAK,{"TAK_PESO","N",aColsSX3[3],aColsSX3[4]})
	
	buscarSX3("DAK_CAPVOL",,aColsSX3) 
	Aadd(aCamposDAK,{"TAK_CAPVOL","N",aColsSX3[3],aColsSX3[4]})
	
	buscarSX3("DAK_VALOR",,aColsSX3)
	Aadd(aCamposDAK,{"TAK_VALOR","N",aColsSX3[3],aColsSX3[4]}) 
	
	buscarSX3("DAK_DATA",,aColsSX3)
	Aadd(aCamposDAK,{"TAK_DATA","D",aColsSX3[3],aColsSX3[4]})
					 
	buscarSX3("DB_DATAFIM",,aColsSX3)
	Aadd(aCamposDAK,{"TAK_DATAFI","D",aColsSX3[3],aColsSX3[4]})
	
	buscarSX3("DB_HRFIM",,aColsSX3)
	Aadd(aCamposDAK,{"TAK_HRFIM","C",aColsSX3[3],aColsSX3[4]})
	
	buscarSX3("DB_PRIORI",,aColsSX3)
	Aadd(aCamposDAK,{"TAK_PRIORI","C",aColsSX3[3],aColsSX3[4]})
	
	Aadd(aCamposDAK,{"TAK_SITUAC","C",1,0})
	
	cAliasDAK := CriaTabTmp(aCamposDAK,{"TAK_FILIAL+TAK_COD"},cAliasDAK)
Return .T.
//-----------------------------------
/*{Protheus.doc}
Monta dados da temporaria

@author Felipe Machado de Oliveira
@version P12
@Since	30/11/12
@obs Monta dados da temporaria
*/
//-----------------------------------
Static Function MntDados(aCamposDAK)
Local cAliasTAK := GetNextAlias()
Local aArrayTAK := {}
Local cRetSit
Local cDataFim
Local cHoraFim
Local cPriori

	// Monta dados Temp DAK
	cQuery :=     " SELECT DAK_FILIAL,"
	cQuery +=            " DAK_COD,"
	cQuery +=            " DAK_SEQCAR,"
	cQuery +=            " DAK_PESO,"
	cQuery +=            " DAK_CAPVOL,"
	cQuery +=            " DAK_VALOR,"
	cQuery +=            " DAK_DATA" 
	cQuery +=       " FROM "+RETSQLNAME("DAK")+" 
	cQuery +=      " WHERE D_E_L_E_T_ <> '*'"
	cQuery +=        " AND DAK_FILIAL = '"+xFilial("DAK")+"'"
	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTAK,.F.,.T.)
	
	TCSETFIELD( cAliasTAK,'DAK_DATA','D')
	
	DbSelectArea(cAliasTAK)
	While !(cAliasTAK)->(Eof())
		// Situação da carga
		cRetSit  := WMSA420GSC((cAliasTAK)->DAK_COD,(cAliasTAK)->DAK_SEQCAR)
		// Data da última movimentação
		cDataFim := GetMxDtHor(1,(cAliasTAK)->DAK_COD,(cAliasTAK)->DAK_SEQCAR)
		// Hora da última movimentação
		cHoraFim := GetMxDtHor(2,(cAliasTAK)->DAK_COD,(cAliasTAK)->DAK_SEQCAR)
		// Prioridade da carga
		cPriori  := GetMxPrior((cAliasTAK)->DAK_COD)
	
		Aadd(aArrayTAK,{(cAliasTAK)->DAK_FILIAL, ;
						(cAliasTAK)->DAK_COD, ;
						(cAliasTAK)->DAK_SEQCAR, ;
						(cAliasTAK)->DAK_PESO, ;
						(cAliasTAK)->DAK_CAPVOL, ;
						(cAliasTAK)->DAK_VALOR, ;
						(cAliasTAK)->DAK_DATA, ;
						cDataFim, ;
						cHoraFim, ;
						cPriori, ;
						cRetSit})
	
		(cAliasTAK)->(DbSkip()) 
	EndDo
	(cAliasTAK)->(DbCloseArea())
	cAliasDAK := MntCargDad(cAliasDAK,aArrayTAK,aCamposDAK)
Return .T.
//-----------------------------------
/*{Protheus.doc}
Seleciona a situação da carga

@author Felipe Machado de Oliveira
@version P12
@Since	04/12/13
@obs Seleciona a situação da carga
*/ 
//-----------------------------------
Function WMSA420GSC(cCarga,cSeqCar)
Local aAreaAnt := GetArea()
Local cRet := ""
Local aArrSit := {}
	If !Empty(cCarga) .And. !Empty(cSeqCar)
		DbSelectArea("SC9")
		SC9->(DbSetOrder(5))
		SC9->(DbSeek(xFilial("SC9")+cCarga+cSeqCar))
		While !SC9->(Eof()) .And. SC9->C9_FILIAL == xFilial("SC9") ;
							.And. SC9->C9_CARGA  == cCarga ;
							.And. SC9->C9_SEQCAR == cSeqCar
	
			If SC9->C9_STSERV <> "3" .And. SC9->C9_NFISCAL == Space(Len(SC9->C9_NFISCAL));
										.And. SC9->C9_SERVIC <> Space(Len(SC9->C9_SERVIC));
										.And. SC9->C9_CARGA <> Space(Len(SC9->C9_CARGA))
				// Situação Não Iniciado
				Aadd(aArrSit,"1")
			Else
				If SC9->C9_NFISCAL == Space(Len(SC9->C9_NFISCAL)) .And. SC9->C9_SERVIC <> Space(Len(SC9->C9_SERVIC));
																		.And. SC9->C9_CARGA <> Space(Len(SC9->C9_CARGA))
	
					WMSA420GSD(@aArrSit)
				Else
					If SC9->C9_SERVIC <> Space(Len(SC9->C9_SERVIC)) .And. SC9->C9_CARGA <> Space(Len(SC9->C9_CARGA))
						// Situação Finalizada
						Aadd(aArrSit,"5")
				  EndIf
			  EndIf
	
		  EndIf
		  SC9->(DbSkip())
	  EndDo
	EndIf
	cRet := VerfSitua(aArrSit)
	RestArea( aAreaAnt )
Return cRet
//-----------------------------------
/*{Protheus.doc}
Verifica a situacao da carga

@author Felipe Machado de Oliveira
@version P12
@Since 06/12/12
@param aArrSit = array com os status dos pedidos
@obs Verifica a situacao da carga
*/
//-----------------------------------
Static Function VerfSitua(aArrSit)
Local cRet
Local lInd := .T.
Local nInd

	For nInd := 1 to Len(aArrSit)
		If aArrSit[nInd] == "1" // Situação Não Iniciada
			cRet := "1"
		Else
			lInd := .F.
			Exit
		EndIf
	Next
	
	If lInd == .F.
	
		lInd := .T.
	
		For nInd := 1 to Len(aArrSit)
			If aArrSit[nInd] == "5" //Situação Finalizada
				cRet := "5"
			Else
				lInd := .F.
				Exit
			EndIf
		Next
	
		If lInd == .F.
			If Ascan(aArrSit,"2") > 0 // Situação Em Separação
				cRet := "2"
			Else
				If Ascan(aArrSit,"3") > 0 .Or. Ascan(aArrSit,"1") > 0
					cRet := "3" // Situação Pendente
				Else
					If Ascan(aArrSit,"4") > 0 // Situação Aguardando faturamento
						cRet := "4"
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
Return cRet
//-----------------------------------
/*{Protheus.doc}
Verifica a situacao da carga pesquisando a tabela SDB

@author Felipe Machado de Oliveira
@version P12
@Since 06/12/12
@param aArrSit = array que será retornado com os status
@obs Verifica a situacao da carga pesquisando a tabela SDB
*/
//-----------------------------------
Function WMSA420GSD(aArrSit)
Local cAliasSDB := GetNextAlias()

	cQuery := " SELECT DB_PRODUTO,"
	cQuery +=        " DB_STATUS"
	cQuery +=   " FROM "+RETSQLNAME("SDB")
	cQuery +=  " WHERE D_E_L_E_T_ <> '*'"
	cQuery +=    " AND DB_FILIAL = '"+xFilial("SDB")+"'"
	cQuery +=    " AND DB_DOC = '"+SC9->C9_PEDIDO+"'"
	cQuery +=    " AND DB_ESTORNO <> 'S'"
	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasSDB,.F.,.T.)
	
	DbSelectArea(cAliasSDB)
	While !(cAliasSDB)->(Eof())
		If AllTrim((cAliasSDB)->DB_PRODUTO) == AllTrim(SC9->C9_PRODUTO) 
			If ((cAliasSDB)->DB_STATUS == cStatInte .Or. (cAliasSDB)->DB_STATUS == cStatAExe)
				// Situação Em separação
				Aadd(aArrSit,"2")
			ElseIf (cAliasSDB)->DB_STATUS == cStatProb
				// Situação Interrompida
				Aadd(aArrSit,"3")
			ElseIf (cAliasSDB)->DB_STATUS == cStatExec
				// Situação Aguardando Faturamento
				Aadd(aArrSit,"4")
			EndIf
		EndIf
		(cAliasSDB)->(DbSkip())
	EndDo
	(cAliasSDB)->(DbCloseArea())
Return .T.
//-----------------------------------
/*{Protheus.doc}
Alterar Prioridade

@author Felipe Machado de Oliveira 
@version P12
@Since 06/12/12
@obs Alterar Prioridade
*/
//-----------------------------------
Function WMSA420PRI()
Local oDlgPrior
Local oGet,oBtn1,oBtn2  
Local cCargaTxt := (cAliasDAK)->TAK_COD  
Local cPriorTxtA := SUBSTRING(GetMxPrior((cAliasDAK)->TAK_COD),1,2)
Local cPriorTxtN := "  "
Local nOpcao := 2    

	If !VerfStatus()
		Help(,,STR0017,,STR0018,1,0) // Atenção // Somente para cargas que o apanhe não tenha sido executado.
	Else
		// Janela de alteração da prioriedade
		Define Msdialog oDlgPrior Title STR0019 From 0,0 To 110,200 Pixel // Alteração de Prioridade
	
		@ 06,10 Say STR0004+": " Size 55,07 Of oDlgPrior Pixel // Carga
		@ 06,65 Get oGet Var cCargaTxt Size 15,8 Of oDlgPrior Pixel When .F.
	
		@ 16,10 Say STR0020+": " Size 55,07 Of oDlgPrior Pixel // Prioriedade Atual
		@ 16,65 Get oGet Var cPriorTxtA Size 15,8 Of oDlgPrior Pixel When .F.
	
		@ 27,10 Say STR0021+": " Size 55,07 Of oDlgPrior Pixel // Prioriedade
		@ 27,65 Get oGet Var cPriorTxtN Size 15,8 Of oDlgPrior Pixel Picture "@!"
	
		@ 40,30 Button oBtn2 Prompt STR0022 Size 30,10 Pixel Of oDlgPrior Action (nOpcao := 1,oDlgPrior:End()) // OK
		@ 40,65 Button oBtn1 Prompt STR0023 Size 30,10 Pixel Of oDlgPrior Action (nOpcao := 2,oDlgPrior:End()) // Cancelar
	
		Activate MSdialog oDlgPrior Centered 
	
		If nOpcao == 1 .And. cPriorTxtN <> "  "
			If SubStr(cPriorTxtN,1,1) <> "-" 
				If WMSA420APR(cPriorTxtN)
					Help(,,STR0024,,STR0025,1,0) // Aviso // Prioriedade alterada.
					oBrowse:Refresh()
				Else
					Help(,,STR0024,,STR0026,1,0) // Aviso // Não possue prioridade. Serviço não executado.
				EndIf
			Else
				Help(,,STR0024,,STR0029,1,0) // Aviso // Informe um valor positivo.
			EndIf
		Endif
	EndIf

Return .T.
//-----------------------------------
/*{Protheus.doc}
Verifica o status da carga

@author Felipe Machado de Oliveira
@version P12
@Since 06/12/12
@obs Verifica o status da carga
*/
//-----------------------------------
Static Function VerfStatus()
Local bRet := .F.
Local lExit := .F.
	// Serão alterados apenas os pedidos que possuem
	// status igual a Interrompida(DB_STATUS == "3")
	// ou A Executar(DB_STATUS == "4")
	
	If !Empty((cAliasDAK)->TAK_COD) .And. !Empty((cAliasDAK)->TAK_SEQCAR)
		dbSelectArea("DAI")
		DAI->(dbsetorder(1))
		DAI->(dbseek(xFilial("DAI")+(cAliasDAK)->TAK_COD+(cAliasDAK)->TAK_SEQCAR))  
		While !DAI->(Eof()) .And. DAI->DAI_FILIAL == xFilial("DAI") ;
							.And. DAI->DAI_COD == (cAliasDAK)->TAK_COD ;
							.And. DAI->DAI_SEQCAR == (cAliasDAK)->TAK_SEQCAR
	
			DbSelectArea("SDB")
			SDB->(DbSetOrder(6))
			SDB->(DbSeek(xFilial("SDB")+DAI->DAI_PEDIDO))
			While !Eof() .And. SDB->DB_FILIAL == xFilial("SDB") ;
						.And. AllTrim(SDB->DB_DOC) == AllTrim(DAI->DAI_PEDIDO)
	
				If SDB->DB_ESTORNO <> "S"
					If SDB->DB_STATUS == cStatAExe
						bRet := .T.
					Else
						If SDB->DB_STATUS == cStatInte
							bRet := .F.
							lExit := .T.
							Exit
						EndIf
					EndIF
				EndIf
				SDB->(DbSkip())
			EndDo
	
			If lExit
				Exit
			EndIf
	
			DAI->(DbSkip())
		EndDo
	EndIf
Return bRet
//-----------------------------------
/*{Protheus.doc}
Altera prioridade informada pelo usuario

@author Felipe Machado de Oliveira
@version P12
@Since 07/12/12
@param cPrior = Prioriedade informada pelo usuario
@obs Altera prioridade informada pelo usuario
*/
//-----------------------------------
Function WMSA420APR(cPrior)
Local bRet := .F.
	If !Empty((cAliasDAK)->TAK_COD) .And. !Empty((cAliasDAK)->TAK_SEQCAR)
		Begin Transaction
			DbSelectArea("DAI")
			DAI->(DbSetOrder(1))
			DAI->(DbSeek(xFilial("DAI")+(cAliasDAK)->TAK_COD+(cAliasDAK)->TAK_SEQCAR))
			While !DAI->(Eof()) .And. DAI->DAI_FILIAL == xFilial("DAI") ;
									.And. DAI->DAI_COD == (cAliasDAK)->TAK_COD ;
									.And. DAI->DAI_SEQCAR == (cAliasDAK)->TAK_SEQCAR
		
				DbSelectArea("SDB")
				SDB->(DbSetOrder(6))
				SDB->(DbSeek(xFilial("SDB")+DAI->DAI_PEDIDO))
				While !Eof() .And. SDB->DB_FILIAL == xFilial("SDB") ;
								.And. AllTrim(SDB->DB_DOC) == AllTrim(DAI->DAI_PEDIDO)
		
					If SDB->DB_ESTORNO <> "S" .And. SDB->DB_STATUS == cStatAExe
						RecLock("SDB",.F.)
						SDB->DB_PRIORI := cPrior+SUBSTRING(SDB->DB_PRIORI,3,Len(SDB->DB_PRIORI))
						SDB->(MsUnLock())
						bRet := .T.
					EndIf
					SDB->(DbSkip())
				EndDo
				DAI->(DbSkip())
			EndDo
		End Transaction
	EndIf
Return bRet
//-----------------------------------
/*{Protheus.doc}
Seleciona a data e a hora da ultima movimentacao

@author Felipe Machado e Oliveira
@version P12
@Since 04/12/2012
@param nOp 1 = Retorna a data, 2 = Retorna a hora
@obs Seleciona a data e a hora da ultima movimentacao
*/
//-----------------------------------
Static Function GetMxDtHor(nOp,cCarga,cSeqCar)
Local dDataFim := CTOD("  /  /    ")
Local xRet
Local cAliasTmp := GetNextAlias()
	If !Empty(cCarga) .And. !Empty(cSeqCar)
		cQuery := " SELECT MAX(DB_DATAFIM||DB_HRFIM) AS MAX_DATA"
		cQuery +=   " FROM "+RETSQLNAME("SDB")
		cQuery +=  " WHERE D_E_L_E_T_ <> '*'"
		cQuery +=    " AND DB_ESTORNO <> 'S'"
		cQuery +=    " AND DB_DOC IN (SELECT DAI_PEDIDO"
		cQuery +=                     " FROM "+RETSQLNAME("DAI")
		cQuery +=                    " WHERE D_E_L_E_T_ <> '*'"
		cQuery +=                      " AND DAI_COD = '"+cCarga+"'"
		cQuery +=                      " AND DAI_SEQCAR = '"+cSeqCar+"'"
		cQuery +=                      " AND DAI_FILIAL = '"+xFilial("DAI")+"')"
		cQuery +=    " AND DB_FILIAL = '"+xFilial("SDB")+"'"
		cQuery := ChangeQuery(cQuery)
		DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTmp,.F.,.T.)
	
		DbSelectArea(cAliasTmp)
		While !(cAliasTmp)->(Eof())
			dDataFim := (cAliasTmp)->MAX_DATA
			(cAliasTmp)->(DBSkip())
		EndDo
		(cAliasTmp)->(DbCloseArea())
	EndIf
	If nOp == 1
		If !Empty(dDataFim)
			cYear  := SubStr(dDataFim,1,4)
			cMonth := SubStr(dDataFim,5,2)
			cDay   := SubStr(dDataFim,7,2)
	
			xRet := cDay+"/"+cMonth+"/"+cYear
	
			xRet := CTOD(xRet)
		Else
			xRet := Nil
		EndIf
	Else
		If !Empty(dDataFim)
			xRet := SubStr(dDataFim,9,5)
		Else
			xRet := Nil
		EndIf     
	EndIF
Return xRet
//-----------------------------------
/*{Protheus.doc}
Seleciona a prioridade da carga

@author Felipe Machado e Oliveira
@version P12
@Since 04/12/2012
@obs Seleciona a prioridade da carga
*/  
//-----------------------------------
Static Function GetMxPrior(cCarga)
Local cPrior := "00"
	DbSelectArea("DAI")
	DAI->(DbSetOrder(1))
	DAI->(DbSeek(xFilial("DAI")+cCarga))
	While !DAI->(Eof()) .And. DAI->DAI_FILIAL == xFilial("DAI") ;
						.And. AllTrim(DAI->DAI_COD) == cCarga
	
		DbSelectArea("SDB")
		SDB->(DbSetOrder(6))
		SDB->(DbSeek(xFilial("SDB")+DAI->DAI_PEDIDO))
		While !SDB->(Eof()) .And. SDB->DB_FILIAL == xFilial("SDB") ;
								.And. AllTrim(SDB->DB_DOC) == AllTrim(DAI->DAI_PEDIDO)
	
			If SUBSTRING(SDB->DB_PRIORI,1,2) >= cPrior .And. SDB->DB_ESTORNO <> "S" .And. DB_STATUS <> cStatAuto
				cPrior := SDB->DB_PRIORI
			EndIf
			SDB->(DbSkip())
		EndDo
	
		DAI->(DbSkip())
	EndDo
Return cPrior
