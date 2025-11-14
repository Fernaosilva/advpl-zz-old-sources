#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TECA870.CH"

//Status do orçamento de serviços 
#DEFINE DEF_TFJ_ATIVO "1"//TFJ_STATUS Ativo
#DEFINE DEF_TFJ_EMREVISAO "2"//TFJ_STATUS Em Revisão
#DEFINE DEF_TFJ_REVISADO "3"//TFJ_STATUS Revisado

//GESTÃO DE CONTRATOS
#DEFINE DEF_NDESC "CNBNDESC"//Identificacao da coluna Novo Desconto
#DEFINE DEF_NVLDESC "CNBNVLDESC"//Identificacao da coluna Novo Valor de Desconto
#DEFINE DEF_DESCNA "CNBDESC" //Nome de alteracao do campo CNB_DESC para impedir execucao do gatilho
#DEFINE DEF_VLDECNA "CNBVLDESC"//Nome de alteracao do campo CNB_DESC para impedir execucao do gatilho

Static l11Inov := FindFunction("Tx119Rel") .And. Tx119Rel() .And. AliasInDic("TGY")
//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TECA870

Gestão do Contrato
@author Serviços
@since 30/09/2013
@version P11 R9
	
@return	nil
/*/
//--------------------------------------------------------------------------------------------------------------------
Function TECA870()

Local oBrowse
Local aColumns	:= {}
Local cQuery		:= ""
Local cAliasPro	:= "MNTPRO"
Local oDlg 		:= Nil   							// Janela Principal.
Local aSize	 	:= FWGetDialogSize( oMainWnd ) 	// Array com tamanho da janela.
Local aRotPE		:= {}	
Local nI := 0							//Array P.E.

Private lViTc740 := .F. //Determina se a view do teca740 já está ativa na tela
Private lMtImp   := .T.
Private lMtCns   := .T.

aColumns := At870Cols(cAliasPro)
cQuery   := At870Query()

//Cria a tela para o browse
DEFINE DIALOG oDlg TITLE STR0001 FROM aSize[1],aSize[2] TO aSize[3],aSize[4] PIXEL // "Manutenção de Proposta"
	
	// Cria um Form Browse
	oBrowse := FWFormBrowse():New()
	// Atrela o browse ao Dialog form nao abre sozinho
	oBrowse:SetOwner(oDlg)
	// Indica que vai utilizar query
	oBrowse:SetDataQuery(.T.)
	oBrowse:SetAlias(cAliasPro)
	oBrowse:SetQuery(cQuery)
	
	//Filtros
	oBrowse:SetUseFilter( .T. )
	oBrowse:SetFieldFilter(aColumns[2]) 	
	
	//Colunas
	oBrowse:AddStatusColumns( {|| At870Contr((cAliasPro)->TFJ_STATUS,(cAliasPro)->TFJ_CONTRT,(cAliasPro)->TFJ_CONREV)}, { || At870Legen() } )
	oBrowse:SetColumns(aColumns[1])
	
	// Botao de alocação de atendentes
	oBrowse:AddButton(STR0027,; // "Visualizar"
		{|| MsgRun(STR0003,STR0004,{|| At870View((cAliasPro)->TFJ_CODIGO) } ) },,,,.F.,1)// "Montando os componentes visuais..."##"Aguarde"
	
	// Botao de alocação de atendentes
	oBrowse:AddButton(STR0002,; // "Alocação de atendentes"
		{|| MsgRun(STR0003,STR0004,{|| At870Aloca((cAliasPro)->TFJ_CONTRT,(cAliasPro)->TFJ_CONREV,(cAliasPro)->TFJ_CODIGO, (cAliasPro)) } ) },,,,.F.,1)// "Montando os componentes visuais..."##"Aguarde" 						 

	//oBrowse:AddButton(STR0034,; // "Alocação Automatica"
	//	{|| MsgRun(STR0003,STR0004,{|| At870AlAut((cAliasPro)->TFJ_CONTRT,(cAliasPro)->TFJ_CODIGO, (cAliasPro)) } ) },,,,.F.,1)// "Montando os componentes visuais..."##"Aguarde" 
	
	oBrowse:AddButton(STR0006,{||;
					MsgRun(STR0003,STR0004,{|| At870PRev((cAliasPro)->TFJ_CODIGO,(cAliasPro)->TFJ_CONTRT,(cAliasPro)->TFJ_CONREV) } ),;
					MsgRun(STR0023,STR0004,{|| at870AtuBrw(oBrowse) } );  //'Atualizando informações'
				},,,,.F.,2)//"Revisão GCT"
				
	oBrowse:AddButton(STR0056, { || At870GerOrc((cAliasPro)->TFJ_CODIGO) },,,, .F., 2 )	//'Adicionar Itens Extras'	
	oBrowse:AddButton(STR0057, { || TECA740D((cAliasPro)->TFJ_CONTRT) },,,, .F., 2 )	//Editar Conf. Alocação
	oBrowse:AddButton(STR0016, { || AT870Legen()},,,, .F., 2 )	//'Legenda'		 
	
	//Ponto de Entrada para inclusão de botoes na interface
	If (ExistBlock( "AT870MNU" ))
		aRotPE := ExecBlock( "AT870MNU", .F., .F., {cAliasPro} )		
		If ValType(aRotPE) == "A"			
			For nI:=1 To Len(aRotPE)
				If ValType(aRotPE[nI]) == "A"
					oBrowse:AddButton(aRotPE[nI][1], aRotPE[nI][2],,,, .F., 2 )			
				EndIf			
			Next nI	
		EndIf			
	EndIf
	
	oBrowse:AddButton(STR0005,{|| oDlg:End() },,,,.F.,1) // "Sair"
	
	oBrowse:DisableDetails()
	oBrowse:SetDescription(STR0001)  // "Manutenção da proposta"
	oBrowse:Activate()
		
ACTIVATE DIALOG oDlg CENTERED

Return(Nil)


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At870Query

Query com os dados da proposta
@author Serviços
@since 01/10/2013
@version P11 R9
	
@return	nil
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At870Query()

Local cQuery := ""
Local nTamCont := TamSX3("TFJ_CONTRT")[2]


cQuery += "SELECT TFJ.TFJ_CODIGO, TFJ.TFJ_PROPOS, TFJ.TFJ_PREVIS, TFJ_STATUS, " 
cQuery += "TFJ.TFJ_CONTRT, TFJ.TFJ_CONREV, ADY.ADY_ENTIDA, ADY.ADY_CODIGO, " 
cQuery += "ADY.ADY_LOJA, CN9.CN9_DTINIC, CN9.CN9_DTFIM, AD1.AD1_NROPOR "
cQuery += " FROM " + RetSqlName("ADY") + " ADY "

cQuery += " JOIN " + RetSqlName("TFJ") + " TFJ " 
cQuery += "   ON TFJ.TFJ_FILIAL = '" + xFilial("TFJ") + "' AND "
cQuery += "      TFJ.TFJ_PROPOS = ADY.ADY_PROPOS  AND "  
cQuery += "      TFJ.TFJ_PREVIS = ADY.ADY_PREVIS  AND "
cQuery += "      TFJ.TFJ_STATUS IN ('"+DEF_TFJ_ATIVO+"', '"+DEF_TFJ_EMREVISAO+"')  AND "
cQuery += "      TFJ.D_E_L_E_T_ = ' ' "

cQuery += " JOIN " + RetSqlName("AD1") + " AD1 "
cQuery += "   ON AD1.AD1_FILIAL = '" + xFilial("AD1") + "' AND "
cQuery += "      AD1.AD1_NROPOR = ADY.ADY_OPORTU  AND "  
cQuery += "      AD1.AD1_REVISA = ADY.ADY_REVISA  AND " 
cQuery += "      AD1.D_E_L_E_T_ = ' ' "  

cQuery += " LEFT JOIN " + RetSqlName("AAH") + " AAH "
cQuery += "   ON AAH.AAH_FILIAL = '" + xFilial("AAH") + "' AND "
cQuery += "      AAH.AAH_CONTRT = TFJ.TFJ_CONTRT AND " 
cQuery += "      AAH.D_E_L_E_T_ = ' ' "

cQuery += " LEFT JOIN " + RetSqlName("CN9") + " CN9 "
cQuery += "   ON CN9.CN9_FILIAL = '" + xFilial("CN9") + "' AND "
cQuery += "      CN9.CN9_NUMERO = TFJ.TFJ_CONTRT AND "  
cQuery += "      CN9.CN9_REVISA = TFJ.TFJ_CONREV AND "  
cQuery += "      CN9.D_E_L_E_T_ = ' ' "
 
cQuery += "WHERE ADY.ADY_FILIAL = '" + xFilial("ADY") + "' AND "
cQuery += " 	ADY.D_E_L_E_T_ = ' ' AND "
cQuery += " 	(TFJ.TFJ_CONTRT <> '"+Space(nTamCont)+"') AND "
cQuery += "	(AAH.AAH_CONTRT IS NULL OR AAH.AAH_STATUS = '1') AND " 
cQuery += "	(CN9.CN9_NUMERO IS NULL OR CN9.CN9_SITUAC = '05' OR CN9.CN9_SITUAC = '02' )"

cQuery += " 	ORDER BY ADY.ADY_PROPOS, ADY.ADY_REVISA"


Return(cQuery)


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At870Cols

Colunas para o browse com os dados da proposta
@author Serviços
@since 01/10/2013
@version P11 R9

@param		ExpC1 - Alias utilizado para o retorno das colunas	
@return	nil
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At870Cols(cAliasPro)

Local nI			:= 0 
Local aArea		:= GetArea()
Local aColumns	:= {}
Local aFiltros	:= {}

Local aCampos 	:= { 	"AD1_NROPOR", "TFJ_PROPOS"	, "TFJ_PREVIS", "TFJ_CONTRT",;
							"TFJ_CONREV"	, "ADY_ENTIDA", "ADY_CODIGO",;
							"ADY_LOJA"		, "CN9_DTINIC"	, "CN9_DTFIM" }

DbSelectArea("SX3")
SX3->(DbSetOrder(2))

For nI:=1 To Len(aCampos)

	If SX3->(dbSeek(aCampos[nI]))
	
		cCampo := AllTrim(SX3->X3_CAMPO)
		
		AAdd(aColumns,FWBrwColumn():New())
		nLinha := Len(aColumns)
	   	aColumns[nLinha]:SetType(SX3->X3_TIPO)
	   	aColumns[nLinha]:SetTitle(X3Titulo())
		aColumns[nLinha]:SetSize(SX3->X3_TAMANHO)
		aColumns[nLinha]:SetDecimal(SX3->X3_DECIMAL)
		
		If SX3->X3_TIPO == "D"
			aColumns[nLinha]:SetData(&("{|| sTod(" + cCampo + ")}"))
		ElseIf cCampo == "ADY_ENTIDA"
			aColumns[nLinha]:SetData( &("{|| X3Combo('ADY_ENTIDA',MNTPRO->ADY_ENTIDA)}") )		
		Else
			aColumns[nLinha]:SetData(&("{||" + cCampo + "}"))	
		EndIf
		
		aAdd(aFiltros,{cCampo,X3Titulo(),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_PICTURE})
		
	EndIf
	
Next nI

SX3->(dbCloseArea())

RestArea(aArea)

Return({aColumns, aFiltros})

/*/{Protheus.doc} At870PRev
	
@author rogerio.souza
@since 17/10/2013
@version 11.9

@param cCodTfj, character, Código da referencia da proposta.
@param cCont, character, Código do Contrato.
@param cRevis, character, Revisão do contrato.
		
@description
Apresenta tela para preenchimento de informações para realização de revisão do gestão de serviços integrada ao Gestão de Contratos

/*/
Function At870PRev(cCodTfj,cCont,cRevis)

Local oDlg := Nil//Dialog
Local aSize	 	:= FWGetDialogSize( oMainWnd ) 	// Array com tamanho da janela.
Local cCodTR := CriaVar("CN0_CODIGO", .F.)//Space(TamSx3("CN0_CODIGO")[2])
Local cDescTR := CriaVar("CN0_DESCRI", .F.)
Local cJust := ""
Local aArea := GetArea()
Local lParamRealM := SuperGetMv("MV_CNREALM",,"N") == "S"

If lParamRealM
	Help( ' ', 1, "GSMMVREALM", ,STR0066, 1, 0 )  // "Para realizar revisões de contrato no Gestão de Serviços é necessário desabilitar o parâmetro MV_CNREALM"
Else
	DbSelectArea("CN9")
	DbSetOrder(1)
	If CN9->(DbSeek(xFilial("CN9")+cCont+cRevis))
		If !(CN9->CN9_SITUAC = '02')
			If At870VldTFJ(cCodTFJ) 
				DEFINE DIALOG oDlg TITLE STR0001 FROM  165,115 TO 400,530 PIXEL // "Manutenção de Proposta"
						
					@ 010,005 Say STR0010 of oDlg PIXEL//"Código"
					@ 007,025 MsGet cCodTR Picture PesqPict("CN0","CN0_CODIGO") F3 "CN0" Valid At870VldCN0(cCodTR, @cDescTR) of oDlg PIXEL		
					@ 007,075 MsGet cDescTR Picture PesqPict("CN0","CN0_DESCRI") Size 130,0 When .F. of oDlg PIXEL		
			
					@ 030,005 Say STR0011 of oDlg PIXEL//"Justificativa"
					tMultiget():New(040,005,{|u| if(Pcount()>0,cJust:=u,cJust)},oDlg,200,50,,,,,,.T.,,,,,,,{||At870VldJus(cJust)})
			
					DEFINE SBUTTON FROM 100,140 TYPE 1 ENABLE OF oDlg ACTION ( If(At870Revis(cCodTfj,cCodTr, cJust),oDlg:End(),Nil))//Realiza revisão
					DEFINE SBUTTON FROM 100,180 TYPE 2 ENABLE OF oDlg ACTION (oDlg:End())//Cancela	
				ACTIVATE DIALOG oDlg CENTERED	
			EndIf
		Else
			Help( ' ', 1, STR0031, , STR0033, 1, 0 )	//"Contrato em Elaboração"#"Não é possivel realizar alocação para contratos ainda em elaboração, para tornar o contrato vigente acesse o modulo SIGAGCT e realize as operações necessárias!"	
		EndIF
	EndIf
EndIf
RestArea(aArea)
Return 

/*/{Protheus.doc} At870Revis
	
