#INCLUDE "AGRA640.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

Static __cRet :='' 
Static __cCampDX7 := "DX7_MIC,DX7_ETIQ,DX7_RES,DX7_FIBRA,DX7_UI,DX7_SFI,DX7_ELONG,DX7_LEAF,DX7_AREA,DX7_CSP,DX7_CG,DX7_MAISB,DX7_RD,DX7_COUNT,DX7_UHM,DX7_SCI,DX7_DATREC,DX7_HORREC,DX7_DATENV,DX7_HORENV" 


//-----------------------------------------------------------------------------------------------------------
// Cadastro de LAYOUT
//-----------------------------------------------------------------------------------------------------------
Function AGRA640()
	Local oBrowse
	Local aArea := GetArea()
 	
	Private _lTemCont := .F.
	
	If DX1->(ColumnPos('DX1_CONTAM')) > 0
		_lTemCont := .T.
	endIf
	
	//Instancia o objeto Browse
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias('DX1')
	oBrowse:SetDescription( STR0001 ) //"Cadastro de Layout de importação de arquivos"
	//Ativa o Browse
	oBrowse:Activate()

	RestArea(aArea)
Return NIL

Static Function MenuDef()
	Local aRotina := {}
	
	ADD OPTION aRotina Title STR0002	Action 'VIEWDEF.AGRA640' 	OPERATION 2 ACCESS 0 //'Visualizar'
	ADD OPTION aRotina Title STR0003 	Action 'VIEWDEF.AGRA640' 	OPERATION 3 ACCESS 0 //'Incluir'
	ADD OPTION aRotina Title STR0004	Action 'VIEWDEF.AGRA640'	OPERATION 4 ACCESS 0 //'Alterar'
	ADD OPTION aRotina Title STR0005	Action 'VIEWDEF.AGRA640'	OPERATION 5 ACCESS 0 //'Excluir'

Return aRotina

//============================================================
// Retorna o modelo de Dados da rotina de Cadastro de Layout
//============================================================
Static Function ModelDef()

	Local oModel   	:= Nil
	Local oStruDX1 	:= FwFormStruct( 1, "DX1" )//Layout
	Local oStruDX2H	:= FwFormStruct( 1, "DX2" )//Estrutura do Layout de importação
	Local oStruDX2C	:= FwFormStruct( 1, "DX2" )//Estrutura do Layout de importação
	Local bGrdVld   := {|oItemCont, nLine, cAction, cField, xValueNew, xValueOld | A640NODEL(oItemCont, nLine, cAction, cField, xValueNew, xValueOld)}

	oModel := MpFormModel():New( 'AGRA640',/*bPre*/,,{|oModel| AGRA640GRV(oModel)}, /*bCancel*/ )

	oModel:SetDescription( STR0006 ) //'Modelo de dados do Layout do arquivo de importação'

	oModel:AddFields( 'CABEC', /*cOwner*/, oStruDX1 )
	oModel:GetModel( "CABEC" ):SetDescription( STR0007 ) //'Dados do Layout'

	//-------------------------------------
	// Adiciona a estrutura da Grid
	//-------------------------------------
	oModel:AddGrid( 'ITEM_HVI', 'CABEC', oStruDX2H)
	oModel:GetModel( "ITEM_HVI" ):SetDescription( STR0008 ) //'Dados dos Itens do Layout'	
	
	//Controle de campo duplicado
	oModel:GetModel( 'ITEM_HVI' ):SetUniqueLine( { 'DX2_CAMPO' } )
	
	if _lTemCont
		oModel:AddGrid( 'ITEM_CONT', 'CABEC', oStruDX2C,/*bLinePre*/, /*bLinePost*/, bGrdVld, bGrdVld)
		
		oModel:SetRelation( 'ITEM_HVI', { { 'DX2_FILIAL', 'xFilial( "DX2" )' }, { 'DX2_LAYOUT', 'DX1_CODIGO' }, {'DX2_TIPO','"1"'} }, DX2->( IndexKey( 2 ) ) )
		oModel:SetRelation( 'ITEM_CONT',{ { 'DX2_FILIAL', 'xFilial( "DX2" )' }, { 'DX2_LAYOUT', 'DX1_CODIGO' }, {'DX2_TIPO','"2"'} }, DX2->( IndexKey( 2 ) ) )
		
		oModel:GetModel( 'ITEM_CONT'):SetUniqueLine( { 'DX2_NOME' } )
		oModel:GetModel( "ITEM_CONT" ):SetOptional( .T. )
		
		//-------------------------------------
		// Valid para DX2_CAMPO
		//-------------------------------------
		oStruDX2C:SetProperty( 'DX2_CAMPO' , MODEL_FIELD_VALID ,  {|| .T.})
		
		//-------------------------------------
		// Obrigatoriedades
		//-------------------------------------
		oStruDX2C:SetProperty('DX2_CAMPO',  MODEL_FIELD_OBRIGAT, .F. )
		oStruDX2C:SetProperty('DX2_TIPRES', MODEL_FIELD_OBRIGAT, .T. )
		oStruDX2C:SetProperty('DX2_NOME',   MODEL_FIELD_OBRIGAT, .T. )
		
		//-------------------------------------
		// Trigger para DX1_CONTAM
		//-------------------------------------
		oStruDX1:SetProperty( 'DX1_CONTAM' , MODEL_FIELD_WHEN ,  {|| AGRA640CON() })
		
		// valida tipo campo dependendo (des)habilita o campo decimal/ tamanho
		oStruDX2C:SetProperty( 'DX2_TIPRES', MODEL_FIELD_VALID , {|| AGRA640VlT() })
		oStruDX2C:SetProperty( 'DX2_INICIO', MODEL_FIELD_INIT,   {|| AGRA640PAD() })
	else
		oModel:SetRelation( 'ITEM_HVI', { { 'DX2_FILIAL', 'xFilial( "DX2" )' }, { 'DX2_LAYOUT', 'DX1_CODIGO' } }, DX2->( IndexKey( 1 ) ) )
	endIf

	//-------------------------------------
	// Seta preenchimento opcional da Grid
	//-------------------------------------
	oModel:GetModel( "ITEM_HVI"):SetOptional( .T. )
	
	oStruDX2H:SetProperty( 'DX2_NOME', MODEL_FIELD_VALID , {|| AGRA640NM() .And. AGRA640DAT()  })
    
	oStruDX2H:SetProperty( 'DX2_TAM'   , MODEL_FIELD_WHEN  , {|| AGRA640TMH() })

	oModel:SetPrimaryKey( {"DX1_FILIAL","DX1_CODIGO"} )

	//-------------------------------------
	// Valida apos a Ativação do model
	//-------------------------------------
	oModel:SetActivate({|oModel|AGRA640ACT(oModel)})

