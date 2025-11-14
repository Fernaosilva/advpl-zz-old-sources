#INCLUDE 'JURA243.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'TOTVS.CH'
#INCLUDE 'FWMBROWSE.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA243
Cobranças

@author Jorge Martins
@since 11/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA243()

	J243Filtro()

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J243Filtro
Tela de filtro das faturas

@param lAtualiza  Indica se a tela de filtro foi chamada pelo MenuDef
@param oTmpTit Objeto da tabela temporaria de titulos
@param oBrw243 Objeto do browser de titulos

@author Jorge Martins
@since 11/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J243Filtro(lAtualiza, oTmpTit, oBrw243)
Local aArea      := GetArea()
Local oDlg       := Nil
Local oGetClie   := Nil
Local oGetLoja   := Nil
Local oGetCaso   := Nil
Local oChkEscrit := Nil
Local lChkEscrit := .F.
Local oRdoSituac := Nil
Local nRdoSituac := 1
Local oCmbFtCli  := Nil
Local oMainColl  := Nil
Local cFiltro    := ""
Local oLayer     := FWLayer():new()
Local cTitCodCl  := RetTitle('NVE_CCLIEN')
Local cTitLojCl  := RetTitle('NVE_LCLIEN')
Local cTitCaso   := RetTitle('NVE_NUMCAS')
Local cLojaAuto  := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)
Local aSituac    := {STR0008,STR0009,STR0010,STR0011,STR0012,STR0013,STR0014,STR0015} // "Em atraso","Parcialmente pagas","Pagas","Pendentes","Canceladas","Exceto canceladas","Canceladas por WO","Todas"
Local cJcaso     := SuperGetMv("MV_JCASO1", .F.,'1')  //1 – Por Cliente; 2 – Independente de cliente

Private cGetGrup    := Criavar("A1_GRPVEN", .F.) // A consulta padrão precisa dessa variavel mesmo que nao tenha na tela
Private cGetClie    := Criavar("A1_COD", .F.)
Private cGetLoja    := Criavar("A1_LOJA", .F.)
Private cGetCaso    := Criavar("NVE_NUMCAS", .F.)
Private l243CliPag  := .F. // Indica se o cliente é pagador #Usado na consulta padrão

Default lAtualiza := .F.
Default oTmpTit  := Nil
Default oBrw243  := Nil

DEFINE MSDIALOG oDlg TITLE STR0002 FROM 0,0 TO 280,380 PIXEL // "Cobrança - Filtro"

oLayer:init(oDlg,.F.) //Inicializa o FWLayer com a janela que ele pertencera e se sera exibido o botao de fechar
oLayer:addCollumn("MainColl",100,.F.) //Cria as colunas do Layer
oMainColl := oLayer:GetColPanel( 'MainColl' )

oChkEscrit := TJurCheckBox():New(05, 05, STR0003,  {|| }, oMainColl, 220, 008, ,{|| } , , , , , , .T., , , ) //"Todos Escritórios"
oChkEscrit:SetCheck(lChkEscrit)
oChkEscrit:bChange := {|| lChkEscrit := oChkEscrit:Checked() }

@ 17, 05 Say STR0004 Size 80, 10 Pixel Of oMainColl // "Filtrar cliente por: "
oCmbFtCli := TJurCmbBox():New(27,05,60,15,oMainColl,{STR0005,STR0006},{||}) // "Caso";"Fatura"
oCmbFtCli:bChange := {|| oGetClie:SetValue(Criavar("A1_COD", .F.)),;
						 oGetLoja:SetValue(Criavar("A1_LOJA", .F.)),;
						 oGetCaso:SetValue(Criavar("NVE_NUMCAS", .F.)),;
						 cFiltro := oCmbFtCli:cValor,;
						 l243CliPag := oCmbFtCli:cValor == STR0006,;
						 oGetLoja:Visible(cLojaAuto == "2" .Or. l243CliPag)}  // "Fatura"

oGetClie := TJurPnlCampo():New(50,05,50,22,oMainColl, cTitCodCl ,("A1_COD"),{|| },{|| },,,,'SA1NUH') // "Cliente"
oGetClie:SetValid({|| JurTrgGCLC( ,, @oGetClie, @cGetClie, @oGetLoja, @cGetLoja, @oGetCaso, @cGetCaso, "CLI",,,,,,,,l243CliPag) })

oGetLoja := TJurPnlCampo():New(50,60,25,22, oMainColl, cTitLojCl,("A1_LOJA"),{|| },{|| },,,,) // "Loja"
oGetLoja:SetValid({|| JurTrgGCLC( ,, @oGetClie, @cGetClie, @oGetLoja, @cGetLoja, @oGetCaso, @cGetCaso, "LOJ",,,,,,,,l243CliPag)})
oGetLoja:Visible(cLojaAuto == "2" .Or. l243CliPag) //"Fatura"- Visivel sempre que não for loja automatica ou o filtro for de fatura

oGetCaso := TJurPnlCampo():New(80,05,50,22, oMainColl, cTitCaso, ("NVE_NUMCAS"),{|| }, {|| },,,,'NVENX0') // "Caso"
oGetCaso:SetValid({|| JurTrgGCLC( ,, @oGetClie, @cGetClie, @oGetLoja, @cGetLoja, @oGetCaso, @cGetCaso, "CAS",,,,,,,,l243CliPag) })
oGetCaso:SetWhen({||oCmbFtCli:cValor == STR0005 .AND. ((cJcaso == "1" .AND. !Empty(cGetLoja)) .OR. cJcaso == "2")}) // "Caso"

@ 05,110 To 90, 185 Label STR0007 Pixel Of oMainColl //"Situação da Fatura"
oRdoSituac         := TRadMenu():New(13,114, aSituac,,oMainColl,,,,,,,,100,12,,,,.T.)
oRdoSituac:bSetGet := { |nOpcao| IIF(PCount() == 0, nRdoSituac, nRdoSituac := nOpcao)}

bBtOk := {|| IIf(J243VldFlt(lAtualiza, lChkEscrit, oCmbFtCli:cValor, cGetClie, cGetLoja, cGetCaso, nRdoSituac, @oTmpTit, @oBrw243), oDlg:End(), ) }

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,;
															bBtOk,; //# "Carregando..."
															{|| (oDlg:End()) },;
															, /*aButtons*/,/*nRecno*/,/*cAlias*/, .F., .F.,.F.,.T.,.F. )

RestArea(aArea)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J243VldFlt
Validação do Filtro

@param lAtualiza     Indica se a tela de filtro foi chamada pelo MenuDef
@param lChkEscrit   Indica se deverá demonstrar os registros independente da filial
@param cFiltroCli   Indica se o filtro de cliente/loja será por caso ou fatura
@param cCliente     Filtro de cliente
@param cLoja        Filtro de cliente, loja
@param cCaso        Filtro de cliente, loja e caso
@param nSituacao    Situação das faturas que serão localizadas
                        1 Faturas em atraso (Apresenta as parcelas que já venceram e que ainda não tiveram algum pagamento)
                        2 Faturas parcialmente pagas (Apresenta as parcelas das faturas que foram parcialmente pagas)
                        3 Faturas totalmente pagas (Apresenta as parcelas das faturas que foram totalmente pagas)
                        4 Pendentes (Apresenta todas as parcelas de faturas que possuam valor a receber, mesmo as que ainda não estão vencidas)
                        5 Faturas canceladas (Apresenta todas as parcelas das faturas que estejam canceladas no SIGAPFS)
                        6 Exceto Canceladas (Apresenta todas as parcelas exceto das faturas que estão canceladas no SIGAPFS)
                        7 Faturas canceladas por WO (Apresenta todas as parcelas das faturas que foram canceladas por WO no SIGAPFS)
                        8 Todas (Apresenta todas as parcelas)

@return lFecha      Indica se a tela de filtro deve ser fechada

@author Jorge Martins / Bruno Ritter
@since 18/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J243VldFlt(lAtualiza, lChkEscrit, cFiltroCli, cCliente, cLoja, cCaso, nSituacao, oTmpTit, oBrw243)
Local cQuery := ""
Local lFecha := .F.

