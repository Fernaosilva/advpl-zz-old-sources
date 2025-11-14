#INCLUDE "agra650.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

Static __cUserBenf := ""
Static __lTemCodUni := .F.

/**---------------------------------------------------------------------
{Protheus.doc} AGRA650
Manutenção de blocos

@param: Nil
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA650
---------------------------------------------------------------------**/
Function AGRA650()
	Private oBrowse  := Nil
    

	__cUserBenf := A655GETUNB()// Busca a unidade de beneficiamento

	//Instancia o objeto Browse
	oBrowse :=  FWMBrowse():New()
	oBrowse:SetAlias('DXD')
	oBrowse:SetDescription( STR0001 ) //"Manutenção de Blocos"

	If !Empty(__cUserBenf)
		oBrowse:SetFilterDefault( " DXD_CODUNB = '" + A655GETUNB() + "' " )
	Endif

	//Adiciona lengedas
	oBrowse:AddLegend( "DXD_QTDVNC = 0"			, "GREEN"	, STR0002 	) //"Vazio"
	oBrowse:AddLegend( "DXD_QTDVNC < DXD_QTDMAX", "YELLOW"	, STR0003	) //"Iniciado"
	oBrowse:AddLegend( "DXD_QTDVNC = DXD_QTDMAX", "RED"	    , STR0004	) //"Finalizado"
    
    If DXD->(ColumnPos("DXD_CODUNI")) > 0
       __lTemCodUni := .T.
    EndIf
    
	//Ativa o Browse
	oBrowse:Activate()
	SetKey( K_CTRL_F8, Nil )
	SetKey( VK_F12, Nil )
Return

/**---------------------------------------------------------------------
{Protheus.doc} MenuDef
Menu Padrão da rotina

@param: Nil
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA650
---------------------------------------------------------------------**/
Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina Title STR0005		Action 'VIEWDEF.AGRA650' 	OPERATION 2  ACCESS 0 //"Visualizar"
	ADD OPTION aRotina Title STR0006		Action 'VIEWDEF.AGRA650' 	OPERATION 3  ACCESS 0 //"Incluir"
	ADD OPTION aRotina Title STR0007		Action 'VIEWDEF.AGRA650'	OPERATION 4  ACCESS 0 //"Alterar"
	ADD OPTION aRotina Title STR0008		Action 'VIEWDEF.AGRA650'	OPERATION 5  ACCESS 0 //"Excluir"
	ADD OPTION aRotina Title STR0009		Action 'AGRA650PRc'			OPERATION 4  ACCESS 0 //"Reclassificar"
	ADD OPTION aRotina Title STR0010		Action 'AGRA650BLC(1)'		OPERATION 4  ACCESS 0 //"Incluir Fardos"
	ADD OPTION aRotina Title STR0038	    Action 'AGRA650BLC(3)'		OPERATION 4  ACCESS 0 //"Consulta Fardos"
	ADD OPTION aRotina Title STR0011		Action 'AGRA650BLC(2)'		OPERATION 4  ACCESS 0 //"Excluir Fardos"
	If __lTemCodUni
		ADD OPTION aRotina Title STR0039	Action 'AGRA650BLT()'		OPERATION 10 ACCESS 0 //"Imprimir bloco
		ADD OPTION aRotina Title STR0047	Action 'AGRA650BLR()'		OPERATION 9  ACCESS 0 //"Imprimir etiqueta
	Else
		ADD OPTION aRotina Title "Imprimir"	Action 'AGRAR650'			OPERATION 8 ACCESS 0 //"Imprimir
	EndIf	

Return aRotina

/**---------------------------------------------------------------------
{Protheus.doc} ModelDef
Retorna o modelo de Dados da rotina Cadastro de Romaneios

@param: Nil
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA650
---------------------------------------------------------------------**/
Static Function ModelDef()
	Local oModel   	:= Nil
	Local oStruDXD 	:= FwFormStruct( 1, "DXD" )//Bloco

	// Instancia o modelo de dados
	oModel := MpFormModel():New( 'AGRA650',{ |oModel| AGRA650PRE(oModel) } ,  , , /*bCancel*/ )
	oModel:SetDescription( STR0012 ) //"Modelo de dados dos Blocos"

	// Adiciona os campos da Field
	oModel:AddFields( 'CABEC', /*cOwner*/, oStruDXD )
	oModel:GetModel( "CABEC" ):SetDescription( STR0013 ) //"Dados do bloco"

	// Seta chave primaria
	oModel:SetPrimaryKey( {"DXD_FILIAL","DXD_SAFRA","DXD_CODIGO"} )

	oModel:SetVldActivate( { | oModel | A650ACTIVE(oModel) } )
Return oModel

/**---------------------------------------------------------------------
{Protheus.doc} ViewDef
Retorna a View (tela) da rotina manutenção de blocos

@param: Nil
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA650
---------------------------------------------------------------------**/
Static Function ViewDef()
	Local oView		:= Nil
	Local oModel	:= FwLoadModel( "AGRA650" )
	Local oStruDXD 	:= FwFormStruct( 2, "DXD" )//Bloco

	//------------------
	// Instancia a View
	//------------------
	oView := FwFormView():New()

	//-------------------------------------------
	// Remove campos da estrurura da view
	//-------------------------------------------
	If !Empty(__cUserBenf)
		oStruDXD:RemoveField( "DXD_CODUNB" )
	Endif

	//-------------
	//Seta o Model
	//-------------
	oView:SetModel( oModel )

	//----------------------------
	// Adiciona os campos da View
	//----------------------------
	oView:AddField( 'VIEW_DXD', oStruDXD, 'CABEC' )

	//------------
	// Cria o Box
	//------------
	oView:CreateHorizontalBox( 'TOTAL', 100 )

	//------------
	// Seta Owner
	//------------
	oView:SetOwnerView( 'VIEW_DXD', 'TOTAL' )