@author rogerio.souza
@since 31/10/2013
@version 11.9
		
@param cCodTfj, character, Codigo do orçamento de serviços (TFJ)
@param cCodTr, character, Codigo do tipo de revisão
@param cJust, character, Justificativa da revisão

@return lRet

@description
Realiza processo para geração de revisão do orçamento de serviços

/*/
Static Function At870Revis(cCodTfj,cCodTr, cJust)
Local lRet := .T.
Local oOrcServico := Nil
Local oMdlRev := Nil
Local oModel := Nil
Local lConfirm := .F.
Local lOk := .T.
Local cRevisao := ""
Local cNewTFJ := ""
Local cXmlLoad := ""
Local nI := 1
Local nY := 1
Local nZ := 1
Local oStruct := Nil
Local nSaldoTFG	:= 0
Local nSaldoTFH	:= 0
Local cSubTFG		:= ""
Local cSubTFH		:= ""
Local oSaldo		:= Nil
	
If 	!At870VldInfo(cCodTr, cJust)//valida informações
	lOk := .F.		
EndIf

TFJ->( DbSetOrder( 1 ) ) //TFJ_FILIAL + TFJ_CODIGO
If lOK .AND. !TFJ->( DbSeek( xFilial('TFJ')+cCodTFJ ) )
	lOk := .F.
	Help( ' ', 1, 'TECA870', , STR0018, 1, 0 )	//"Orçamento de Serviços não encontrado"	
EndIf

Begin Transaction

If lOk
	If (TFJ->TFJ_STATUS == DEF_TFJ_EMREVISAO)//Atualiza Orçamento de serviços que está em revisão		
					
		oMdlRev := FwLoadModel('TECA740')				
		oMdlRev:SetOperation( MODEL_OPERATION_UPDATE )
		lRet := oMdlRev:Activate()						
		
		cRevisao := oMdlRev:GetValue('TFJ_REFER', 'TFJ_PREVIS')		
		
	Else // Cria Revisão				
		oOrcServico := FwLoadModel('TECA740')				
		oOrcServico:SetOperation( MODEL_OPERATION_UPDATE )
		lRet := oOrcServico:Activate()				
		
		cRevisao := oOrcServico:GetValue('TFJ_REFER', 'TFJ_PREVIS')
				
		//Cria copia do Model da TFJ
		If lRet
			oMdlRev := FwLoadModel('TECA740')
			oMdlRev:SetOperation( MODEL_OPERATION_INSERT )
			lRet := oMdlRev:Activate()
			If lRet
				If At740CpyMdl( oOrcServico, oMdlRev )
					
					//atualiza referencias de registro substituto TFL					
					For nI:=1 To oOrcServico:GetModel("TFL_LOC"):Length()
						oOrcServico:GetModel("TFL_LOC"):GoLine(nI)
						oMdlRev:GetModel("TFL_LOC"):GoLine(nI)						
																		
						oOrcServico:SetValue("TFL_LOC", "TFL_CODSUB", oMdlRev:GetValue("TFL_LOC", "TFL_CODIGO"))//tfl
												
						For nY := 1 To oOrcServico:GetModel("TFF_RH"):Length()
							oOrcServico:GetModel("TFF_RH"):GoLine(nY)
							oMdlRev:GetModel("TFF_RH"):GoLine(nY)
							
							If !Empty(oOrcServico:GetValue("TFF_RH", "TFF_PRODUT"))							
								oOrcServico:SetValue("TFF_RH", "TFF_CODSUB", oMdlRev:GetValue("TFF_RH", "TFF_COD"))//TFF
								
								For nZ := 1 To oOrcServico:GetModel("TFG_MI"):Length()
									oOrcServico:GetModel("TFG_MI"):GoLine(nZ)
									oMdlRev:GetModel("TFG_MI"):GoLine(nZ)	
									If !Empty(oOrcServico:GetValue("TFG_MI", "TFG_PRODUT"))
										oOrcServico:LoadValue("TFG_MI", "TFG_CODSUB", oMdlRev:GetValue("TFG_MI", "TFG_COD"))//TFG
										nSaldoTFG := oOrcServico:GetValue("TFG_MI", "TFG_QTDVEN")
										cSubTFG	:= oOrcServico:GetValue("TFG_MI", "TFG_CODSUB")
									EndIf	
								Next nZ	
								
								For nZ := 1 To oOrcServico:GetModel("TFH_MC"):Length()								 
									oOrcServico:GetModel("TFH_MC"):GoLine(nZ)
									oMdlRev:GetModel("TFH_MC"):GoLine(nZ)	
									If !Empty(oOrcServico:GetValue("TFH_MC", "TFH_PRODUT"))							
										oOrcServico:LoadValue("TFH_MC", "TFH_CODSUB", oMdlRev:GetValue("TFH_MC", "TFH_COD"))//TFH
										nSaldoTFH := oOrcServico:GetValue("TFH_MC", "TFH_QTDVEN")
										cSubTFH	:= oOrcServico:GetValue("TFH_MC", "TFH_CODSUB")
									EndIf	
								Next nZ		
							EndIf				
						Next nY
						
						For nY := 1 To oOrcServico:GetModel("TFI_LE"):Length()
							oOrcServico:GetModel("TFI_LE"):GoLine(nY)
							oMdlRev:GetModel("TFI_LE"):GoLine(nY)
							If !Empty(oOrcServico:GetValue("TFI_LE", "TFI_PRODUT"))								
								oOrcServico:SetValue("TFI_LE", "TFI_CODSUB", oMdlRev:GetValue("TFI_LE", "TFI_COD"))//TFI
							EndIf
						Next nY
																												
					Next nI														
				EndIf				
			EndIf	 							
		EndIf	
	EndIf
						
	If lRet
		cNewTFJ := oMdlRev:GetValue('TFJ_REFER', 'TFJ_CODIGO')
		oMdlRev:SetValue( 'TFJ_REFER', 'TFJ_PREVIS', cRevisao )//Atualiza revisão da proposta
		oMdlRev:SetValue( 'TFJ_REFER', 'TFJ_STATUS', DEF_TFJ_EMREVISAO )//Coloca orçamento serviço em revisão
		oMdlRev:SetValue( 'TFL_LOC', 'TFL_CODSUB', "" )//Atualiza CODSUB
		oMdlRev:SetValue( 'TFF_RH', 'TFF_CODSUB', "" )//Atualiza CODSUB
		oMdlRev:SetValue( 'TFG_MI', 'TFG_CODSUB', "" )//Atualiza CODSUB
		oMdlRev:SetValue( 'TFH_MC', 'TFH_CODSUB', "" )//Atualiza CODSUB
		oMdlRev:SetValue( 'TFI_LE', 'TFI_CODSUB', "" )//Atualiza CODSUB
		
		// bloqueia exclusão e inserção de locais no orçamento de serviços
		oMdlRev:GetModel("TFL_LOC"):SetNoDeleteLine()
		oMdlRev:GetModel("TFL_LOC"):SetNoInsertLine()
		
		// bloqueia a alteração do local/posto ABS
		oMdlRev:GetModel("TFL_LOC"):GetStruct():SetProperty("TFL_LOCAL", MODEL_FIELD_WHEN, {|| Empty(FwFldGet("TFL_CONTRT"))})
		oMdlRev:GetModel("TFL_LOC"):GetStruct():SetProperty("TFL_LOCAL", MODEL_FIELD_WHEN, {|| Empty(FwFldGet("TFL_CONTRT"))})

		// bloqueia a exclusao de linhas		
		oMdlRev:GetModel("TFF_RH"):SetNoDeleteLine()
		oMdlRev:GetModel("TFI_LE"):SetNoDeleteLine()	
		oMdlRev:GetModel("TFG_MI"):SetNoDeleteLine()	
		oMdlRev:GetModel("TFH_MC"):SetNoDeleteLine()	
		oMdlRev:GetModel("TEV_ADICIO"):SetNoDeleteLine()
		oMdlRev:GetModel("ABP_BENEF"):SetNoDeleteLine()
		oMdlRev:GetModel("TFU_HE"):SetNoDeleteLine()
		
		At870Tela() // Habilita o bloqueio dos itens sem planilha dentro do pré linha
			
		At740SLoad( oMdlRev ) // atribui o model com o conteúdo copiado para carga na view da rotina		
	Else
		ViewErroMvc( oOrcServico )
		ViewErroMvc( oMdlRev )
	EndIf			

	At740SCmt( .T. )//habilita commit
	lRet := lRet .And. ( FWExecView(STR0017,'VIEWDEF.TECA740', MODEL_OPERATION_INSERT, /*oDlg*/, {||.T.} /*bCloseOk*/, ;  // 'Orçamento Serviços'
								{||.T.}/*bOk*/,/*nPercRed*/,/*aButtons*/, {||.T.}/*bCancel*/ ) == 0 )	//apresenta copia do model na interface
	
	If lRet				
		//Faz o Calculo do saldo atualizado nas tabelas TFG e TFH
		oSaldo := FwLoadModel('TECA740')				
		oSaldo:SetOperation( MODEL_OPERATION_UPDATE )
		
		lRet := oSaldo:Activate()						
		
		//Atualiza o Saldo da TFH	
		DbSelectArea("TFH")
		TFH->(DbSetOrder(1))
		If TFH->(DbSeek(xFilial("TFH") + cSubTFH ))
			Begin Transaction
				RecLock("TFH",.F.)
					REPLACE TFH_SLD With ((oSaldo:GetValue('TFH_MC', 'TFH_QTDVEN') - nSaldoTFH ) + TFH->TFH_SLD)
				TFH->( MsUnlock() )
			End Transaction
		EndIf
		
		//Atualiza o Saldo da TFG
		DbSelectArea("TFG")
		TFG->(DbSetOrder(1))
		If TFG->(DbSeek(xFilial("TFG") + cSubTFG ))
			Begin Transaction
				RecLock("TFG",.F.)
					REPLACE TFG_SLD With ((oSaldo:GetValue('TFG_MI', 'TFG_QTDVEN') - nSaldoTFG ) + TFG->TFG_SLD)
				TFG->( MsUnlock() )
			End Transaction
		EndIf
	EndIf
	
	At740SLoad( Nil )
	If lRet	
		//Realiza commit do Model com dados de substituiçao anterior a revisão
		If oOrcServico != Nil

			At740SCmt( .T. )//habilita commit
			If oOrcServico:VldData()
				oOrcServico:CommitData()
			Else
				lRet := .F.
				ViewErroMvc(oOrcServico)
			EndIf
			At740SCmt( .F. )
		EndIf
		
		//efetiva revisão
		MsgRun ( STR0029, STR0004, {|| lRet := At870EftRv(cNewTFJ,cCodTr, cJust ) } ) // 'Processando revisão...' ### "Aguarde..."	
		
	EndIf	
EndIf

If !lRet 
	DisarmTransaction()
EndIf

End Transaction

Return lRet