If !IsBlind() .And. cFiltroCli == STR0005 .And. ;
		( (!Empty(cGetClie) .And. (Empty(cGetLoja) .Or. Empty(cGetCaso))) .Or. ;
		(!Empty(cGetLoja) .And. (Empty(cGetClie) .Or. Empty(cGetCaso))) .Or. ;
		(!Empty(cGetCaso) .And. (Empty(cGetClie) .Or. Empty(cGetLoja))) )
	ApMsgInfo(STR0034) // "Para filtros por caso é necessário preencher todos os campos."
Else
	cQuery := J243Query(lChkEscrit, cFiltroCli, cCliente, cLoja, cCaso, nSituacao)

	If lAtualiza
		Processa( {|| lFecha := J243AtuBrw(cQuery, @oTmpTit, @oBrw243) }, STR0041, STR0042, .F. ) // "Aguarde" - "Processando..."
	Else
		Processa( {|| lFecha := J243Browse(cQuery) }, STR0041, STR0042, .F. ) // "Aguarde" - "Processando..."
	EndIf
EndIf

Return lFecha

//-------------------------------------------------------------------
/*/{Protheus.doc} J243Browse
MarkBrowse utilizado nas cobranças

@param  cQuery   Query que será usada como filtro

@return lFecha   Indica se a tela de filtro deve ser fechada

@author Jorge Martins
@since 11/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J243Browse(cQuery)
Local aTemp      := {}
Local aFields    := {}
Local aTmpFld    := {}
Local aTmpFilt   := {}
Local aOrder     := {}
Local aFldsFilt  := {}
Local lFecha     := .T. // Indica se fechará a tela de filtro
Local lOrdemQry  := .T. // Indica se a ordem dos campos da tabela temporária será a ordem dos campos na query
Local aIndice    := J243Indice() // Índices da tabela temporária
Local aStru      := J243StruAdc() // Estrutura adicional da tabela temporária
Local aStruAdic  := aStru[1] // Estrutura adicional
Local aCmpAcBrw  := aStru[2] // Campos onde o X3_BROWSE está como NÃO mas que devem aparecer no Browse
Local aCmpNotBrw := aStru[3] // Campos onde o X3_BROWSE está como SIM mas que NÃO devem aparecer no Browse
Local bSeek      := {||}
Local cLojaAuto  := Iif(SuperGetMV('MV_JLOJAUT',,'2') == '1', 'LOJCLIFAT', '')
Local aCoors     := {}
Local oDlg243    := Nil
Local oFWLayer   := Nil
Local oPanelUp   := Nil
Local oPanelDown := Nil
Local aTFolder   := {STR0044, STR0045} // 'Histórico', 'Contatos'
Local oTFolder   := Nil
Local oFolderHis := Nil
Local oFolderCon := Nil
Local cTmpTit    := GetNextAlias()
Local cTmpCon    := GetNextAlias()
Local TABSU5     := Nil
Local oTmpTit    := Nil
Local oTmpCon    := Nil
Local oBrw243    := Nil

Private TABCOB  := Nil

ProcRegua( 0 )
IncProc()

aTemp     := JurCriaTmp(cTmpTit, cQuery,,aIndice, aStruAdic, aCmpAcBrw, aCmpNotBrw, lOrdemQry)
oTmpTit   := aTemp[1]
aTmpFilt  := aTemp[2]
aOrder    := aTemp[3]
aTmpFld   := aTemp[4]
TABCOB    := oTmpTit:GetAlias()

If (TABCOB)->(EOF())

	If !IsBlind()
		If ApMsgYesNo(STR0016) // "Não foram encontrados registros para o filtro indicado. Deseja refazer a busca?"
			lFecha := .F.
		EndIf
	EndIf

Else

	J243RecLock(@TABCOB)

	// Remove do browse os campos que foram criados em tempo de execução
	AEVAL(aTmpFld  , {|aX| Iif(aX[2] $ "OK|LEGENDA|SALDO|VALORLIQ|IMPOSTOS|NXA_CCONT"+cLojaAuto,,Aadd(aFields  ,aX))})
	AEVAL(aTmpFilt , {|aX| Iif(aX[1] $ "OK|LEGENDA|SALDO|VALORLIQ|IMPOSTOS|NXA_CCONT"+cLojaAuto,,Aadd(aFldsFilt,aX))})

	aCoors := FwGetDialogSize( oMainWnd )
	Define MsDialog oDlg243 Title STR0018 From aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel //"Cobrança"

	oFWLayer := FWLayer():New()
	oFWLayer:Init( oDlg243, .F., .T. )

	// Painel Superior
	oFWLayer:AddLine( 'PanelUp', 50, .F. )
	oFWLayer:AddCollumn( 'Titulos', 100, .T., 'PanelUp' )
	oPanelUp := oFWLayer:GetColPanel( 'Titulos', 'PanelUp' )

	oBrw243 := FWMarkBrowse():New()
	oBrw243:SetOwner( oPanelUp )
	oBrw243:SetDescription( STR0018 ) //"Cobrança"
	oBrw243:SetAlias( TABCOB )
	oBrw243:SetTemporary( .T. )
	oBrw243:SetCacheView( .F. )
	oBrw243:SetFields(aFields)
	oBrw243:oBrowse:SetDBFFilter(.T.)
	oBrw243:oBrowse:SetUseFilter()

	//------------------------------------------------------
	// Precisamos trocar o Seek no tempo de execucao,pois
	// na markBrowse, ele não deixa setar o bloco do seek
	// Assim nao conseguiriamos colocar a filial da tabela
	//------------------------------------------------------

	bSeek := {|oSeek| MySeek(oSeek,oBrw243:oBrowse)}  //Realiza o ajuste da pesquisa para considerar o campo Filial
	oBrw243:oBrowse:SetIniWindow({||oBrw243:oBrowse:oData:SetSeekAction(bSeek)})
	oBrw243:oBrowse:SetSeek(.T.,aOrder)

	oBrw243:oBrowse:SetFieldFilter(aFldsFilt)

	//-------------------------------------------------------------------
	// Adiciona as colunas do Browse
	//-------------------------------------------------------------------

	oBrw243:AddLegend( "LEGENDA == 'A'", "GREEN"  , STR0020 ) // "Faturas em aberto"
	oBrw243:AddLegend( "LEGENDA == 'V'", "BLUE"   , STR0021 ) // "Faturas parcialmente pagas"
	oBrw243:AddLegend( "LEGENDA == 'P'", "RED"    , STR0022 ) // "Faturas totalmente pagas"
	oBrw243:AddLegend( "LEGENDA == 'C'", "VIOLET" , STR0023 ) // "Faturas canceladas"
	oBrw243:AddLegend( "LEGENDA == 'W'", "ORANGE" , STR0024 ) // "Faturas canceladas por WO"
	oBrw243:AddLegend( "LEGENDA == '0'", "BLACK"  , STR0025 ) // "Títulos sem faturas"

	oBrw243:oBrowse:bOnStartFilter := Nil

	oBrw243:SetMenuDef( '' )
	oBrw243:SetFieldMark( "OK" ) // "OK"
	JurSetBSize( oBrw243 )
	oBrw243:AddButton(STR0043, {|| J243IncCob(@oTmpTit, @oBrw243)     },, 3) // "Incluir Cobrança"
	oBrw243:AddButton(STR0001, {|| J243Filtro(.T., @oTmpTit, @oBrw243)},, 6) // "Filtrar"
	oBrw243:AddButton(STR0053, {|| J243SE1Opt((TABCOB)->E1_FILIAL+(TABCOB)->E1_PREFIXO+(TABCOB)->E1_NUM+(TABCOB)->E1_PARCELA+(TABCOB)->E1_TIPO, 2)},, 8) //"Visualizar título"
	oBrw243:AddButton(STR0055, {|| J243SE1Opt((TABCOB)->E1_FILIAL+(TABCOB)->E1_PREFIXO+(TABCOB)->E1_NUM+(TABCOB)->E1_PARCELA+(TABCOB)->E1_TIPO, 1)},, 8) // "Docs Fatura"
	oBrw243:SetProfileID( '1' )

	oBrw243:Activate()


	// Painel Inferior
	oFWLayer:addLine( 'PanelDown', 50, .F. )
	oFWLayer:AddCollumn( 'Folders',  100, .T., 'PanelDown' )
	oPanelDown := oFWLayer:GetColPanel( 'Folders', 'PanelDown' )

	//Construção dos folders no Painel inferior
	oTFolder := TFolder():New( 1,1,aTFolder,,oPanelDown,,,,.T.,,0,0)
	oTFolder:Align := CONTROL_ALIGN_ALLCLIENT
	oFolderHis := oTFolder:aDialogs[1]
	oFolderCon := oTFolder:aDialogs[2]

	//Browse dos históricos
	oBrwHist := FWMBrowse():New()
	oBrwHist:SetOwner( oFolderHis )
	oBrwHist:SetDescription( STR0044 ) // "Histórico"
	oBrwHist:SetMenuDef( 'JURA244' )
	oBrwHist:DisableDetails()
	oBrwHist:SetAlias( 'OHD' )
	oBrwHist:SetProfileID( '3' )

	oBrwHist:Activate()

	oRelationHist := FWBrwRelation():New()
	oRelationHist:AddRelation( oBrw243, oBrwHist, { {"OHD_FILIAL", "(TABCOB)->E1_FILIAL" }, {"OHD_PREFIX", "(TABCOB)->E1_PREFIXO"}, {"OHD_NUM", "(TABCOB)->E1_NUM"},{"OHD_PARCEL", "(TABCOB)->E1_PARCELA"},{"OHD_TIPO", "(TABCOB)->E1_TIPO"}  } )
	oRelationHist:Activate()

	//Tabela temporaria de contatos
	aStru      := J243SU5Brw()
	aStruAdic  := aStru[1] // Estrutura adicional
	aCmpAcBrw  := aStru[2] // Campos onde o X3_BROWSE está como NÃO mas que devem aparecer no Browse
	aCmpNotBrw := aStru[3] // Campos onde o X3_BROWSE está como SIM mas que NÃO devem aparecer no Browse
	cQuery     := aStru[4]
	aIndice    := aStru[5]

	aTmpCon   := JurCriaTmp(cTmpCon, cQuery, 'SU5', aIndice, aStruAdic, aCmpAcBrw, /*aCmpNotBrw*/, lOrdemQry)
	oTmpCon   := aTmpCon[1]
	aTmpFilt  := aTmpCon[2]
	aOrder    := aTmpCon[3]
	aTmpFld   := aTmpCon[4]
	TABSU5    := oTmpCon:GetAlias()

	// Remove do browse os campos que foram criados em tempo de execução
	aFields   := {}
	aFldsFilt := {}
	AEVAL(aTmpFld  , {|aX| Iif(aX[2] $ "RECNO|U5_TIPO",,Aadd(aFields  ,aX))})
	AEVAL(aTmpFilt , {|aX| Iif(aX[1] $ "RECNO|U5_TIPO",,Aadd(aFldsFilt,aX))})

	//Browse dos contatos
	oBrwContat := FWMBrowse():New()
	oBrwContat:SetOwner( oFolderCon )
	oBrwContat:SetDescription( STR0045 ) //'Contatos'
	oBrwContat:SetMenuDef('') // Referencia uma funcao que nao tem menu para que exiba nenhum
	oBrwContat:DisableDetails()
	oBrwContat:SetAlias(TABSU5)
	oBrwContat:SetTemporary( .T. )
	oBrwContat:SetProfileID( '3' )
	oBrwContat:SetFields(aFields)

	oBrwContat:SetDBFFilter(.T.)
	oBrwContat:SetUseFilter()
	oBrwContat:SetFieldFilter(aFldsFilt)
	oBrwContat:SetSeek(.T.,aOrder)

	oBrwContat:SetDoubleClick({|| J243SU5Opt(@TABSU5, @oBrwContat, aCmpAcBrw, 2) })

	oBrwContat:AddButton(STR0048, {|| J243SU5Opt(@TABSU5, @oBrwContat, aCmpAcBrw, 4) },, 6) //"Alterar"
	oBrwContat:AddButton(STR0054, {|| J243SU5Opt(@TABSU5, @oBrwContat, aCmpAcBrw, 2) },, 2)  //"Visualizar"

	oBrwContat:AddLegend( "U5_CODCONT==(TABCOB)->NXA_CCONT"                    , "GREEN"  , STR0050 ) // "Contato utilizado na fatura"
	oBrwContat:AddLegend( "U5_TIPO='3'"                                        , "ORANGE" , STR0051 ) // "Contado de cobrança"
	oBrwContat:AddLegend( "U5_CODCONT!=(TABCOB)->NXA_CCONT .AND. U5_TIPO!='3'" , "BLUE"   , STR0052 ) // "Outros tipos de contato"

	oBrwContat:Activate()

	oRelation := FWBrwRelation():New()
	oRelation:AddRelation( oBrw243, oBrwContat, { {"AC8_FILIAL", "XFILIAL('AC8')" }, {"AC8_FILENT", "xFilial('SA1')"}, {"AC8_ENTIDA", '"SA1"'}, {"AC8_CODENT","PadR((TABCOB)->CODCLIPAG + LOJCLIPAG, TamSX3('AC8_CODENT')[1] )" } } )
	oRelation:Activate()

	oBrw243:Refresh()
	oBrwContat:Refresh()

	Activate MsDialog oDlg243 CENTER

