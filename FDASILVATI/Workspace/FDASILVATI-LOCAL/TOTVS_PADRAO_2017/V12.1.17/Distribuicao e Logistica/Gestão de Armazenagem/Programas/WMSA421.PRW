#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "WMSA420.CH"
//-----------------------------------
/*/{Protheus.doc} WMSA421
Monitor Carga x WMS

@author Felipe Machado de Oliveira
@version P12
@Since	30/11/12
@obs Monitoramento da Carga x WMS
/*/
//-----------------------------------
Static cAliasDAK

Function WMSA421()
Local aCoors   := FWGetDialogSize(oMainWnd)
Local oLayer   := Nil
Local oPanel   := Nil
Local oDlgPrinc:= Nil
Local aCols    := {}
Local aColsSX3 := {}
Local aSeek    := {}
Local aIndex   := {}
Local aX3Fil   := {}
Local aX3Car   := {}

Private nTime   := SuperGetMV('MV_WMSREFS', .F., 10) // Tempo em Segundos para Refresh da tela (Default = 10 segundos)
Private oBrowse := Nil
Private bKeyF5  := {|| }
Private aCamposDAK := {}

	If !SuperGetMV("MV_WMSNEW", .F., .F.)
		Return WMSA420()
	EndIf
	
	If GetRpoRelease("R7") .And. GetVersao(.F.) >= '11' .And. Pergunte("WMSA421",.T.)
		// Cria tabelas temporárias
		CriaTemp()
		// Carrega os dados das tabelas temporárias
		MntDados()

		// Colunas da Grid
		Aadd(aCols,{buscarSX3("DAK_COD",STR0004,aColsSX3)   ,"TAK_COD"   ,"C",aColsSX3[3],aColsSX3[4],aColsSX3[2]})
		Aadd(aCols,{buscarSX3("DAK_PESO",,aColsSX3)         ,"TAK_PESO"  ,"N",aColsSX3[3],aColsSX3[4],aColsSX3[2]})
		Aadd(aCols,{buscarSX3("DAK_CAPVOL",,aColsSX3)       ,"TAK_CAPVOL","N",aColsSX3[3],aColsSX3[4],aColsSX3[2]})
		Aadd(aCols,{buscarSX3("DAK_VALOR",,aColsSX3)        ,"TAK_VALOR" ,"N",aColsSX3[3],aColsSX3[4],aColsSX3[2]})
		Aadd(aCols,{buscarSX3("DAK_DATA",,aColsSX3)         ,"TAK_DATA"  ,"D",aColsSX3[3],aColsSX3[4],aColsSX3[2]})
		Aadd(aCols,{buscarSX3("D12_DATFIM",STR0002,aColsSX3),"TAK_DATAFI","D",aColsSX3[3],aColsSX3[4],aColsSX3[2]})
		Aadd(aCols,{buscarSX3("D12_HORFIM",STR0003,aColsSX3),"TAK_HRFIM" ,"C",aColsSX3[3],aColsSX3[4],aColsSX3[2]})
		Aadd(aCols,{buscarSX3("D12_PRIORI",,aColsSX3)       ,"TAK_PRIORI","C",aColsSX3[3],aColsSX3[4],aColsSX3[2]})

		// Opção de índice da pesquisa
		buscarSX3("DAK_FILIAL",,aX3Fil)
		buscarSX3("DAK_COD",,aX3Car)
		Aadd( aSeek, { AllTrim(aX3Fil[1])+" + "+AllTrim(aX3Car[1]) , { {"","C",aX3Fil[3],aX3Fil[4],AllTrim(aX3Fil[1]),aX3Fil[2]} , {"","C",aX3Car[3],aX3Car[4],AllTrim(aX3Car[1]),aX3Car[2]} },1  } ) // Filial + Cod. Carga"
		// Campos do índice
		Aadd( aIndex, "TAK_FILIAL+TAK_COD" )

		oBrowse := FWMBrowse():New()
		oBrowse:SetAlias(cAliasDAK)
		oBrowse:SetQueryIndex(aIndex)
		oBrowse:SetTemporary(.T.)
		oBrowse:SetSeek(,aSeek)
		oBrowse:SetFields(aCols)
		oBrowse:SetMenuDef('WMSA421')
		oBrowse:SetDescription(STR0004) // Carga
		oBrowse:AddLegend("TAK_SITUAC == '1'","RED"   ,STR0005) // Não iniciado
		oBrowse:AddLegend("TAK_SITUAC == '2'","YELLOW",STR0006) // Em andamento
		oBrowse:AddLegend("TAK_SITUAC == '3'","ORANGE",STR0007) // Interrompida
		oBrowse:AddLegend("TAK_SITUAC == '4'","BLUE"  ,STR0008) // Aguardando faturamento
		oBrowse:AddLegend("TAK_SITUAC == '5'","GREEN" ,STR0009) // Finalizada
		oBrowse:SetParam({|| SelFiltro() })
		oBrowse:SetTimer({|| Iif( MV_PAR05 < 4 , SelFiltro(.F.),.T.) }, Iif(nTime <= 0, 3600, nTime) * 1000)
		oBrowse:ForceQuitButton()
		oBrowse:DisableFilter()
		oBrowse:DisableDetails()
		oBrowse:SetFixedBrowse(.T.)
		oBrowse:Activate()
		
		SetKey(VK_F5 , {|| SelFiltro(.F.,.T.)})
		bKeyF5 := {|| SelFiltro(.F.,.T.)}

		DelTabTmp(cAliasDAK)
	EndIf