/*/{Protheus.doc} At870EftRv
	
@author rogerio.souza
@since 31/10/2013
@version 11.9
		
@param cCodTfj, character, Codigo do orçamento de serviços (TFJ)
@param cCodTr, character, Codigo do tipo de revisão
@param cJust, character, Justificativa da revisão

@return lRet

@description
Efetiva a geração da revisão do orçamento de serviço, gerando uma revisão para o contrato correspondente 

/*/
Function At870EftRv(cCodTfj,cCodTr, cJust)		
			
	Local cContrato := ""	
	Local cRevisa := ""
	Local aPlanCNA := {}
	Local aAreaTFJ := TFJ->(GetArea())
	Local aHeaderCNB := {}
	Local aItensCNB := {}
	Local nI := 0
	Local nY := 0
	Local oAux := Nil
	Local oAuxIt := Nil
	Local aItensRev := {}
	Local nPosPlan := 0
	Local aAux := {}
	Local aItem := {}
	Local lRet := .F.
	
	Local nVlrRH := 0
	Local nVlrMI := 0
	Local nVlrMC := 0
	Local nVlrLE := 0
	Local nQtdMed := 0
	Local nValMed := 0
	
	Local nPosItem 	:= 0 	// Posição do campo CNB_ITEM do aHeaderCNB
	Local nPosVlr 		:= 0 	// Posição do campo CNB_VLUNIT do aHeaderCNB
	Local nPosReali 	:= 0 	// Posição do campo CNB_REALI do aHeaderCNB
	Local nPosVlrTot 	:= 0 	// Posição do campo CNB_VLTOT do aHeaderCNB
	Local nPosQtdMed 	:= 0 	// Posição do campo CNB_QTDMED do aHeaderCNB
	Local nPosQtd 		:= 0 	// Posição do campo CNB_QUANT do aHeaderCNB
	Local nPosPrcOri 	:= 0 	// Posição do campo CNB_PRCORI no aHeaderCNB
	Local nPosQtAcr 	:= 0 	// Posição do campo CNB_QTRDAC no aHeaderCNB
	Local nPosQtDec 	:= 0 	// Posição do campo CNB_QTRDRZ no aHeaderCNB
	
	Local dPriVig := CTOD("")
	Local dUltVig := CTOD("")
	Local cRevisaAtual := ""
	Local aAditPlan := {}
	Local aAditQtd := {}
	Local aAreaTFL := {}
	Local nRegTFL := 0
	Local nQtdSld := 0
	Local nVlrUni := 0
	Local nDiasVig := 0 
	Local lRealMed := ( SuperGetMV("MV_CNREALM",, "N") == "S" )
	
	Local nTotRHold := 0
	Local nTotRHnew := 0
	
	Local nTotMIold := 0
	Local nTotMInew := 0
	
	Local nTotMCold := 0
	Local nTotMCnew := 0
	
	Local nTotLEold := 0
	Local nTotLEnew := 0

	
	// variáveis utilizadas internamente na revisão do GCT 
	Private lRevisad := .F.  	
	Private nRevRtp   := 0 //Tipo de Alteracao: 1-Prosseguir,2-Reiniciar,3-Excluir
	Private aHeaderOb := {} //lista dos campos obrigatórios a serem utilizados na quebra dos itens que tiveram medição
	
	TFJ->(DbSetOrder(1))//TFJ_FILIAL+TFJ_CODIGO
	If TFJ->(DbSeek(xFilial("TFJ")+cCodTFJ))
		If TFJ->TFJ_STATUS == DEF_TFJ_EMREVISAO
			oModel := FWLoadModel('TECA740')				
			oModel:SetOperation( MODEL_OPERATION_UPDATE)
			lRet := oModel:Activate()	
			
			cContrato 	:= oModel:GetValue("TFJ_REFER", "TFJ_CONTRT")
			cRevisa 	:= oModel:GetValue("TFJ_REFER", "TFJ_CONREV")
			aHeaderCNB	:= GetHderCNB()//Carrega aHeader dos iten da planilhas (CNB)
			
			nPosItem := aScan(aHeaderCNB,{|x| x[2] == "CNB_ITEM"})//Item
			nPosVlr := aScan(aHeaderCNB,{|x| x[2] == "CNB_VLUNIT"})//Valor unitário
			nPosReali := aScan(aHeaderCNB,{|x| x[2] == "CNB_REALI"})//Valor Realinhado
			nPosVlrTot := aScan(aHeaderCNB,{|x| x[2] == "CNB_VLTOT"})//Valor Total
			nPosQtdMed := aScan(aHeaderCNB,{|x| x[2] == "CNB_QTDMED"})//Quantidade Medida
			nPosQtd := aScan(aHeaderCNB,{|x| x[2] == "CNB_QUANT"})//Quantidade Medida
			nPosPrcOri := aScan(aHeaderCNB,{|x| x[2] == "CNB_PRCORI"})//Preço de Origem
			nPosQtAcr := aScan(aHeaderCNB,{|x| x[2] == "CNB_QTRDAC"})//Quantidade Acrescida
			nPosQtDec := aScan(aHeaderCNB,{|x| x[2] == "CNB_QTRDRZ"})//Quantidade Reduzida
			
			aPlanCNA := GetStrPlan(cContrato, cRevisa)//Carrega planilhas do contrato.
			If lRet .And. Len(aPlanCNA) > 0
				CN140LItem(cContrato,cRevisa,aPlanCNA,@aItensCNB,aHeaderCNB,cCodTR,.F.,.T.)//Carrega Itens da planilha do GCT
				
				//Realiza comparação, tratamento e consolidação dos itens 
				oAux := oModel:getModel("TFL_LOC")
				dPriVig := oAux:GetValue("TFL_DTINI")
				For nI:=1 To oAux:Length() //Lista locais de atendimento
					
					oAux:GoLine(nI)
					nPosPlan := aScan(aPlanCNA, {|x|x[1] == oAux:GetValue("TFL_PLAN")})//Identifica posição da planilha no aItensCNB
					// verifica se todos os campos utilizados na CNB foram identificados no aHeader
					If nPosPlan > 0 .AND. nPosReali > 0 .AND. nPosQtd > 0 .AND. ;
						nPosVlr > 0 .AND. nPosQtdMed > 0
						
						aAreaTFL := TFL->(GetArea())
						nRegTFL := At870LocAnt( oAux:GetValue("TFL_CODIGO") )
						TFL->( DbGoTo(nRegTFL) )
						// captura os valores totais de rh, materiais e locação, desconsiderando as cobranças fora do contrato
						At870ValOld( TFL->(Recno()), @nTotRHold, @nTotMIold, @nTotMCold, @nTotLEold )
						
						// captura os valores totais de rh, materiais e locação, desconsiderando as cobranças fora do contrato
						At870ValNew( oModel, nI, @nTotRHnew, @nTotMInew, @nTotMCnew, @nTotLEnew )
						
						// verifica se está reduzindo valor e se vai ficar inferior ao que já foi medido/apurado
						If ( nTotRHold + nTotMIold + nTotMCold + nTotLEold ) < ( nTotRHnew + nTotMInew + nTotMCnew + nTotLEnew )
							
							//Carrega Planilhas do contrato
							CNA->(DbSetOrder(1))  // CNA_FILIAL+CNA_CONTRA+CNA_REVISA+CNA_NUMERO
							If CNA->(DbSeek(xFilial("CNA")+cContrato+cRevisa+aPlanCNA[nPosPlan,1]))
							
								lRet := ( ( nTotRHnew + nTotMInew + nTotMCnew + nTotLEnew ) > ( CNA->(CNA_VLTOT - CNA_SALDO) ) )
							Else
								lRet := .F.
							EndIf
						
						EndIf
						
						If !lRet
						
							Help( ' ', 1, 'At870EftRv', , STR0059, 1, 0 )	// "O total do contrato no Gestão de Serviços não pode ser inferior ao valor já medido no Gestão de Contratos."
						
						Else
							//RH
							nPos := aScan(aItensCNB[nPosPlan], {|x| x[nPosItem] == oAux:GetValue("TFL_ITPLRH") })
							If nPos > 0
								nQtdSld := ( aItensCNB[nPosPlan][nPos][nPosQtd] - aItensCNB[nPosPlan][nPos][nPosQtdMed] )
								nVlrUni := aItensCNB[nPosPlan][nPos][nPosVlr]
								
								// Quando o saldo a medir estiver zerado, adiciona quantidade 
								If nQtdSld == 0
									
									aItensCNB[nPosPlan][nPos][nPosQtd] 		+= 1
									aItensCNB[nPosPlan][nPos][nPosQtAcr] 	:= 1
									aItensCNB[nPosPlan][nPos][nPosQtDec] 	:= 0
									nQtdSld := 1
									aItensCNB[nPosPlan][nPos][nPosReali] 	:= ( nTotRHnew - nTotRHold )
								
								ElseIf nQtdSld < 0.25
									
									aItensCNB[nPosPlan][nPos][nPosQtAcr] 	:= ( 1 - nQtdSld )
									aItensCNB[nPosPlan][nPos][nPosQtd] 		+= aItensCNB[nPosPlan][nPos][nPosQtAcr]
									aItensCNB[nPosPlan][nPos][nPosQtDec] 	:= 0
									aItensCNB[nPosPlan][nPos][nPosReali] 	:= ( nTotRHnew - nTotRHold ) + ( nQtdSld * nVlrUni )
	
									nQtdSld := 1
									
								Else
									
									aItensCNB[nPosPlan][nPos][nPosReali] := ( ( nTotRHnew - nTotRHold ) / nQtdSld ) + nVlrUni
								EndIf 
								
							EndIf
							//MI
							nPos 	:= aScan(aItensCNB[nPosPlan], {|x| x[nPosItem] == oAux:GetValue("TFL_ITPLMI") })
							If nPos > 0 
								nQtdSld := ( aItensCNB[nPosPlan][nPos][nPosQtd] - aItensCNB[nPosPlan][nPos][nPosQtdMed] )
								nVlrUni := aItensCNB[nPosPlan][nPos][nPosVlr]
								
								// Quando o saldo a medir estiver zerado, adiciona quantidade 
								If nQtdSld == 0
									
									aItensCNB[nPosPlan][nPos][nPosQtd] 		+= 1
									aItensCNB[nPosPlan][nPos][nPosQtAcr] 	:= 1
									aItensCNB[nPosPlan][nPos][nPosQtDec] 	:= 0
									nQtdSld := 1
									aItensCNB[nPosPlan][nPos][nPosReali] 	:= ( nTotMInew - nTotMIold )
								
								ElseIf nQtdSld < 0.25
									
									aItensCNB[nPosPlan][nPos][nPosQtAcr] 	:= ( 1 - nQtdSld )
									aItensCNB[nPosPlan][nPos][nPosQtd] 		+= aItensCNB[nPosPlan][nPos][nPosQtAcr]
									aItensCNB[nPosPlan][nPos][nPosQtDec] 	:= 0
									aItensCNB[nPosPlan][nPos][nPosReali] 	:= ( nTotMInew - nTotMIold ) + ( nQtdSld * nVlrUni )
	
									nQtdSld := 1
									
								Else
									
									aItensCNB[nPosPlan][nPos][nPosReali] := ( ( nTotMInew - nTotMIold ) / nQtdSld ) + nVlrUni
								EndIf
							EndIf
							//MC
							nPos 	:= aScan(aItensCNB[nPosPlan], {|x| x[nPosItem] == oAux:GetValue("TFL_ITPLMC") })
							If nPos > 0 
								nQtdSld := ( aItensCNB[nPosPlan][nPos][nPosQtd] - aItensCNB[nPosPlan][nPos][nPosQtdMed] )
								nVlrUni := aItensCNB[nPosPlan][nPos][nPosVlr]
								
								// Quando o saldo a medir estiver zerado, adiciona quantidade 
								If nQtdSld == 0
									
									aItensCNB[nPosPlan][nPos][nPosQtd] 		+= 1
									aItensCNB[nPosPlan][nPos][nPosQtAcr] 	:= 1
									aItensCNB[nPosPlan][nPos][nPosQtDec] 	:= 0
									nQtdSld := 1
									aItensCNB[nPosPlan][nPos][nPosReali] 	:= ( nTotMCnew - nTotMCold )
								
								ElseIf nQtdSld < 0.25
									
									aItensCNB[nPosPlan][nPos][nPosQtAcr] 	:= ( 1 - nQtdSld )
									aItensCNB[nPosPlan][nPos][nPosQtd] 		+= aItensCNB[nPosPlan][nPos][nPosQtAcr]
									aItensCNB[nPosPlan][nPos][nPosQtDec] 	:= 0
									aItensCNB[nPosPlan][nPos][nPosReali] 	:= ( nTotMCnew - nTotMCold ) + ( nQtdSld * nVlrUni )
	
									nQtdSld := 1
									
								Else
									
									aItensCNB[nPosPlan][nPos][nPosReali] := ( ( nTotMCnew - nTotMCold ) / nQtdSld ) + nVlrUni
								EndIf
							EndIf
							//LE
							nPos 	:= aScan(aItensCNB[nPosPlan], {|x| x[nPosItem] == oAux:GetValue("TFL_ITPLLE") })
							If nPos > 0 
								nQtdSld := ( aItensCNB[nPosPlan][nPos][nPosQtd] - aItensCNB[nPosPlan][nPos][nPosQtdMed] )
								nVlrUni := aItensCNB[nPosPlan][nPos][nPosVlr]
								
								// Quando o saldo a medir estiver zerado, adiciona quantidade 
								If nQtdSld == 0
									
									aItensCNB[nPosPlan][nPos][nPosQtd] 		+= 1
									aItensCNB[nPosPlan][nPos][nPosQtAcr] 	:= 1
									aItensCNB[nPosPlan][nPos][nPosQtDec] 	:= 0
									nQtdSld := 1
									aItensCNB[nPosPlan][nPos][nPosReali] 	:= ( nTotLEnew - nTotLEold )
								
								ElseIf nQtdSld < 0.25
									
									aItensCNB[nPosPlan][nPos][nPosQtAcr] 	:= ( 1 - nQtdSld )
									aItensCNB[nPosPlan][nPos][nPosQtd] 		+= aItensCNB[nPosPlan][nPos][nPosQtAcr]
									aItensCNB[nPosPlan][nPos][nPosQtDec] 	:= 0
									aItensCNB[nPosPlan][nPos][nPosReali] 	:= ( nTotLEnew - nTotLEold ) + ( nQtdSld * nVlrUni )
	
									nQtdSld := 1
									
								Else
									
									aItensCNB[nPosPlan][nPos][nPosReali] := ( ( nTotLEnew - nTotLEold ) / nQtdSld ) + nVlrUni
								EndIf
							
							EndIf 
						
						EndIf // fim da estrutura que verifica o saldo restante na planilha
						
						RestArea(aAreaTFL)
					EndIf					
					
					If dPriVig > oAux:GetValue("TFL_DTINI")
						dPriVig := oAux:GetValue("TFL_DTINI")
					EndIf
					
					If dUltVig < oAux:GetValue("TFL_DTFIM")
						dUltVig := oAux:GetValue("TFL_DTFIM")
					EndIf
					
				Next nI
				
				// captura novo valor da revisão
				cRevisaAtual  := Soma1(cRevisa)
				nDiasVig := (dUltVig-dPriVig)+1
				
				// variáveis private para uso interno na função CN140VlP9 
				Private nVgAdit := nDiasVig
				Private lFisico := .F.
				Private lMedeve := (Posicione("CN1",1,xFilial("CN1")+CN9->CN9_TPCTO,"CN1_MEDEVE") == "1")
				Private cTpRev := Posicione("CN0",1,xFilial("CN0")+cCodTr,"CN0_TIPO")
				
				// passa na rotina de validação do wizard do GCT
				lRet := lRet .And. CN140VlP9(cContrato,cRevisa,cRevisaAtual,cCodTr,/*aAditPlan*/,aPlanCNA,aHeaderCNB,aItensCNB,/*aAditQtd*/,dUltVig)
				
				//Gera Revisão no GCT
				lRet := lRet .And. CN140GerRev( cContrato,cRevisa,cCodTr,cJust,/*cCodPr*/,/*dDtRein*/,/*dDtReaj*/,/*cClaus*/,;
												aItensCNB,aPlanCNA,/*aParcelas*/,/*aCron*/,dUltVig/*dFContra*/,aHeaderCNB,/*aHeadParc*/,/*aColsParc*/,;
												/*aItensCtb*/,/*nValor*/,/*lAltVlr*/, nDiasVig /*nVgAdit*/,/*aReman*/,/*cFornec*/,/*cLoja*/)
				
			Else
				Help( ' ', 1, 'At870EftRv', , STR0021, 1, 0 )	//"Planilha do contrato não encontrada ou problemas ao carregar o Orçamento de Serviços."
			EndIf
		Else
			Help( ' ', 1, 'At870EftRv', , STR0022, 1, 0 )	//"Efetivação de revisão permitida somente para orçamento de serviços com status 'Em Revisão'."
		EndIf		
				
	Else
		Help( ' ', 1, 'At870EftRv', , STR0018, 1, 0 )	//"Orçamento de Serviços não encontrado"
	EndIf		

	TFJ->(RestArea(aAreaTFJ))