EndIf

//Apaga as tabelas temporárias
If oTmpTit != Nil
	oTmpTit:Delete()
EndIf
If oTmpCon != Nil
	oTmpCon:Delete()
EndIf

Return lFecha

//-------------------------------------------------------------------
/*/{Protheus.doc} J243AtuBrw()
Atualiza o browse com o novo filtro.

@param cQuery  Query que será usada como filtro
@param oTmpTit Objeto da tabela temporaria de titulos
@param oBrw243 Objeto do browser de titulos

@return lFecha   Indica se a tela de filtro deve ser fechada

@author Jorge Martins
@since 11/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J243AtuBrw(cQuery, oTmpTit, oBrw243)
Local aArea      := GetArea()
Local TABCOB     := oTmpTit:GetAlias()
Local aIndice    := {}
Local aStru      := {}
Local aStruAdic  := {}
Local aCmpAcBrw  := {}
Local aCmpNotBrw := {}
Local lEmpty     := .F.
Local lFecha     := .T. // Indica se fechará a tela de filtro
Local lOrdemQry  := .T. // Indica se a ordem dos campos da tabela temporária será a ordem dos campos na query
Local cTmpQry    := GetNextAlias()

ProcRegua( 0 )
IncProc()

// Executa a query da tabela temporária para verificar se está vazia.
// Se estiver vazia, não excluí a tabela anterior, até que seja feito um filtro válido
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTmpQry,.T.,.T.)

lEmpty := (cTmpQry)->( EOF() )
(cTmpQry)->(dbCloseArea())

If lEmpty

	If !IsBlind()
		If ApMsgYesNo(STR0016) // "Não foram encontrados registros para o filtro indicado. Deseja refazer a busca?"
			lFecha := .F.
		EndIf
	EndIf

Else

	oTmpTit:Delete()

	aIndice    := J243Indice() // Índices da tabela temporária
	aStru      := J243StruAdc() // Estrutura adicional da tabela temporária
	aStruAdic  := aStru[1] // Estrutura adicional
	aCmpAcBrw  := aStru[2] // Campos onde o X3_BROWSE está como NÃO mas que devem aparecer no Browse
	aCmpNotBrw := aStru[3] // Campos onde o X3_BROWSE está como SIM mas que NÃO devem aparecer no Browse

	oTmpTit    := JurCriaTmp(TABCOB, cQuery, "", aIndice ,aStruAdic,aCmpAcBrw,aCmpNotBrw,lOrdemQry)[1]

	J243RecLock(@TABCOB)

	oBrw243:Refresh(.T.)

EndIf

RestArea(aArea)

Return lFecha

//-------------------------------------------------------------------
/*/{Protheus.doc} J243StruAdc
Estrutura adicional para o MarkBrowse

@return Array com Estrutura Adicional
            aStruAdic  - Estrutura adicional do Browse
            aCmpAcBrw  - Campos onde o X3_BROWSE está como NÃO mas que devem aparecer no Browse
            aCmpNotBrw - Campos onde o X3_BROWSE está como SIM mas que NÃO devem aparecer no Browse