Return oView

/**---------------------------------------------------------------------
{Protheus.doc} A650ACTIVE
Valida a ativação do modelo de dados

@param: oModel - Modelo de dados da rotina
@author: Aecio Ferreira Gomes
@since: 28/12/2012
@Uso: AGRA650
---------------------------------------------------------------------**/
Static Function A650ACTIVE(oModel)
	Local lRet		:= .T.
	Local cQry		:= ""
	Local cAliasQry := ""

	If oModel:GetOperation() == 5

		cAliasQry := GetNextAlias()

		cQry := "SELECT COUNT(DISTINCT DXI_ETIQ) QTD "
		cQry += "FROM " + RetSqlName("DXI") + " DXI "
		cQry += "WHERE DXI.DXI_FILIAL 	= 	'"+xFilial("DXI")+"' "
		cQry += "AND DXI.DXI_BLOCO 		= 	'"+DXD->DXD_CODIGO+"' "
		cQry += "AND DXI.DXI_SAFRA 		= 	'"+DXD->DXD_SAFRA+"' "
		cQry += "AND DXI.DXI_CODRES 	<> 	'' "
		cQry += "AND DXI.D_E_L_E_T_ 	= 	''"

		cQry := ChangeQuery( cQry )

		dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )

		If (cAliasQry)->QTD	 > 0
			Help(,,STR0014,, STR0015,1,0) //"Atenção"###"Existem fardos pertencentes a este Bloco reservados para um contrato, este Bloco não pode ser excluido!"
			lRet := .F.
		EndIf

	EndIf
Return(lRet)