Return .T.
//-----------------------------------
/*/{Protheus.doc} MenuDef
MenuDef

@author Felipe Machado de Oliveira
@version P12
@Since	30/11/12
@obs
/*/
//-----------------------------------
Static Function MenuDef()
Private aRotina := {}
	ADD OPTION aRotina TITLE STR0030      ACTION "StaticCall(WMSA421,SelFiltro)" OPERATION 3 ACCESS 0 DISABLE MENU // Selecionar
	ADD OPTION aRotina TITLE STR0011      ACTION "WMSA421VPD"                    OPERATION 2 ACCESS 0 DISABLE MENU // Visualizar
	ADD OPTION aRotina TITLE STR0012      ACTION "WMSA421PRI"                    OPERATION 2 ACCESS 0 DISABLE MENU // Alterar Prioridade
Return aRotina
//-----------------------------------
/*/{Protheus.doc} WMSA421VPD
Visualização dos pedidos da carga

@author Felipe Machado de Oliveira
@version P12
@Since	04/01/13
@obs Visualização dos pedidos da carga
/*/
//-----------------------------------
Function WMSA421VPD()
Local cCod := Iif(IsInCallStack('WMSA421'),Iif(!Empty(cAliasDAK),(cAliasDAK)->TAK_COD,""),DAK->DAK_COD)
	If !Empty(bKeyF5)
		SetKey(VK_F5 , {|| Nil})
	EndIf
	Processa({|| ProcRegua(0), IncProc(STR0013 + '...'), WMSA421A( cCod ), IncProc(STR0014 + '...') } , STR0015+": "+cCod, STR0016 + '...', .F.) // Aguarde", "Encerrando", "Visualizar carga", "Buscando informações"

	If !Empty(bKeyF5)
		SetKey(VK_F5 , {|| bKeyF5})
	EndIf
Return .T.
//-------------------------------------------------------------------
/*/{Protheus.doc} SelFiltro
Seleciona um Novo Filtro ao Browse

@author Felipe Machado de Oliveira
@since 26/11/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SelFiltro(lShow,lMsg)
Default lShow := .T.
Default lMsg  := .F.
	SetKey(VK_F5 , {|| Nil})
	
	If lMsg
		Processa({|| ProcRegua(0), IncProc(""), RefreshBrw(lShow), IncProc() } , STR0031,"", .F.) //Processando
	Else
		RefreshBrw(lShow)
	EndIf
	
	SetKey(VK_F5 , bKeyF5)	
Return .T.
//-----------------------------------
/*/{Protheus.doc} RefreshBrw
Atualiza Browse