Return oModel

//=======================================================
// Retorna a View (tela) da rotina de Cadastro de Layout
//=======================================================
Static Function ViewDef()

	Local oView		:= Nil
	Local oModel	:= FwLoadModel( "AGRA640" )
	Local oStruDX1 	:= FwFormStruct( 2, "DX1" ) // Layout
	Local oStruDX2H
	Local oStruDX2C := FwFormStruct( 2, "DX2" ) // Estrutura do Layout
	
	If _lTemCont
		oStruDX2H := FwFormStruct( 2, "DX2", {|cCampo|!AllTrim(cCampo)$"DX2_CAMPO"} )
	Else
		oStruDX2H := FwFormStruct( 2, "DX2")
	EndIf
	
	oView := FwFormView():New()

	oView:SetModel( oModel )

	//---------------------------------------------
	//Adiciona a estrutura do field na View
	//---------------------------------------------
	oView:AddField( 'VIEW_DX1', oStruDX1, 'CABEC' )

	//---------------------------------------------
	//Adiciona a estrutura da Grid na View
	//---------------------------------------------
	oView:AddGrid( 'VIEW_DX2_H' , oStruDX2H, 'ITEM_HVI')

	if _lTemCont
		oView:AddGrid( 'VIEW_DX2_C' , oStruDX2C, 'ITEM_CONT')
		
		oView:CreateHorizontalBox( 'SUPERIOR', 40 )
		oView:CreateHorizontalBox( 'INFERIOR', 60 )
	else
		oView:CreateHorizontalBox( 'SUPERIOR', 25 )
		oView:CreateHorizontalBox( 'INFERIOR', 75 )
	endIf

	// ------------
	// Cria Folder
	// ------------
	oView:CreateFolder( 'GRADES', 'INFERIOR')
	oView:AddSheet( 'GRADES', 'PASTA01', STR0012) /* HVI */

	// ----------
	// Cria Box
	// ----------
	oView:CreateHorizontalBox( 'PASTA_HVI', 100, , , 'GRADES', 'PASTA01' )

	oView:SetOwnerView( 'VIEW_DX1',   'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_DX2_H', 'PASTA_HVI' )
	
	if _lTemCont
		oView:AddSheet( 'GRADES', 'PASTA02', STR0013) /* Análise de Qualidade e Contaminantes */
		oView:CreateHorizontalBox( 'PASTA_CONT', 100, , , 'GRADES', 'PASTA02' )
		oView:SetOwnerView( 'VIEW_DX2_C', 'PASTA_CONT' )
		
		//-------------------------------------
	    // Valida aba selecionada de acordo com tipo layout
	    oView:SetVldFolder({|cID,nOldSheet, nSelSheet| ValidAba(cID,nOldSheet,nSelSheet)})
		//-------------------------------------
		
		//-------------------------------------
		// Altera ordem de colunas
		//-------------------------------------
		oStruDX2C:SetProperty("DX2_ITEM",  MVC_VIEW_ORDEM,'01')
		oStruDX2C:SetProperty("DX2_TIPRES",MVC_VIEW_ORDEM,'02')
		oStruDX2C:SetProperty("DX2_NOME"  ,MVC_VIEW_ORDEM,'03')
		oStruDX2C:SetProperty("DX2_INICIO",MVC_VIEW_ORDEM,'04')
		oStruDX2C:SetProperty("DX2_TAM"   ,MVC_VIEW_ORDEM,'05')
		oStruDX2C:SetProperty("DX2_DECIMA",MVC_VIEW_ORDEM,'06')
		oStruDX2C:SetProperty("DX2_COLUNA",MVC_VIEW_ORDEM,'07')
		
		oStruDX2C:RemoveField("DX2_FORM")
		oStruDX2C:RemoveField("DX2_OPE")
		oStruDX2C:RemoveField("DX2_CAMPO")	
		
		oView:AddIncrementField( 'VIEW_DX2_C', 'DX2_ITEM' )
		
		oStruDX2H:SetProperty( 'DX2_NOME' , MVC_VIEW_LOOKUP, 'DX7ES1' ) 
	endif

	// Remove campos da estrutura do modelo de dados
	oStruDX2H:RemoveField("DX2_LAYOUT")
	oStruDX2H:RemoveField("DX2_TIPRES")
	oStruDX2H:RemoveField("DX2_DECIMA")

	// Seta o Campo incremental da Grid
	oView:AddIncrementField( 'VIEW_DX2_H', 'DX2_ITEM' )

Return oView