@author Jorge Martins
@since 11/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J243StruAdc()
Local aStruAdic  := {} // Estrutura adicional
Local aCmpAcBrw  := {} // Campos onde o X3_BROWSE está como NÃO mas que devem aparecer no Browse
Local aCmpNotBrw := {} // Campos onde o X3_BROWSE está como SIM mas que NÃO devem aparecer no Browse
Local nTamCod    := TAMSX3("A1_COD")[1]
Local nTamLoja   := TAMSX3("A1_LOJA")[1]
Local nTamNome   := TAMSX3("A1_NOME")[1]

Aadd(aStruAdic, { "OK"        , STR0017, "C", 2       , 0, "" } ) // "OK"
Aadd(aStruAdic, { "LEGENDA"   , STR0019, "C", 1       , 0, "" } ) // "Legenda"
Aadd(aStruAdic, { "SITUACAO"  , STR0007, "C", 20      , 0, "" } ) // "Situação da Fatura"
Aadd(aStruAdic, { "ATRASO"    , STR0026, "N", 5       , 0, "" } ) // "Atraso em dias"
Aadd(aStruAdic, { "HONORARIOS", STR0027, "N", 16      , 2, "" } ) // "Valor de honorários"
Aadd(aStruAdic, { "HONORLIQ"  , STR0028, "N", 16      , 2, "" } ) // "Valor honorários"
Aadd(aStruAdic, { "DESPESA"   , STR0029, "N", 16      , 2, "" } ) // "Valor despesa"
Aadd(aStruAdic, { "HONORNAC"  , STR0030, "N", 16      , 2, "" } ) // "Valor honor. moeda nac."
Aadd(aStruAdic, { "DESPNAC"   , STR0031, "N", 16      , 2, "" } ) // "Valor desp. moeda nac."
Aadd(aStruAdic, { "SALDO"     , STR0032, "N", 16      , 2, "" } ) // "Saldo fatura"
Aadd(aStruAdic, { "VALORLIQ"  , STR0033, "N", 16      , 2, "" } ) // "Valor líquido fatura"
Aadd(aStruAdic, { "IMPOSTOS"  , ""     , "N", 16      , 2, "" } ) // "Impostos"
Aadd(aStruAdic, { "CODCLIFAT" , STR0035, "C", nTamCod , 0, "" } ) // "Cliente Fat."
Aadd(aStruAdic, { "LOJCLIFAT" , STR0036, "C", nTamLoja, 0, "" } ) // "Loja Fat."
Aadd(aStruAdic, { "RAZSOCFAT" , STR0037, "C", nTamNome, 0, "" } ) // "Razão Social Faturado"
Aadd(aStruAdic, { "CODCLIPAG" , STR0038, "C", nTamCod , 0, "" } ) // "Cliente Pag."
Aadd(aStruAdic, { "LOJCLIPAG" , STR0039, "C", nTamLoja, 0, "" } ) // "Loja Pag."
Aadd(aStruAdic, { "RAZSOCPAG" , STR0040, "C", nTamNome, 0, "" } ) // "Razão Social Pagador"

Aadd(aCmpAcBrw, "E1_FILIAL" )
Aadd(aCmpAcBrw, "E1_INSS"   )
Aadd(aCmpAcBrw, "E1_CSLL"   )
Aadd(aCmpAcBrw, "E1_TXMOEDA")
Aadd(aCmpAcBrw, "E1_COFINS" )
Aadd(aCmpAcBrw, "E1_PIS"    )
Aadd(aCmpAcBrw, "RD0_SIGLA" )

Aadd(aCmpNotBrw, "E1_BOLETO")
Aadd(aCmpNotBrw, "E1_SALDO" )
Aadd(aCmpNotBrw, "NXA_WO"   )
Aadd(aCmpNotBrw, "E1_PREFIXO")
Aadd(aCmpNotBrw, "E1_TIPO"   )

Return {aStruAdic, aCmpAcBrw, aCmpNotBrw}