@author Felipe Machado de Oliveira
@version P12
@Since	03/12/12
@obs Atualiza Browse
/*/
//-----------------------------------
Static Function RefreshBrw(lShow)
Local nPos := oBrowse:At()
	Pergunte('WMSA421',lShow)
	MntDados()
	oBrowse:Refresh( Iif( MV_PAR05 == 1,.T.,.F. ) )
	If MV_PAR05 == 2
		oBrowse:Refresh()
		oBrowse:GoBottom()
	ElseIf MV_PAR05 == 3
		oBrowse:Refresh(.F.)
		oBrowse:GoTo(nPos,.F.)
	EndIf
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
Static Function CriaTemp()
Local aColsSX3 := {}

	// Tabela temporaria beseada na DAK
	Aadd(aCamposDAK,{buscarSX3("DAK_FILIAL","TAK_FILIAL",aColsSX3),"C",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposDAK,{buscarSX3("DAK_COD"   ,"TAK_COD"   ,aColsSX3),"C",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposDAK,{buscarSX3("DAK_SEQCAR","TAK_SEQCAR",aColsSX3),"C",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposDAK,{buscarSX3("DAK_PESO"  ,"TAK_PESO"  ,aColsSX3),"N",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposDAK,{buscarSX3("DAK_CAPVOL","TAK_CAPVOL",aColsSX3),"N",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposDAK,{buscarSX3("DAK_VALOR" ,"TAK_VALOR" ,aColsSX3),"N",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposDAK,{buscarSX3("DAK_DATA"  ,"TAK_DATA"  ,aColsSX3),"D",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposDAK,{buscarSX3("D12_DATFIM","TAK_DATAFI",aColsSX3),"D",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposDAK,{buscarSX3("D12_HORFIM","TAK_HRFIM" ,aColsSX3),"C",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposDAK,{buscarSX3("D12_PRIORI","TAK_PRIORI",aColsSX3),"C",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposDAK,{"TAK_SITUAC","C",1,0})
	
	cAliasDAK := CriaTabTmp(aCamposDAK,{"TAK_FILIAL+TAK_COD"},cAliasDAK)
Return .T.
//-----------------------------------
/*/{Protheus.doc} MntDados
Monta dados da temporaria