/*/{Protheus.doc} AGRA640GRV
@author carlos.augusto
@since 18/09/2017
@version undefined
@param oModel, object, descricao
@type function
/*/
Static Function AGRA640GRV(oModel)

	Local nOperac 	:= oModel:GetOperation()
	Local lRet		:= .T.
	Local aArea		:= GetArea()
	Local oModelDX1 := oModel:GetModel( 'CABEC' )
	Local oGridCont := oModel:GetModel('ITEM_CONT')
	Local oGridHVI 	:= oModel:GetModel('ITEM_HVI')
	Local nX
	Local nCol
	Local nW
	Local cTmpColumn
	
	If nOperac == MODEL_OPERATION_INSERT .Or. nOperac == MODEL_OPERATION_UPDATE

		if _lTemCont
			If oModelDX1:GetValue('DX1_TIPO') == "1"
				lRet := .F.
				For nX := 1 to oGridHVI:Length()
					oGridHVI:GoLine(nX)
					If !oGridHVI:IsDeleted() .And. oGridHVI:GetValue('DX2_CAMPO') = "DX7_ETIQ"
						lRet := .T.
					EndIf
				Next nX
				If !lRet
					oModel:GetModel():SetErrorMessage(oModel:GetId(), , oModel:GetId(), "", "", STR0017 /* "Campo etiqueta não preenchido." */, STR0018 /* "É necessário inserir o campo etiqueta para salvar o layout." */, "", "")
				EndIf
				
				//Deleta as linhas do contaminante caso tenham sido preenchidas.
				For nX := 1 to oGridCont:Length()
					oGridCont:GoLine(nX)
					If !oGridCont:IsDeleted() 
						oGridCont:DeleteLine()
					EndIf
				Next nX
				
				
				//Valida numero de coluna repetida na aba HVI
				If oModelDX1:GetValue('DX1_SPRDOR') $ "1|2"
					While lRet
						For nX := 1 To oGridHVI:Length()
							oGridHVI:GoLine( nX )
							If !oGridHVI:IsDeleted()
								nCol := oGridHVI:GetValue( "DX2_COLUNA")
								For nW := nX+1 To oGridHVI:Length()
									oGridHVI:GoLine( nW )
									IF nCol = oGridHVI:GetValue( "DX2_COLUNA") .And. !oGridHVI:IsDeleted()
										oModel:GetModel():SetErrorMessage(oModel:GetId(), , oModel:GetId(), "", "", STR0027 /* Ajuda */, STR0028 /* "Não pode haver dois campos utilizando a mesma numeração de coluna!" */, "", "")
										lRet := .F.
										Exit
									EndIf	
								Next nW
							EndIf
							If lRet = .F.
								Exit
							EndIf
						Next nX	
						If nX > oGridHVI:Length()
							Exit
						EndIf
					EndDo
				EndIf
	
			ElseIf oModelDX1:GetValue('DX1_TIPO') == "2"
				oGridCont:GoLine(1)
				If Empty(oGridCont:GetValue('DX2_CAMPO'))
					lRet := .F.
					oModel:GetModel():SetErrorMessage(oModel:GetId(), , oModel:GetId(), "", "", STR0019 /* "Contaminante não selecionado." */, STR0020/*"É necessário escolher um contaminante para salvar o layout." */, "", "")
				EndIf
				
				//Deleta as linhas do HVI caso tenham sido preenchidas.
				For nX := 1 to oGridHVI:Length()
					oGridHVI:GoLine(nX)
					If !oGridHVI:IsDeleted() 
						oGridHVI:DeleteLine()
					EndIf
				Next nX
				
				//Valida numero de coluna repetida na aba Contaminantes
				If oModelDX1:GetValue('DX1_SPRDOR') $ "1|2"
					While lRet
						For nX := 1 To oGridCont:Length()
							oGridCont:GoLine( nX )
							If !oGridCont:IsDeleted()
								nCol := oGridCont:GetValue( "DX2_COLUNA")
								For nW := nX+1 To oGridCont:Length()
									oGridCont:GoLine( nW )
									IF nCol = oGridCont:GetValue( "DX2_COLUNA") .And. !oGridCont:IsDeleted()
										oModel:GetModel():SetErrorMessage(oModel:GetId(), , oModel:GetId(), "", "", STR0027 /* Ajuda */, STR0028 /* "Não pode haver dois campos utilizando a mesma numeração de coluna!" */, "", "")
										lRet := .F.
										Exit
									EndIf	
								Next nW
							EndIf
							If lRet = .F.
								Exit
							EndIf
						Next nX	
						If nX > oGridCont:Length()
							Exit
						EndIf
					EndDo
				EndIf
				
				//Iteracao no grid de contaminantes para gerar o DX2_CAMPO. 			
				For nX := 1 to oGridCont:Length()
					oGridCont:GoLine(nX)
					If !oGridCont:IsDeleted() 
		
						If oGridCont:GetValue("DX2_ITEM") != "01" .And.;
							oGridCont:GetValue("DX2_ITEM") != "02"  .And.;
							oGridCont:GetValue("DX2_ITEM") != "03"
							cTmpColumn := GeraDX2CPO(oGridCont:GetValue('DX2_NOME'),nX)
							oGridCont:GoLine(nX)
							oGridCont:LoadValue('DX2_CAMPO', cTmpColumn)
						EndIf
						
					EndIf
				Next nX
	
			EndIf
		else
			lRet := .F.
			For nX := 1 to oGridHVI:Length()
				oGridHVI:GoLine(nX)
				If !oGridHVI:IsDeleted() .And. oGridHVI:GetValue('DX2_CAMPO') = "DX7_ETIQ"
					lRet := .T.
				EndIf
			Next nX
			If !lRet
				oModel:GetModel():SetErrorMessage(oModel:GetId(), , oModel:GetId(), "", "", STR0017 /* "Campo etiqueta não preenchido." */, STR0018 /* "É necessário inserir o campo etiqueta para salvar o layout." */, "", "")
			EndIf			
			
			//Valida numero de coluna repetida na aba HVI
			If oModelDX1:GetValue('DX1_SPRDOR') $ "1|2"
				While lRet
					For nX := 1 To oGridHVI:Length()
						oGridHVI:GoLine( nX )
						If !oGridHVI:IsDeleted()
							nCol := oGridHVI:GetValue( "DX2_COLUNA")
							
							if nCol > 0
								For nW := nX+1 To oGridHVI:Length()
									oGridHVI:GoLine( nW )
									IF nCol = oGridHVI:GetValue( "DX2_COLUNA") .And. !oGridHVI:IsDeleted()
										oModel:GetModel():SetErrorMessage(oModel:GetId(), , oModel:GetId(), "", "", STR0027 /* Ajuda */, STR0028 /* "Não pode haver dois campos utilizando a mesma numeração de coluna!" */, "", "")
										lRet := .F.
										Exit
									EndIf	
								Next nW
							else
								oModel:GetModel():SetErrorMessage(oModel:GetId(), , oModel:GetId(), "", "", STR0027 /* Ajuda */, "Não podem haver campos sem informar a numeração da coluna." /* "Não pode haver dois campos utilizando a mesma numeração de coluna!" */, "", "")
								lRet := .F.
								Exit
							endIf
						EndIf
						If lRet = .F.
							Exit
						EndIf
					Next nX	
					If nX > oGridHVI:Length()
						Exit
					EndIf
				EndDo
			EndIf
		EndIf	
	elseIf nOperac == MODEL_OPERATION_INSERT
		if _lTemCont
			If oModelDX1:GetValue('DX1_TIPO') == "2" .And. Empty(oModelDX1:GetValue('DX1_CONTAM'))
				
				oModel:GetModel():SetErrorMessage(oModel:GetId(), , oModel:GetId(), "", "", STR0029 /* "Campo contaminante não preenchido." */, STR0030 /* "Favor selecionar um contaminante." */, "", "")
				lRet := .F.
			EndIf
		endIf
	EndIf

	If lRet
		lRet := oModel:VldData()
	EndIf

	// Se o dados foram validados faz-se a gravação efetiva dos dados (commit)
	if lRet
		lRet := FWFormCommit(oModel)
	endIf

	RestArea(aArea)

Return lRet