Return lRet

/*/{Protheus.doc} At870Aprov
	
@author rogerio.souza
@since 31/10/2013
@version 11.9
		
@param cContra, character Numero do contrato
@param cRevisa, character Revisão do contrato aprovado


@description
Realiza processo de aprovação da revisão do contrato, realizando atualizações de referencias e revisões no Gestão de Serviços

/*/
Function At870Aprov(cContra, cRevisa)
Local cAliasQry := GetNextAlias()	
Local cStatus := DEF_TFJ_EMREVISAO//Status em revisão
Local cCodTFJ := ""
Local cFilTFJ := ""	
Local cOldRevis := ""//Revisão anterior
Local aItens := {}
Local cCodTfjAnt := ""
Local aArea := GetArea()
Local aAreaTFJ := {}
Local aAreaTFI := {}
Local aAreaTFL := {}
Local aAreaTFF := {}

	if(AliasInDic("TFJ") .AND. AliasInDic("TFI") .AND. AliasInDic("TFL") .AND. AliasInDic("TFF"))
		aAreaTFJ := TFJ->(GetArea())
		aAreaTFI := TFI->(GetArea())
		aAreaTFL := TFL->(GetArea())
		aAreaTFF := TFF->(GetArea())
				
		//Recupera TFJ com status em revisão referente ao contrato que está sendo aprovado
		BeginSQL Alias cAliasQry       
			SELECT  TFJ_FILIAL, TFJ_CODIGO, TFJ_CONREV 
			FROM %Table:TFJ% TFJ		
		WHERE 
			TFJ.TFJ_FILIAL = %xFilial:TFJ% AND
			TFJ.TFJ_CONTRT = %Exp:cContra% AND
			TFJ.TFJ_STATUS = %Exp:cStatus% AND 		
			TFJ.%notDel%	
		EndSql
		
		If  (cAliasQry)->(!EOF())
			cFilTFJ := (cAliasQry)->TFJ_FILIAL
			cCodTFJ := (cAliasQry)->TFJ_CODIGO
			cOldRevis := (cAliasQry)->TFJ_CONREV
		EndIf
		
		(cAliasQry)->(DbCloseArea())
		
		
		BEGIN TRANSACTION
			
			//Atualiza status da TFJ para revisado.
			TFJ->(DbSetOrder(5))//TFJ_FILIAL+TFJ_CONTRT+TFJ_CONREV
			TFJ->(DbSeek(cFilTFJ+cContra+cOldRevis))
			While TFJ->(!EOF()) .AND. TFJ->TFJ_CONTRT == cContra .AND. TFJ->TFJ_CONREV == cOldRevis
				If TFJ->TFJ_STATUS != DEF_TFJ_EMREVISAO
					
					//Armazena condigo anterior da TFJ
					If TFJ->TFJ_STATUS == DEF_TFJ_ATIVO
						cCodTfjAnt := TFJ->TFJ_CODIGO
					EndIf
					
					TFJ->(RecLock("TFJ", .F.))
					TFJ->TFJ_STATUS := DEF_TFJ_REVISADO
					MsUnlock()
				EndIf
				TFJ->(DbSkip())
			End
				
			//Atualiza status e revisão do orçamento que será considerado como ativo
			TFJ->(DbSetOrder(1))//TFJ_FILIAL+TFJ_CODIGO
			If TFJ->(DbSeek(cFilTFJ+cCodTFJ))
				TFJ->(RecLock("TFJ", .F.))
				TFJ->TFJ_CONREV := cRevisa
				TFJ->TFJ_STATUS := DEF_TFJ_ATIVO 
				MsUnlock()
			EndIf
				
			//Atualiza informações da TFL e TFI
			TFL->(DbSetOrder(2))//TFL_FILIAL+TFJ_CODPAI
			TFI->(DbSetOrder(3))//TFI_FILIAL+TFI_CODPAI
			TFF->(DbSetOrder(3))//TFF_FILIAL+TFF_CODPAI
			TFL->(DbSeek(xFilial("TFL")+cCodTFJ))
			While TFL->(!EOF()) .AND. TFL->TFL_FILIAL == cFilTFJ .AND. TFL->TFL_CODPAI == cCodTFJ
				
				//Recupera itens das planilhas que foram criados devido ao realinhamento
				aItens := atuItPL(cContra, cOldRevis, cRevisa, TFL->TFL_PLAN, {TFL->TFL_ITPLRH, TFL->TFL_ITPLMI, TFL->TFL_ITPLMC, TFL->TFL_ITPLLE })
				
				TFL->(RecLock("TFL", .F.))
				TFL->TFL_CONTRT := cContra
				TFL->TFL_CONREV := cRevisa								
				TFL->TFL_ITPLRH := aItens[1]
				TFL->TFL_ITPLMI := aItens[2]
				TFL->TFL_ITPLMC := aItens[3]
				TFL->TFL_ITPLLE := aItens[4]			
				MsUnlock()	
				
				//Atualiza TFF
				If TFF->(DbSeek(xFilial("TFF")+TFL->TFL_CODIGO))			
					While ( TFF->(!EOF()) .AND. TFF->TFF_FILIAL == xFilial("TFF") .AND. TFF->TFF_CODPAI == TFL->TFL_CODIGO)			
						TFF->(RecLock("TFF"), .F.)				
						TFF->TFF_CONTRT := cContra
						TFF->TFF_CONREV := cRevisa
						MsUnlock()
						TFF->(DbSkip())
					End			
				EndIf
				
				//Atualiza TFI
				If TFI->(DbSeek(xFilial("TFI")+TFL->TFL_CODIGO))
					
					While ( TFI->(!EOF()) .AND. TFI->TFI_FILIAL == xFilial("TFI") .AND. TFI->TFI_CODPAI == TFL->TFL_CODIGO)					
						TFI->(RecLock("TFI"), .F.)
						If Empty(TFI->TFI_CONTRT)
							TFI->TFI_SEPARA := "2"
						EndIf
						TFI->TFI_CONTRT := cContra
						TFI->TFI_CONREV := cRevisa
						MsUnlock()
						TFI->(DbSkip())
					End
					
				EndIf					
						
				TFL->(DbSkip())
			End 
			
			CopyApont(cCodTfjAnt, cCodTFJ)//realiza cópia dos dados de apontamento para a revisão atual.
			
			CopyABQ(cCodTFJ)//realiza cópia dos dados de configuração de alocação para a revisão atual.
			
			At870AtAlo(cCodTfjAnt)//Atualiza agenda do tecnico para nova configuração de alocação
			
			AtuLocEqui(cCodTFJAnt, cCodTFJ)//Atualiza referencias da locação de equipamentos
			
			If l11Inov
				At870AtGES(cCodTFJAnt, cCodTFJ) // Atualiza as escalas quando há gestão de escalas no item
			EndIf		
		END TRANSACTION
			
		RestArea(aAreaTFJ)
		RestArea(aAreaTFI)
		RestArea(aAreaTFL)
		RestArea(aAreaTFF)
		RestArea(aArea)
	endIf

Return

/*/{Protheus.doc} atuLocEqui
	
@author rogerio.souza
@since 31/10/2013
@version 11.9
		
@param cCodTFJ, character, Codigo do orçamento de serviços
@param cCodTFJNew, character, Codigo do orçamento de serviços da revisão anterior

@description
Atualiza referencias da locação de equipamentos.
Atualização das referencias entre TFI e TEW (TEW_ORCSER, TEW_CODEQU) para considerar os novos itens.

/*/
Static Function atuLocEqui(cCodTFJ, cCodTFJNew)
Local cAliasQry := GetNextAlias()
Local cMsgErr := ""
Local lRet := .T.
Local aArea := GetArea()
Local aAreaTEW := TEW->(GetArea())
Local aAreaTFJ := TFJ->(GetArea())

//Atualiza movimentações
BeginSQL Alias cAliasQry       
	SELECT  TEW.TEW_FILIAL, TEW.TEW_CODMV, TFI.TFI_CODSUB
		FROM %Table:TEW% TEW
		
		INNER JOIN %Table:TFI% TFI ON
			TEW.TEW_FILIAL = TFI.TFI_FILIAL AND
			TEW.TEW_CODEQU = TFI.TFI_COD AND
			TFI.%notDel%
			
		INNER JOIN %Table:TFL% TFL ON
			TFI.TFI_FILIAL = TFI.TFI_FILIAL AND
			TFI.TFI_CODPAI = TFL.TFL_CODIGO AND
			TFL.TFL_CODPAI = %Exp:cCodTFJ% AND 
			TFL.%notDel%				
	WHERE 
		TEW.TEW_FILIAL = %xFilial:TEW% AND		
		TFL.TFL_CODPAI = %Exp:cCodTFJ% AND			 	
		TEW.%notDel%	
EndSql

DbSelectArea("TEW")
TEW->(DbSetOrder(1))// TEW_FILIAL+TEW_CODMV
While (cAliasQry)->(!EOF())	
	If TEW->(DbSeek((cAliasQry)->TEW_FILIAL+(cAliasQry)->TEW_CODMV))
		TEW->(RecLock("TEW", .F.))
		TEW->TEW_CODEQU := (cAliasQry)->TFI_CODSUB
		TEW->TEW_ORCSER := cCodTFJNew
		MsUnlock()	
	EndIf	
	
	(cAliasQry)->(DbSkip())
End
(cAliasQry)->(DbCloseArea())

//Gera movimentação da locação de atendimento
DbSelectArea('TFJ')
TFJ->( DbSetOrder( 1 ) ) //TFJ_FILIAL+TFJ_CODIGO
If TFJ->( DbSeek( xFilial('TFJ')+cCodTFJNew ) )
	If TFJ->TFJ_ITEMLE != Space(TamSx3("TFJ_ITEMLE")[1])
		MsgRun ( STR0028, STR0004, {|| lRet := At800Start( @cMsgErr, TFJ->TFJ_CODIGO ) } ) // 'Gerando movimentos para locação de equipamentos' ### "Aguarde..."
	EndIf	
EndIf	

If !lRet
	Help(,,'AT870LOCEQUIP',, cMsgErr,1,0)
EndIf

RestArea(aAreaTFJ)
RestArea(aAreaTEW)
RestArea(aArea)

Return

/*/{Protheus.doc} copyABQ
	
@author rogerio.souza
@since 31/10/2013
@version 11.9
		
@param cCodTFJ, character, Codigo do orçamento de serviços)

@description
Gera registros de configuração de alocação para a nova revisão do orçamento de serviços

/*/
Static Function copyABQ(cCodTFJ)
Local cAliasQry := GetNextAlias()
Local aItemRh := {}
Local aArea := GetArea()
Local aAreaTFF := TFF->(GetArea())
Local lSeqTrn := (TFF->(FieldPos("TFF_SEQTRN"))>0)
Local lFilTFF := FindFunction("ExistFilTFF") .And. ExistFilTFF()

//Recupera locais de atendimento
BeginSQL Alias cAliasQry       
	SELECT  TFL_CONTRT, TFL_LOCAL, TFL_CODIGO
	FROM %Table:TFL% TFL		
WHERE 
	TFL.TFL_FILIAL = %xFilial:TFL% AND
	TFL.TFL_CODPAI = %Exp:cCodTFJ% AND	 	
	TFL.%notDel%	
EndSql

TFF->(DbSetOrder(3))//TFF_FILIAL+TFF_CODPAI

While (cAliasQry)->(!EOF())
	
	aItemRH := {}	
	TFF->(DbSeek(xFilial("TFF")+(cAliasQry)->TFL_CODIGO))
	While TFF->(!EOF()) .AND. TFF->TFF_FILIAL == xFilial("TFF") .AND. TFF->TFF_CODPAI ==  (cAliasQry)->TFL_CODIGO
		
		IF !lFilTFF
			Aadd(aItemRH,{;
						TFF->TFF_PRODUT	,;
						TFF->TFF_CARGO	,;
						TFF->TFF_FUNCAO	,;
						TFF->TFF_PERINI	,;
						TFF->TFF_PERFIM	,;
						TFF->TFF_TURNO	,;
						TFF->TFF_QTDVEN	,;
						TFF->TFF_COD		,;
						If( lSeqTrn, TFF->TFF_SEQTRN, "" ),;
						.T. } )
		ELSE
			Aadd(aItemRH,{;
						TFF->TFF_PRODUT	,;
						TFF->TFF_CARGO	,;
						TFF->TFF_FUNCAO	,;
						TFF->TFF_PERINI	,;
						TFF->TFF_PERFIM	,;
						TFF->TFF_TURNO	,;
						TFF->TFF_QTDVEN	,;
						TFF->TFF_COD		,;
						If( lSeqTrn, TFF->TFF_SEQTRN, "" ),;
						.T.,;
						TFF->TFF_FILIAL } )		
		ENDIF
						
		TFF->(DbSkip())
	End
	
	At850CnfAlc((cAliasQry)->TFL_CONTRT,(cAliasQry)->TFL_LOCAL,aItemRH)//Gera ABQ
	
	(cAliasQry)->(DbSkip())