/**---------------------------------------------------------------------
{Protheus.doc} AGRA650BLC
Retorna a View (tela) da rotina manutenção de blocos

@param: nOpc - Tipo de operação 1=Incluir Fardos; 2=Excluir Fardos; 3=Consulta Fardos
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA650
---------------------------------------------------------------------**/
Function AGRA650BLC(nOpc)
	Local oModel 	:= FWLoadModel("AGRA650")
	Local oAux 		:= oModel:GetModel("CABEC")
	Local oBrw		:= Nil
	Local oDlg		:= Nil
	Local oFWL		:= Nil
	Local oSize		:= Nil
	Local oWind		:= Nil
	Local aCoors	:= FWGetDialogSize( oMainWnd )
	Local aHeader	:= {}
	Local aCols		:= {}
	Local aArea		:= GetArea()
	Local aPergs	:= {}
	Local aRet		:= {}
	Local cAliasQry	:= ""
	Local cQry		:= ""
	Local nOpcA     := 0
	Local lRet		:= .T.
	Local nQtdFardo	:= Space(4)

	Private oOK			:= LoadBitmap(GetResources(),'LBOK')
	Private oNo   		:= LoadBitmap(GetResources(),'LBNO')
	Private nQtde		:= 0
	Private lMarcaTudo 	:= .F.

	//-------------------------
	// Ativa o modelo de dados
	//-------------------------
	lRet := oModel:Activate()

	//------------------------------------
	// se o campo variedade estiver vazio
	//------------------------------------
	If lRet .And. nOpc == 1
		//---------------------------------------
		// Adciona perguntas ao array da parambox
		//---------------------------------------
		aAdd( aPergs ,{1,STR0040, CriaVar("DXI_CODIGO", .F.),"@!",'.T.',,'.T.',TamSX3("DXI_CODIGO")[1],.F.}) //"Fardo De	"
		aAdd( aPergs ,{1,STR0041,CriaVar("DXI_CODIGO", .F.),"@!",'.T.',,'.T.',TamSX3("DXI_CODIGO")[1],.F.}) //"Fardo Ate "

		if Empty(FwFldGet("DXD_CODVAR"))
			aAdd( aPergs ,{1,STR0016, CriaVar("DXI_CODVAR", .F.),"@!",'.T.','NNV','.T.',TamSX3("DXI_CODVAR")[1],.F.}) //"Variedade De	"
			aAdd( aPergs ,{1,STR0017, CriaVar("DXI_CODVAR", .F.),"@!",'.T.','NNV','.T.',TamSX3("DXI_CODVAR")[1],.F.}) //"Variedade Ate "
		EndIf

		aAdd( aPergs ,{1,STR0037,CriaVar("DXI_PRENSA", .F.) ,"@!",'.T.',,'.T.',TamSX3("DXI_PRENSA")[1],.F.})
		//--------------------------------------
		// Chama tela de parametros da parambox
		//--------------------------------------
		lRet := ParamBox(aPergs ,STR0018,@aRet) //"Parametros "
	EndIf

	//---------------------
	// Opção Incluir Fardos
	//---------------------
	If lRet .And. nOpc == 1

		If lRet

			cAliasQry := GetNextAlias()

			cQry := "SELECT * FROM "+ RetSqlName("DXI") + " DXI "
			cQry += "WHERE DXI.DXI_FILIAL	= '"+xFilial("DXI")+"' "
			cQry += "AND DXI.DXI_CLACOM 	= '"+oAux:GetValue('DXD_CLACOM')+"' "
			cQry += "AND DXI.DXI_SAFRA		= '"+oAux:GetValue('DXD_SAFRA')+"' "

			//--------------------------------------------------------------------------------
			// Caso o campo Produtor esteja em branco, considera todos os produtores
			//--------------------------------------------------------------------------------
			IF !Empty(oAux:GetValue('DXD_PRDTOR'))
				cQry += "AND DXI.DXI_PRDTOR		= '"+oAux:GetValue('DXD_PRDTOR')+"' "
			endif
			if !Empty(oAux:GetValue('DXD_LJPRO'))
				cQry += "AND DXI.DXI_LJPRO		= '"+oAux:GetValue('DXD_LJPRO')+"' "
			endif
			//--------------------------------------------------------------------------------
			// Caso o campo Fazenda esteja em branco, considera todas as fazendas do produtor
			//--------------------------------------------------------------------------------
			If !Empty( oAux:GetValue('DXD_FAZ') )
				cQry += "AND DXI.DXI_FAZ		= '"+oAux:GetValue('DXD_FAZ')+"' "
			EndIf

			//--------------------------------------------------------------------
			// Considera as perguntas somente se o campo Variedade estiver vazio
			//--------------------------------------------------------------------
			If !Empty(oAux:GetValue("DXD_CODVAR"))
				cQry += "AND DXI.DXI_CODVAR = '"+oAux:GetValue("DXD_CODVAR")+"' "
				cQry += "AND DXI_PRENSA  = '"+aRet[3]+"'"
			Else
				cQry += "AND DXI.DXI_CODVAR BETWEEN '"+aRet[3]+"' AND '"+aRet[4]+"' "
				if (!Empty(aRet[5]), cQry += "AND DXI_PRENSA  = '"+aRet[5]+"'",)
			EndIf

			//--------------------------------------------------------------------
			// Considera as perguntas somente se o campo Fardo não estiver vazio
			//--------------------------------------------------------------------
			cQry += "AND DXI.DXI_CODIGO BETWEEN '"+aRet[1]+"' AND '"+aRet[2]+"' "
			cQry += "AND DXI.DXI_BLOCO	= '' "

			If !Empty(oAux:GetValue('DXD_CODUNB'))
				cQry += "AND DXI.DXI_CODUNB	= '"+oAux:GetValue('DXD_CODUNB')+"' "
			endif

			cQry += "AND DXI.D_E_L_E_T_	= '' "
			cQry += "ORDER BY DXI.DXI_CODIGO"

			cQry := ChangeQuery( cQry )

			dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )

			//Seleciona a tabela
			dbSelectArea(cAliasQry)
			dbGoTop()
			If (cAliasQry)->(Eof()) .AND. Empty((cAliasQry)->DXI_SAFRA)
				Help(,,STR0014,, STR0044,1,0)//"Atenção"##"Não existem fardos pendentes para blocagem conforme os dados de classificação comercial, produtor, loja e fazenda informados no bloco"
				lRet := .F.
			EndIf
		EndIf
		//---------------------
		// Opção Excluir Fardos
		//---------------------
	ElseIf lRet .And. nOpc == 2

		cAliasQry := GetNextAlias()
		cQry := "SELECT * FROM "+ RetSqlName("DXI") + " DXI "
		cQry += "WHERE	DXI.DXI_FILIAL 	= 	'"+xFilial("DXI")+"' "
		cQry += "AND	DXI.DXI_BLOCO 	= 	'"+oAux:GetValue('DXD_CODIGO')+"' "
		cQry += "AND	DXI.DXI_SAFRA 	= 	'"+oAux:GetValue('DXD_SAFRA')+"' "
		cQry += "AND	DXI.D_E_L_E_T_ 	= '' "

		cQry := ChangeQuery( cQry )

		dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )

		If (cAliasQry)->(Eof())
			Help(,,STR0014,, STR0019,1,0) //"Não foram encontratos fardos disponiveis para desvincular do bloco!"
			lRet := .F.
		EndIf
	ElseIf lRet .And. nOpc == 3

		cAliasQry := GetNextAlias()
		cQry := "SELECT * FROM "+ RetSqlName("DXI") + " DXI "
		cQry += "WHERE	DXI.DXI_FILIAL 	= 	'"+xFilial("DXI")+"' "
		cQry += "AND	DXI.DXI_BLOCO 	= 	'"+oAux:GetValue('DXD_CODIGO')+"' "
		cQry += "AND	DXI.DXI_SAFRA 	= 	'"+oAux:GetValue('DXD_SAFRA')+"' "
		cQry += "AND	DXI.D_E_L_E_T_ 	= '' "

		cQry := ChangeQuery( cQry )

		dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )

		If (cAliasQry)->(Eof()) .AND. Empty((cAliasQry)->DXI_CLACOM)
			Help(,,STR0014,, STR0035,1,0) //"Não foram encontratos fardos disponiveis para consulta do bloco!"
			lRet := .F.
		EndIf
	EndIf

	If lRet
		DEFINE MSDIALOG oDlg TITLE STR0020 FROM aCoors[1], aCoors[2] TO aCoors[3], aCoors[4] PIXEL //"Blocagem de Fardos"

		// Instacia o componete TFont para definir o tamanho da  fonte
		oFont := TFont():New('Arial',,-12,.T.)

		//----------------------------------------------------------------------------------------------
		// Monta Browse de Fardos pendentes para seleção na coluna esquerda da divisão do panel inferior
		// Cria janela no panel para adicionar posteriormente o Browse
		//----------------------------------------------------------------------------------------------
		oFWL := FWLayer():New()
		oFWL:init( oDlg, .F. )
		oFWL:addCollumn( "TOTAL", 100,.T. )
		oFWL:addWindow( "TOTAL", "W1", If (nOpc == 1,STR0021, STR0022),90, .F., .F. ) //"Marque os itens e confirme para adicionar no bloco"###"Marque os itens e confirme para retirar do Bloco"
		oWind := oFWL:getWinPanel ( "TOTAL", "W1" )

		//---------------------
		// Calcula dimenssoes
		//---------------------
		oSize := FwDefSize():New(.T.)
		oSize:AddObject( "PANEL",  100,100, .T., .T. ) // Totalmente dimensionavel
		oSize:SetWindowSize({0,0,oWind:NHEIGHT,oWind:NWIDTH})
		oSize:lProp 	:= .T.
		oSize:aMargins  := { 3, 3, 3, 3 }
		oSize:Process()

		//------------------------
		//Cria o Browse na janela
		//------------------------
		aHeader	:= AGRMontaHd("DXI")
		oBrw:= MSNewGetDados():New(oSize:aPosObj[1,1],oSize:aPosObj[1,2],oSize:aPosObj[1,3],oSize:aPosObj[1,4],0,'','','',{},,,,,,oWind,aHeader,aCols)
		oBrw:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		oBrw:oBrowse:bldblclick := {|| MarcaUm(@oBrw, nOpc)}
		AGRMTACOLS(@oBrw, cAliasQry)

		cCss := "QPushButton{ border-radius: 3px;border: 1px solid #000000; background-color: #6E7D81;  }"
		oBotTodos := TButton():New(0,0,'',oWind,{|| (lMarcaTudo := !lMarcaTudo, MarcaTudo(lMarcaTudo,oBrw,nOpc))},8,14.5,,,.F.,.T.,.F.,,.F.,,,.F.)
		oBotTodos:SetCSS( cCss )

		ACTIVATE MSDIALOG oDlg CENTER ON INIT EnchoiceBar(oDlg,{|| If( A650VLDOK(oBrw, nOpc), (nOpcA:= 1, oDlg:End()), .F.)},{|| nOpcA:= 2, oDlg:End()})

		If nOpcA == 1 .And. nOpc != 3
			Begin Transaction
				AGRGrvBlc(oBrw, nOpc)
			End Transaction
		EndIf
	EndIf

	RestArea(aArea)