/*/{Protheus.doc} AGRA640FLD
//Exibe a aba de acordo com o tipo selecionado
@author carlos.augusto
@since 15/09/2017
@type function
/*/
Function AGRA640FLD()
	Local ovieAtual := FWViewActive()
	Local oModel   	:= FWModelActive()
	Local oModelDX1 := oModel:GetModel( 'CABEC' )
	Local oGridCont := oModel:GetModel('ITEM_CONT')
	Local oGridHVI 	:= oModel:GetModel('ITEM_HVI')
	Local nX

	if _lTemCont
		If oModelDX1:GetValue('DX1_TIPO') == "1"
			ovieAtual:SelectFolder("GRADES", STR0012,2)
			oModelDX1:LoadValue('DX1_CONTAM', Space(TAMSX3("DX1_CONTAM")[1]))
			oModelDX1:LoadValue('DX1_DESCON', Space(TAMSX3("DX1_DESCON")[1]))
	
			//Deleta as linhas do contaminante caso tenham sido preenchidas.
			For nX := 1 to oGridCont:Length()
				oGridCont:GoLine(nX)
				If !oGridCont:IsDeleted() 
					oGridCont:DeleteLine()
				EndIf
			Next nX
	
			//Voltam as linhas do HVI para ativas caso tenham sido deletadas anteriormente.
			For nX := 1 to oGridHVI:Length()
				oGridHVI:GoLine(nX)
				If oGridHVI:IsDeleted() 
					oGridHVI:UnDeleteLine()
				EndIf
			Next nX
			
		ElseIf oModelDX1:GetValue('DX1_TIPO') == "2"
			ovieAtual:SelectFolder("GRADES",STR0013,2)
	
			//Deleta as linhas do HVI caso tenham sido preenchidas.
			For nX := 1 to oGridHVI:Length()
				oGridHVI:GoLine(nX)
				If !oGridHVI:IsDeleted() 
					oGridHVI:DeleteLine()
				EndIf
			Next nX
	
			//Voltam as linhas do contaminantes para ativas caso tenham sido deletadas anteriormente.
			For nX := 1 to oGridCont:Length()
				oGridCont:GoLine(nX)
				If oGridCont:IsDeleted() 
					oGridCont:UnDeleteLine()
				EndIf
			Next nX
		EndIf
	endIf

Return .T.

/*/{Protheus.doc} AGRA640INI
//Inicializa as tres primeiras linhas
@author carlos.augusto
@since 15/09/2017
@version undefined
@type function
/*/
Function AGRA640INI()
	Local aArea		:= GetArea()
	Local oModel  	:= FWModelActive()
	Local aLines    := FwSaveRows()
	Local oMdlCnt 	:= oModel:GetModel('ITEM_CONT')
	Local oModelDX1 := oModel:GetModel( 'CABEC' )
	Local lRet    	:= .T.
	Local oGridCont := oModel:GetModel('ITEM_CONT')
	Local lGridVaz	:= IIF (oGridCont:Length() >= 3,.F.,.T.)
	Local oView 	:= FWViewActive()
	Local nLimitador:= 1
	Local nBarras	:= TAMSX3("DXJ_CODBAR")[1]
	Local nUltPos	:= 0

	//Linha 1
	oMdlCnt:GoLine(1)
	oMdlCnt:SetValue('DX2_ITEM', "01")
	oMdlCnt:SetValue('DX2_CAMPO', "CODUNICO")
	oMdlCnt:LoadValue('DX2_NOME', STR0014) /* Código de Barras */

	If oModelDX1:GetValue('DX1_SPRDOR') == "3" .or. oModelDX1:GetValue('DX1_SPRDOR') == ""
		oMdlCnt:LoadValue('DX2_INICIO', 1)
		oMdlCnt:LoadValue('DX2_TAM', nBarras)
	Else
		oMdlCnt:LoadValue('DX2_COLUNA', 1)
	EndIf
	
	oMdlCnt:SetValue('DX2_TIPRES', "1")

	//Linha 2
	If lGridVaz
		oMdlCnt:AddLine()
	EndIf
	DbSelectArea("N76")
	dbSetOrder(1)
	If MsSeek(FwXFilial('N76')+oModelDX1:GetValue('DX1_CONTAM'))
		oMdlCnt:GoLine(2)
		oMdlCnt:SetValue('DX2_ITEM', "02")
		oMdlCnt:SetValue('DX2_CAMPO',"RESCONT")
		oMdlCnt:LoadValue('DX2_NOME', STR0016) /* Pegajosidade */
		
		If oModelDX1:GetValue('DX1_SPRDOR') == "3" .Or. oModelDX1:GetValue('DX1_SPRDOR') == ""
			oMdlCnt:LoadValue('DX2_INICIO', nBarras + nLimitador)
			nUltPos := nBarras + nLimitador
			If N76->N76_TPCON == "4"
				oMdlCnt:LoadValue('DX2_TAM', TAMSX3("N77_RESULT")[1])
				oMdlCnt:LoadValue('DX2_DECIMA', N76->N76_VLPRC )
			Else
				oMdlCnt:LoadValue('DX2_TAM', N76->N76_TMCON)
				oMdlCnt:LoadValue('DX2_DECIMA', N76->N76_VLPRC )
			EndIf
		Else
			oMdlCnt:LoadValue('DX2_COLUNA',2)
		EndIf
		oMdlCnt:SetValue('DX2_TIPRES',"2")
	EndIf

	//Linha 3
	If lGridVaz
		oMdlCnt:AddLine()
	EndIf
	oMdlCnt:GoLine(3)
	oMdlCnt:SetValue('DX2_ITEM', "03")
	oMdlCnt:SetValue('DX2_CAMPO', "DATA")
	oMdlCnt:LoadValue('DX2_NOME', STR0015 ) /* Data de Lançamento */
	
	If oModelDX1:GetValue('DX1_SPRDOR') == "3" .Or. oModelDX1:GetValue('DX1_SPRDOR') == ""
		If N76->N76_TPCON == "4"
			oMdlCnt:LoadValue('DX2_TAM', 8)
			oMdlCnt:LoadValue('DX2_INICIO', nUltPos + TAMSX3("N77_RESULT")[1] + nLimitador)
		Else
			oMdlCnt:LoadValue('DX2_INICIO', nUltPos + N76->N76_TMCON + nLimitador)
			oMdlCnt:LoadValue('DX2_TAM', 8)
		EndIf
	Else
		oMdlCnt:LoadValue('DX2_COLUNA',3)
	EndIf
	
	oMdlCnt:SetValue('DX2_TIPRES',"3")

	RestArea(aArea)
	oView:Refresh('ITEM_CONT')
	FwRestRows(aLines)
Return lRet


/*/{Protheus.doc} AGRA640CON
//TODO Descrição auto-gerada.
@author carlos.augusto
@since 15/09/2017
@version undefined

@type function
/*/
Function AGRA640CON()
	Local lRet := .T.
	Local oModel   	:= FWModelActive()
	Local oModelDX1 := oModel:GetModel( 'CABEC' )

	If oModelDX1:GetValue('DX1_TIPO') == "1" .OR. !INCLUI
		lRet := .F.
	EndIf

Return lRet