End

(cAliasQry)->(DbCloseArea())

RestArea(aAreaTFF)
RestArea(aArea)

Return


Function At870AtAlo(cTFJOrig)

Local cAliasABQ := GetNextAlias()
Local cAliasABB := GetNextAlias()
Local aInfo := {}
Local aAux := {}
Local cIn := ""
Local nPos := 0
Local nI := 0
Local aArea := GetArea()
Local aAreaABB := ABB->(GetArea())
Local aAreaABQ := ABQ->(GetArea())
Local lFilTFF  := FindFunction("ExistFilTFF") .And. ExistFilTFF()

IF !lFilTFF

	BeginSql Alias cAliasABQ
		SELECT 
	        TFF.TFF_COD, 
	        TFF.TFF_CODSUB, 
	        ABQ.ABQ_CONTRT, 
	        ABQ.ABQ_ITEM, 
	        ABQ.ABQ_ORIGEM,
	        ABQ.ABQ_TOTAL,
	        ABQ.ABQ_SALDO,
			ABQ2.ABQ_CONTRT CONTRTSUB, 
			ABQ2.ABQ_ITEM ITEMSUB, 
			ABQ2.ABQ_ORIGEM ORIGEMSUB
			
		FROM %table:ABQ% ABQ
		
		INNER JOIN %table:TFF% TFF ON
			TFF.TFF_FILIAL = %xFilial:TFF% AND
			TFF.TFF_COD = ABQ.ABQ_CODTFF AND
			TFF.%notdel%
		
		INNER JOIN %table:TFL% TFL ON
			TFL.TFL_FILIAL = %xFilial:TFL% AND
			TFL.TFL_CODPAI = %Exp:cTFJOrig% AND
			TFL.TFL_CODIGO = TFF.TFF_CODPAI	AND	
			TFL.%notdel%
			
		INNER JOIN %table:ABQ% ABQ2 ON
			ABQ2.ABQ_FILIAL = %xFilial:ABQ% AND
			ABQ2.ABQ_CODTFF = TFF.TFF_CODSUB AND
			ABQ2.%notdel%
			
		WHERE 
			ABQ.ABQ_FILIAL = %xFilial:ABQ% AND
			TFL.TFL_CODPAI = %Exp:cTFJOrig% AND
			ABQ.%notdel%
	EndSql
ELSE
	BeginSql Alias cAliasABQ
		SELECT 
	        TFF.TFF_COD, 
	        TFF.TFF_CODSUB, 
	        ABQ.ABQ_CONTRT, 
	        ABQ.ABQ_ITEM, 
	        ABQ.ABQ_ORIGEM,
	        ABQ.ABQ_TOTAL,
	        ABQ.ABQ_SALDO,
			ABQ2.ABQ_CONTRT CONTRTSUB, 
			ABQ2.ABQ_ITEM ITEMSUB, 
			ABQ2.ABQ_ORIGEM ORIGEMSUB
			
		FROM %table:ABQ% ABQ
		
		INNER JOIN %table:TFF% TFF ON
			TFF.TFF_FILIAL = %xFilial:TFF% AND
			TFF.TFF_FILIAL = ABQ.ABQ_FILTFF AND
			TFF.TFF_COD = ABQ.ABQ_CODTFF AND
			TFF.%notdel%
		
		INNER JOIN %table:TFL% TFL ON
			TFL.TFL_FILIAL = %xFilial:TFL% AND
			TFL.TFL_CODPAI = %Exp:cTFJOrig% AND
			TFL.TFL_CODIGO = TFF.TFF_CODPAI	AND	
			TFL.%notdel%
			
		INNER JOIN %table:ABQ% ABQ2 ON
			ABQ2.ABQ_FILIAL = %xFilial:ABQ% AND
			ABQ2.ABQ_CODTFF = TFF.TFF_CODSUB AND
			ABQ2.%notdel%
			
		WHERE 
			ABQ.ABQ_FILIAL = %xFilial:ABQ% AND
			TFL.TFL_CODPAI = %Exp:cTFJOrig% AND
			ABQ.%notdel%
	EndSql
ENDIF

//Busca relação entre configuração anterior e atual
While (cAliasABQ)->(!EOF())

	aAux := Array(3)		
	aAux[1] := (cAliasABQ)->ABQ_CONTRT+(cAliasABQ)->ABQ_ITEM+(cAliasABQ)->ABQ_ORIGEM
	aAux[2] := (cAliasABQ)->CONTRTSUB+(cAliasABQ)->ITEMSUB+(cAliasABQ)->ORIGEMSUB
	aAux[3] := (cAliasABQ)->ABQ_TOTAL -(cAliasABQ)->ABQ_SALDO//consumido da configuração original
	
	aAdd(aInfo, aAux)
	cIn += (cAliasABQ)->ABQ_CONTRT+(cAliasABQ)->ABQ_ITEM+(cAliasABQ)->ABQ_ORIGEM+","
		
	(cAliasABQ)->(DbSkip())
End

(cAliasABQ)->(DbCloseArea())

If !Empty(cIn)	
	cIn := SubStr(cIn, 1, Len(cIn)-1)//Retira ultimo caracter
	cIn := StrTran(cIn, ',', "','")//substitui virgula considerando aspas da instrução IN do SQL
	
	BeginSql Alias cAliasABB
		SELECT 
	        ABB_CODIGO, ABB_IDCFAL	
		FROM %table:ABB% ABB
			
		WHERE 
			ABB.ABB_FILIAL = %xFilial:ABB% AND
			ABB.ABB_IDCFAL IN (%Exp:cIn%)		AND	
			ABB.%notdel%
	EndSql
	
	//Realiza atuação da agenda do atendente
	While (cAliasABB)->(!EOF())
		nPos := aScan(aInfo, {|x| x[1] == (cAliasABB)->ABB_IDCFAL })//encontra registro substituido
		If nPos > 0
			
			//Atualiza ABB
			ABB->(DbSetOrder(8))//ABB_FILIAL+ABB_CODIGO
			If ABB->(DbSeek(xFilial("ABB")+(cAliasABB)->ABB_CODIGO))				
				RecLock("ABB", .F.)
				ABB->ABB_IDCFAL :=  aInfo[nPos][2]//Atualiza IDCFAL
				MsUnlock()				
			EndIf		
		EndIf	
		
		(cAliasABB)->(DbSkip())	
	End
	
	(cAliasABB)->(DbCloseArea())
EndIf


//Atualiza saldo da configuração de alocação
For nI:=1 To Len(aInfo)
	//Atualiza Saldo
	ABQ->(DbSetOrder(1))//ABQ_FILIAL + ABQ_CONTRT + ABQ_ITEM + ABQ_ORIGEM
	If ABQ->(DbSeek(xFilial("ABQ")+aInfo[nI][2]))
		RecLock("ABQ", .F.)
		ABQ->ABQ_SALDO := ABQ->ABQ_TOTAL - aInfo[nI][3]//Desconta o que já foi consumido na configuração anterior
		MsUnlock()
	EndIf
Next nI

RestArea(aAreaABQ)
RestArea(aAreaABB)
RestArea(aArea)		

Return

/*/{Protheus.doc} copyApont
	
@author rogerio.souza
@since 31/10/2013
@version 11.9
		
@param @param cCodTFJFrom, character, Codigo do orçamento de serviços

@description
Realiza a copia dos apontamento de materiais realizados no orçamento de serviços para a nova revisão com base nos campos TFL_CODSUB

/*/
Static Function copyApont(cCodTFJFrom)
	
	Local oModel := Nil
	Local oModelTo := NIl	
	Local nI := 0
	Local nLin := 0
	Local oAuxTo := Nil
	Local oAuxFrom := Nil		
	Local cAliasQry := GetNextAlias()	
	Local aArea := GetArea()
	Local aAreaTFL := TFL->(GetArea())
	
	BeginSQL Alias cAliasQry       
		SELECT  TFL_CODIGO, TFL_CODSUB
		FROM %Table:TFL% TFL		
	WHERE 
		TFL.TFL_FILIAL = %xFilial:TFL% AND
		TFL.TFL_CODPAI = %Exp:cCodTFJFrom% AND		
		TFL.%notDel%	
	EndSql

	While (cAliasQry)->(!EOF())
	
		TFL->(DbSetOrder(1))//TFL_FILIAL+TFL_CODIGO
		If TFL->(DbSeek(xFilial("TFL")+(cAliasQry)->TFL_CODIGO))
			oModel := FwLoadModel("TECA890")	
			oModel:SetOperation(MODEL_OPERATION_VIEW)	
			oModel:Activate()					
		EndIf
		
		TFL->(DbSetOrder(1))
		If TFL->(DbSeek(xFilial("TFL")+(cAliasQry)->TFL_CODSUB))//Posiciona no TFL substituto
			oModelTo := FwLoadModel("TECA890")
			oModelTo:SetOperation(MODEL_OPERATION_UPDATE)
			oModelTo:Activate()
			
			oAuxFrom := oModel:GetModel("TFTGRID")
			oAuxTo := oModelTo:GetModel("TFTGRID")			
			
			nLin := oAuxFrom:Length()			
			For nI:=1 To nLin
				If nI > oAuxTo:Length()
					oAuxTo:AddLine()
				EndIf
				oAuxTo:GoLine( nI )
				oAuxFrom:GoLine( nI )
				
				oModelTo:SetValue("TFTGRID","TFT_CODTFH",  getTFHSubs(oAuxFrom:GetValue("TFT_CODTFH")) )//seta o codigo novo da TFH
				lRet := AtCpyData( oAuxFrom, @oAuxTo, {"TFL_CODIGO", "TFT_CODIGO", "TFT_CODTFH", "TFT_SIT"} )//realiza copia da linha do model
							
			Next nI			
			
			oAuxFrom := oModel:GetModel("TFSGRID")
			oAuxTo := oModelTo:GetModel("TFSGRID")			
			
			nLin := oAuxFrom:Length()			
			For nI:=1 To nLin
				If nI > oAuxTo:Length()
					oAuxTo:AddLine()
				EndIf
				oAuxTo:GoLine( nI )
				oAuxFrom:GoLine( nI )
				
				oModelTo:SetValue("TFSGRID","TFS_CODTFG",  getTFGSubs(oAuxFrom:GetValue("TFS_CODTFG")) )
				lRet := AtCpyData( oAuxFrom, @oAuxTo, {"TFL_CODIGO", "TFS_CODIGO", "TFS_CODTFG", "TFS_SIT"} )//realiza copia da linha do model
							
			Next nI	
			
			If oModelTo:VldData()		 	 			 
	 			oModelTo:CommitData()	 			
//	 		Else
//	 			varInfo("",oModelTo:GetErrorMessage())  		
			EndIf							
		EndIf		
		
		(cAliasQry)->(DbSkip())
	End

	(cAliasQry)->(DbCloseArea())
	
	RestArea(aAreaTFL)
	RestArea(aArea)	
Return

/*/{Protheus.doc} getTFHSubs
	
@author rogerio.souza
@since 31/10/2013
@version 11.9
		
@param cCodTFH, character, Codigo TFH 

@return cRet, codigo do registro substituto (TFH_CODSUB))

@description
Recupera TFH_CODSUB

/*/
Static Function getTFHSubs(cCodTFH)
	Local aArea := TFH->(GetArea())
	Local cRet := ""
	
	TFH->(DbSetOrder(1))//TFH_FILIAL+TFH_CODIGO
	If TFH->(DbSeek(xFilial("TFH")+cCodTFH))
		cRet := TFH->TFH_CODSUB
	EndIf
	
	TFH->(RestArea(aArea))

Return cRet

/*/{Protheus.doc} getTFGSubs
	
@author rogerio.souza
@since 31/10/2013
@version 11.9
		
@param cCodTFG, character, Codigo TFG 

@return cRet, codigo do registro substituto (TFG_CODSUB))

@description
Recupera TFG_CODSUB

/*/
Static Function getTFGSubs(cCodTFG)
	Local aArea := TFG->(GetArea())
	Local cRet := ""
	
	TFG->(DbSetOrder(1))//TFG_FILIAL+TFG_CODIGO
	If TFG->(DbSeek(xFilial("TFG")+cCodTFG))
		cRet := TFG->TFG_CODSUB
	EndIf
	
	TFG->(RestArea(aArea))

Return cRet