//-------------------------------------------------------------------
/*/{Protheus.doc} J243RecLock()
Atualiza o browse com o novo filtro.

@param TABCOB Tabela temporária

@author Jorge Martins
@since 11/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J243RecLock(TABCOB)
Local nPrazoB    := SuperGetMv( "MV_JPRAZOB" , .F. , 0 ,  )
Local nPrazoD    := SuperGetMv( "MV_JPRAZOD" , .F. , 0 ,  )
Local dData      := Date()
Local cBoleto    := ""
Local cSituac    := ""
Local cLegenda   := ""
Local lWO        := .T.
Local dDtVencto  := Nil
Local xAtraso    := Nil

While !(TABCOB)->( EOF() )

	lWO     := Trim((TABCOB)->NXA_WO) == "1"
	cBoleto := Trim((TABCOB)->E1_BOLETO)

	If cBoleto == '1' // Boleto
		dDtVencto := (TABCOB)->E1_VENCTO + nPrazoB
	ElseIf cBoleto == '2' // Depósito
		dDtVencto := (TABCOB)->E1_VENCTO + nPrazoD
	Else
		dDtVencto := (TABCOB)->E1_VENCTO
	EndIf

	xAtraso := dData - dDtVencto

	If xAtraso < 0
		xAtraso := 0
	EndIf

	cSituac  := J243Situac(TABCOB, lWO, @xAtraso)
	cLegenda := J243Legenda(TABCOB, lWO)

	RecLock( TABCOB, .F. )

	(TABCOB)->(FieldPut(FieldPos("ATRASO")   , xAtraso  ) )
	(TABCOB)->(FieldPut(FieldPos("LEGENDA")  , cLegenda ) )
	(TABCOB)->(FieldPut(FieldPos("SITUACAO") , cSituac  ) )
	(TABCOB)->(FieldPut(FieldPos("E1_VENCTO"), dDtVencto) )

	(TABCOB)->(MsUnLock())
	(TABCOB)->(DbSkip())
End

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J243Query
Query para consulta

@param lChkEscrit   Indica se deverá demonstrar os registros independente da filial
@param cFiltroCli   Indica se o filtro de cliente/loja será por caso ou fatura
@param cCliente     Filtro de cliente
@param cLoja        Filtro de cliente, loja
@param cCaso        Filtro de cliente, loja e caso
@param nSituacao    Situação das faturas que serão localizadas
                        1 Faturas em atraso (Apresenta as parcelas que já venceram e que ainda não tiveram algum pagamento)
                        2 Faturas parcialmente pagas (Apresenta as parcelas das faturas que foram parcialmente pagas)
                        3 Faturas totalmente pagas (Apresenta as parcelas das faturas que foram totalmente pagas)
                        4 Pendentes (Apresenta todas as parcelas de faturas que possuam valor a receber e que não estão vencidas)
                        5 Faturas canceladas (Apresenta todas as parcelas das faturas que estejam canceladas no SIGAPFS)
                        6 Exceto Canceladas (Apresenta todas as parcelas exceto das faturas que estão canceladas no SIGAPFS)
                        7 Faturas canceladas por WO (Apresenta todas as parcelas das faturas que foram canceladas por WO no SIGAPFS)
                        8 Todas (Apresenta todas as parcelas)

@return cQuery      Query que será usada como filtro

@author Jorge Martins
@since 11/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J243Query(lChkEscrit, cFiltroCli, cCliente, cLoja, cCaso, nSituacao)
Local cQuery     := ""
Local nPrazoB    := SuperGetMv( "MV_JPRAZOB" , .F. , 0 ,  )
Local nPrazoD    := SuperGetMv( "MV_JPRAZOD" , .F. , 0 ,  )
Local lCliFat    := IIf(cFiltroCli == STR0006, .T., .F.) // "Fatura"
Local dData      := Date()
Local dDataBol   := dData - nPrazoB
Local dDataDep   := dData - nPrazoD
Local cSpcDtCanc := Space(TamSx3('NXA_DTCANC')[1])

cQuery += " SELECT SE1.E1_FILIAL, " + CRLF
cQuery +=        " '' LEGENDA, " + CRLF
cQuery +=        " 0 ATRASO, " + CRLF
cQuery +=        " SE1.E1_PREFIXO, " + CRLF
cQuery +=        " SE1.E1_NUM, " + CRLF
cQuery +=        " SE1.E1_TIPO, " + CRLF
cQuery +=        " SE1.E1_PARCELA, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN NXA.NXA_CESCR IS NULL THEN ' ' " + CRLF
cQuery +=            " ELSE NXA.NXA_CESCR " + CRLF
cQuery +=        " END NXA_CESCR, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN NXA.NXA_COD IS NULL THEN ' ' "  + CRLF
cQuery +=            " ELSE NXA.NXA_COD "  + CRLF
cQuery +=        " END NXA_COD, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN NXA.NXA_DOC IS NULL THEN ' ' "  + CRLF
cQuery +=            " ELSE NXA.NXA_DOC "  + CRLF
cQuery +=        " END NXA_DOC, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN NXA.NXA_CCLIEN IS NULL THEN SE1.E1_CLIENTE "  + CRLF
cQuery +=            " WHEN NXA.NXA_CCLIEN = '" + Space(TamSx3('NXA_CCLIEN')[1]) + "' THEN SE1.E1_CLIENTE "  + CRLF
cQuery +=            " ELSE NXA.NXA_CCLIEN "  + CRLF
cQuery +=        " END CODCLIFAT, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN NXA.NXA_CLOJA IS NULL THEN SE1.E1_LOJA "  + CRLF
cQuery +=            " WHEN NXA.NXA_CLOJA = '" + Space(TamSx3('NXA_CLOJA')[1]) + "' THEN SE1.E1_LOJA "  + CRLF
cQuery +=            " ELSE NXA.NXA_CLOJA "  + CRLF
cQuery +=        " END LOJCLIFAT, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN SA1.A1_NOME IS NULL THEN SE1.E1_NOMCLI "  + CRLF
cQuery +=            " ELSE SA1.A1_NOME "  + CRLF
cQuery +=        " END RAZSOCFAT, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN NXA.NXA_CLIPG IS NULL THEN SE1.E1_CLIENTE "  + CRLF
cQuery +=            " WHEN NXA.NXA_CLIPG = '" + Space(TamSx3('NXA_CLIPG')[1]) + "' THEN SE1.E1_CLIENTE "  + CRLF
cQuery +=            " ELSE NXA.NXA_CLIPG "  + CRLF
cQuery +=        " END CODCLIPAG, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN NXA.NXA_LOJPG IS NULL THEN SE1.E1_LOJA "  + CRLF
cQuery +=            " WHEN NXA.NXA_LOJPG = '" + Space(TamSx3('NXA_LOJPG')[1]) + "' THEN SE1.E1_LOJA "  + CRLF
cQuery +=            " ELSE NXA.NXA_LOJPG "  + CRLF
cQuery +=        " END LOJCLIPAG, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN NXA.NXA_RAZSOC IS NULL THEN SE1.E1_NOMCLI "  + CRLF
cQuery +=            " WHEN NXA.NXA_RAZSOC = '" + Space(TamSx3('NXA_RAZSOC')[1]) + "' THEN SE1.E1_NOMCLI "  + CRLF
cQuery +=            " ELSE NXA.NXA_RAZSOC "  + CRLF
cQuery +=        " END RAZSOCPAG, " + CRLF
cQuery +=        " SE1.E1_EMISSAO, " + CRLF
cQuery +=        " SE1.E1_VENCTO, " + CRLF
cQuery +=        " SE1.E1_MOEDA, " + CRLF
cQuery +=        " SE1.E1_VALOR, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN RD0.RD0_SIGLA IS NULL THEN ' ' " + CRLF
cQuery +=            " ELSE RD0.RD0_SIGLA " + CRLF
cQuery +=        " END RD0_SIGLA, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN NXA.NXA_DTCANC IS NULL THEN ' ' " + CRLF
cQuery +=            " ELSE NXA.NXA_DTCANC " + CRLF
cQuery +=        " END NXA_DTCANC, " + CRLF
cQuery +=        " SE1.E1_HIST, " + CRLF
cQuery +=        " SE1.E1_SALDO, " + CRLF
cQuery +=        " SE1.E1_BASEIRF HONORARIOS, " + CRLF
cQuery +=        " SE1.E1_BASEIRF - ( E1_IRRF + E1_ISS + E1_INSS + E1_CSLL + E1_COFINS + E1_PIS ) HONORLIQ, " + CRLF
cQuery +=        " SE1.E1_VALOR - SE1.E1_BASEIRF DESPESA, " + CRLF
cQuery +=        " SE1.E1_IRRF, " + CRLF
cQuery +=        " SE1.E1_PIS, " + CRLF
cQuery +=        " SE1.E1_COFINS, " + CRLF
cQuery +=        " SE1.E1_CSLL, " + CRLF
cQuery +=        " SE1.E1_TXMOEDA, " + CRLF
cQuery +=        " (SE1.E1_BASEIRF * E1_TXMOEDA) HONORNAC, " + CRLF
cQuery +=        " (SE1.E1_VALOR - SE1.E1_BASEIRF) * E1_TXMOEDA DESPNAC, " + CRLF
cQuery +=        " SE1.E1_INSS, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN NXA.NXA_DREFIH IS NULL THEN ' ' " + CRLF
cQuery +=            " ELSE NXA.NXA_DREFIH " + CRLF
cQuery +=        " END NXA_DREFIH, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN NXA.NXA_DREFFH IS NULL THEN ' ' " + CRLF
cQuery +=            " ELSE NXA.NXA_DREFFH " + CRLF
cQuery +=        " END NXA_DREFFH, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN NXA.NXA_DREFID IS NULL THEN ' ' " + CRLF
cQuery +=            " ELSE NXA.NXA_DREFID " + CRLF
cQuery +=        " END NXA_DREFID, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN NXA.NXA_DREFFD IS NULL THEN ' ' " + CRLF
cQuery +=            " ELSE NXA.NXA_DREFFD " + CRLF
cQuery +=        " END NXA_DREFFD, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN NXA.NXA_DREFIT IS NULL THEN ' ' " + CRLF
cQuery +=            " ELSE NXA.NXA_DREFIT " + CRLF
cQuery +=        " END NXA_DREFIT, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN NXA.NXA_DREFFT IS NULL THEN ' ' " + CRLF
cQuery +=            " ELSE NXA.NXA_DREFFT " + CRLF
cQuery +=        " END NXA_DREFFT, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN NXA.NXA_WO IS NULL THEN '2' " + CRLF
cQuery +=            " ELSE NXA.NXA_WO " + CRLF
cQuery +=        " END NXA_WO, " + CRLF
cQuery +=        " SE1.E1_BOLETO, " + CRLF
cQuery +=        J243CpoQry("SALDO")    + " AS SALDO, " + CRLF
cQuery +=        J243CpoQry("VALORLIQ") + " AS VALORLIQ, " + CRLF
cQuery +=        J243CpoQry("IMPOSTOS") + " AS IMPOSTOS, " + CRLF
cQuery +=        " '' SITUACAO, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN NXA.NXA_CCONT IS NULL THEN ' ' " + CRLF
cQuery +=            " ELSE NXA.NXA_CCONT " + CRLF
cQuery +=        " END NXA_CCONT " + CRLF

cQuery +=   " FROM " + RetSqlName( "SE1" ) + " SE1 " + CRLF

cQuery +=      " LEFT JOIN " + RetSqlName( "NXA" ) + " NXA " + CRLF
cQuery +=           " ON ( NXA.NXA_FILIAL = '" + xFilial( "NXA" ) + "' " + CRLF
cQuery +=           " AND  SE1.E1_JURFAT = NXA.NXA_FILIAL||'-'||NXA.NXA_CESCR||'-'||NXA.NXA_COD||'-'||SE1.E1_FILIAL " + CRLF
cQuery +=           " AND  NXA.D_E_L_E_T_ = ' ' ) " + CRLF

If !lCliFat .And. !Empty(cCliente) .And. !Empty(cLoja) .And. !Empty(cCaso)

	cQuery +=  " LEFT JOIN " + RetSqlName( "NXC" ) + " NXC " + CRLF
	cQuery +=       " ON ( NXC.NXC_FILIAL = '" + xFilial( "NXC" ) + "' " + CRLF
	cQuery +=       " AND  NXC.NXC_CESCR  = NXA.NXA_CESCR " + CRLF
	cQuery +=       " AND  NXC.NXC_CFATUR = NXA.NXA_COD " + CRLF
	cQuery +=       " AND  NXC.D_E_L_E_T_ = ' ' ) " + CRLF

EndIf

cQuery +=      " LEFT JOIN " + RetSqlName( "SA1" ) + " SA1 " + CRLF
cQuery +=           " ON ( SA1.A1_FILIAL = '" + xFilial( "SA1" ) + "' " + CRLF
cQuery +=           " AND  SA1.A1_COD = NXA.NXA_CCLIEN " + CRLF
cQuery +=           " AND  SA1.A1_LOJA = NXA.NXA_CLOJA " + CRLF
cQuery +=           " AND  SA1.D_E_L_E_T_ = ' ' ) " + CRLF

cQuery +=      " LEFT JOIN " + RetSqlName( "RD0" ) + " RD0 " + CRLF
cQuery +=           " ON ( RD0.RD0_FILIAL = '" + xFilial( "RD0" ) + "' " + CRLF
cQuery +=           " AND  RD0.RD0_CODIGO = NXA.NXA_CPART " + CRLF
cQuery +=           " AND  RD0.D_E_L_E_T_ = ' ' ) " + CRLF

cQuery +=   " WHERE SE1.E1_ORIGEM IN ('JURA203','FINA040') " + CRLF

If !lChkEscrit
	cQuery += " AND SE1.E1_FILIAL = '" + xFilial( "SE1" ) + "' " + CRLF
EndIf

cQuery +=     " AND SE1.E1_TITPAI = '" + Space(TamSx3('E1_TITPAI')[1]) + "' " + CRLF

If lCliFat .And. !Empty(cCliente)
	cQuery += " AND NXA.NXA_CLIPG = '" + cCliente + "' " + CRLF
EndIf

If lCliFat .And. !Empty(cCliente) .And. !Empty(cLoja)
	cQuery += " AND NXA.NXA_LOJPG = '" + cLoja + "' " + CRLF
EndIf

If !lCliFat .And. !Empty(cCliente) .And. !Empty(cLoja) .And. !Empty(cCaso)
	cQuery += " AND NXC.NXC_CCLIEN = '" + cCliente + "' " + CRLF
	cQuery += " AND NXC.NXC_CLOJA  = '" + cLoja + "' " + CRLF
	cQuery += " AND NXC.NXC_CCASO  = '" + cCaso + "' " + CRLF
EndIf

DO CASE
Case nSituacao == 1 // Em atraso
	cQuery += " AND NXA.NXA_DTCANC = '" + cSpcDtCanc + "' " + CRLF
	cQuery += " AND SE1.E1_VENCTO < ( " + CRLF
	cQuery += " CASE " + CRLF
	cQuery +=     " WHEN SE1.E1_BOLETO = '1' THEN '" + DtoS(dDataBol) + "' " + CRLF
	cQuery +=     " WHEN SE1.E1_BOLETO = '2' THEN '" + DtoS(dDataDep) + "' " + CRLF
	cQuery +=     " ELSE '"+DtoS(dData)+"' " + CRLF
	cQuery += " END ) " + CRLF
	cQuery += " AND SE1.E1_SALDO > 0 " + CRLF
Case nSituacao == 2 // Pagas Parcial
	cQuery += " AND " + J243CpoQry("SALDO") + " > 0 " + CRLF
	cQuery += " AND " + J243CpoQry("SALDO") + " < ( " + J243CpoQry("VALORLIQ") + " + " + J243CpoQry("IMPOSTOS") + " ) " + CRLF
Case nSituacao == 3 // Pagas
	cQuery += " AND NXA.NXA_DTCANC = '" + cSpcDtCanc + "' " + CRLF
	cQuery += " AND " + J243CpoQry("SALDO") + " = 0 " + CRLF
Case nSituacao == 4 // Pendentes
	cQuery += " AND (NXA.NXA_DTCANC = '" + cSpcDtCanc + "' " + CRLF
	cQuery += " AND SE1.E1_VENCTO >= ( " + CRLF
	cQuery += " CASE " + CRLF
	cQuery +=     " WHEN SE1.E1_BOLETO = '1' THEN '" + DtoS(dDataBol) + "' " + CRLF
	cQuery +=     " WHEN SE1.E1_BOLETO = '2' THEN '" + DtoS(dDataDep) + "' " + CRLF
	cQuery +=     " ELSE '"+DtoS(dData)+"' " + CRLF
	cQuery += " END ) " + CRLF
	cQuery += " AND " + J243CpoQry("SALDO") + " = ( " + J243CpoQry("VALORLIQ") + " + " + J243CpoQry("IMPOSTOS") + " ) )" + CRLF
	cQuery +=  " OR (" + J243CpoQry("SALDO") + " > 0 " + CRLF
	cQuery += " AND " + J243CpoQry("SALDO") + " < ( " + J243CpoQry("VALORLIQ") + " + " + J243CpoQry("IMPOSTOS") + " ) )" + CRLF
Case nSituacao == 5 // Canceladas
	cQuery += " AND NXA.NXA_DTCANC <> '" + cSpcDtCanc + "' " + CRLF
	cQuery += " AND NXA.NXA_WO = '2' " + CRLF
Case nSituacao == 6 // Exceto Canceladas
	cQuery += " AND NXA.NXA_DTCANC = '" + cSpcDtCanc + "' " + CRLF
Case nSituacao == 7 // Canceladas por WO
	cQuery += " AND NXA.NXA_DTCANC <> '" + cSpcDtCanc + "' " + CRLF
	cQuery += " AND NXA.NXA_WO = '1' " + CRLF
ENDCASE

cQuery +=     " AND SE1.D_E_L_E_T_ = ' ' "

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} J243Legenda
Função de preenchimento da legenda do registros

@param TABCOB Tabela temporária
@param lWO    Indica se foi cancelada por WO (.T.) ou não (.F.)

@return cLegenda Código da legenda

@author Jorge Martins
@since 11/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J243Legenda(TABCOB, lWO)
	Local cLegenda := "0"

	// Legendas
	// A - Faturas em aberto
	// V - Faturas parcialmente pagas
	// P - Faturas totalmente pagas
	// C - Faturas canceladas
	// W - Faturas canceladas por WO

	DO CASE
	Case Empty((TABCOB)->NXA_COD) // Títulos sem fatura
		cLegenda := "0"

	Case Empty((TABCOB)->NXA_DTCANC) .AND. (TABCOB)->SALDO == ( (TABCOB)->VALORLIQ + (TABCOB)->IMPOSTOS ) // Faturas em aberto
		cLegenda := "A"

	Case Empty((TABCOB)->NXA_DTCANC) .AND. (TABCOB)->SALDO > 0 .AND. (TABCOB)->SALDO < ( (TABCOB)->VALORLIQ + (TABCOB)->IMPOSTOS ) // Faturas parcialmente pagas
		cLegenda := "V"

	Case Empty((TABCOB)->NXA_DTCANC) .AND. (TABCOB)->SALDO == 0 // Faturas totalmente pagas
		cLegenda := "P"

	Case !Empty((TABCOB)->NXA_DTCANC) .AND. !lWO // Faturas canceladas
		cLegenda := "C"

	Case !Empty((TABCOB)->NXA_DTCANC) .AND. lWO // Faturas canceladas por WO
		cLegenda := "W"

	OTHERWISE
		cLegenda := "0"
	ENDCASE

Return cLegenda

//-------------------------------------------------------------------
/*/{Protheus.doc} J243Situac
Função de preenchimento do campo de situação