@author Felipe Machado de Oliveira
@version P12
@Since	30/11/12
@obs Monta dados da temporaria
/*/
//-----------------------------------
Static Function MntDados()
Local cAliasTAK := GetNextAlias()
Local aArrayTAK := {}
Local aTamSX3   := {}
Local cQuery    := ""

	// Monta dados Temp DAK
	cQuery := " SELECT DAK.DAK_FILIAL,"
	cQuery +=        " DAK.DAK_COD,"
	cQuery +=        " DAK.DAK_SEQCAR,"
	cQuery +=        " DAK.DAK_PESO,"
	cQuery +=        " DAK.DAK_CAPVOL,"
	cQuery +=        " DAK.DAK_VALOR,"
	cQuery +=        " DAK.DAK_DATA,"
	cQuery +=        " MAX(D12.D12_DATFIM) DTULTMOV,"
	cQuery +=        " MAX(D12.D12_HORFIM||D12.D12_DATFIM) HRULTMOV,"
	cQuery +=        " MIN(D12.D12_PRIORI) DAK_PRIORI"
	cQuery +=   " FROM "+RetSqlName("DAK")+" DAK"
	cQuery +=  " INNER JOIN "+RetSqlName("SC9")+" SC9"
	cQuery +=     " ON SC9.C9_FILIAL  = '"+xFilial("SC9")+"'"
	cQuery +=    " AND SC9.C9_CARGA   = DAK.DAK_COD"
	cQuery +=    " AND SC9.C9_SEQCAR  = DAK.DAK_SEQCAR"
	cQuery +=    " AND SC9.D_E_L_E_T_ = ' '"
	cQuery +=  " INNER JOIN "+RetSqlName("DCF")+" DCF"  
	cQuery +=     " ON DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
	cQuery +=    " AND DCF.DCF_ID     = SC9.C9_IDDCF"
	cQuery +=    " AND DCF.D_E_L_E_T_ = ' '"
	cQuery +=   " LEFT JOIN "+RetSqlName("DCR")+" DCR"
	cQuery +=     " ON DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=    " AND DCR.DCR_IDDCF  = DCF.DCF_ID"
	cQuery +=    " AND DCR.DCR_SEQUEN = DCF.DCF_SEQUEN"
	cQuery +=    " AND DCR.D_E_L_E_T_ = ' '"
	cQuery +=   " LEFT JOIN "+RetSqlName("D12")+" D12" 
	cQuery +=     " ON D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=    " AND D12.D12_IDDCF  = DCR.DCR_IDORI"
	cQuery +=    " AND D12.D12_STATUS <> '0'"
	cQuery +=    " AND D12.D_E_L_E_T_ = ' '"
	cQuery +=  " WHERE DAK.DAK_FILIAL = '"+xFilial("DAK")+"'"
	cQuery +=    " AND DAK.D_E_L_E_T_ = ' '"
	cQuery +=    " AND DAK.DAK_COD >= '"+MV_PAR01+"'"
	cQuery +=    " AND DAK.DAK_COD <= '"+MV_PAR02+"'"
	cQuery +=    " AND DAK.DAK_DATA >= '"+DTOS(MV_PAR03)+"'"
	cQuery +=    " AND DAK.DAK_DATA <= '"+DTOS(MV_PAR04)+"'"
	cQuery +=  " GROUP BY DAK.DAK_FILIAL,"
	cQuery +=           " DAK.DAK_COD,"
	cQuery +=           " DAK.DAK_SEQCAR,"
	cQuery +=           " DAK.DAK_PESO,"
	cQuery +=           " DAK.DAK_CAPVOL,"
	cQuery +=           " DAK.DAK_VALOR,"
	cQuery +=           " DAK.DAK_DATA"	
	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTAK,.F.,.T.)
	TcSetField(cAliasTAK,'DAK_DATA','D')
	TcSetField(cAliasTAK,'DTULTMOV','D')
	aTamSX3 := TamSx3('DAK_PESO')
	TcSetField(cAliasTAK,'DAK_PESO','N',aTamSX3[1],aTamSX3[2])
	aTamSX3 := TamSx3('DAK_CAPVOL')
	TcSetField(cAliasTAK,'DAK_CAPVOL','N',aTamSX3[1],aTamSX3[2])
	aTamSX3 := TamSx3('DAK_VALOR')
	TcSetField(cAliasTAK,'DAK_VALOR','N',aTamSX3[1],aTamSX3[2])
	While !(cAliasTAK)->(Eof())
		Aadd(aArrayTAK,;
			{(cAliasTAK)->DAK_FILIAL,;
			 (cAliasTAK)->DAK_COD   ,;
			 (cAliasTAK)->DAK_SEQCAR,;
			 (cAliasTAK)->DAK_PESO  ,;
			 (cAliasTAK)->DAK_CAPVOL,;
			 (cAliasTAK)->DAK_VALOR ,;
			 (cAliasTAK)->DAK_DATA  ,;
			 (cAliasTAK)->DTULTMOV  ,; 
			 SubStr( (cAliasTAK)->HRULTMOV,1,8 ), ;
			 (cAliasTAK)->DAK_PRIORI, ;
			 WMA421SCAR((cAliasTAK)->DAK_COD,,,,(cAliasTAK)->DAK_SEQCAR)})
	
		(cAliasTAK)->(DbSkip())
	EndDo
	(cAliasTAK)->(DbCloseArea())
	cAliasDAK := MntCargDad(cAliasDAK,aArrayTAK,aCamposDAK)
Return .T.
//-----------------------------------
/*/{Protheus.doc} WMSA421PRI
Alterar Prioridade