/*/{Protheus.doc} atuItPL
	
@author rogerio.souza
@since 31/10/2013
@version 1.0
		
@param cContra, character, Numero do contrato
@param cOldRevisa, character, Codigo da revisão anterior
@param cNewRevisa, character, Codigo da nova revisão
@param cPlan, character, Codigo da planilha
@param aItens, array, Relação de itens da planilha que serão verificados os seus substitutos

@return aRet, Estrutura com codigos dos itens substituidos baseados no parametro aItens

@description
Recupera relação de itens da planilha que foram criados devido a nova revisão de realinhamento do contrato

/*/
Static Function atuItPL(cContra, cOldRevisa, cNewRevisa, cPlan, aItens)

	Local aRet := {}//Array com substitutos do aitens
	Local aArea := CNB->(GetArea())
	Local nQtdNewItem := 0//itens novos
	Local nTotIt := 0//Total de itens
	Local cItem := ""
	Local aAntXNovos := {}//relação item Anterior vs Novo
	Local nI := 1
	Local nPos := 0	
		
	//Verifica quantidade de itens da planilha que serão criados para a proxima revisão
	CNB->(DbSetOrder(1))//CNB_FILIAL+CNB_CONTRA+CNB_REVISA+CNB_NUMERO+CNB_ITEM
	CNB->(DbSeek(xFilial("CNB")+cContra+cOldRevisa+cPlan))
	While CNB->(!EOF()) .AND. cContra == CNB->CNB_CONTRA .AND. cOldRevisa == CNB->CNB_REVISA .AND. cPlan == CNB->CNB_NUMERO 
		If CNB->CNB_QTDMED > 0 .AND. CNB->CNB_SLDMED > 0
			aAdd(aAntXNovos, {CNB->CNB_ITEM, ""})//cria estrutura para identificar item novo
			nQtdNewItem++
		EndIf
		
		nTotIt++	
		CNB->(DbSkip())	
	End
	
	cItem := StrZero(nTotIt+1, TamSx3("CNB_ITEM")[1])
	
	CNB->(DbSeek(xFilial("CNB")+cContra+cNewRevisa+cPlan+cItem))
	While CNB->(!EOF()) .AND. cContra == CNB->CNB_CONTRA .AND. cNewRevisa == CNB->CNB_REVISA .AND. cPlan == CNB->CNB_NUMERO 
		If Len(aAntXNovos) >= nI
			aAntXNovos[nI][2] := CNB->CNB_ITEM
			nI++
		EndIf
		CNB->(DbSkip())	
	End
	
	aRet := aClone(aItens)
	
	For nI:=1 To Len(aAntXNovos)
		nPos:=aScan(aRet, {|x| x == aAntXNovos[nI][1]})
		If nPos > 0
			aRet[nPos] := aAntXNovos[nI][2] // sobrescreve item antigo pelo item novo de acordo com itens passados por parametro
		EndIf		
	Next		
	
	CNB->(RestArea(aArea))
Return aRet


/*/{Protheus.doc} GetStrPlan
	
@author rogerio.souza
@since 31/10/2013
@version 11.9
		
@param cContrato, character (Numero do contrato)
@param cRevisa, character (Numero da revisão)

@return aPlan, planilhas do contrato

@description
Recupera planilhas do contrato

/*/
Static Function GetStrPlan(cContrato, cRevisa)
	Local aPlan := {}
	Local aAreaCNA := CNA->(GetArea())
	
	//Carrega Planilhas do contrato
	CNA->(DbSetOrder(1))
	CNA->(DbSeek(xFilial("CNA")+cContrato+cRevisa))//CNA_FILIAL+CNA_CONTRA+CNA_REVISA	
	While CNA->(!EOF()) .AND.  CNA->CNA_FILIAL == xFilial("CNA") .AND. CNA->CNA_CONTRA==cContrato .AND. CNA->CNA_REVISA==cRevisa
		aAdd(aPlan,{CNA->CNA_NUMERO,CNA->CNA_VLTOT,CNA->CNA_VLTOT,CNA->CNA_CRONOG,If(FindFunction("CNAGWLoad"),CNAGWLoad(4,CNA->CNA_CONTRA,CNA->CNA_NUMERO),{})})     
		CNA->(DbSkip())
	EndDo
	
	CNA->(RestArea(aAreaCNA))	
		
Return aPlan


/*/{Protheus.doc} GetHderCNB
	
@author rogerio.souza
@since 31/10/2013
@version 11.9
		
@return aHeaderIt, aHeader da CNB

@description
Recupera aHEader do item da planilha (CNB)

/*/

Static Function GetHderCNB()