/*/{Protheus.doc} ValidAba
//Essa função valida a aba de acordo com o tipo de layout informado
@author marina.muller
@since 15/09/2017
@param cID, characters, descricao
@type function
/*/
Static Function ValidAba(cID,nOldSheet,nSelSheet)
	Local oModel   := FWModelActive()
	Local oModDX1  := oModel:GetModel( 'CABEC' )
	Local lRet 	   := .T.

	//HVI
	If oModDX1:GetValue('DX1_TIPO') == "1"
		If nSelSheet == 2
			lRet := .F.
		EndIf
		//Contaminante
	ElseIf oModDX1:GetValue('DX1_TIPO') == "2"
		If nSelSheet == 1
			lRet := .F.
		EndIf
	ElseIf Empty(oModDX1:GetValue('DX1_TIPO'))
		lRet := .F.
	EndIf

Return lRet

/*/{Protheus.doc} A640NODEL
//Função usada no bloco de código de pré-validação do submodelo da grid de layout de contaminantes.
@author brunosilva
@since 18/09/2017
@version undefined
@param oItemCont, , Model
@param nLine, numeric, Número da linha posicionada no grid
@param cAction, characters, Ação realizada
@param cField, characters, Campo posicionado
@param xValueNew, , Valor novo
@param xValueOld, , Valor antigo
@type function
/*/
Function A640NODEL(oItemCont, nLine, cAction, cField, xValueNew, xValueOld)
	Local lRet      := .T.
	Local ovieAtual := FWViewActive()
	Local oModel  	:= FWModelActive()
	Local oModDX1   := oModel:GetModel( 'CABEC' )	
	Default nLine   := 0
	
	If (nLine == 1 .Or. nLine == 2 .Or. nLine == 3) .AND. (cAction == "DELETE" .Or. cAction == "CANSETVALUE")
		If !IsInCallStack("AGRA640GRV") .And. (oModDX1:GetValue('DX1_TIPO') == '2')	
			lRet := .F.
			oItemCont:GetModel():SetErrorMessage(oItemCont:GetId(), , oItemCont:GetId(), "", "", STR0025 /* "Operação não permitida." */, STR0026 /* "As três primeiras linhas não podem ser alteradas ou excluídas." */, "", "")
		Else
			ovieAtual:Refresh()
		EndIf
	EndIf
	
Return lRet


/*/{Protheus.doc} AGRA640ACT
//Esconde folder na alteracao
@author carlos.augusto
@since 18/09/2017
@version undefined
@param oModel, object, descricao
@type function
/*/
Static Function AGRA640ACT(oModel)
	Local nOperation 	:= oModel:GetOperation()
	Local oModDX1  		:= oModel:GetModel( 'CABEC' )
	Local ovieAtual 	:= FWViewActive()
	Local lRet			:= .T.

	if _lTemCont
		If nOperation != 3 .And. (oModDX1:GetValue('DX1_TIPO') == '1' .Or. Empty(oModDX1:GetValue('DX1_TIPO')))
			ovieAtual:HideFolder("GRADES", STR0013,2)
		ElseIf nOperation != 3 .And. oModDX1:GetValue('DX1_TIPO') == '2'
			ovieAtual:HideFolder("GRADES",STR0012,2)
		EndIf
		
		//Altera campos obrigatorios e when de acordo com o tipo de separador
		AGRA640CAM()
	endIf

Return lRet


/*/{Protheus.doc} AGRA640VlT
//Valida se o campo tamanho terá valor default dependendo do preenchimento do tipo
@author marina.muller
@since 18/09/2017
@type function
/*/
Function AGRA640VlT()
	Local aLines    := FwSaveRows()
	Local oModel	:= FWModelActive()
	Local oView		:= FWViewActive()
	Local oStruDX2C := oModel:GetModel('ITEM_CONT')
	Local lRet 		:= .T.
	Local oModelDX1 := oModel:GetModel( 'CABEC' )

	nLinha := oStruDX2C:GetLine()
    oStruDX2C:GoLine(nLinha)
    		
    If nLinha > 3
    
		//3 - Data
		If (oModelDX1:GetValue('DX1_SPRDOR') == "3" .Or. oModelDX1:GetValue('DX1_SPRDOR') == "") .And.;
		   oStruDX2C:GetValue('DX2_TIPRES') == "3"
		   oStruDX2C:LoadValue('DX2_TAM', 8)
		EndIf
	EndIf	
	
	FwRestRows(aLines)

Return lRet



/*/{Protheus.doc} AGRA640COM
//Zera colunas DX2_INICIO, DX2_TAM, DX2_DECIMA, preenche DX2_COLUNA quando for sem separador
//Preenche colunas DX2_INICIO, DX2_TAM, DX2_DECIMA, zera DX2_COLUNA quando for com separador
@author carlos.augusto
@since 28/09/2017
@version undefined

@type function
/*/
Function AGRA640COM()
	Local lRet    	:= .T.
	Local oModel  	:= FWModelActive()
	Local oModelDX1 := oModel:GetModel( 'CABEC' )	
	Local oGridCont := oModel:GetModel('ITEM_CONT')
	Local oGridHVI 	:= oModel:GetModel('ITEM_HVI')
	Local nX
	Local oView 	:= FWViewActive()
	Local nInicio	:= 1
	
	//Altera campos obrigatorios e when de acordo com o tipo de separador
	AGRA640CAM()
	
	If oModelDX1:GetValue('DX1_SPRDOR') $ "1|2"
		If oModelDX1:GetValue('DX1_TIPO') == '1'
			For nX := 1 to oGridHVI:Length()
				oGridHVI:GoLine(nX)
				If !Empty(oGridHVI:GetValue("DX2_CAMPO"))
					oGridHVI:LoadValue("DX2_COLUNA",nX)
					oGridHVI:LoadValue("DX2_INICIO",0)
					oGridHVI:LoadValue("DX2_TAM",0)
					oGridHVI:LoadValue("DX2_DECIMA",0)
				EndIf
			Next nX
		ElseIf oModelDX1:GetValue('DX1_TIPO') == '2'
			For nX := 1 to oGridCont:Length()
				oGridCont:GoLine(nX)
				oGridCont:LoadValue("DX2_INICIO",0)
				oGridCont:LoadValue("DX2_TAM",0)
				oGridCont:LoadValue("DX2_DECIMA",0)
				oGridCont:LoadValue("DX2_COLUNA",nX)
			Next nX
		EndIf
	ElseIf oModelDX1:GetValue('DX1_SPRDOR') $ "3|"

		//Contaminante
		If oModelDX1:GetValue('DX1_TIPO') == '2'
			AGRA640INI()
			For nX := 1 to oGridCont:Length()
				oGridCont:GoLine(nX)
				oGridCont:LoadValue("DX2_COLUNA",0)
				If nX > 3
					oGridCont:LoadValue("DX2_INICIO",nInicio)
					If oGridCont:GetValue('DX2_TIPRES') == "1"
						oGridCont:LoadValue("DX2_TAM",TamSx3("NPX_RESTXT")[1])
					EndIf
					If oGridCont:GetValue('DX2_TIPRES') == "2"
						oGridCont:LoadValue("DX2_TAM",TamSx3("NPX_RESNUM")[1])
					EndIf
					If oGridCont:GetValue('DX2_TIPRES') == "3"
						oGridCont:LoadValue("DX2_TAM", 8)
					EndIf
					oGridCont:LoadValue("DX2_DECIMA",0)
					nInicio := nInicio + oGridCont:GetValue("DX2_TAM") + 1
				EndIf

			Next nX
		//HVI
		Else
			nInicio := 1
			For nX := 1 to oGridHVI:Length()
				oGridHVI:GoLine(nX)
				oGridHVI:LoadValue("DX2_INICIO",nInicio)
				oGridHVI:LoadValue("DX2_TAM",TamSx3(oGridHVI:GetValue('DX2_CAMPO') )[1])
				oGridHVI:LoadValue("DX2_DECIMA",TamSx3(oGridHVI:GetValue('DX2_CAMPO') )[2])
				oGridHVI:LoadValue("DX2_COLUNA",0)
				nInicio := nInicio + TamSx3(oGridHVI:GetValue('DX2_CAMPO') )[1] + 1

			Next nX
		EndIf
	EndIf

	oView:Refresh()
	