Return

/**---------------------------------------------------------------------
{Protheus.doc} AGRMontaHd
Monta a estrutura do aHeader para MsNewGetdados

@param: cAlias - Alias da Tabela para montagem da estrutura de dados
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA650
---------------------------------------------------------------------**/
Static Function AGRMontaHd(cAlias)
	Local aArea 	:= GetArea()
	Local aAHeader	:= {}
	Local nUsado	:= 0

	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek(cAlias)
	Aadd(aAHeader, {" ","MARCA",'@BMP',2,0,".T." ,,"C","",,,})
	Aadd(aAHeader, {" ","LEG",'@BMP',2,0,".T." ,,"C","",,,})
	While !Eof() .and. SX3->X3_ARQUIVO == cAlias

		If cAlias == "DXI" .And. !(Alltrim(SX3->X3_CAMPO) $ "DXI_CODIGO|DXI_PSLIQU|DXI_SAFRA|DXI_ETIQ|DXI_CLAVIS|DXI_CLACOM|DXI_PRENSA")
			DbSkip()
			Loop
		EndIf
		If X3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL .and. SX3->X3_CONTEXTO # "V"
			nUsado++
			Aadd(aAHeader,{Trim(X3Titulo()),;
			SX3->X3_CAMPO,;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			.T.,;
			"",;
			SX3->X3_TIPO,;
			"",;
			"" })
		EndIf
		DbSkip()
	End

	RestArea(aArea)
Return(aAHeader)

/**---------------------------------------------------------------------
{Protheus.doc} A650VLDOK
Validação da confirmação da tela de inclusão e exclusão de fardos

@param: 	oBrowse - Browse da rotina
@param: 	nOpc - Operação da Rotina 1=Incluir Fardos; 2= Excluir Fardos
@author: 	Aecio Ferreira Gomes
@since: 	28/12/2012
@Uso: 		Generico
---------------------------------------------------------------------**/
Static Function A650VLDOK(oBrowse, nOpc)
	Local lRet		:= .T.
	Local nCont 	:= 0
	Local nQtdVinc  := AGRA650QTD() // Quantidade de fardos vinculados
	Local nX		:= 0

	If nOpc == 1
		//--------------------------------------
		// Soma a quantidade de fardos marcados
		//--------------------------------------
		For nX:= 1 To Len(oBrowse:aCols)
			If oBrowse:aCols[nX,1]:CNAME == "LBNO"
				Loop
			EndIf
			nCont ++
		Next nX

		//-------------------------------------
		// Valida a capacidade máxima do bloco
		//-------------------------------------
		If (nQtdVinc+nCont) > DXD->DXD_QTDMAX
			Help(,,STR0023,, STR0024,1,0) //"Capacidade Máxima"###"A quantidade de fardos marcados superou a capacidade máxima do bloco"
			lRet := .F.
		EndIf
	EndIf
Return lRet