Local aCpoNH    := {"CNB_NUMERO","CNB_REVISA","CNB_OBS","CNB_DTANIV","CNB_CONORC","CNB_CONTRA","CNB_DTCAD","CNB_DTPREV","CNB_SLDMED","CNB_PERC","CNB_RATEIO","CNB_TIPO","CNB_ITSOMA","CNB_VLRGL","CNB_PERCAL","CNB_FILHO","CNB_NUMSC","CNB_ITEMSC","CNB_QTDSOL","CNB_VLTOTR","CNB_QTREAD","CNB_VLREAD","CNB_VLRDGL"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicao dos campos das planilhas                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local nPosOVDes := 0
Local nPosDesc := 0
Local nPosVDes := 0
Local aHeaderIt := {}

//carrega aItens com base no aHeaderIT
dbSelectArea("SX3")
dbSetOrder(1)
If dbSeek("CNB", .F.)
	Do While !Eof() .And. SX3->X3_ARQUIVO=="CNB"
		If ( X3USO(SX3->X3_USADO)) .And. (aScan(aCpoNH,{|x| x == Alltrim(SX3->X3_CAMPO)}) = 0) .And. cNivel >= SX3->X3_NIVEL
			aAdd(aHeaderIt,{AllTrim(X3Titulo()),;
			AllTrim(SX3->X3_CAMPO),;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID,;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_F3,;
			SX3->X3_CONTEXT})
			
			// cria lista com o campos para validar obrigatoriedade 
			// dentro da função CN140VlP9 
			Aadd(aHeaderOb,{AllTrim(X3Titulo()),;
			AllTrim(SX3->X3_CAMPO),;
			SX3->X3_OBRIGAT})
		EndIf
				
		dbSkip()
	EndDo
EndIf            

nPosDesc := aScan(aHeaderIt,{|x| x[2] == "CNB_DESC"})
nPosVDes := aScan(aHeaderIt,{|x| x[2] == "CNB_VLDESC"})
nPosODes := aScan(aHeaderIt,{|x| x[2] == "CNB_DESC"})
nPosOVDe := aScan(aHeaderIt,{|x| x[2] == "CNB_VLDESC"})
 
//Altera nome da coluna do valor de desconto para impedir execucao de gatilho do cadastro de planilhas
aHeaderIt[nPosOVDe][2] := DEF_VLDECNA

//Altera nome da coluna de desconto para impedir execucao de gatilho do cadastro de planilhas
aHeaderIt[nPosODes][2] := DEF_DESCNA

//Inclui novo campo para calculo de desconto 
If FindFunction("cn200MultT")
	aAdd(aHeaderIt,{STR0025,DEF_NDESC,aHeaderIt[nPosDesc][3],;//"Novo Desconto %"
							aHeaderIt[nPosDesc][4],aHeaderIt[nPosDesc][5],"CN140VldDesc().And.cn200MultT()",aHeaderIt[nPosDesc][7],;
							aHeaderIt[nPosDesc][8],aHeaderIt[nPosDesc][9],aHeaderIt[nPosDesc][10],""})    
Else
	aAdd(aHeaderIt,{STR0025,DEF_NDESC,aHeaderIt[nPosDesc][3],;//"Novo Desconto %"
							aHeaderIt[nPosDesc][4],aHeaderIt[nPosDesc][5],"CN140VldDesc()",aHeaderIt[nPosDesc][7],;
							aHeaderIt[nPosDesc][8],aHeaderIt[nPosDesc][9],aHeaderIt[nPosDesc][10],""})    
EndIf
						
//Inclui novo campo para valor de desconto
aAdd(aHeaderIt,{STR0026,DEF_NVLDESC,aHeaderIt[nPosVDes][3],;//"Novo Valor Desconto"
						aHeaderIt[nPosVDes][4],aHeaderIt[nPosVDes][5],"",aHeaderIt[nPosVDes][7],;
						aHeaderIt[nPosVDes][8],aHeaderIt[nPosVDes][9],aHeaderIt[nPosVDes][10],""})
						    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona os campos de Alias e Recno ao aHeader para WalkThru.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ADHeadRec("CNB",aHeaderIt)

Return aHeaderIt


/*/{Protheus.doc} ExistRev
	
@author rogerio.souza
@since 31/10/2013
@version 11.9
		
@param cCodTFJ, character, (Codigo do orçamento de serviços)

@return lRet

@description
verifica se já existe revisão em aberto para a proposta

/*/
Static Function ExistRev(cCodTFJ)
	Local lRet := .F.
	Local aArea := TFJ->(GetArea("TFJ"))
	Local cChav := ""
	
	TFJ->(DbSetOrder(1))//TFJ_FILIAL+TFJ_CODIGO
	If TFJ->(DbSeek(xFilial("TFJ")+cCodTFJ))
		cChav := xFilial("TFJ") + DEF_TFJ_EMREVISAO + TFJ->TFJ_PROPOS + TFJ->TFJ_PREVIS
		
		TFJ->( DbSetOrder( 4 ) ) //TFJ_FILIAL+TFJ_STATUS+TFJ_PROPOS+TFJ_PREVIS
		If TFJ->(DbSeek(cChav))
			lRet := .T.
		EndIf	
	EndIf
	
	TFJ->(RestArea(aArea))
		
Return lRet


/*/{Protheus.doc} AT870Legen
	
@author rogerio.souza
@since 17/10/2013
@version 11.9
@description
Aprensentação das Legendas disponiveis
/*/
Static Function AT870Legen()
	Local oLegenda  :=  FWLegend():New()
	
	oLegenda:Add( '', 'BR_VERDE'		, STR0007 )	//'Ativo'
	oLegenda:Add( '', 'BR_AMARELO'	, STR0008 )	//'Em revisão'
	oLegenda:Add( '', 'BR_VERMELHO'	, STR0030 )	//'Contrato em elaboração'
	
	oLegenda:Activate()
	oLegenda:View()
	oLegenda:DeActivate()

Return Nil


/*/{Protheus.doc} At870Aloca
	
@author rogerio.souza
@since 17/10/2013
@version 11.9
		
@param cNrContrat, cNrOrcSrv, cAliasPro

@return lRet, Retorno logico

@description
Realiza consistencias e chama tela de alocação de atendentes
/*/
Function At870Aloca(cNrContrat,cRevis ,cNrOrcSrv, cAliasPro)
	Local lRet := .F.
	Local aArea := GetArea()
	
	DbSelectArea("CN9")
	DbSetOrder(1)
	If CN9->(DbSeek(xFilial("CN9")+cNrContrat+cRevis))
		If CN9->CN9_SITUAC = '05'
			If (cAliasPro)->TFJ_STATUS ='1'
				lRet := TECA330(cNrContrat, cNrOrcSrv)
			Else
				Help( ' ', 1, 'TECA870', , STR0009, 1, 0 )	//"Não é possivel realizar alocação para itens em revisão"
			EndIf
		Else
			Help( ' ', 1, STR0031, , STR0032, 1, 0 )	//"Contrato em Elaboração"#"Não é possivel realizar alocação para contratos ainda em elaboração, para tornar o contrato vigente acesse o modulo SIGAGCT e realize as operações necessárias!"	
		EndIf
	Else
		If (cAliasPro)->TFJ_STATUS ='1'
			lRet := TECA330(cNrContrat, cNrOrcSrv)
		Else
			Help( ' ', 1, 'TECA870', , STR0009, 1, 0 )	//"Não é possivel realizar alocação para itens em revisão"
		EndIf
	EndIf
	RestArea(aArea)
Return lRet

/*/{Protheus.doc} At870View

@author rogerio.souza
@since 12/11/2013
@version 11.9
		
@param cCodTFJ, character

@description
Apresenta visualização do orçamento de serviço.

/*/
Function At870View(cCodTFJ)	
	Local aArea := TFJ->(GetArea())
	Local oModel := Nil
	Local lRet := .F.
	
	TFJ->(DbSetOrder(1))//TFJ_FILIAL+TFJ_CODIGO
	If TFJ->(DbSeek(xFilial("TFJ")+cCodTFJ))
			
		At740SLoad( Nil )			
		FWExecView(STR0017,'VIEWDEF.TECA740', MODEL_OPERATION_VIEW, /*oDlg*/, {||.T.} /*bCloseOk*/, {||.T.}/*bOk*/,/*nPercRed*/,/*aButtons*/, {||.T.}/*bCancel*/ )
		
	Else
		Help( ' ', 1, 'TECA870', , STR0018, 1, 0 )	//"Orçamento de Serviços não encontrado"
	EndIf
	
	TFJ->(RestArea(aArea))
Return 

/*/{Protheus.doc} At870AlAut
	
@since 09/01/2014
@version 11.9
		
@param cNumContr, cNumOrcS, cAliasPro

@return lRet, Retorno logico

@description
Realiza consistencias e chama tela de alocação automatica
/*/
Function At870AlAut(cNumContr, cNumOrcS, cAliasPro)

Local lRet := .F.

If FindFunction("TECA331")
	If (cAliasPro)->TFJ_STATUS ='1'
		lRet := TECA331(cNumContr, cNumOrcS)
	Else
		Help( ' ', 1, 'TECA870', , STR0009, 1, 0 )	//"Não é possivel realizar alocação para itens em revisão"
	EndIf
EndIf


Return lRet

/*/{Protheus.doc} At870VldCN0
	
@author rogerio.souza
@since 18/10/2013
@version 1.0
		
@param cCod, character
@param cDesc, character - atualiza descrição do tipo de revisão por referencia

@return lRet, Boolean

@description
Valida tipo de revisão
/*/
Static Function At870VldCN0(cCod, cDesc)
	Local lRet := .T.
	Local aArea := GetArea("CN0")
	
	CN0->(DbSetOrder(1))//CN0_FILIAL+CN0_CODIGO
	If CN0->(DbSeek(xFilial("CN0")+cCod))
		If (CN0->CN0_TIPO <> "B" )// Só permite o tipo Renovação que faz alteração em quantidade e valor ao mesmo tempo 
			lRet := .F.
			Help( ' ', 1, 'TECA870', , STR0012, 1, 0 )	//"Tipo de revisão inválido"		
		EndIf
	Else
		lRet := .F.
		Help( ' ', 1, 'TECA870', , STR0013, 1, 0 )	//"Tipo de revisão não encontrado"
	EndIf	
	
	If lRet .AND. ValType(cDesc) == "C"
		cDesc := CN0->CN0_DESCRI
	EndIf
	
	CN0->(RestArea(aArea))
Return lRet

/*/{Protheus.doc} At870VldJus
	
@author rogerio.souza
@since 18/10/2013
@version 11.9
		
@param cJust, character, Justificativa

@return lRet, verdadeiro caso justificativa esteja OK

@description
Realiza validação da justificativa escolhida
/*/
Static Function At870VldJus(cJust)
	Local lRet := .T.
	If Empty(cJust)
		Help( ' ', 1, 'TECA870', , STR0015, 1, 0 )	//"Justificativa deve ser preenchida"
		lRet := .F.
	EndIf
Return lRet

/*/{Protheus.doc} At870VldInfo
	
@author rogerio.souza
@since 18/10/2013
@version 11.9
		
@param cCodTr, character, Código do tipo de revisão
@param cCodDes, character, Descrição do tipo de revisão, é realizada a atualização por referencia
@param cJust, character, Justificativa da revisão

@return lRet, Verdadeiro caso campos estejam OK

@description
Realiza validação das informações parageração de revisão a partir do gestão de contratos
/*/
Static Function At870VldInfo(cCodTr, cJust)

Return At870VldCN0(cCodTr) .AND. At870VldJus(cJust)

//Realiza validação geral da TFJ 
Static Function At870VldTFJ(cCodTFJ)
	Local lRet := .T.
	
	If Empty(cCodTFJ)
		lRet := .F.
		Help( ' ', 1, 'TECA870', , STR0020, 1, 0 )	//"Orçamento de serviço não informado"
	ElseIf !isIntegGCT(cCodTfj)//verifica proposta com tipo de contrato integrado ao GCT
		lRet := .F.
		Help( ' ', 1, 'TECA870', , STR0014, 1, 0 )	//"Realização de revisões permitida somente para itens integrado ao GCT"
	ElseIf hasNewRev(cCodTFJ)//verifica proposta com tipo de contrato integrado ao GCT
		lRet := .F.
		Help( ' ', 1, 'TECA870', , STR0024, 1, 0 )	//"Não é possivel gerar a revisão. Existe uma revisão em aberto para o contrato no Gestão de Contratos."
	Else 
		TFJ->(DbSetOrder(1))//TFJ_FILIAL+TFJ_CODIGO
		If TFJ->(DbSeek(xFilial("TFJ")+cCodTFJ))		
			If TFJ->TFJ_STATUS != DEF_TFJ_EMREVISAO
				If ExistRev(cCodTfj)
					lRet := .F.
					Help( ' ', 1, 'TECA870', , STR0019, 1, 0 )	//"Já existe revisão em aberto para o orçamento de serviços"
				EndIf
			EndIf
		EndIf	
	EndIf
	
Return lRet

/*/{Protheus.doc} isIntegGCT
	
@author rogerio.souza
@since 18/10/2013
@version 11.9
		
@param cCodTFJ, character

@return lRet, indica se o registro da proposta é integrado ao Gestão de Contratos (GCT)

@description
Verifica se a proposta da TFJ utiliza integração com gestão de Contratos.
/*/
Static Function isIntegGCT(cCodTFJ)
Local lRet := .F.
Local cAliasQry := GetNextAlias()

BeginSQL Alias cAliasQry       
	SELECT  ADY_TPCONT 
		FROM %Table:ADY% ADY		
	INNER JOIN %Table:TFJ% TFJ ON
		TFJ.TFJ_FILIAL = ADY.ADY_FILIAL AND
		TFJ.TFJ_PROPOS = ADY.ADY_PROPOS AND
		TFJ.TFJ_PREVIS = ADY.ADY_PREVIS AND
		TFJ.TFJ_CODIGO = %Exp:cCodTFJ% AND
		TFJ.%notDel%
	WHERE 
		ADY.ADY_FILIAL = %xFilial:ADY% AND
		ADY.%notDel%	
EndSql 

If (cAliasQry)->(!EOF()) .AND. (cAliasQry)->(ADY_TPCONT) == '4'//Contrato integrado GCT 
	lRet := .T.
EndIf

(cAliasQry)->(DbCloseArea())

Return lRet

/*/{Protheus.doc} hasNewRev
	
@author rogerio.souza
@since 31/10/2013
@version 1.0
		
@param cCodTFJ, character, (DescriÃ§Ã£o do parÃ¢metro)

@return lRet

@description
verifica se já existe uma nova revisão no GCT 

/*/
Static Function hasNewRev(cCodTFJ)
Local lRet := .F.
Local cAliasQry := GetNextAlias()

BeginSQL Alias cAliasQry       
	SELECT 
		CN9.CN9_REVATU 
	
	FROM %Table:TFJ% TFJ

	INNER JOIN %Table:CN9% CN9 ON	
		CN9.CN9_FILIAL = %xFilial:CN9% AND
		CN9.CN9_NUMERO = TFJ.TFJ_CONTRT AND
		CN9.CN9_REVISA = TFJ.TFJ_CONREV AND
		CN9.%notDel%
		
	WHERE 
		TFJ.TFJ_FILIAL = %xFilial:TFJ% AND
		TFJ.TFJ_CODIGO = %Exp:cCodTFJ% AND
		TFJ.%notDel%
EndSql 

If (cAliasQry)->(!EOF()) .AND. !Empty((cAliasQry)->CN9_REVATU) 
	lRet := .T.
EndIf

(cAliasQry)->(DbCloseArea())

Return lRet

/*/{Protheus.doc} at870AtuBrw
	
@author rogerio.souza
@since 31/10/2013
@version 11.9
		
@param oBrowse, objeto, (Browser a ser atualizado)

@description
Atualiza browse

/*/
Static Function at870AtuBrw(oBrowse)
	Local cAlias := oBrowse:Alias()
	
	If Select(cAlias) > 0
		(cAlias)->(dbCloseArea())
	EndIf
	
	oBrowse:SetDataQuery(.T.)
	oBrowse:SetQuery(At870Query())
	oBrowse:SetAlias( cAlias )
	oBrowse:Refresh(.T.)     
	oBrowse:OnChange()
Return 

Static Function ViewErroMvc( oObjMdl )

Local aErro := {}

aErro := oObjMdl:GetErrorMessage()

If Len(aErro) > 0
	AutoGrLog( '[' + AllToChar( aErro[MODEL_MSGERR_IDFORMERR] ) + ']' )
	AutoGrLog( '[' + AllToChar( aErro[MODEL_MSGERR_IDFIELDERR] ) + ']' )
	AutoGrLog( '[' + AllToChar( aErro[MODEL_MSGERR_ID] ) + ']' )
	AutoGrLog( '[' + AllToChar( aErro[MODEL_MSGERR_MESSAGE] ) + '|' + AllToChar( aErro[MODEL_MSGERR_SOLUCTION] ) + ']' )
	
	MostraErro()
EndIf

Return 

/*/{Protheus.doc} At870Contr
	
@since 02/01/2014
@version 11.9
		
@param Status do contrato, contrato e revisão

@description
Atualiza browse

/*/

Function At870Contr(cStatus,cCont,cRevis)
Local cColor:="BR_AMARELO"
Local aArea:=GetArea()

DbSelectArea("CN9")
DbSetOrder(1)
If CN9->(DbSeek(xFilial("CN9")+cCont+cRevis))
	If CN9->CN9_SITUAC = '02'
		cColor	:=	"BR_VERMELHO"
	ElseIf cStatus = '1'
		cColor	:=	"BR_VERDE"
	Else
		cColor	:=	"BR_AMARELO"
	EndIf
ElseIf cStatus = '1'
	cColor	:=	"BR_VERDE"
Else
	cColor	:=	"BR_AMARELO"
EndIf
RestArea(aArea)
Return cColor

//-------------------------------------------------------------------
/*/{Protheus.doc} At870GerOrc
Consiste o contrato para a geração dos itens extras.

@sample 	At870GerOrc( nOperacao, oModel )

@param		cOrcServico	Orçamento de serviços utilizado para referencia
							dos itens extra para o contrato.

@author	Serviços
@since		17/04/2014
@version	P12
/*/
//-------------------------------------------------------------------
Function At870GerOrc( cOrcServico )

Local lRet		 := At740AVerif()				// Retorno da validacao.
Local lConfirm := .T.
Local aArea	 := GetArea()

Local oOrcServico

If lRet

	dbSelectArea("TFJ")
	TFJ->(dbSetOrder(1))

	lRet := TFJ->(dbSeek(xFilial("TFJ")+cOrcServico))
	
	If lRet
	
		oOrcServico := FwLoadModel("TECA740")
			
		oOrcServico:SetOperation( MODEL_OPERATION_UPDATE )
		lRet := oOrcServico:Activate()		
		
		If lRet
		
			At740SLoad( oOrcServico ) 	// atribui o model com o conteúdo copiado para carga na view da rotina
			At740SCmt( .T. )				// habilita commit
			
			lRet := ( FWExecView( STR0017, "VIEWDEF.TECA740", MODEL_OPERATION_UPDATE, /*oDlg*/, {||.T.} /*bCloseOk*/, ;  // 'Orçamento Serviços'
									{||.T.}/*bOk*/,/*nPercRed*/,/*aButtons*/, {||.T.}/*bCancel*/ ) == 0 )
	
			At740SLoad( Nil )								
			At740SCmt( .F. )		
									
		Else
			ViewErroMvc( oOrcServico )
		EndIf	
		
	Else
		Help(,,"AT870ORC",,STR0058,1,0) // "Orçamento de serviços invalido/inexistente para essa operação!"	 
	EndIf

EndIf

RestArea(aArea)

Return( lRet )

/*/{Protheus.doc} At870TpCont
	
@since 17/04/2014
@version 12
		
@param cCodTr, character Código do Tipo de revisão

@description
Busca o Tipo de revisão

/*/
Function At870TpCont(cCodTr)

Local aAreaCN0	:= GetArea()
Local cTp			:= ""

DbSelectArea("CN0")
CN0->(DbSetOrder(1))//CN0_FILIAL+CN0_CODIGO
If CN0->(DbSeek(xFilial("CN0")+cCodTr))
	cTp := CN0->CN0_TIPO
EndIf	

RestArea(aAreaCN0)

Return cTp

/*/{Protheus.doc} At870Nwl
	
@since 17/04/2014
@version 12
		
@param cModel, character Modelo

@description
Validação da nova linha no orçamento de serviços

/*/
Function At870Nwl(cModel)
Local oModel	:= FWModelActive()
Local oGrid		:= oModel:GetModel(cModel)	
Local lRet		:= .T.	
Local cContr	:= oModel:GetModel('TFJ_REFER'):GetValue("TFJ_CONTRT")
Local cRev		:= oModel:GetModel('TFJ_REFER'):GetValue("TFJ_CONREV")		

If cModel == 'TFL_LOC'
	If Empty(oModel:GetModel('TFL_LOC'):GetValue("TFL_PLAN"))		
		If !Empty(oGrid:GetValue("TFL_LOCAL"))
			DbSelectArea("ABS")
			DbSetOrder(1) //ABS_FILIAL+ABS_LOCAL
			If DbSeek(xFilial("ABS")+oGrid:GetValue("TFL_LOCAL"))
				cCliLj := ABS->(ABS_CODIGO+ABS_LOJA)
				DbSelectArea("CNC")
				DbSetOrder(3) //CNC_FILIAL+CNC_NUMERO+CNC_REVISA+CNC_CLIENT+CNC_LOJACL
				If !DbSeek(xFilial("CNC")+cContr+cRev+cCliLj)
					MsgAlert(STR0045) //"Necessário gerar primeiro uma revisão para adicionar o cliente"
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} At870Tela
	
@since 03/07/2014
@version 12
		
@param oModel, Model da revisão

@description
Controle  sobre a variavel private para fazer o controle de campos editaveis.

/*/

Static Function At870Tela()
lViTc740:=.T.
Return.T.

/*/{Protheus.doc} At870CanEt
@since 05/11/2014
@version 11.9
@param oMdl, model do campo em avaliação
@param cCampo, código do campo 
@param xValAtual, valor atual do campo
@param nLinha, linha do grid em edição
@description Função para avaliação de permissão de edição do campo
/*/
Static Function At870CanEt(oMdl,cCampo,xValAtual,nLinha)

Local oMdlFull := oMdl:GetModel() // captura o modelo completo
Local lCanEdit := .F.
Local oMdlTFF := oMdlFull:GetModel("TFF_RH")
Local cTab := FwTabPref(cCampo)
Local cCpoPlan := If( cTab=="TFG", "TFL_ITPLMI", "TFL_ITPLMC" )
Local cPrimKey := oMdl:GetValue(cTab+"_FILIAL")+oMdl:GetValue(cTab+"_COD")

// só permite adicionar ou editar quando a planilha já possui 
// algum item inserido, caso seja criação/inclusão de produto na planilha
// não permite
If !Empty(oMdlFull:GetModel("TFL_LOC"):GetValue(cCpoPlan))

	If Empty( oMdlTFF:GetValue("TFF_CONTRT") )  // item de RH ainda não teve o contrato gerado
		lCanEdit := .T.
	
	ElseIf oMdl:GetValue(cTab+"_SLD") == 0 .And. !At890HasAp(cTab,cPrimKey) // ainda não teve o contrato gerado e o saldo atualizado
		lCanEdit := .T.
		
	EndIf

EndIf

Return lCanEdit


/*/{Protheus.doc} At870AtGES
@since 05/01/2015
@version 11.9
@param cCodTFJAnt, Codigo do orçamento de serviços anterior
@param cCodTFJ, Codigo do novo orçamento de serviços
@description Função para atualizar todos os funcionarios do local de atenidimento para a 
			 gestão de escalas.