Return lRet


/*/{Protheus.doc} AGRA640CAM
//Altera obrigatoriedade e permissao de alteracao conforme separador
@author carlos.augusto
@since 28/09/2017
@version undefined

@type function
/*/
Static Function AGRA640CAM()
	Local lRet    	:= .T.
	Local oModel  	:= FWModelActive()
	Local oModelDX1 := oModel:GetModel( 'CABEC' )	
	Local oGridCont := oModel:GetModel('ITEM_CONT')
	Local oGridHVI 	:= oModel:GetModel('ITEM_HVI')
	Local nX

	If oModelDX1:GetValue('DX1_SPRDOR') $ "1|2"
	
		if _lTemCont
			oModel:GetModel("ITEM_CONT"):GetStruct():SetProperty('DX2_COLUNA', MODEL_FIELD_OBRIGAT,.T.)
			oModel:GetModel("ITEM_CONT"):GetStruct():SetProperty('DX2_INICIO', MODEL_FIELD_OBRIGAT,.F.)				
			oModel:GetModel("ITEM_CONT"):GetStruct():SetProperty('DX2_TAM', MODEL_FIELD_OBRIGAT,.F.)
			oModel:GetModel("ITEM_CONT"):GetStruct():SetProperty('DX2_COLUNA', MODEL_FIELD_WHEN,{|| .T.})		
			oModel:GetModel("ITEM_CONT"):GetStruct():SetProperty('DX2_INICIO', MODEL_FIELD_WHEN,{|| .F.})
			oModel:GetModel("ITEM_CONT"):GetStruct():SetProperty('DX2_TAM', MODEL_FIELD_WHEN,{|| .F.})
			oModel:GetModel("ITEM_CONT"):GetStruct():SetProperty('DX2_DECIMA', MODEL_FIELD_WHEN,{|| .F.})	
		endIf
		
		oModel:GetModel("ITEM_HVI"):GetStruct():SetProperty('DX2_COLUNA', MODEL_FIELD_OBRIGAT,.T.)
		oModel:GetModel("ITEM_HVI"):GetStruct():SetProperty('DX2_INICIO', MODEL_FIELD_OBRIGAT,.F.)
		oModel:GetModel("ITEM_HVI"):GetStruct():SetProperty('DX2_TAM', MODEL_FIELD_OBRIGAT,.F.)
		oModel:GetModel("ITEM_HVI"):GetStruct():SetProperty('DX2_COLUNA', MODEL_FIELD_WHEN,{|| .T.})
		oModel:GetModel("ITEM_HVI"):GetStruct():SetProperty('DX2_INICIO', MODEL_FIELD_WHEN,{|| .F.})
		oModel:GetModel("ITEM_HVI"):GetStruct():SetProperty('DX2_TAM', MODEL_FIELD_WHEN,{|| .F.})	

	ElseIf oModelDX1:GetValue('DX1_SPRDOR') $ "3|"	
		if _lTemCont
			oModel:GetModel("ITEM_CONT"):GetStruct():SetProperty('DX2_COLUNA', MODEL_FIELD_OBRIGAT,.F.)
			oModel:GetModel("ITEM_CONT"):GetStruct():SetProperty('DX2_INICIO', MODEL_FIELD_OBRIGAT,.T.)		
			oModel:GetModel("ITEM_CONT"):GetStruct():SetProperty('DX2_TAM', MODEL_FIELD_OBRIGAT,.T.)	
			oModel:GetModel("ITEM_CONT"):GetStruct():SetProperty('DX2_COLUNA', MODEL_FIELD_WHEN,{|| .F.})
			oModel:GetModel("ITEM_CONT"):GetStruct():SetProperty('DX2_INICIO', MODEL_FIELD_WHEN,{|| .T.})
			oModel:GetModel("ITEM_CONT"):GetStruct():SetProperty('DX2_TAM', MODEL_FIELD_WHEN,{|| .T.})
			oModel:GetModel("ITEM_CONT"):GetStruct():SetProperty('DX2_DECIMA', MODEL_FIELD_WHEN,{|| .T.})
		endIf
		
		oModel:GetModel("ITEM_HVI"):GetStruct():SetProperty('DX2_COLUNA', MODEL_FIELD_OBRIGAT,.F.)
		oModel:GetModel("ITEM_HVI"):GetStruct():SetProperty('DX2_INICIO', MODEL_FIELD_OBRIGAT,.T.)
		oModel:GetModel("ITEM_HVI"):GetStruct():SetProperty('DX2_TAM', MODEL_FIELD_OBRIGAT,.T.)
		oModel:GetModel("ITEM_HVI"):GetStruct():SetProperty('DX2_COLUNA', MODEL_FIELD_WHEN,{|| .F.})
		oModel:GetModel("ITEM_HVI"):GetStruct():SetProperty('DX2_INICIO', MODEL_FIELD_WHEN,{|| .T.})
		oModel:GetModel("ITEM_HVI"):GetStruct():SetProperty('DX2_TAM', MODEL_FIELD_WHEN,{|| .T.})
	EndIf

Return lRet