/**---------------------------------------------------------------------
{Protheus.doc} AGRGrvBlc
Atualiza tabela de dados dos itens Blocados

@param: oBrw - Browse da rotina
@param: nOpc - Operação da Rotina 1=Incluir Fardos; 2=Excluir Fardos
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA650
---------------------------------------------------------------------**/
Static Function AGRGrvBlc(oBrw, nOpc)
	Local aAreaDXI	:= DXI->(GetArea())
	Local aHeader	:= oBrw:aHeader
	Local aCols		:= oBrw:aCols
	Local nX		:= 0
	Local lRet		:= .T.
	Local nPosEtiq	:= aScan(aHeader, {|x| Alltrim(x[2]) == "DXI_ETIQ"})
	Local nPosSafra	:= aScan(aHeader, {|x| Alltrim(x[2]) == "DXI_SAFRA"})
	Local cFdIni    := ""
	Local cFdFin	:= ""
	Local cAliasQry	:= ""
	Local cQry		:= ""

	//-------------------------------------------
	// Faz o relacionamento entre o bloco e fardo
	//-------------------------------------------
	DXI->(dbSetOrder(1))
	For nX:= 1 To Len(aCols)
		If aCols[nX,1]:CNAME == "LBNO"
			Loop
		EndIf
		If DXI->(dbSeek(xFilial("DXI")+aCols[nX,nPosSafra]+aCols[nX,nPosEtiq]))
			RecLock("DXI", .F.)
			DXI->DXI_BLOCO  := If(nOpc == 1,DXD->DXD_CODIGO,CriaVar("DXI_BLOCO",.F.) )

			if DXI->(ColumnPos("DXI_CODREG")) > 0
				DXI->DXI_CODREG := If(nOpc == 2,"",DXD->DXD_CODREG )
			endIf

			MsUnlock()
		EndIf
	Next nX

	if DXD->(ColumnPos("DXD_FDINI")) > 0
		cAliasQry := GetNextAlias()
		cQry := "SELECT MIN(DXI.DXI_CODIGO) AS FDINI "
		cQry += "  FROM "+ RetSqlName("DXI") + " DXI "
		cQry += " WHERE	DXI.DXI_FILIAL 	= 	'"+xFilial("DXI")+"' "
		cQry += "   AND	DXI.DXI_BLOCO 	= 	'" + DXD->DXD_CODIGO + "' "
		cQry += "   AND	DXI.DXI_SAFRA 	= 	'" + DXD->DXD_SAFRA + "' "

		If !Empty(DXD->DXD_CODUNB)
			cQry += "AND DXI.DXI_CODUNB = '"+DXD->DXD_CODUNB+"' "
		Endif

		cQry += "   AND	DXI.D_E_L_E_T_ 	= '' "

		cQry := ChangeQuery( cQry )

		dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )

		If !(cAliasQry)->(Eof())
			cFdIni := (cAliasQry)->FDINI
		EndIf

		cAliasQry := GetNextAlias()
		cQry := "SELECT MAX(DXI.DXI_CODIGO) AS FDFIN "
		cQry += "  FROM "+ RetSqlName("DXI") + " DXI "
		cQry += " WHERE	DXI.DXI_FILIAL 	= 	'"+xFilial("DXI")+"' "
		cQry += "   AND	DXI.DXI_BLOCO 	= 	'" + DXD->DXD_CODIGO + "' "
		cQry += "   AND	DXI.DXI_SAFRA 	= 	'" + DXD->DXD_SAFRA + "' "

		If !Empty(DXD->DXD_CODUNB)
			cQry += "AND DXI.DXI_CODUNB = '"+DXD->DXD_CODUNB+"' "
		Endif

		cQry += "   AND	DXI.D_E_L_E_T_ 	= '' "

		cQry := ChangeQuery( cQry )

		dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )

		If !(cAliasQry)->(Eof())
			cFdFin := (cAliasQry)->FDFIN
		EndIf
	endIf

	//-------------------------------------------
	// Atualiza a quantidade de fardos do bloco
	//-------------------------------------------
	RecLock("DXD",.F.)
		DXD->DXD_QTDVNC := AGRA650QTD()

		if DXD->(ColumnPos("DXD_FDINI")) > 0
			DXD->DXD_FDINI  := cFdIni
			DXD->DXD_FDFIN  := cFdFin
		endIf

	DXD->(MsUnlock())

	RestArea(aAreaDXI)
Return

/**---------------------------------------------------------------------
{Protheus.doc} AGRMTACOLS
Carrega aCols

@param: oBrowse - Browse da rotina
@param: cAlias - Arquivo temporario com os dados filtrados
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA650
---------------------------------------------------------------------**/
Static Function AGRMTACOLS(oBrowse, cAlias)
	Local aHeader	:= oBrowse:aHeader
	Local aCols		:= {}
	Local aArea		:= GetArea()
	Local nI, nLen	:= 0
	Local oVerde	:= LoadBitmap( GetResources(), "br_verde_ocean" )
	Local oVermelho	:= LoadBitmap( GetResources(), "br_vermelho_ocean" )

	While (cAlias)->(!Eof())

		AADD(aCols,Array(Len(aHeader)+1))
		nLen := Len(aCols)

		For nI:= 1 To Len(aHeader)
			If aHeader[nI,2] == "MARCA"
				aCols[nLen,nI] := oNo
			ElseIf aHeader[nI,2] == "LEG"
				aCols[nLen,nI] := If(Empty((cAlias)->DXI_CODRES),oVerde,oVermelho)
			Else
				aCols[nLen,nI] := (cAlias)->&(aHeader[nI,2])
			EndIf
		Next nI
		aCols[nLen][Len(aCols[nLen])]:= .F.

		(cAlias)->(DbSkip())
	End

	oBrowse:SetArray(aCols)
	oBrowse:Refresh()
	RestArea(aArea)
	(cAlias)->(DbCloseArea())