@author Felipe Machado de Oliveira
@version P12
@Since 06/12/12
@obs Alterar Prioridade
/*/
//-----------------------------------
Function WMSA421PRI()
Local oGet      := Nil
Local oBtn1     := Nil
Local oBtn2     := Nil
Local oDlgPrior := Nil
Local cCargaTxt := (cAliasDAK)->TAK_COD
Local cPriorTxtA:= SUBSTRING((cAliasDAK)->TAK_PRIORI,1,2)
Local cPriorTxtN:= Space(2)
Local nOpcao    := 2
Local nPar05    := MV_PAR05

	MV_PAR05 := 3
	SetKey(VK_F5 , {|| })
	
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
				If !WMSA421APR(cPriorTxtN)
					Help(,,STR0024,,STR0026,1,0) // Aviso // Não possue prioridade. Serviço não executado."
				EndIf
			Else
				Help(,,STR0024,,STR0029,1,0) // Aviso // Informe um valor positivo."
			EndIf
		Endif
	EndIf
	
	MV_PAR05 := nPar05
	SelFiltro(.F.,.T.)
	SetKey(VK_F5 , bKeyF5)
Return .T.
//-----------------------------------
/*/{Protheus.doc} VerfStatus
Verifica o status da carga

@author Felipe Machado de Oliveira
@version P12
@Since 06/12/12
@obs Verifica o status da carga
/*/
//-----------------------------------
Static Function VerfStatus()
Local lRet      := .T.
Local cQuery    := ""
Local cAliasD12 := ""

	// Serão alterados apenas os pedidos que possuem status igual a Interrompida ou A Executar
	If !Empty((cAliasDAK)->TAK_COD) .And. !Empty((cAliasDAK)->TAK_SEQCAR)
		cQuery := " SELECT 1"
		cQuery +=   " FROM "+RetSqlName("SC9")+" SC9"
		cQuery +=  " INNER JOIN "+RetSqlName("DCF")+" DCF"  
		cQuery +=     " ON DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
		cQuery +=    " AND DCF.DCF_ID     = SC9.C9_IDDCF"
		cQuery +=    " AND DCF.D_E_L_E_T_ = ' '"
		cQuery +=  " INNER JOIN "+RetSqlName("DCR")+" DCR"
		cQuery +=     " ON DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
		cQuery +=    " AND DCR.DCR_IDDCF  = DCF.DCF_ID"
		cQuery +=    " AND DCR.DCR_SEQUEN = DCF.DCF_SEQUEN"
		cQuery +=    " AND DCR.D_E_L_E_T_ = ' '"
		cQuery +=  " INNER JOIN "+RetSqlName("D12")+" D12" 
		cQuery +=     " ON D12.D12_FILIAL = '"+xFilial("D12")+"'"
		cQuery +=    " AND D12.D12_IDDCF  = DCR.DCR_IDORI"
		cQuery +=    " AND D12.D12_STATUS IN ('1','2','3')"
		cQuery +=    " AND D12.D_E_L_E_T_ = ' '"
		cQuery +=  " WHERE SC9.C9_FILIAL  = '"+xFilial("SC9")+"'"
		cQuery +=    " AND SC9.C9_CARGA   = '"+(cAliasDAK)->TAK_COD+"'"
		cQuery +=    " AND SC9.C9_SEQCAR  = '"+(cAliasDAK)->TAK_SEQCAR+"'"
		cQuery +=    " AND SC9.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasD12 := GetNextAlias()
		DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasD12,.F.,.T.)
		If (cAliasD12)->(!EoF())
			lRet := .F.
		EndIf
		(cAliasD12)->(dbCloseArea())		
	EndIf
Return lRet
//-----------------------------------
/*/{Protheus.doc} WMSA421APR
Altera prioridade informada pelo usuario