/*/{Protheus.doc} AGRA640DAT
//Na aba HVI, quando for selecionados os campos DX7_DATENV, DX7_DATREC alterar tamanho para 8 e os campos
DX7_HORENV, DX7_HORREC alterar tamanho para 5
@author carlos.augusto
@since 28/09/2017
@version undefined

@type function
/*/
Function AGRA640DAT()
	Local aLines    := FwSaveRows()
	Local oModel	:= FWModelActive()
	Local oView		:= FWViewActive()
	Local oStruDX2H := oModel:GetModel('ITEM_HVI')
	Local lRet 		:= .T.
	Local oModelDX1 := oModel:GetModel( 'CABEC' )

	If (oModelDX1:GetValue('DX1_SPRDOR') == "3" .Or. oModelDX1:GetValue('DX1_SPRDOR') == "") .AND. !Empty(FwFldGet('DX2_CAMPO'))
		oStruDX2H:LoadValue('DX2_TAM', TAMSX3(oStruDX2H:GetValue('DX2_CAMPO'))[1])
	EndIf	
	
	FwRestRows(aLines)

Return lRet

/*/{Protheus.doc} AGRA640TMH
//Na aba HVI, quando for selecionados os campos DX7_DATENV, DX7_DATREC, DX7_HORENV, DX7_HORREC bloquear a alteracao de tamanho
@author carlos.augusto
@since 28/09/2017
@version undefined

@type function
/*/
Function AGRA640TMH()
	Local lRet 		:= .T.
	Local oModel	:= FWModelActive()
	Local oStruDX2H := oModel:GetModel('ITEM_HVI')
	Local oModelDX1 := oModel:GetModel( 'CABEC' )

	If (oModelDX1:GetValue('DX1_SPRDOR') == "3" .Or. oModelDX1:GetValue('DX1_SPRDOR') == "") .And. ;
		(oStruDX2H:GetValue('DX2_CAMPO') == "DX7_DATENV" .OR. oStruDX2H:GetValue('DX2_CAMPO') == "DX7_DATREC" .OR. ;
		 oStruDX2H:GetValue('DX2_CAMPO') == "DX7_HORENV" .OR. oStruDX2H:GetValue('DX2_CAMPO') == "DX7_HORREC")
		lRet := .F.
	EndIf

Return lRet



/*/{Protheus.doc} AGRA640PAD
//Inicializa o campo DX2_INICIO
@author carlos.augusto
@since 29/09/2017
@version undefined
@type function
/*/
Function AGRA640PAD() 
	Local oModel	:= FWModelActive()
	Local aLines    := FwSaveRows()
	Local oStruDX2C := oModel:GetModel('ITEM_CONT')
	Local oModelDX1 := oModel:GetModel( 'CABEC' )
	Local nValor	:= 0

	nLinha := oStruDX2C:GetLine()
    		
    If nLinha >= 3 .And. (oModelDX1:GetValue('DX1_SPRDOR') == "3" .Or. oModelDX1:GetValue('DX1_SPRDOR') == "")
    	nValor := oStruDX2C:GetValue('DX2_INICIO', oStruDX2C:GetLine()) + oStruDX2C:GetValue('DX2_TAM', oStruDX2C:GetLine()) + 1
	EndIf	
	
	FwRestRows(aLines)
	

Return nValor


/*/{Protheus.doc} GeraDX2CPO
//Gerar nomes para colunas personalizadas
Caso ja exista, soma 1 no nome da coluna (AAA + 1 = AAB)
@author carlos.augusto
@since 02/10/2017
@version undefined
@type function
/*/
Static Function GeraDX2CPO(cCampo, nLinAtual)
	Local oModel  	:= FWModelActive()
	Local oGridCont := oModel:GetModel('ITEM_CONT')
	Local nX
	
	Local cSemEsp 	:= StrTran(cCampo, " ", "")
	Local cNomeCpo	:= ""
	
	If Len(cSemEsp) <= 10
		cNomeCpo := cSemEsp
	Else
		cNomeCpo := Substr(cSemEsp,1,10)
	EndIf
	
	For nX := 1 to oGridCont:Length()
		oGridCont:GoLine(nX)
		
		If oGridCont:GetValue("DX2_ITEM") != "01" .And.;
			oGridCont:GetValue("DX2_ITEM") != "02"  .And.;
			oGridCont:GetValue("DX2_ITEM") != "03"
		
			/* Nao comparar a mesma linha / ver se a coluna tera o mesmo nome */
			If nX != nLinAtual .And. Substr(StrTran(oGridCont:GetValue("DX2_NOME", nX), " ", ""),1,10) = Substr(StrTran(cCampo, " ", ""),1,10)
				/* Se ainda nao gravou nome e/mas ja encontrou outro nome que seria igual, soma1 no atual para ficar diferente.
				Somara 1 ate que o DX2_CAMPO de outro campo esteja vazio. Isso no caso de 3 ou mais nomes iguais ate o decimo caracter  */
				If (Empty(oGridCont:GetValue("DX2_CAMPO", nLinAtual)) .And. !Empty(oGridCont:GetValue("DX2_CAMPO", nX)))
					cNomeCpo := Soma1(oGridCont:GetValue("DX2_CAMPO", nX))
				/* Se ainda nao gravou nome e nao tem outro igual, mantem nome criado no inicio */
				ElseIf (Empty(oGridCont:GetValue("DX2_CAMPO", nLinAtual)) .And. Empty(oGridCont:GetValue("DX2_CAMPO", nX)))
					exit
				EndIf
			EndIf
		EndIf
	Next nX

Return cNomeCpo



/*/{Protheus.doc} AGRA640TMV
//Valida o campo tamanho quando contaminantes
@author carlos.augusto
@since 03/10/2017
@version undefined
@type function
/*/
Function AGRA640TMV()
	Local lRet 		:= .T.
	Local oModel  	:= FWModelActive()
	Local oStruDX2C := oModel:GetModel('ITEM_CONT')
	Local oModDX1  	:= oModel:GetModel( 'CABEC' )
	
	If oModDX1:GetValue('DX1_TIPO') == '2'
		//STR0031 = O tamanho definido ultrapassa a capacidade do campo:
		//STR0032 = Favor informar um número menor ou igual a:
		If oStruDX2C:GetValue('DX2_TIPRES') == "1" .And. (oStruDX2C:GetValue('DX2_TAM') > TamSX3("NPX_RESTXT")[1])
			lRet := .F.
			oModel:GetModel():SetErrorMessage(oModel:GetId(), , oModel:GetId(), "", "", STR0031 + cValToChar(TamSX3("NPX_RESTXT")[1]), STR0032 + cValToChar(TamSX3("NPX_RESTXT")[1]) , "", "")
		ElseIf oStruDX2C:GetValue('DX2_TIPRES') == "2"  .And. (oStruDX2C:GetValue('DX2_TAM') > TamSX3("NPX_RESNUM")[1])
			lRet := .F.
			oModel:GetModel():SetErrorMessage(oModel:GetId(), , oModel:GetId(), "", "", STR0031 + cValToChar(TamSX3("NPX_RESNUM")[1]), STR0032 + cValToChar(TamSX3("NPX_RESNUM")[1]) , "", "")
		ElseIf oStruDX2C:GetValue('DX2_TIPRES') == "3"  .And. (oStruDX2C:GetValue('DX2_TAM') > TamSX3("NPX_RESDTA")[1])
			lRet := .F.
			oModel:GetModel():SetErrorMessage(oModel:GetId(), , oModel:GetId(), "", "", STR0031 + cValToChar(TamSX3("NPX_RESDTA")[1]), STR0032 + cValToChar(TamSX3("NPX_RESDTA")[1]) , "", "")
		EndIf 
	EndIf
	