Return

/**---------------------------------------------------------------------
{Protheus.doc} AGRA650QTD
Retorna a quantidade de fardos pertencentes ao bloco

@param: Nil
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA650
---------------------------------------------------------------------**/
Function AGRA650QTD()
	Local cAliasQry := GetNextAlias()
	Local cQry 		:= ""
	Local nRet      := 0
	Local aArea 	:= GetArea()

	cQry := "SELECT COUNT(DISTINCT DXI_ETIQ) TOTAL "
	cQry += "FROM " + RetSqlName("DXI") + " DXI "
	cQry += "WHERE DXI.DXI_FILIAL = '"+xFilial("DXI")+"' "
	cQry += "AND DXI.DXI_SAFRA = '"+DXD->DXD_SAFRA+"' "
	cQry += "AND DXI.DXI_BLOCO = '"+DXD->DXD_CODIGO+"' "
	If !Empty(DXD->DXD_CODUNB)
		cQry += "AND DXI.DXI_CODUNB = '"+DXD->DXD_CODUNB+"' "
	Endif
	cQry += "AND DXI.D_E_L_E_T_ = ''"

	cQry := ChangeQuery( cQry )

	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )

	nRet:= (cAliasQry)->TOTAL

	(cAliasQry)->(DbCloseArea())

	RestArea(aArea)
Return(nRet)

/**---------------------------------------------------------------------
{Protheus.doc} MarcaTudo
Marca/Desmaca Todos

@param: lMark - Indica se marca ou desmarca tudo
@param: oBrw - Browser da Rotina
@param: nOpc - Operação da Rotina 1=Incluir Fardos; 2= Excluir Fardos
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA650
---------------------------------------------------------------------**/
Static Function MarcaTudo(lMark, oBrw, nOpc)
	Local lRet		:= .T.
	Local nPosEtiq	:= aScan(oBrw:aHeader, {|x| Alltrim(x[2]) == "DXI_ETIQ"})
	Local nPosSafra	:= aScan(oBrw:aHeader, {|x| Alltrim(x[2]) == "DXI_SAFRA"})
	Local nX 		:= 0

	For nX := 1 To Len(oBrw:aCols)
		If lMark
			// ------------------------------------------------------------------
			// Caso o fardo esteja reserva para um contrato não pode ser marcado
			// ------------------------------------------------------------------
			If nOpc == 2 .And. DXI->(dbSeek(xFilial("DXI")+oBrw:aCols[nX,nPosSafra]+oBrw:aCols[nX,nPosEtiq]))
				If !Empty(DXI->DXI_CODRES)
					Loop
				Endif
			EndIf

			oBrw:aCols[nX,1] := oOK
		Else
			oBrw:aCols[nX,1] := oNo
		EndIf
	Next nX

	oBrw:ForceRefresh()
Return

/**---------------------------------------------------------------------
{Protheus.doc} MarcaUm
Marca/Desmarca posicionado

@param: oBrw - Browser da Rotina
@param: nOpc - Operação da Rotina 1=Incluir Fardos; 2= Excluir Fardos
@author: Aecio Ferreira Gomes
@since: 21/08/2012
@Uso: AGRA650
---------------------------------------------------------------------**/
Static Function MarcaUm(oBrw, nOpc)
	Local lRet		:= .T.
	Local nPosEtiq	:= aScan(oBrw:aHeader, {|x| Alltrim(x[2]) == "DXI_ETIQ"})
	Local nPosSafra	:= aScan(oBrw:aHeader, {|x| Alltrim(x[2]) == "DXI_SAFRA"})

	If oBrw:ACOLS[oBrw:NAT,1]:CNAME == "LBNO"

		If nOpc == 2 .And. DXI->(dbSeek(xFilial("DXI")+oBrw:aCols[oBrw:NAT,nPosSafra]+oBrw:aCols[oBrw:NAT,nPosEtiq]))
			If !Empty(DXI->DXI_CODRES)
				Help(,,STR0014,, STR0025,1,0) //"Atenção"###"Este Fardo está reservado para um contrato e não pode ser excluido do Bloco"
				lRet := .F.
			Endif
		EndIf

		If lRet
			oBrw:ACols[oBrw:NAT,1] := oOK
		EndIf
	Else
		oBrw:ACols[oBrw:NAT,1] := oNo
	EndIf

	oBrw:Refresh()
Return

/**---------------------------------------------------------------------
{Protheus.doc} AGRA650PRc
Prepara a chamada da função de reclassificação dos fardos

@param: 	Nil
@author: 	Daniel Maniglia A. Silva
@since: 	08/06/2010
@Uso: 		Generico
---------------------------------------------------------------------**/
Function AGRA650PRc
	Local cOldCla	:= DXD->DXD_CLACOM
	Local cCodigo	:= DXD->DXD_CODIGO
	Local cSafra	:= DXD->DXD_SAFRA
	Local cCodUnb	:= DXD->DXD_CODUNB
	Local cFilOrg	:= xFilial("DXI")

	AGRA650RCL(cFilOrg,cOldCla,,,cCodigo,cSafra,cCodUnb,,.F.)