@author Felipe Machado de Oliveira
@version P12
@Since 07/12/12
@param cPrior = Prioriedade informada pelo usuario
@obs Altera prioridade informada pelo usuario
/*/
//-----------------------------------
Function WMSA421APR(cPrior)
Local lRet      := .F.
Local cQuery    := ""
Local cAliasD12 := ""

	If !Empty((cAliasDAK)->TAK_COD) .And. !Empty((cAliasDAK)->TAK_SEQCAR)
		cQuery := " SELECT DISTINCT D12.R_E_C_N_O_ RECNOD12"
		cQuery +=   " FROM "+RetSqlName("SC9")+" SC9"
		cQuery +=  " INNER JOIN "+RetSqlName("DCF")+" DCF"  
		cQuery +=     " ON DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
		cQuery +=    " AND DCF.DCF_ID     = SC9.C9_IDDCF"
		cQuery +=    " AND DCF.D_E_L_E_T_ = ' '"
		cQuery +=  " INNER JOIN "+RetSqlName("DCR")+" DCR"
		cQuery +=     " ON DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
		cQuery +=    " AND DCR.DCR_IDDCF  = DCF.DCF_ID"
		cQuery +=    " AND DCR.DCR_SEQUEN = DCF.DCF_SEQUEN"
		cQuery +=    " AND DCR.D_E_L_E_T_ = ' '"
		cQuery +=  " INNER JOIN "+RetSqlName("D12")+" D12" 
		cQuery +=     " ON D12.D12_FILIAL = '"+xFilial("D12")+"'"
		cQuery +=    " AND D12.D12_IDDCF  = DCR.DCR_IDORI"
		cQuery +=    " AND D12.D12_STATUS = '4'"
		cQuery +=    " AND D12.D_E_L_E_T_ = ' '"
		cQuery +=  " WHERE SC9.C9_FILIAL  = '"+xFilial("SC9")+"'"
		cQuery +=    " AND SC9.C9_CARGA   = '"+(cAliasDAK)->TAK_COD+"'"
		cQuery +=    " AND SC9.C9_SEQCAR  = '"+(cAliasDAK)->TAK_SEQCAR+"'"
		cQuery +=    " AND SC9.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasD12 := GetNextAlias()
		DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasD12,.F.,.T.)
		Begin Transaction
		While (cAliasD12)->(!EoF())
			D12->(dbGoTo((cAliasD12)->RECNOD12))
			RecLock("D12",.F.)
			D12->D12_PRIORI := cPrior+SUBSTRING(D12->D12_PRIORI,3,Len(D12->D12_PRIORI))
			D12->(MsUnLock())
			lRet := .T.
			(cAliasD12)->(dbSkip())
		EndDo
		(cAliasD12)->(dbCloseArea())
		End Transaction
	EndIf
Return lRet
//-----------------------------------------------------
/*/{Protheus.doc} WMA421SCAR
Retorna a situação da carga com base nos movimentos WMS
@author Felipe Machado de Oliveira
@version P12
@Since	04/12/13
@param cCarga, Caracter, (Código da Carga)
@param cPedido, Caracter, (Código do Pedido)
@obs Situação da Carga
     1 Não iniciado
     2 Em Andamento
     3 Interrompida
     4 Aguardando Faturamento
     5 Finalizada