Return lRet


/*/{Protheus.doc} AGRA640DCV
//Valida o campo decimal. 
Busca na SX3 o tamanho maximo. 
Valida Decimal apenas para numerico
@author carlos.augusto
@since 03/10/2017
@version undefined

@type function
/*/
Function AGRA640DCV()
	Local lRet 		:= .T.
	Local oModel  	:= FWModelActive()
	Local oStruDX2C := oModel:GetModel('ITEM_CONT')
	Local oModDX1  	:= oModel:GetModel( 'CABEC' )
	
	TamSX3("NPX_RESNUM")[2]
	
	If oModDX1:GetValue('DX1_TIPO') == '2'
	
		If oStruDX2C:GetValue('DX2_TIPRES') == "2"  .And. (oStruDX2C:GetValue('DX2_DECIMA') > TamSX3("NPX_RESNUM")[2])
			oModel:GetModel():SetErrorMessage(oModel:GetId(), , oModel:GetId(), "", "", STR0033 /*"O decimal definido ultrapassa a capacidade do campo: "*/;
			+ cValToChar(TamSX3("NPX_RESNUM")[2]), STR0034 /*"Favor informar um número menor ou igual a: " */ + cValToChar(TamSX3("NPX_RESNUM")[2]) , "", "")
			lRet := .F.
		EndIf
		
		If oStruDX2C:GetValue('DX2_TIPRES') != "2" .And. oStruDX2C:GetValue('DX2_DECIMA') > 0
			oModel:GetModel():SetErrorMessage(oModel:GetId(), , oModel:GetId(), "", "", STR0035 /*"O tipo de resultado não é numérico."*/, STR0036 /*"Favor manter o campo zerado." */ , "", "")
			lRet := .F.
		EndIf
		
	EndIf
	
Return lRet


/*{Protheus.doc} AGRA640NM
(Valid para o campo de HVI)
@type function
@author carlos.augusto
@since 04/05/2017
@version 1.0
*/
Function AGRA640NM()
	Local lRet 		:= .T.
	Local oModel   	:= FWModelActive()
	Local oStruDX2	:= Nil
	Local nIt		:= 0
	
	oStruDX2 := FwFormStruct(1, "DX7", {|cCampo| ALLTRIM(cCampo) $ __cCampDX7}) // Obtem a estrutura da DX7
	
	For nIt := 1 To Len(oStruDX2:AFIELDS)	// Percore os campos da DX7
		// Compara os Titulos dos campos a fim de encontrar o campo informado na tela	 
		If UPPER(AllTrim(oStruDX2:AFIELDS[nIt][1])) == UPPER(AllTrim(FwFldGet("DX2_NOME")))
			// Se os valor encontrado é diferente do que contem no campo, preenche o campo
			If AllTrim(oStruDX2:AFIELDS[nIt][3]) != AllTrim(FwFldGet("DX2_CAMPO")) 
				FwFldPut('DX2_CAMPO', oStruDX2:AFIELDS[nIt][3], , , , .T.)
				lRet := .T.
				Exit
			Else // Senão o valor ja está contido no campo
				lRet := .T.
				Exit
			EndIf
		Else // Caso não encontrar o campo, o valor informado é invalido
			lRet := .F.
		EndIf
	Next nIt
	If Empty(FwFldGet("DX2_NOME")) // Se o campo informado estiver vazio, limpa o campo hvi
		FwFldPut('DX2_CAMPO', "", , , , .T.)
		lRet := .T.
	
	EndIf	
	
Return lRet

//
// Retorna o conteudo escolhido na consulta
//
Function AGRA640F3() 
	Local oModel	:= FWModelActive()
	Local oView		:= FWViewActive()
	Local aCpos     := {}       	//Array com os dados
	Local aRet      := {}       	//Array do retorno da opcao selecionada
	Local oDlg                  	//Objeto Janela
	Local oLbx                  	//Objeto List box
	Local cTitulo   := STR0009	 //"Tabela DX7"
	Local cNoCpos   := "DX7_FILIAL|DX7_LAB|DX7_UNI|DX7_SAFRA"
	Local lRet 		:= .F.
		    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Procurar campo no SX3³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SX3")
	SX3->(dbSetOrder(1))
	SX3->(dbSeek("DX7"))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega o vetor com os campos da tabela selecionada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !SX3->(Eof()) .And. X3_ARQUIVO == "DX7"
	   
	   If X3USO(SX3->X3_USADO) .AND. SX3->X3_CONTEXT <> "V" .AND. !AllTrim(SX3->X3_CAMPO) $ cNoCpos
		   aAdd( aCpos, { SX3->X3_CAMPO, SX3->X3_TITULO } )
	   EndIf
	   
	   SX3->(DbSkip())
	   
	Enddo
	
	If Len( aCpos ) > 0
	
		DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,500 PIXEL
	
		   @ 10,10 LISTBOX oLbx FIELDS HEADER STR0010, STR0011  SIZE 230,95 OF oDlg PIXEL	 //"Campo"###"Titulo"
	
		   oLbx:SetArray( aCpos )
		   oLbx:bLine     	:= {|| {aCpos[oLbx:nAt,1], aCpos[oLbx:nAt,2]}}
		   oLbx:bLDblClick 	:= {|| {oDlg:End(), aRet := {oLbx:aArray[oLbx:nAt,1],oLbx:aArray[oLbx:nAt,2]}}} 	                   
	
		DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION (oDlg:End(), aRet := {oLbx:aArray[oLbx:nAt,1],oLbx:aArray[oLbx:nAt,2]})  ENABLE OF oDlg
		ACTIVATE MSDIALOG oDlg CENTER
	
		oModel:SetValue('ITEM_HVI', 'DX2_CAMPO', IIF(Len(aRet) > 0, aRet[1],"") )	
		oModel:SetValue('ITEM_HVI', 'DX2_NOME' , IIF(Len(aRet) > 0, aRet[2],"") )	
		 
		If Len(aRet) > 0  
			lRet := .T.
			SX3->(dbSetOrder(2))
			SX3->(dbSeek(aRet[1]))
		EndIf
		
	EndIf	
	
	oView:Refresh()
Return lRet