Return

/**---------------------------------------------------------------------
{Protheus.doc} AGRA650RCL
Reclassificação comercial do bloco

@param: 	cOldCla -> Classificação atual
cCodDXP -> Código da Reserva
cCodDXD -> Código do Bloco
cSafra  -> Safra
cCodUnb -> Código UNB
cStatus -> Status atual do takeup (aprovado ou aguardando aprovação)
lTakeUp -> Se a chamada da função de reclassificação esta sendo feita no TAKEUP
@author: 	Aecio Gomes
@since: 	08/06/2010
@Uso: 		Generico
---------------------------------------------------------------------**/
Function AGRA650RCL(cFilOrg,cOldCla,cCodDXP,cItemRes, cCodDXD,cSafra,cCodUnb,cStatus,lTakeUp)
	Local nOpcX		:= 0
	Local cNewCla	:= Space(TamSX3("DXD_CLACOM")[1])
	Local lRet		:= .T.
	Local nTotFdos	:= 0
	Local cQry		:= ""
	Local cAliasQry := GetNextAlias()

	Default lTakeUp := .F. //identifica se a chamada da função AGRA650RCL foi realizada pelo
	//AGRA720- Agenda de Take-UP

	cQry := "SELECT COUNT(DISTINCT DXI_ETIQ) QTD "
	cQry += "FROM " + RetSqlName("DXI") + " DXI "
	cQry += "WHERE DXI_FILIAL = '"+cFilOrg+"' "
	cQry += "AND DXI_BLOCO 	= 	'"+cCodDXD+"' "
	cQry += "AND DXI_SAFRA 	= 	'"+cSafra+"' "
	cQry += "AND DXI_CODUNB	= 	'"+cCodUnb+"' "
	If lTakeUp
		cQry += "AND DXI_CODRES <> 	'' AND DXI_CODRES <> '"+cCodDXP+"' " //deve desconsiderar a reserva que está sendo "takeupada"
	Else
		cQry += "AND DXI_CODRES <> 	'' "
	EndIf
	cQry += "AND D_E_L_E_T_ = 	''"

	cQry := ChangeQuery( cQry )

	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )

	If (cAliasQry)->QTD	 > 0
		Help( , , STR0014, , STR0026, 1, 0 ) //"Atenção"###"Este bloco não pode ser reclassificado pois existem fardos pertencentes ao bloco reservados para um contrato"
		lRet := .F.
	EndIf

	If lTakeUp .AND. cStatus == "2" //takeup já aprovado
		Help( , , STR0014, , STR0046, 1, 0 ) //"Atenção"###"Este bloco não pode ser reclassificado pois o TakeUp já está aprovado"
		lRet := .F.
	EndIf

	If lRet
		oDlg 	:= TDialog():New( 0, 0, 140, 240, STR0027,,,,,CLR_BLACK,CLR_WHITE,,,.t.) //"Reclassificação dos Fardos"

		oSay1 	:= TSay():New( 10, 05, { || STR0028 }, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 80, 09 ) //"Classificação Atual: "
		oGet1	:= TGet():New( 10, 80, bSetGet( cOldCla ), oDlg, 30, 009, PesqPict( "DXD", "DXD_CLACOM" ) ,{|| .t. },,,,,, .t.,,, {|| .f. },,, {|| },,, "DXA" )
		oSay2 	:= TSay():New( 25, 05, { || STR0029 }, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 80, 09 ) //"Digite Nova Classificação: "
		oGet2	:= TGet():New( 25, 80, bSetGet( cNewCla ), oDlg, 30, 009, PesqPict( "DXD", "DXD_CLACOM" ) ,{|| Vazio() .Or. ExistCpo( "DXA", cNewCla) },,,,,, .t.,,, {|| .T.},,,{|| },,, "DXA" )

		oTButt1 := TButton():New( 50, 020, STR0030 , oDlg, { || nOpcX := 1, oDlg:End() }, 040, 010, , , .f., .t., .f., , .f., , , .f. ) //"Confirmar"
		oTButt2 := TButton():New( 50, 070, STR0031  , oDlg, { || nOpcX := 0, oDlg:End() }, 040, 010, , , .f., .t., .f., , .f., , , .f. ) //"Cancelar"

		oDlg:Activate( , , , .t. ,{|| ( ( nOpcX==1 .And. .Not. Empty( cNewCla ) .And. cNewCla <> cOldCla .AND. (ExistCpo( "DXA", cNewCla )) ) .Or. nOpcX==0 ) }, , { ||                    } )

		If nOpcX == 1

			BEGIN TRANSACTION

				DXI->( dbSetOrder( 4 ) )
				If DXI->( dbSeek( cFilOrg + cSafra + cCodDXD ))

					While DXI->(!Eof() .And. DXI_FILIAL+DXI_BLOCO == cFilOrg+ cCodDXD .And. DXI_SAFRA = cSafra)

						If lTakeUp
							If Empty( DXI->DXI_CODRES ) .OR. DXI->DXI_CODRES == cCodDXP
								RecLock( "DXI", .F. )
								DXI->DXI_CLACOM := cNewCla
								DXI->(MsUnLock())
							EndIf
						Else
							If Empty( DXI->DXI_CODRES )
								RecLock( "DXI", .F. )
								DXI->DXI_CLACOM := cNewCla
								DXI->(MsUnLock())
								nTotFdos++
							Else
								DisarmTransaction()
							EndIf
						EndIF

						DXI->( dbSkip() )
					EndDo
					If .NOT. lTakeUp
						MsgInfo( "[ " + Transform( nTotFdos, PesqPict( "DXD", "DXD_QTDVNC" ) ) + STR0032, STR0045 ) //" ] fardos foram Recalssificados ..."###"Reclassificação de Fardos"
					EndIf
				EndIf

				If lTakeUp //se chamada no takeup, deve posicionar na DXD
					DbSelectArea("DXD")
					DbSetOrder(1)
					DXD->( dbSeek(cFilOrg + cSafra + cCodDXD) )
				EndIF

				RecLock( "DXD", .F. )
				DXD->DXD_CLACOM := cNewCla
				DXD->(MsUnLock())

				If lTakeUp //caso tenha que atualizar o takeup

					//Atatualiza a DXQ - Itens da reserva
					DXQ->( dbSetOrder( 1 ) )
					If DXQ->( dbSeek( cFilOrg + cCodDXP + cItemRes))
						RecLock( "DXQ", .F. )
						DXQ->DXQ_TIPO := cNewCla
						DXQ->(MsUnLock())
						DXQ->( dbSkip() )

					EndIf
				EndIf
			END TRANSACTION()
		EndIf
	EndIf