/*/
//-----------------------------------------------------
Function WMA421SCAR(cCarga,cPedido,cPrdOri,cProduto,cSeqCar)
Local aAreaAnt := GetArea()
Local cRet     := "1"
Local cQuery   := ""
Local cAliasDCF:= ""
Local cAliasD12:= ""
Local aStatus  := {}
Local lCarga   := .T.

Default cPedido := ""
Default cPrdOri := ""
Default cProduto:= ""
Default cSeqCar := ""
	
	// Caso o pedido nao seja passado, considerar status da carga inteira
	lCarga := Empty(cPedido)
	
	DCF->(dbSetOrder(1))
	D12->(dbSetOrder(1))
	SC5->(dbSetOrder(1))
	cQuery := "SELECT DCF.R_E_C_N_O_ DCF_RECNO"
	cQuery +=  " FROM "+RetSqlName("SC9")+ " SC9"
	cQuery	+= " INNER JOIN "+RetSqlName("DCF")+" DCF"
	cQuery +=    " ON DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
	cQuery +=   " AND DCF.DCF_ID     = SC9.C9_IDDCF"
	cQuery +=   " AND DCF.DCF_STSERV <> '0'" // Estornado
	cQuery +=   " AND DCF.D_E_L_E_T_ = ' '"
	cQuery += " WHERE SC9.C9_FILIAL  = '"+xFilial("SC9")+"'"
	cQuery +=   " AND SC9.C9_CARGA   = '"+cCarga+"'"
	If !Empty(cSeqCar)
		cQuery +=   " AND SC9.C9_SEQCAR  = '"+cSeqCar+"'"
	EndIf
	If !lCarga
		cQuery +=   " AND SC9.C9_PEDIDO   = '"+cPedido+"'"
	EndIf
	cQuery +=   " AND SC9.D_E_L_E_T_ = ' '"	
	cQuery := ChangeQuery(cQuery)
	cAliasDCF := GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasDCF,.F.,.T.)
	Do While (cAliasDCF)->(!Eof())
		DCF->(dbGoTo( (cAliasDCF)->DCF_RECNO ))
		// Situação do Serviço
		Do Case
			Case DCF->DCF_STSERV $ "1|2|4" // Não Executado|Interrompido|Bloqueado
				cRet := "1"
				(cAliasDCF)->(dbSkip())
				Loop
			
			Case DCF->DCF_STSERV == "3" // Executado
				// Situação do Movimento
				cQuery := "SELECT R_E_C_N_O_ D12_RECNO"
				cQuery +=  " FROM "+RetSqlName("D12")
				cQuery += " WHERE D12_FILIAL = '"+xFilial("D12")+"'"
				cQuery +=   " AND D12_IDDCF = '"+DCF->DCF_ID+"'"
				cQuery +=   " AND D12_SEQUEN = '"+DCF->DCF_SEQUEN+"'"
				If !Empty(cPrdOri)
					If cPrdOri == cProduto
						cQuery +=   " AND D12_PRDORI = '"+cPrdOri+"'"
					Else
						cQuery +=   " AND D12_PRODUT = '"+cProduto+"'"
					EndIf
				EndIf
				cQuery +=   " AND D12_STATUS <> '0'" // Estornado
				cQuery +=   " AND D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
				cAliasD12 := GetNextAlias()
				dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasD12,.F.,.T.)
				Do While (cAliasD12)->(!Eof())
					D12->(dbGoTo( (cAliasD12)->D12_RECNO ))
					
						Do Case
							Case D12->D12_STATUS == "2" // Com Problemas
								cRet := "3"
								Exit
							
							Case D12->D12_STATUS $ "3|4" // Em Execução|A Executar
								cRet := "2"
								
							Case D12->D12_STATUS == "1" .And. cRet != "2" // Executada
								cRet := "4"
								SC5->(dbSeek(xFilial("SC5")+D12->D12_DOC)) //C5_FILIAL+C5_NUM
								// Representa que todo o pedido foi faturado
								If !Empty(SC5->C5_NOTA)
									cRet := "5"
									Exit
								EndIf
						EndCase
					
					(cAliasD12)->(dbSkip())
				EndDo
				(cAliasD12)->(dbCloseArea())
				
				// Caso algum registro esteja "Interrompido", todos estão.
				If cRet == "3
					lCarga := .F.
					Exit
				EndIf
				
				If lCarga
					aAdd(aStatus, cRet)
				EndIf
		EndCase
		(cAliasDCF)->(dbSkip())
	EndDo
	(cAliasDCF)->(dbCloseArea())
	
	If lCarga
		If aScan(aStatus,"2") > 0 // Caso algum pedido esteja "Em Separação ou conferencia
			cRet := "2"
		Else
			If aScan(aStatus,"4") > 0
				cRet := "4"
			Else
				If aScan(aStatus,"1") > 0
					cRet := "1"
				Else
					If aScan(aStatus,"5") > 0
						cRet := "5"
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
	RestArea(aAreaAnt)
Return cRet