@param TABCOB  Tabela temporária
@param lWO     Indica se foi cancelada por WO (.T.) ou não (.F.)
@param xAtraso Quantidade de dias para cálculo do atraso

@return cSituac Situação da fatura filtrada

@author Jorge Martins
@since 11/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J243Situac(TABCOB, lWO, xAtraso)
Local cSituac := "0"

// Situações
// 1 - Em atraso (Apresenta as parcelas que estão atrasadas (Atraso > 0) e que não foram totalmente pagas)
// 2 - Pagas Parcial (Apresenta somente as parcelas pagas das faturas que foram parcialmente pagas)
// 3 - Pagas (Apresenta as parcelas das faturas que foram totalmente pagas)
// 4 - Pendentes (Apresenta todas as parcelas de faturas que possuam valor a receber, mesmo as que ainda não estão vencidas)
// 5 - Canceladas (Apresenta todas as parcelas das faturas que estejam canceladas no SIGAPFS)
// 6 - Exceto Canceladas (Apresenta todas as parcelas exceto das faturas que estão canceladas no SIGAPFS)
// 7 - WO (Apresenta todas as parcelas das faturas que foram canceladas por WO no SIGAPFS)
// 8 - Todas (Apresenta todas as parcelas)

DO CASE
Case !Empty((TABCOB)->NXA_DTCANC) .AND. !lWO // Canceladas
	cSituac := STR0012 // "Canceladas"
	xAtraso := 0 // "Canceladas não tem atraso"