Return

/**---------------------------------------------------------------------
{Protheus.doc} AGRA650CPO
Validação de campos

@author: Aecio Ferreira Gomes
@since: 02/05/2013
@Uso: AGRA650
---------------------------------------------------------------------**/
Function AGRA650CPO()
 Local oModel   := FwModelActive()
	Local oMdDXD   := oModel:GetModel('CABEC')
	Local lRet		:= .T.
	Local aArea		:= GetArea()

	Do Case
		CASE "DXD_SAFRA" $ ReadVar()
			if TamSX3("DXD_SAFRA")[1] = 6
				lRet := Vazio() .Or. ExistCPO("NN1")
			else
				lRet := Vazio() .Or. ExistCPO("NJU")
			endif

			If lRet .And. DXD->(ColumnPos("DXD_CODUNI")) > 0
				//montagem e atribuição do código único
				If Alltrim(oModel:GetValue("CABEC","DXD_SAFRA")) != "" .And. Alltrim(oModel:GetValue("CABEC","DXD_CODIGO")) != ""
					oModel:LoadValue("CABEC","DXD_CODUNI",AGRCodeUni("DXD", oModel:GetValue("CABEC","DXD_SAFRA"), oModel:GetValue("CABEC","DXD_CODIGO"), "BL"))
				Else
					oModel:LoadValue("CABEC","DXD_CODUNI","")
				EndIf
			EndIf

		CASE "DXD_CODVAR" $ ReadVar()
			If !Empty(M->DXD_CODVAR)
				if TamSX3("DXD_SAFRA")[1] = 6
					dbSelectArea("NN1")
					lRet := ExistCPO("NNV", Posicione("NN1",1,xFilial("NN1")+M->DXD_SAFRA,"NN1_CODPRO")+M->DXD_CODVAR,1)
				else
					lRet := ExistCPO("NNV", M->DXD_CODVAR,2)
				endIf
			EndIf

		CASE "DXD_CODIGO" $ ReadVar()
			lRet := ExistChav("DXD", M->DXD_SAFRA+M->DXD_CODIGO,1,"EXISTCHAV")

			If lRet .And. DXD->(ColumnPos("DXD_CODUNI")) > 0
 				//montagem e atribuição do código único
 				If Alltrim(oModel:GetValue("CABEC","DXD_SAFRA")) != "" .And. Alltrim(oModel:GetValue("CABEC","DXD_CODIGO")) != ""
 					oModel:LoadValue("CABEC","DXD_CODUNI",AGRCodeUni("DXD", oModel:GetValue("CABEC","DXD_SAFRA"), oModel:GetValue("CABEC","DXD_CODIGO"), "BL"))
 				Else
 					oModel:LoadValue("CABEC","DXD_CODUNI","")
 				EndIf
			EndIf

	EndCase

	RestArea(aArea)
Return(lRet)


/*/{Protheus.doc} AGRA650PRE
//Função de pré-modelo
@author bruna.rocio
@since 14/03/2017
@version undefined
@param oModel, object, descricao
@type function
/*/
Static Function AGRA650PRE(oModel)
	Local nOperac := oModel:GetOperation()
	Local lRet    := .T.

	__cUserBenf := A655GETUNB()

	//Campo Unidade de Beneficiamento
	If nOperac == MODEL_OPERATION_INSERT .And. !Empty(__cUserBenf)
		oModel:loadValue( "CABEC", "DXD_CODUNB", __cUserBenf )
	Endif
Return lRet


/*/{Protheus.doc} AGRA650BLR
//Essa função passa filtro feito no browse para relatório de etiquetas
@author marina.muller / carlos.augusto
@since 23/10/2017
@version 6
@return ${return}, ${return_description}

@type function
/*/
Function AGRA650BLR()
	AGRAR650A(oBrowse:FWFilter():GetFilter())
	
Return .T.

/*/{Protheus.doc} AGRA650BLT
//Essa função passa filtro feito no browse para relatório de blocos
@author marina.muller
@since 23/10/2017
@version 6
@return ${return}, ${return_description}

@type function
/*/
Function AGRA650BLT()
	AGRAR650B(,,,oBrowse:FWFilter():GetFilter())
	
Return .T.