/*/
Function At870AtGES( cCodTFJAnt, cCodTFJ )

Local cAliasTGY := GetNextAlias()
Local cAliasTGZ := GetNextAlias()
Local aCodTFF   := At870CodTFF(cCodTFJAnt)
Local cSqlTFF   := ""
Local nPosTFF   := 0

Local nI
Local nRecnoAnt := 0

If Len(aCodTFF) > 0

	cSqlTFF := "%("
	
	For nI:=1 To Len(aCodTFF)
	
		cSqlTFF += "'" + aCodTFF[ nI, 1 ] + "'"	
		
		If (nI+1) <= Len(aCodTFF)
			cSqlTFF += ","
		EndIf
	
	Next nI
	
	cSqlTFF += ")%"
	
	// Verificar as configurações dos efetivos
	BeginSql Alias cAliasTGY

		SELECT 
			TGY.TGY_FILIAL, TGY.TGY_ESCALA, TGY.TGY_CODTDX, 
			TGY.TGY_CODTFF, TGY.TGY_ITEM 
		FROM 
			%table:TGY% TGY
		WHERE 
			TGY.TGY_FILIAL = %xFilial:TGY% AND 
			TGY.%notDel% AND 
			TGY.TGY_CODTFF IN %Exp:cSqlTFF%		

	EndSql
	
	dbSelectArea("TGY")	
	TGY->(DbSetOrder(1)) //TGY_FILIAL+TGY_ESCALA+TGY_CODTDX+TGY_CODTFF+TGY_ITEM
	
	//Realiza a atualização das configurações do efetivo
	While (cAliasTGY)->(!Eof())	
		//Atualiza TGY
		If TGY->( DbSeek( xFilial("TGY")+(cAliasTGY)->TGY_ESCALA+(cAliasTGY)->TGY_CODTDX+;
						(cAliasTGY)->TGY_CODTFF+(cAliasTGY)->TGY_ITEM ) )
			
			nRecnoAnt := TGY->(Recno())
										
			nPosTFF := aScan( aCodTFF, { |x| x[1] == (cAliasTGY)->TGY_CODTFF } )
			
			If nPosTFF > 0
				
				// verifica se o novo registro já existe e caso exista exclui o anterior
				If TGY->( DbSeek( xFilial("TGY")+(cAliasTGY)->TGY_ESCALA+(cAliasTGY)->TGY_CODTDX+;
						aCodTFF[ nPosTFF, 2 ]+(cAliasTGY)->TGY_ITEM ) )
					
					TGY->(DbGoTo(nRecnoAnt))
					RecLock("TGY", .F.)
						TGY->(DbDelete())
					TGY->(MsUnlock())
					
				Else
					TGY->(DbGoTo(nRecnoAnt))
					RecLock("TGY", .F.)
					TGY->TGY_CODTFF := aCodTFF[ nPosTFF, 2 ]
					TGY->(MsUnlock())
				EndIf
				
			EndIf
							
		EndIf		
		(cAliasTGY)->(DbSkip())	
	End	
	
	// Verificar as configurações das coberturas
	BeginSql Alias cAliasTGZ
	
		SELECT 
			TGZ.TGZ_FILIAL, TGZ.TGZ_ESCALA, TGZ.TGZ_CODTDX, 
			TGZ.TGZ_CODTFF, TGZ.TGZ_ITEM 
		FROM 
			%table:TGZ% TGZ 
		WHERE 
			TGZ.TGZ_FILIAL = %xFilial:TGZ% AND 
			TGZ.%notDel% AND 
			TGZ.TGZ_CODTFF IN %Exp:cSqlTFF%	
	
	EndSql
	
	dbSelectArea("TGZ")	
	TGZ->(DbSetOrder(1))//TGZ_FILIAL+TGZ_ESCALA+TGZ_CODTDX+TGZ_CODTFF+TGZ_ITEM
	
	//Realiza a atualização das configurações do efetivo
	While (cAliasTGZ)->(!Eof())	
		//Atualiza TGZ
		If TGZ->( DbSeek( xFilial("TGZ")+(cAliasTGZ)->TGZ_ESCALA+(cAliasTGZ)->TGZ_CODTDX+;
						(cAliasTGZ)->TGZ_CODTFF+(cAliasTGZ)->TGZ_ITEM ) )
			
			nRecnoAnt := TGZ->(Recno())
			
			nPosTFF := aScan( aCodTFF, { |x| x[1] == (cAliasTGZ)->TGZ_CODTFF } )
			
			If nPosTFF > 0	
				
				// verifica se o novo registro já existe e caso exista exclui o anterior
				If TGZ->( DbSeek( xFilial("TGZ")+(cAliasTGZ)->TGZ_ESCALA+(cAliasTGZ)->TGZ_CODTDX+;
						aCodTFF[ nPosTFF, 2 ]+(cAliasTGZ)->TGZ_ITEM ) )
						
					TGZ->(DbGoTo(nRecnoAnt))
					RecLock("TGZ", .F.)
						TGZ->(DbDelete())
					TGZ->(MsUnlock())
					
				Else
					TGZ->(DbGoTo(nRecnoAnt))
					
					RecLock("TGZ", .F.)
					TGZ->TGZ_CODTFF := aCodTFF[ nPosTFF, 2 ]
					TGZ->(MsUnlock())
				EndIf
			EndIf			
			
		EndIf		
		(cAliasTGZ)->(DbSkip())	
	End	
	
EndIf	

(cAliasTGY)->(dbCloseArea())
(cAliasTGZ)->(dbCloseArea())

Return(Nil)


/*/{Protheus.doc} At870CodTFF
@since 05/01/2015
@version 11.9
@param cCodTFJ, Codigo do orçamento de serviços
@description Função para retornar o codigo do recurso humano dentro do orçamento.
/*/
Function At870CodTFF( cCodTFJ )

Local aRet      := {}
Local cAliasTFJ := GetNextAlias()

BeginSql Alias cAliasTFJ

	SELECT 
		TFF.TFF_COD, TFF.TFF_CODSUB 
	FROM 
		%table:TFJ% TFJ
	JOIN %table:TFL% TFL ON 
		TFL.TFL_FILIAL = %xFilial:TFL% AND 
		TFL.TFL_CODPAI = TFJ.TFJ_CODIGO AND 
		TFL.%notDel%
	JOIN %table:TFF% TFF ON 
		TFF.TFF_FILIAL = %xFilial:TFF% AND 
		TFF.TFF_CODPAI = TFL.TFL_CODIGO AND 
		TFF.%notDel%
	WHERE 
		TFJ.TFJ_FILIAL = %xFilial:TFJ% AND 
		TFJ.TFJ_CODIGO = %Exp:cCodTFJ% AND 
		TFJ.%notDel%
	GROUP BY
		TFF.TFF_COD, TFF.TFF_CODSUB 

EndSql

While (cAliasTFJ)->(!Eof())
	
	aAdd( aRet, { (cAliasTFJ)->TFF_COD, (cAliasTFJ)->TFF_CODSUB } )

	(cAliasTFJ)->(DbSkip())	
End

(cAliasTFJ)->(dbCloseArea())

Return(aRet)

/*/{Protheus.doc} At870LocAnt
@since 21/01/2015
@version 11.9
@param cCodAtual, Codigo atual do item na tabela TFL
@description Função para retornar o recno anterior do item do local 
/*/
Static Function At870LocAnt( cCodAtual )

Local nRecno := 0
Local cSqlArea := GetNextAlias()

Local aArea := GetArea()
Local aAreaTFL := TFL->(GetArea())

BeginSql Alias cSqlArea
	
	SELECT R_E_C_N_O_ TFLRECNO
	FROM %Table:TFL% TFL
	WHERE TFL.%NotDel% AND TFL_FILIAL = %xFilial:TFL% AND TFL_CODSUB = %Exp:cCodAtual%

EndSql

If (cSqlArea)->(!EOF())
	nRecno := (cSqlArea)->TFLRECNO
EndIf

(cSqlArea)->(DbCloSeArea())

RestArea(aAreaTFL)
RestArea(aArea)

Return nRecno

/*/{Protheus.doc} At870ValOld
@since 06/02/2015
@version 11.9
@param nRecTFL, registro da TFL a ser utilizado para identificação do conteúdo
@param nValRH, referência, valor do item de RH para retorno
@param nValMI, referência, valor do item de MI para retorno
@param nValMC, referência, valor do item de MC para retorno
@param nValLE, referência, valor do item de LE para retorno
@description Função para retornar o recno anterior do item do local 
/*/
Function At870ValOld( nRecTFL, nValRH, nValMI, nValMC, nValLE )

Local cTmpTFL := GetNextAlias()


BeginSQL Alias cTmpTFL
      
SELECT 
      ( SUM( COALESCE( (TFF_QTDVEN * TFF_PRCVEN) - TFF_VALDES, 0 ) ) ) TOTRH
      , ( SUM( COALESCE( (TFG_QTDVEN * TFG_PRCVEN) - TFG_VALDES, 0 ) ) ) TOTMI
      , ( SUM( COALESCE( (TFH_QTDVEN * TFH_PRCVEN) - TFH_VALDES, 0 ) ) ) TOTMC
      , ( SUM( COALESCE( TFI_TOTAL, 0 ) ) ) TOTLE

FROM %Table:TFL% TFL 
	
	LEFT JOIN %Table:TFF% TFF
		ON TFF.%NotDel% AND TFF_FILIAL = %xFilial:TFF% AND TFF_CODPAI = TFL_CODIGO AND TFF_COBCTR <> '2'
	
	LEFT JOIN %Table:TFG% TFG 
		ON TFG.%NotDel% AND TFG_FILIAL = %xFilial:TFG% AND TFG_CODPAI = TFF_COD AND TFG_COBCTR <> '2'
	
	LEFT JOIN %Table:TFH% TFH
		ON TFH.%NotDel% AND TFH_FILIAL = %xFilial:TFH% AND TFH_CODPAI = TFF_COD AND TFH_COBCTR <> '2'

	LEFT JOIN %Table:TFI% TFI
		ON TFI.%NotDel% AND TFI_FILIAL = %xFilial:TFI% AND TFI_CODPAI = TFL_CODIGO

WHERE
	TFL.%NotDel% AND TFL.R_E_C_N_O_ = %Exp:nRecTFL%
	
EndSql

If (cTmpTFL)->(!EOF())
	
	nValRH := (cTmpTFL)->TOTRH
	nValMI := (cTmpTFL)->TOTMI
	nValMC := (cTmpTFL)->TOTMC
	nValLE := (cTmpTFL)->TOTLE
	
EndIf

Return 

/*/{Protheus.doc} At870ValNew
@since 21/01/2015
@version 11.9
@param oMdlGeral, modelo principal do mvc para 
@param nLinGrid, Codigo atual do item na tabela TFL
@param nValRH, referência, valor do item de RH para retorno
@param nValMI, referência, valor do item de MI para retorno
@param nValMC, referência, valor do item de MC para retorno
@param nValLE, referência, valor do item de LE para retorno
@description Função para retornar o recno anterior do item do local 
/*/
Function At870ValNew( oMdlGeral, nLinGrid, nValRH, nValMI, nValMC, nValLE )

Local aSaveRows := FwSaveRows( oMdlGeral )

Local oAuxTFL := oMdlGeral:GetModel("TFL_LOC")
Local oAuxTFF := oMdlGeral:GetModel("TFF_RH")
Local oAuxTFG := oMdlGeral:GetModel("TFG_MI")
Local oAuxTFH := oMdlGeral:GetModel("TFH_MC")
Local oAuxTFI := oMdlGeral:GetModel("TFI_LE")

Local nLinRH := 0
Local nLinMI := 0
Local nLinMC := 0
Local nLinLE := 0

nValRH := 0
nValMI := 0
nValMC := 0
nValLE := 0

oAuxTFL:GoLine(nLinGrid)
// varre os itens capturando o valor 
For nLinRH := 1 To oAuxTFF:Length()
	oAuxTFF:GoLine(nLinRH)
	
	If oAuxTFF:GetValue("TFF_COBCTR") <> "2"
		nValRH += ( ( oAuxTFF:GetValue("TFF_QTDVEN") * oAuxTFF:GetValue("TFF_PRCVEN")) - oAuxTFF:GetValue("TFF_VALDES") )
	EndIf
	
	For nLinMI := 1 To oAuxTFG:Length()
		oAuxTFG:GoLine(nLinMI)
		
		If oAuxTFG:GetValue("TFG_COBCTR") <> "2"
			nValMI += ( ( oAuxTFG:GetValue("TFG_QTDVEN") * oAuxTFG:GetValue("TFG_PRCVEN")) - oAuxTFG:GetValue("TFG_VALDES") )
		EndIf
	Next

	For nLinMC := 1 To oAuxTFH:Length()
		oAuxTFH:GoLine(nLinMC)
		
		If oAuxTFH:GetValue("TFH_COBCTR") <> "2"
			nValMC += ( ( oAuxTFH:GetValue("TFH_QTDVEN") * oAuxTFH:GetValue("TFH_PRCVEN")) - oAuxTFH:GetValue("TFH_VALDES") )
		EndIf
	Next
Next nLinRH


For nLinLE := 1 To oAuxTFI:Length()
	oAuxTFI:GoLine(nLinLE)
	nValMC += ( oAuxTFI:GetValue("TFI_TOTAL") )
Next nLinLE

FwRestRows(aSaveRows,oMdlGeral)

Return 