Case !Empty((TABCOB)->NXA_DTCANC) .AND. lWO // WO
	cSituac := STR0014 // "Canceladas por WO"
	xAtraso := 0 // "Canceladas por WO não tem atraso"

Case (TABCOB)->E1_SALDO > 0 .And. xAtraso > 0 // Em atraso
	cSituac := STR0008 // "Em atraso"

Case (TABCOB)->E1_SALDO == 0 // Pagas
	cSituac := STR0010 // "Pagas"
	xAtraso := 0 // "Pagas não tem atraso"

Case ( (TABCOB)->E1_VALOR - (TABCOB)->E1_SALDO ) > 0 // Pagas Parcial
	cSituac := STR0009 // "Parcialmente pagas"

Case (TABCOB)->E1_SALDO > 0 .And. xAtraso == 0 // Pendentes
	cSituac := STR0011 // "Pendentes"

OTHERWISE
	cSituac := STR0015 // "Todas"
ENDCASE

Return cSituac

//-------------------------------------------------------------------
/*/{Protheus.doc} J243Indice()
Criação dos índices de pesquisa do browse de cobrança

@return Array com indice para a função JurCriaTmp

@author Jorge Martins
@since 11/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J243Indice()
Local aIndice := {}

Aadd(aIndice, {Alltrim(RetTitle("E1_NUM"))+" + "+ Alltrim(RetTitle("E1_PARCELA")) , "E1_NUM+E1_PARCELA"   , TAMSX3("E1_NUM")[1] + TAMSX3("E1_PARCELA")[1] }) // Número do Titulo + Parcela
Aadd(aIndice, {Alltrim(RetTitle("NXA_CESCR"))+" + "+ Alltrim(RetTitle("NXA_COD")) , "NXA_CESCR+NXA_COD"   , TAMSX3("NXA_CESCR")[1] + TAMSX3("NXA_COD")[1] }) // Código Estritorio + Fatura
Aadd(aIndice, {Alltrim(RetTitle("NXA_COD"))                                       , "NXA_COD"             , TAMSX3("NXA_COD")[1]                          }) // Número da Fatura

Aadd(aIndice, {Alltrim(STR0035 + " + " + STR0036)                                 , "CODCLIFAT+LOJCLIFAT" , TAMSX3("A1_COD")[1]+TAMSX3("A1_LOJA")[1]      }) // Código + Loja do cliente Fatura
Aadd(aIndice, {Alltrim(STR0037)                                                   , "RAZSOCFAT"           , TAMSX3("A1_NOME")[1]                          }) // Nome do cliente Fatura
Aadd(aIndice, {Alltrim(STR0038 + " + " + STR0039)                                 , "CODCLIPAG+LOJCLIPAG" , TAMSX3("A1_COD")[1]+TAMSX3("A1_LOJA")[1]      }) // Código + Loja do cliente pagador
Aadd(aIndice, {Alltrim(STR0040)                                                   , "RAZSOCPAG"           , TAMSX3("A1_NOME")[1]                          }) // Nome do cliente pagador

Aadd(aIndice, {Alltrim(RetTitle("RD0_SIGLA"))                                     , "RD0_SIGLA"           , TAMSX3("RD0_SIGLA")[1]                        }) // Sigla do responsáve

Return aIndice

//-------------------------------------------------------------------
/*/{Protheus.doc} J243CpoQry()
Trecho de query de campos criados manualmente na tabela virtual

@param  cCampo Campo da query

@return cQuery Trecho da query referente ao campo indicado

@author Jorge Martins
@since 19/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J243CpoQry(cCampo)
Local cQuery := ""

Do Case
Case cCampo == 'SALDO'
	cQuery += " ( SELECT " + CRLF
	cQuery +=            " CASE " + CRLF
	cQuery +=                " WHEN NXA.NXA_COD IS NULL THEN 0 " + CRLF
	cQuery +=                " ELSE SUM(SE1S.E1_SALDO) " + CRLF
	cQuery +=            " END E1_SALDO " + CRLF
	cQuery +=     " FROM " + RetSqlName( "SE1" ) + " SE1S " + CRLF
	cQuery +=        " WHERE SE1S.E1_FILIAL = SE1.E1_FILIAL " + CRLF
	cQuery +=          " AND SE1S.E1_JURFAT = SE1.E1_JURFAT " + CRLF
	cQuery += " ) " + CRLF
Case cCampo == 'VALORLIQ'
	cQuery += " ( SELECT " + CRLF
	cQuery +=            " CASE " + CRLF
	cQuery +=                " WHEN NXA.NXA_COD IS NULL THEN 0 " + CRLF
	cQuery +=                " ELSE SUM(SE1V.E1_VALOR - ( SE1V.E1_IRRF + SE1V.E1_ISS + SE1V.E1_INSS + SE1V.E1_CSLL + SE1V.E1_COFINS + SE1V.E1_PIS )) " + CRLF
	cQuery +=            " END VALORLIQ " + CRLF
	cQuery +=     " FROM " + RetSqlName( "SE1" ) + " SE1V " + CRLF
	cQuery +=        " WHERE SE1V.E1_FILIAL = SE1.E1_FILIAL " + CRLF
	cQuery +=          " AND SE1V.E1_JURFAT = SE1.E1_JURFAT " + CRLF
	cQuery += " ) " + CRLF
Case cCampo == 'IMPOSTOS'
	cQuery += " ( SELECT " + CRLF
	cQuery +=            " CASE " + CRLF
	cQuery +=                " WHEN NXA.NXA_COD IS NULL THEN 0 " + CRLF
	cQuery +=                " ELSE SUM(SE1I.E1_IRRF + SE1I.E1_ISS + SE1I.E1_INSS + SE1I.E1_CSLL + SE1I.E1_COFINS + SE1I.E1_PIS) " + CRLF
	cQuery +=            " END IMPOSTOS " + CRLF
	cQuery +=     " FROM " + RetSqlName( "SE1" ) + " SE1I " + CRLF
	cQuery +=        " WHERE SE1I.E1_FILIAL = SE1.E1_FILIAL " + CRLF
	cQuery +=          " AND SE1I.E1_JURFAT = SE1.E1_JURFAT " + CRLF
	cQuery += " ) " + CRLF
EndCase

Return cQuery

//-------------------------------------------------------------------
/*/ { Protheus.doc } J243IncCob(oTmpTit, oBrw243)
Função chamar a inclusão de cobrança em lote

@param oTmpTit Objeto da tabela temporaria de titulos
@param oBrw243 Objeto do browser de titulos

@author bruno.ritter
@since 29/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J243IncCob(oTmpTit, oBrw243)
Local cTabTemp   := oTmpTit:GetRealName()
Local cQuery     := ""
Local cQryRes    := Nil
Local lInvert    := oBrw243:IsInvert()
Local cMarca     := oBrw243:Mark()

	cQuery := "SELECT E1_FILIAL, E1_NUM, E1_PREFIXO, E1_PARCELA, E1_TIPO FROM "+cTabTemp+" WHERE OK " + Iif(lInvert, "<>", "=" ) + " '" + cMarca + "'"
	cQuery := ChangeQuery(cQuery, .F.)

	cQryRes := GetNextAlias()
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

	If (cQryRes)->( EOF() )
		JurMsgErro(STR0046,,STR0047) // "Nenhum registro foi marcado." "Selecione ao menos um registro para executar essa operação."
	Else
		If J244BrwInc(cQryRes)
			TCSQLExec("UPDATE "+cTabTemp+" SET OK = ' '") //Usar TCSQLExec apenas na tabela temporária criada pelo FWTemporaryTable()

			oBrw243:SetInvert(.F.)
			oBrw243:Refresh(.T.)
		EndIf
	EndIf
	(cQryRes)->( DbCloseArea() )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J243AC8Brw()
Rotina auxiliar para criar o browser dos contatos.

@param

@return aRet  Array auxiliar para rotina JurCriatmp()
		aRet[1] Array com a estrutura de campos adicional
		aRet[2] Array com os campos que devem aparecer no Browse
		aRet[3] Array com os campos que não devem aparecer no Browse
		aRet[4] String com o Select para alimentar o browse de contatos

@author Luciano Pereira dos Santos
@since 19/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J243SU5Brw()
Local aRet       := {}
Local cQuery     := ''
Local aOpcoes    := STRTOKARR(JurX3cBox('U5_ATIVO'), ";")
Local aCmpAcBrw  := {} // Campos que devem aparecer no Browse
Local aCmpNotBrw := {} // Campos que não devem aparecer no Browse
Local aStruAdic  := {} // Estrutura adicional
Local aIndice    := {}
Local nI         := 0
Local nPos       := 0
Local cWhen      := ''
Local cThen      := ''

cQuery := " SELECT AC8.AC8_FILIAL, AC8.AC8_FILENT, AC8.AC8_ENTIDA, AC8.AC8_CODENT, SU5.U5_CODCONT, " + CRLF
cQuery +=        " SU5.U5_CONTAT, SU5.U5_DDD, SU5.U5_FONE, SU5.U5_FCOM1, SU5.U5_EMAIL, SU5.U5_END, " + CRLF
cQuery +=        " SU5.U5_BAIRRO, SU5.U5_MUN, SU5.U5_EST, SU5.U5_CEP, SU5.U5_TIPO, SU5.R_E_C_N_O_ RECNO, " + CRLF
cQuery +=        " CASE " + CRLF
cQuery +=            " WHEN SYA.YA_DESCR IS NULL THEN ' ' " + CRLF
cQuery +=            " ELSE SYA.YA_DESCR " + CRLF
cQuery +=        " END PAIS, " + CRLF
cQuery +=        " CASE "+CRLF
For nI := 1 To Len(aOpcoes)
	nPos   := At('=',aOpcoes[nI])
	cWhen  := LEFT(aOpcoes[nI], nPos-1)
	cThen  := RIGHT(aOpcoes[nI], Len(aOpcoes[nI])-nPos)
	cQuery +=     " WHEN SU5.U5_ATIVO = '"+cWhen+"' THEN '"+cThen+"' "+CRLF
Next nI
cQuery +=        " ELSE ' ' END ATIVO "+CRLF
cQuery += " FROM " + RetSqlName("SU5") + " SU5 " + CRLF
cQuery += " INNER JOIN " + RetSqlName("AC8") + " AC8 " + CRLF
cQuery +=        " ON (AC8.AC8_FILIAL = '" + xFilial("AC8") + "' "  + CRLF
cQuery +=        " AND AC8.AC8_ENTIDA = 'SA1' "
cQuery +=        " AND AC8.AC8_CODCON = SU5.U5_CODCONT " + CRLF
cQuery +=        " AND AC8.D_E_L_E_T_ = ' ') "
cQuery += " LEFT JOIN " + RetSqlName("SYA") + " SYA "  + CRLF
cQuery +=       " ON (SYA.YA_FILIAL = '" + xFilial("SYA") + "'"  + CRLF
cQuery +=       " AND SU5.U5_PAIS = SYA.YA_CODGI " + CRLF
cQuery +=       " AND SYA.D_E_L_E_T_ = ' ') "  + CRLF
cQuery += " WHERE SU5.U5_FILIAL = '" + xFilial("SU5") + "'"  + CRLF
cQuery +=   " AND SU5.D_E_L_E_T_ = ' ' "  + CRLF

aCmpAcBrw := {"U5_CODCONT", "U5_CONTAT", "U5_DDD", "U5_FONE", "U5_FCOM1", "U5_EMAIL", "U5_END", "U5_BAIRRO", "U5_MUN", "U5_EST", "U5_CEP", "U5_ATIVO"}

aCmpNotBrw :={"AC8_FILENT", "AC8_ENTIDA", "AC8_CODENT"}

Aadd(aStruAdic, { "PAIS"  , STR0049                       , "C", TAMSX3("YA_DESCR")[1],  0, "" } ) // "País"
Aadd(aStruAdic, { "ATIVO" , Alltrim(RetTitle("U5_ATIVO")) , "C", 10                   ,  0, "" } ) // "Ativo"
Aadd(aStruAdic, { "RECNO" , ""                            , "N", 16                   ,  0, "" } ) // "Renco"

Aadd(aIndice, {Alltrim(RetTitle("U5_CODCONT")), "U5_CODCONT", TAMSX3("U5_CODCONT")[1] }) // Codigo do Contato
Aadd(aIndice, {Alltrim(RetTitle("U5_CONTAT")) , "U5_CONTAT" , TAMSX3("U5_CONTAT")[1]  }) // Nome do Contato

aRet := {aStruAdic, aCmpAcBrw, aCmpNotBrw, cQuery, aIndice}

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J243SU5Opt(nRecno, oBrwContat, aCampos)
Rotina alteração/visualização do browser dos contatos.

@param TABSU5      Area da tabela temporaria de contatos (SU5)
@param oBrwContat  Browser da tabela de contatos (SU5)
@param aCampos     array de campos para atualizar a tabela temporaria
@param nOption     Opção de ação do browser Ex: 2- Visualizar; 4 - Alterar
@return Nil

@author Luciano Pereira dos Santos
@since 01/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J243SU5Opt(TABSU5, oBrwContat, aCampos, nOption)
Local aArea    := GetArea()
Local aAreaSU5 := SU5->(GetArea())
Local nRecno   := (TABSU5)->RECNO
Local nI       := 0
Local cPais    := ''
Local cAtivo   := ''

SU5->(DBGoto(nRecno))

If nOption == 2

	INCLUI := .F.
	ALTERA := .F.

	A70VISUAL('SU5',nRecno, nOption)

ElseIf nOption == 4

	INCLUI := .F.
	ALTERA := .T.

	A70ALTERA('SU5', nRecno, nOption)

	cPais   := JurGetDados("SYA",1, xFilial("SYA")+SU5->U5_PAIS,"YA_DESCR")
	cAtivo  := JurInfBox('U5_ATIVO', SU5->U5_ATIVO )

	RecLock(TABSU5, .F.)
	For nI := 1 to Len(aCampos)
		(TABSU5)->(FieldPut(FieldPos(aCampos[nI]), SU5->(FieldGet(FieldPos(aCampos[nI]))) ) )
	Next nI
	(TABSU5)->(FieldPut(FieldPos("PAIS") , cPais  ))
	(TABSU5)->(FieldPut(FieldPos("ATIVO"), cAtivo ))

	(TABSU5)->(MsUnLock())

	oBrwContat:Refresh()

EndIf

RestArea(aAreaSU5)
RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J243SE1Opt(cSE1Chave, nOption )
Rotina para abrir a visualização dos titulos ou para chamar a demonstração
dos documentos relacionados da fatura.

@param cSE1Chave   Chave da tabela SE1 na ordem 1
@param nOption     Opção de ação onde 2=Visualizar e 1=Docs Relacionados

@return Nil

@author Luciano Pereira dos Santos
@since 01/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J243SE1Opt(cSE1Chave, nOption)
Local aArea    := GetArea()
Local aAreaSE1 := SE1->(GetArea())
Local cFilAtu  := cFilAnt

Default cSE1Chave := ""
Default nOption   := "2"

If !Empty(cSE1Chave)

	SE1->(DbSetOrder(1)) //E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO
	If SE1->(DbSeek(cSE1Chave))
		If nOption == 1 // Visualizar
			JurDocVinc()
		ElseIf nOption == 2 // Docs Relacionados da Fatura
			cCadastro := STR0053 //"Visualizar título" (A função AxVisual() precisa dessa variável estatica)
			cFilAnt := SE1->E1_FILIAL
			SE1->( AxVisual( "SE1", SE1->(Recno()) , nOption ) )
			cFilAnt := cFilAtu
		EndIf
	EndIf

EndIf

RestArea(aAreaSE1)
RestArea(aArea)

Return