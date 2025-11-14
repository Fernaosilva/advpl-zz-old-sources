#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "TECA820.CH"

//------------------ STATUS DO CAMPO AA3_DISP
#DEFINE DEF_STATUS_DISPONIVEL  '1'
#DEFINE DEF_STATUS_SELECIONADO '2'
#DEFINE DEF_STATUS_OUTRO      '3'
//------------------ FIM - STATUS DO CAMPO AA3_DISP

//------------------ POSICOES NO ARRAY PARA GERACAO DOS PEDIDOS DE REMESSA
// ---- posicionamento das listas principais
#DEFINE PED_POS_CAB 	1
#DEFINE PED_POS_ITEM 	2
// ---- posicionamento dos campos no cabeçalho
#DEFINE PED_CAB_ORCAMENTO  	1
#DEFINE PED_CAB_CLIENTE    	2
#DEFINE PED_CAB_LOJA       	3
#DEFINE PED_CAB_CONDPG       	4
// ---- posicionamento dos campos nos itens
#DEFINE PED_IT_ITEM       	1
#DEFINE PED_IT_PRODUTO       	2
#DEFINE PED_IT_QUANTIDADE     	3
#DEFINE PED_IT_PR_VENDA     	4
#DEFINE PED_IT_PR_UNIT     	5
#DEFINE PED_IT_PR_VALOR     	6
#DEFINE PED_IT_TES 	    	7
#DEFINE PED_IT_COD_EQUIP	   	8
#DEFINE PED_IT_NUM_SERIE 	   	9
#DEFINE PED_IT_RECNO_TEW 	   	10

#DEFINE PED_IT_MAX_CAMPOS 		10
//------------------ FIM - POSICOES NO ARRAY PARA GERACAO DOS PEDIDOS DE REMESSA

STATIC cRecMarcados := ""
STATIC nPosRecs    := 1
STATIC aItensOk    := {}
STATIC lProcess    := .F.

//------------------------------------------------------------------------------
/*/{Protheus.doc} TECA820
	Visualizar dos registros a serem separados para movimentação
@sample 	TECA820() 
@since		06/09/2013       
@version	P11.90
/*/
//------------------------------------------------------------------------------
Function TECA820( cAddFilter )

Local cFiltro := "TFI->TFI_SEPARA == '2' .And. !Empty(TFI->TFI_CONTRT) .And. Empty(TFI_CODSUB)" // filtra os equipamentos não separados e que estão com contrato no GCT

Default cAddFilter := ''

Static oBrw := Nil

If !Empty( cAddFilter )
	cFiltro += cAddFilter
EndIf

lProcess := .F.
cRecMarcados := ""

oBrw := FwMarkBrowse():New()

oBrw:SetAlias("TFI")
oBrw:SetMenudef("TECA820")
oBrw:SetFieldMark("TFI_OK")
oBrw:SetCustomMarkRec( {|| At820Mk( oBrw ) } )
oBrw:SetAllMark( {|| At820AMk( oBrw ) } )
oBrw:SetDescription( OEmToAnsi( STR0001 ) ) // "Equipamentos não separados"
oBrw:SetFilterDefault( cFiltro )

oBrw:Activate()

oBrw:DeActivate()
oBrw := Nil
DelClassIntf()

Return lProcess

//------------------------------------------------------------------------------
/*/{Protheus.doc} At820Mk
	Marca / Desmarca o atendente no browse.

@sample 	At820Mk(oBrw)
@param		ExpO1 	Objeto FwMarkBrowse itens de locação de equipamentos.
@return		ExpL 	Verdadeiro / Falso
/*/
//------------------------------------------------------------------------------
Static Function At820Mk(oBrw)

Local cPosAlter := cValToChar( (oBrw:Alias())->( Recno() ) ) + "#"

// Verifica se o item está sendo marcado ou desmarcado
If ( !oBrw:IsMark() )
	RecLock(oBrw:Alias(),.F.)
	(oBrw:Alias())->TFI_OK  := oBrw:Mark()
	(oBrw:Alias())->(MsUnLock())

	cRecMarcados += cPosAlter // adiciona o recno as posições selecionadas
	
Else
	RecLock(oBrw:Alias(),.F.)
	(oBrw:Alias())->TFI_OK  := ""
	(oBrw:Alias())->(MsUnLock())

	cRecMarcados := StrTran( cRecMarcados, cPosAlter, "" ) // remove o recno das posições selecionadas
EndIf

Return .T.  

//------------------------------------------------------------------------------
/*/{Protheus.doc} At820AMk
Marca / Desmarca todos os itens para separação no browse

@sample 	At820AMk(oBrw)

@param		ExpA1 	Objeto FwMarkBrowse .
@return		ExpL 	Verdadeiro
/*/
//------------------------------------------------------------------------------
Static Function At820AMk(oBrw)

Local aRest  := GetArea()

// posiciona no primeiro registro conforme o compartilhamento da tabela
(oBrw:Alias())->( DbSeek( xFilial(oBrw:Alias()) ) )

While (oBrw:Alias())->(!Eof())

	At820Mk(oBrw)  // chama a rotina de marcação simples

	( oBrw:Alias() )->( DbSkip() )
End

(oBrw:Alias())->( DbSeek( xFilial(oBrw:Alias()) ) )

RestArea(aRest)

oBrw:Refresh()

Return .T.

//------------------------------------------------------------------------------
/*/{Protheus.doc} Menudef
	Rotina para construção do menu
@sample 	Menudef() 
@since		06/09/2013       
@version 	P11.90
@return 	aMenu, ARRAY, lista de opções disponíveis para usuário x rotina
/*/
//------------------------------------------------------------------------------
Static Function Menudef()

Local aMenu := {}

aAdd(aMenu,{ STR0002 , 'PesqBrw'        , 0 , 1, 0, .T. } ) // 'Pesquisar'
aAdd(aMenu,{ STR0003 , 'VIEWDEF.TECA820' , 0 , 4, 0, .F. } ) // 'Sep. Equip. (Manual)'
aAdd(aMenu,{ STR0004 , 'AT820Auto'      , 0 , 4, 0, .F. } )  // 'Sep. Equip. (Auto)'

Return aMenu 

//-------------------------------------------------------------------
/*/{Protheus.doc} AT820Auto
	Rotina para indicar a necessidade de pré seleção dos equipamentos para separação 

@since  	16/09/2013
@version 	P11.90
/*/
//-------------------------------------------------------------------
Function AT820Auto( cAlias, nReg, nOpcx )

FWExecView( STR0004,"VIEWDEF.TECA820", MODEL_OPERATION_UPDATE,/*oDlg*/,{||.T.}/*bCloseOnOk*/,/*bOk*/, /*nPercReducao*/) // "Sep. Equip. Auto"

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
	Definição do modelo de Dados

@since  	09/09/2013
@version 	P11.90
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oModel := Nil
Local oStr1  := FWFormStruct(1,'TFI')
Local oStr2  := FWFormStruct(1,'TFI')
Local oStr3  := FWFormStruct(1,'AA3', {|cCampo| FieldsAA3( cCampo ) })

Local xAux   := Nil

//  Bloqueia a edição dos campos da AA3, para permitir somente a edição da flag de marcação 
// e o campo de indicação de seleção em outro item
oStr3:SetProperty( "*", MODEL_FIELD_WHEN, {||.F.} )

// Adiciona o marcador de seleção dos equipamentos
oStr3:AddField( STR0005, ; // cTitle // 'Mark'
				STR0005, ; // cToolTip // 'Mark'
				'AA3_FLAG', ; // cIdField
				'L', ; // cTipo
				1, ; // nTamanho
				0, ; // nDecimal
				{|oMdl, cCampo, xValueNew, nLine, xValueOld| vldMark(oMdl, cCampo, xValueNew, nLine, xValueOld) }, ; // bValid
				{|| .T.}, ; // bWhen
				Nil, ; // aValues
				Nil, ; // lObrigat
				Nil, ; // bInit
				Nil, ; // lKey
				.F., ; // lNoUpd
				.T. ) // lVirtual

//  Adiciona campo para indicar quando um equipamento já recebeu a marcação
// em outro item da TFI na mesma janela
oStr3:AddField( STR0006, ; // cTitle // 'Disponivel'
				STR0006, ; // cToolTip // 'Disponivel'
				'AA3_DISP', ; // cIdField
				'C', ; // cTipo
				1, ; // nTamanho
				0, ; // nDecimal
				Nil, ; // bValid
				Nil, ; // bWhen
				Nil, ; // aValues
				Nil, ; // lObrigat
				{||'1'}, ; // bInit
				Nil, ; // lKey
				.F., ; // lNoUpd
				.T. ) // lVirtual

// Adiciona o campo para receber a legenda 
oStr3:AddField( STR0007, STR0007,'AA3_SIT','BT',1,0,{||At820GetLegend(1)}/*bValid*/, /*bWhen*/, , .F., {||"br_verde"}, ; // 'Status'
	 /*lKey*/, /*lNoUpd*/, .T./*lVirtual*/,/*cValid*/)

// -------------------------------------------------------------------------------------------------
xAux := FwStruTrigger( 'AA3_FLAG', 'AA3_DISP', 'If(FwFldGet("AA3_FLAG"),"2","1")', .F. )
		oStr3:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

xAux := FwStruTrigger( 'AA3_DISP', 'AA3_SIT', 'At820GetLegend(2)', .F. )
		oStr3:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
// -------------------------------------------------------------------------------------------------

oModel := MPFormModel():New('TECA820',,{|oModel| At820TdOk( oModel ) },{|oModel| At820Grv2( oModel ) })
oModel:SetDescription(STR0008) // 'Separação de Equipamentos'

oModel:addFields('CAB_VAZIO',,oStr1)
oModel:addGrid('TFI_ITENS','CAB_VAZIO',oStr2,,,,,{|oModel| SelecTFI(oModel)} ) // faz a carga dos dados do grid manualmente
oModel:addGrid('AA3_BASES','TFI_ITENS',oStr3,,,,,{|oModel | SelecAA3(oModel ) } )

oModel:SetPrimaryKey( {} )

oModel:getModel('TFI_ITENS'):SetOptional(.T.)
oModel:getModel('TFI_ITENS'):SetNoInsertLine()
oModel:getModel('TFI_ITENS'):SetNoUpdateLine()
oModel:getModel('TFI_ITENS'):SetNoDeleteLine()

oModel:getModel('AA3_BASES'):SetOptional(.T.)
oModel:getModel('AA3_BASES'):SetNoInsertLine()
oModel:getModel('AA3_BASES'):SetNoDeleteLine()

oModel:getModel('CAB_VAZIO'):SetOnlyQuery()

oModel:getModel('CAB_VAZIO'):SetDescription(STR0009) // 'Dados'
oModel:getModel('TFI_ITENS'):SetDescription(STR0010) // 'Itens a Separar'
oModel:getModel('AA3_BASES'):SetDescription(STR0011) // 'Equip. Locação'

oModel:SetActivate( {|oModel| At820SepAuto( oModel ) } )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} SelecTFI
	Função para carga dos itens selecionados na janela anterior
 Filtra os dados utilizando a cládula IN e o campo de Recno

@sample 	SelecTFI()
@since  	09/09/2013
@version 	P11.90
/*/
//-------------------------------------------------------------------
Static Function SelecTFI( oMdl )

Local aRet    	  := {}
Local cTmpQry    := GetNextAlias()
Local cInUse     := ''
Local xAux       := {}
Local nX         := 0

//---------------------------------------------------
//   Executa o tratamento para ordenar pelo Recno()
// os registros a serem exibidos no grid da TFI
xAux := StrToKArr( cRecMarcados, "#" )

For nX := 1 To Len( xAux )
	xAux[nX] := Val( xAux[nX] )
Next nX

xAux := aSort( xAux )
cRecMarcados := ''
aEval( xAux, {|x| cRecMarcados += cValToChar( x ) + '#' } ) 

aSize( xAux, 0)
//-----------------------------------------------------
//  Ignora o último caracter '#' para não gerar RECNOs vazios no where
cInUse     := StrTran( SubStr( cRecMarcados, 1, Len(cRecMarcados) - 1), "#", "','" )

If Empty( cInUse )
	cInUse := '0'
EndIf

BeginSql Alias cTmpQry

	COLUMN TFI_PERINI AS DATE
	COLUMN TFI_PERFIM AS DATE

	SELECT 
		TFI.*, SB1.B1_DESC TFI_DESCRI, SB1.B1_UM TFI_UM
	FROM 
		%Table:TFI% TFI
		INNER JOIN %Table:SB1% SB1 ON SB1.B1_FILIAL = %xFilial:SB1% AND SB1.B1_COD = TFI.TFI_PRODUT AND SB1.%NotDel%
	WHERE TFI.R_E_C_N_O_ IN ( %exp:cInUse% )
	ORDER BY TFI.R_E_C_N_O_

EndSql

aRet := FwLoadByAlias( oMdl, cTmpQry )

(cTmpQry)->(DbCloseArea())

nPosRecs := 1

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SelecAA3
	Função para carga dos equipamentos 

@sample 	SelecAA3()
@since  	13/09/2013
@version 	P11.90
/*/
//-------------------------------------------------------------------
Static Function SelecAA3( oMdl )

Local aRet    	  := {}
Local cTmpQry    := GetNextAlias()
Local cItemProd  := ""
Local xAux       := ""

If !Empty( StrTran( cRecMarcados, "#", "" ) )
	
	xAux := StrToKArr( cRecMarcados, "#" )
	
	//  se o numero de registros no array pode ser acessado pela variável 
	If Len( xAux ) >= nPosRecs
		
		TFI->( DbGoTo( Val( xAux[nPosRecs] ) ) )
		
		cItemProd := TFI->TFI_PRODUT
		
		aSize( xAux, 0)
		xAux := ""
		
		DbSelectArea("TEZ")
		TEZ->( DbSetOrder( 1 ) ) // TEZ_FILIAL+TEZ_PRODUT
		
		//--------------------------------------------------------------
		//  Verifica se existe configuração de kit para o produto utilizado
		If TEZ->( DbSeek( xFilial("TEZ")+cItemProd ) )
			// identifica os produtos que compoem o kit
			While TEZ->( !EOF() ) .And. TEZ->TEZ_FILIAL = xFilial("TEZ") .And. TEZ->TEZ_PRODUT == cItemProd
			
				xAux += TEZ->TEZ_ITPROD + "#"
				
				TEZ->( DbSkip() )
			End
			
			xAux := StrTran( SubStr( xAux, 1, Len(xAux)-1 ), "#", "','" )
			
			If Empty( xAux )
				xAux := Space( TamSX3('AA3_CODPRO')[1] )
			EndIf
			
			BeginSql Alias cTmpQry
			
				SELECT 
					AA3.*, SB1.B1_DESC AA3_DESPRO
				FROM 
					%table:AA3% AA3
					INNER JOIN %Table:SB1% SB1 ON SB1.B1_FILIAL = %xFilial:SB1% AND SB1.B1_COD = AA3.AA3_CODPRO
				WHERE 
					AA3.%NotDel% AND AA3.AA3_EQALOC = '1' AND AA3.AA3_STATUS = '02' // base = equipamento e em estoque 
					AND AA3.AA3_CODPRO IN ( %exp:xAux% )
				ORDER BY AA3_CODPRO, AA3_NUMSER
			EndSql
		
		Else
			// Consulta dos 
			BeginSql Alias cTmpQry
			
				SELECT 
					AA3.*, SB1.B1_DESC AA3_DESPRO
				FROM 
					%table:AA3% AA3
					INNER JOIN %Table:SB1% SB1 ON SB1.B1_FILIAL = %xFilial:SB1% AND SB1.B1_COD = AA3.AA3_CODPRO
				WHERE 
					AA3.%NotDel% AND AA3.AA3_EQALOC = '1' AND AA3.AA3_STATUS = '02' // base = equipamento e em estoque 
					AND AA3.AA3_CODPRO = %exp:cItemProd%
				ORDER BY AA3_CODPRO, AA3_NUMSER
			EndSql
		EndIf
		
		aRet := FwLoadByAlias( oMdl, cTmpQry )
		
		(cTmpQry)->(DbCloseArea())
		
		nPosRecs++
	EndIf
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
	Criação da janela para realização da separação dos equipamentos

@since  	09/09/2013
@version  	P11.90
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView  := Nil
Local oModel := ModelDef()
Local oStr1  := FWFormStruct(2,'TFI')
Local oStr2  := FWFormStruct(2,'TFI', {|cCpo| !( Alltrim(cCpo)$'TFI_CONTRT#TFI_ITEM#TFI_CONREV' )} )
Local oStr3  := FWFormStruct(2,'AA3', { |cCampo| FieldsAA3( cCampo ) } )

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField('FIELD_HIDE' , oStr1,'CAB_VAZIO' )
oView:AddGrid('TFI_ITENS' , oStr2)

oStr3:AddField( 'AA3_SIT', ; // cIdField
				'01', ; // cOrdem
				'  ', ; // cTitulo
				'  ', ; // cDescric
				{}, ; // aHelp
				'BT', ; // cType
				'', ; // cPicture
				Nil, ; // nPictVar
				Nil, ; // Consulta F3
				.T., ; // lCanChange
				'01', ; // cFolder
				Nil, ; // cGroup
				Nil, ; // aComboValues
				Nil, ; // nMaxLenCombo
				Nil, ; // cIniBrow
				.T., ; // lVirtual
				Nil ) // cPictVar

oStr3:AddField( 'AA3_FLAG', ; // cIdField
				'02', ; // cOrdem
				STR0005, ; // cTitulo // 'Mark'
				STR0005, ; // cDescric // 'Mark'
				{STR0012, STR0013}, ; // aHelp  // 'Marque os itens para serem separados ' ### 'no atendimento da locação' 
				'CHECK', ; // cType
				'@!', ; // cPicture
				Nil, ; // nPictVar
				Nil, ; // Consulta F3
				.T., ; // lCanChange
				'01', ; // cFolder
				Nil, ; // cGroup
				Nil, ; // aComboValues
				Nil, ; // nMaxLenCombo
				Nil, ; // cIniBrow
				.T., ; // lVirtual
				Nil ) // cPictVar

oView:AddGrid('AA3_BASES' , oStr3)   

oView:CreateHorizontalBox( 'view_hide', 0)
oView:CreateHorizontalBox( 'GRID_TFI', 50)
oView:CreateHorizontalBox( 'GRID_AA3', 50)

oView:SetOwnerView('FIELD_HIDE','view_hide')
oView:SetOwnerView('TFI_ITENS','GRID_TFI')
oView:SetOwnerView('AA3_BASES','GRID_AA3')

oView:SetViewProperty('TFI_ITENS' , 'ONLYVIEW' )

oView:EnableTitleView('AA3_BASES' , STR0014 ) // 'Equip. Separação' 
oView:EnableTitleView('TFI_ITENS' , STR0015 ) // 'Produtos Locados'
oView:SetDescription(STR0008) // 'Separação de Equipamentos' 

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} FieldsAA3
	Filtra os campos a serem carregados na view e no model

@since  	17/09/2013
@version  	P11.90
/*/
//-------------------------------------------------------------------
Static Function FieldsAA3( cCampo )

Local lRet := Alltrim(cCampo) $ "AA3_CODPRO#AA3_DESPRO#AA3_NUMSER#AA3_CBASE#AA3_ITEM#AA3_CHAPA#AA3_MODELO#AA3_MANPRE"

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} vldMark
	Valida a seleção de um equipamento para separação

@since  	16/09/2013
@version  	P11.90
/*/
//-------------------------------------------------------------------
Static Function VldMark( oMdlBase, cCampo, xValueNew, nLine, xValueOld )

Local lRet := .T.

Local nSelec := 0
Local nLinPos  := 0

Local lKit    := .F.
Local aRows   := {}
Local cPrdValid := ''
Local oMdlTd  := FwModelActive()
Local oMdlTFI := oMdlTd:GetModel('TFI_ITENS')

If xValueNew  // estiver selecionando o registro

	DbSelectArea('TEZ')
	TEZ->( DbSetOrder( 1 ) ) //TEZ_FILIAL+TEZ_PRODUT+TEZ_ITPROD

	lKit := TEZ->( DbSeek( xFilial('TEZ')+oMdlTFI:GetValue('TFI_PRODUT') ) )
	
	If ( FwFldGet('AA3_DISP') == DEF_STATUS_OUTRO )
		lRet := .F.
		Help(,,'AT820ERR01',, STR0016, 1, 0) // 'Item já selecionado para outro equipamento'
	Else
		
		If !lKit // faz a validação quando não é produto Kit
		
			aRows := FwSaveRows()
		
			For nLinPos := 1 To oMdlBase:Length()
				
				oMdlBase:GoLine( nLinPos )
				
				If oMdlBase:GetValue( 'AA3_FLAG', nLinPos )
					nSelec++
				EndIf
			
			Next nLinPos
			
			FwRestRows( aRows )
			
			If nSelec > oMdlTFI:GetValue('TFI_QTDVEN')
				lRet := .F.
				Help(,,'AT820ERR02',,STR0017 + CRLF + ; // 'Quantidade de itens superou a quantidade vendida.'
					STR0018 ,1,0) // 'Equipamento não será selecionado'
			EndIf
		Else
			
			cPrdValid := oMdlBase:GetValue('AA3_CODPRO')
			
			If TEZ->( DbSeek( xFilial('TEZ')+oMdlTFI:GetValue('TFI_PRODUT')+cPrdValid ) )
			
				aRows := FwSaveRows()
				
				For nLinPos := 1 To oMdlBase:Length()
				
					oMdlBase:GoLine( nLinPos )
				
					If oMdlBase:GetValue( 'AA3_FLAG', nLinPos ) .And. ;
						oMdlBase:GetValue( 'AA3_CODPRO', nLinPos )==cPrdValid
						
						nSelec++
					EndIf
				
				Next nLinPos
				
				FwRestRows( aRows )
				
				If nSelec > ( TEZ->TEZ_ITQTDE * oMdlTFI:GetValue('TFI_QTDVEN') )
					lRet := .F.
					Help(,,'AT820ERR03',, STR0017 + CRLF + ; // 'Quantidade de itens superou a quantidade vendida.'
						STR0019 + CRLF + ; // 'O número de equipamentos selecionados para compor o kit, supera o determinado na estrutura do kit'
						STR0020 + cValtoChar(oMdlTFI:GetValue('TFI_QTDVEN')) + CRLF + ; // 'Quantidade de Kits Vendidos: '
						STR0021 + cValtoChar(TEZ->TEZ_ITQTDE) + CRLF + ; // 'Quantidade definida: '
						STR0022 + cValtoChar(nSelec) ,1,0) // 'Quantidade selecionada: '
				EndIf
			Else
			
				lRet := .F.
				Help(,,'AT820ERR04',,STR0023,1,0) // 'Produto do tipo kit e não foi identificada sua estrutura'
				
			EndIf
			
		EndIf
	EndIf
	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} At820GetLegend
	Retorna a legenda utilizado para marcação dos status da rotina

@since  	22/10/2013
@version  	P11.90
/*/
//-------------------------------------------------------------------
Function At820GetLegend( nTipo )

Local oLegenda := Nil

Static xRet     := Nil
Static lExibeLeg := .T.

DEFAULT nTipo := 1

If nTipo == 1 

	If lExibeLeg
	
		oLegenda := FwLegend():New()
		
		oLegenda:Add('AA3_DISP="' + DEF_STATUS_DISPONIVEL  + '"','GREEN',STR0024) // 'Disponível para seleção'
		oLegenda:Add('AA3_DISP="' + DEF_STATUS_SELECIONADO + '"','BLUE',STR0025) // 'Selecionado neste item'
		oLegenda:Add('AA3_DISP="' + DEF_STATUS_OUTRO      + '"','YELLOW',STR0026) // 'Separado em outro item'
		oLegenda:View()
		
		lExibeLeg := .F.
		
		oLegenda := Nil
		DelClassIntf()

	EndIf

	xRet := .T.
	
ElseIf nTipo == 2

	// processa a atualização dos itens no outros grids
	At820LegReplBase()

	If FwFldGet('AA3_DISP')==DEF_STATUS_SELECIONADO
		xRet := 'br_azul'  // selecionado neste item
	ElseIf FwFldGet('AA3_DISP')==DEF_STATUS_OUTRO
		xRet := 'br_amarelo'
	Else
		xRet := 'br_verde' // disponível
	EndIf
	
EndIf

lExibeLeg := !lExibeLeg

Return xRet

//-------------------------------------------------------------------
/*/{Protheus.doc} At820LegReplBase
	Replica o status da base de atendimento para os demais produtos
que possuem a mesma base

@since  	23/10/2013
@version  	P11.90
/*/
//-------------------------------------------------------------------
Function At820LegReplBase()

Local oGeral   := FwModelActive()
Local nLinProd := 0
Local nLinbase := 0
Local nLinPosPrd  := 0
Local nLinPosBas  := 0

Local cBaseAtd  := FwFldGet('AA3_NUMSER')
Local cProd    := FwFldGet('AA3_CODPRO')
Local cRet     := FwFldGet('AA3_SIT')

Local oMdlPrds  := Nil
Local oMdlBase  := Nil

Local cMarkUse  := ''
Local aSaveLines := {}
Static lExecutando := .F.

If oGeral:GetId()=='TECA820' .And. !lExecutando
	
	lExecutando := .T.
	
	//  Busca por itens de kit para locação para ver se o produto
	// faz parte de kit
	cProd += '*' + SeekProdsRef( cProd )
	
	aSaveLines := FwSaveRows()

	oMdlPrds := oGeral:GetModel('TFI_ITENS')
	oMdlBase := oGeral:GetModel('AA3_BASES')
	
	// -------------------------------------------------------------------
	//  Identifica qual o tipo de marcação deve fazer no campo de disponibilidade
	cMarkUse := If( FwFldGet('AA3_DISP')=='2', DEF_STATUS_OUTRO, DEF_STATUS_DISPONIVEL )
	
	nLinPosPrd := oMdlPrds:GetLine()
	nLinPosBas := oMdlBase:GetLine()
	
	For nLinProd := 1 To oMdlPrds:Length()
		
		If nLinProd <> nLinPosPrd
			
			oMdlPrds:GoLine( nLinProd )
			
			//  Somente verifica se o produto da TFI é referência e pode ter como item
			// o produto da base
			If oMdlPrds:GetValue('TFI_PRODUT')$cProd
				
				For nLinbase := 1 To oMdlBase:Length()
				
					oMdlBase:GoLine(nLinbase)
				
					If !oMdlBase:GetValue('AA3_FLAG') .And. ;  // linha não deve estar marcada
							oMdlBase:GetValue('AA3_NUMSER') == cBaseAtd // Número de série do equipamento igual
						
						oMdlBase:SetValue( 'AA3_DISP', cMarkUse )
					
					EndIf
				
				Next nLinbase
				
				oMdlBase:GoLine(1)
			
			EndIf
		
		EndIf
		
	Next nLinProd

	FwRestRows( aSaveLines )
	
	lExecutando := .F.
	
	oMdlPrds:GoLine( nLinPosPrd )
	oMdlBase:GoLine( nLinPosBas )
	
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SeekProdsRef
	Consulta na tabela de kit para locação se um determinado produto 
faz parte de kit. Caso faça parte de algum kit gera query para identificar 
todos os produtos refeRência a qual faça parte

@since  	23/10/2013
@version  	P11.90
/*/
//-------------------------------------------------------------------
Static Function SeekProdsRef( cCodProd )

Local cPrdConc := ''

Local cQryAlias := ''

DbSelectArea('TEZ')
TEZ->( DbSetOrder( 2 ) ) //TEZ_FILIAL+TEZ_ITPROD

If TEZ->( DbSeek( xFilial('TEZ')+cCodProd ) )

	cQryAlias := GetNextAlias()
	
	BeginSql Alias cQryAlias
	
		SELECT 
			DISTINCT ( TEZ.TEZ_PRODUT )
		FROM 
			%Table:TEZ% TEZ
		WHERE 
			TEZ_FILIAL = %xFilial:TEZ% AND TEZ.TEZ_ITPROD = %Exp:cCodProd% AND TEZ.%NotDel%
	EndSql
	
	While (cQryAlias)->( !EOF() )
	
		cPrdConc += '*' + (cQryAlias)->TEZ_PRODUT
		
		(cQryAlias)->( DbSkip() )
	End
	
	(cQryAlias)->( DbCloseArea() )
	
EndIf

Return cPrdConc

//-------------------------------------------------------------------
/*/{Protheus.doc} At820SepAuto
	Rotina para realizar a seleção automatica dos equipamentos 
quando a opçõa de Sep. Automática for selecionada pelo usuário

@since  	16/09/2013
@version  	P11.90
/*/
//-------------------------------------------------------------------
Static Function At820SepAuto( oMdlGeral )

Local xValorLim   	:= Nil
Local lProdKit    	:= .F.
Local aRows      	:= {}
Local oMdlItens   	:= oMdlGeral:GetModel('TFI_ITENS')
Local oMdlEquip   	:= oMdlGeral:GetModel('AA3_BASES')
Local aKit       	:= {}
Local cProdRef    	:= ''
Local nPosKit    	:= 0
Local nPosItKit   	:= 0
Local nEquip     	:= 0
Local nItens     	:= 0
Local lOk        	:= .T.
Local lCompleto   	:= .F.

Local nX         	:= 0
Local lTemp      	:= .T.

If IsInCallSttack( 'AT820Auto' )
	
	//  Executar o processo de auto preenchimento dos itens quando o início 
	// para a sugestão automática de separação
	aRows := FwSaveRows( oMdlGeral )
	
	//-----------------------------------------------
	//   Verifica se há Kits para locação entre os itens locados
	// e carrega suas estruturas
	For nItens := 1 To oMdlItens:Length()
	
		oMdlItens:GoLine( nItens )
		
		cProdRef := oMdlItens:GetValue('TFI_PRODUT')
		
		If aScan( aKit, {|x| x[1]==cProdRef } ) == 0 .And. ;  // estrutura só é carregada uma vez
			 TEZ->( DbSeek( xFilial('TEZ')+cProdRef ) )  // posiciona no primeiro item da tabela
			
			aAdd( aKit, { cProdRef, {} } )
			nPosKit++
			
			// posiciona e captura as informações dos itens do kit
			While TEZ->( !EOF() ) .And. TEZ->TEZ_PRODUT == cProdRef
				aAdd( aKit[nPosKit,2], { TEZ->TEZ_ITPROD, TEZ->TEZ_ITQTDE } )
				TEZ->( DbSkip() )
			End
			
		EndIf
		
	Next nItens
	
	//--------------------------------------------------------
	//  Seleciona os itens disponíveis
	For nItens := 1 To oMdlItens:Length()
	
		oMdlItens:GoLine( nItens )
		
		cProdRef := oMdlItens:GetValue('TFI_PRODUT')
		nPosKit := aScan( aKit, {|x| x[1]==cProdRef } )
		
		If nPosKit > 0
			xValorLim := {}
			lProdKit  := .T.
		Else
			xValorLim := 0
		EndIf
		
		nEquip := 1
		While lOk .And. !lCompleto .And. nEquip <= oMdlEquip:Length()
		
			oMdlEquip:GoLine( nEquip )
			cPrdBase := oMdlEquip:GetValue('AA3_CODPRO')

			If lProdKit
				nX := aScan( aKit[nPosKit,2], {|x| x[1]==cPrdBase } )
			EndIf
			
			//--------------------------------------------------------
			//  Valida se o equipamento pode ser selecionado 
			If oMdlEquip:GetValue('AA3_DISP')==DEF_STATUS_DISPONIVEL .And. ;
				( ( lProdKit .And. oMdlEquip:Length() >=( aKit[nPosKit,2,nX,2] * oMdlItens:GetValue('TFI_QTDVEN') ) ) .Or. ;  // verifica se o número de itens no grid de equipamentos pode 
				 ( !lProdKit .And. oMdlEquip:Length() >= oMdlItens:GetValue('TFI_QTDVEN') ) ) // preencher completamente o item (validação genérica) a validação correta é feita no TudoOk()
				
				If lProdKit
					
					nPosItKit := aScan( xValorLim, {|x| x[1]==cPrdBase } )
					
					If nPosItKit == 0
						aAdd( xValorLim, { cPrdBase, 0 } )
						nPosItKit := Len( xValorLim )
					EndIf
					
					//-----------------------------------------------------
					//  Caso ainda não tenha atingido a quantidade
					// executa a seleção do item
					If ( aKit[nPosKit,2,nX,2] * oMdlItens:GetValue('TFI_QTDVEN') ) > xValorLim[nPosItKit,2] 
						
						lOk := oMdlEquip:SetValue('AA3_FLAG', .T.)
						xValorLim[nPosItKit,2] += 1  // adiciona o item selecionado
					EndIf
				Else
					
					lOk := oMdlEquip:SetValue('AA3_FLAG', .T.)
					xValorLim++
						
				EndIf
				
				//----------------------------------------------------
				//  Verifica se já completou a quantidade de itens a serem selecionados
				// quando é Kit, verifica todos os itens selecionados
				If nPosKit > 0
					
						nPosItKit := 1
						lTemp    := .T.
						nX := 0
						While lTemp .And. nPosItKit <= Len( aKit[nPosKit,2] )
							
							nX    := aScan( xValorLim, {|x|x[1]==aKit[nPosKit,2,nPosItKit,1] } )
							
							lTemp := lTemp .And. nX > 0 .And. ( xValorLim[nX,2] == aKit[nPosKit,2,nPosItKit,2] )
							
							nPosItKit++
						End
					
					lCompleto := lTemp
				
					lProdKit  := .T.
				Else
					lCompleto := ( xValorLim == oMdlItens:GetValue('TFI_QTDVEN') )
				EndIf
			
			EndIf
			nEquip++
		End
		
		If lOk
			lProdKit := .F.
			lCompleto := .F.
			
			If ValType(xValorLim)=='A'
				aSize( xValorLim, 0 )
				xValorLim := Nil
			EndIf
			
		Else
			Exit
		EndIf

		oMdlEquip:GoLine( 1 )

	Next nItens
	
	oMdlItens:GoLine( 1 )
	
	FwRestRows( aRows )
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} At820TdOk
	Executa a validação e preenchimento do array que servirá de referência 
para a gravação dos dados...
	O array 'aItensOk' será preenchido para evitar realizar loops e novamente
a validação dentro da função de commit

@since  	24/09/2013
@version  	P11.90
/*/
//-------------------------------------------------------------------
Static Function At820TdOk( oMdlGeral )

Local lOk      := .T.
Local lKitOk    := .F.
Local aKit     := {}
Local nPosKit   := 0

Local nItens   := 0
Local nEquip   := 0

Local oMdlItens := oMdlGeral:GetModel('TFI_ITENS')
Local oMdlEquip := oMdlGeral:GetModel('AA3_BASES')

Local aRows     := {}

Local cProdRef  := ''
Local nQtdeProd := 0
Local cPrdBase  := ''
Local nPosBase  := 0

Local xTemp     := Nil
Local nX       := 0

Local cCodCli   := ''
Local cLojCli   := ''

Local aPrcSB1   := {}  // { CODIGO, OK? }

aItensOk := {}

aRows := FwSaveRows( oMdlGeral )

DbSelectArea('TEZ')
TEZ->( DbSetOrder( 1 ) ) //TEZ_FILIAL+TEZ_PRODUT+TEZ_ITPROD

DbSelectArea('SB1')
SB1->( DbSetOrder( 1 ) ) //B1_FILIAL+B1_COD

//-----------------------------------------------
//   Verifica se há Kits para locação entre os itens locados
// e carrega suas estruturas
For nItens := 1 To oMdlItens:Length()

	oMdlItens:GoLine( nItens )
	cProdRef := oMdlItens:GetValue('TFI_PRODUT')
	
	If aScan( aKit, {|x| x[1]==cProdRef } ) == 0 .And. ;  // estrutura só é carregada uma vez
		 TEZ->( DbSeek( xFilial('TEZ')+cProdRef ) )  // posiciona no primeiro item da tabela
		
		aAdd( aKit, { cProdRef, {} } )
		nPosKit++
		
		// posiciona e captura as informações dos itens do kit
		While TEZ->( !EOF() ) .And. TEZ->TEZ_PRODUT == cProdRef
			aAdd( aKit[nPosKit,2], { TEZ->TEZ_ITPROD, TEZ->TEZ_ITQTDE } )
			TEZ->( DbSkip() )
		End
		
	EndIf
	
	// --------------------------------------------------------------------------------
	//  Valida se todos os itens da TFI são válidos ( relacionamento com TFL e TFJ )
	If !( lOk := At820CliLoj( @cCodCli, @cLojCli, oMdlItens:GetValue('TFI_COD' ) ) )
		Help(,,'AT820ORC',,STR0027 + CRLF + ; // 'Não foi possível identificar os elementos superiores (Item de Venda da Locação, Local e Orçamento de Serviços)'
			STR0028 + CRLF + ; // 'Não será possível realizar a geração correta do item.'
			STR0029 + ' = ' + oMdlItens:GetValue('TFI_COD') , 1, 0 ) // 'Código da venda '
		Exit
	EndIf
Next nItens

If lOk
	For nItens := 1 To oMdlItens:Length()
	
		oMdlItens:GoLine( nItens )
		
		cProdRef := oMdlItens:GetValue('TFI_PRODUT')
		nQtdeProd := oMdlItens:GetValue('TFI_QTDVEN')
		nPosKit := aScan( aKit, {|x| x[1]==cProdRef } )
		
		If nPosKit > 0
			xTemp := {}
			lKitOk := .F.
		Else
			xTemp := 0
		EndIf
		
		For nEquip := 1 To oMdlEquip:Length()
		
			oMdlEquip:GoLine( nEquip )
			
			cPrdBase := oMdlEquip:GetValue('AA3_CODPRO')
			
			If SB1->( DbSeek( xFilial('SB1')+cPrdBase ) ) .And. aScan( aPrcSB1, {|x| x[1] == cPrdBase } ) == 0
				aAdd( aPrcSB1, { cPrdBase, SB1->B1_PRV1 <> 0.00 } )
			EndIf
			
			If oMdlEquip:GetValue('AA3_FLAG')
			
				// quando for Kit, irá preencher uma lista com a quantidade de produtos selecionados 
				If nPosKit > 0
					// verifica se o produto já está na lista de itens selecionados
					If ( nPosBase := aScan( xTemp, {|pos| pos[1] == cPrdBase } ) ) > 0
						xTemp[nPosBase,2] += 1
					Else
						aAdd( xTemp, { cPrdBase, 1 } )
					EndIf
				Else
				
					xTemp += 1 // Adiciona 1 a quantidade de itens selecionados
					
				EndIf
			
			EndIf
			
		Next nEquip
	
		oMdlEquip:GoLine( 1 )
	
		// Verifica se está completamente preenchido e adiciona aos itens válidos para gravação
		If nPosKit > 0
			
			//-------------------------------------------------------------
			//   Avalia a quantidade de item a item selecionado no grid com o definido pra estrutura do Kit
			For nX := 1 To Len( aKit[nPosKit,2] )
			
				nPosBase := aScan( xTemp, {|pos| pos[1]==aKit[nPosKit, 2, nX, 1] } )
				
				If nPosBase > 0 .And. xTemp[nPosBase, 2] == ( aKit[nPosKit, 2, nX, 2] * nQtdeProd )
					lKitOk := .T.
				Else
					lKitOk := .F.
					Exit
				EndIf
				
			Next nX
			
			If lKitOk
				aAdd( aItensOk, nItens )
			EndIf
			
		Else
			
			If xTemp == nQtdeProd
				aAdd( aItensOk, nItens )
			EndIf
			
		EndIf
		
	Next nItens
	
	If ( aScan( aPrcSB1, {|x| !x[2] } ) ) == 0
		If Len( aItensOk ) == 0
			lOk := .F.
			Help(,,'AT820TDOK',,STR0030,1,0) // 'Não houve a separação correta de pelo menos 1 item vendido.'
		Else 
			If Len( aItensOk ) < oMdlItens:Length()
				
				If ( Aviso( STR0031, ; // 'Atenção'
							STR0032 + CRLF + ; // 'Não foi realizada a separação corretamente de todos os itens.'
							STR0033, ; // 'Deseja gerar os movimentos somente dos itens separados corretamente?'
							{ STR0034, STR0035 } ) == 2 )  // 'Sim' ### 'Não' 
				 	
					lOk := .F.
					Help(,,'AT820AVISO',, STR0036,1,0) // 'Não foi realizada a separação corretamente de todos os itens.'
					
				EndIf
				
			EndIf
		EndIf
	Else
		lOk := .F.
		xTemp := ''
		aEval( aPrcSB1, {|x| If( !x[2], xTemp += x[1] + CRLF, Nil ) } )
		Help(,,'AT820PRCPRD',, STR0041 + CRLF + ;
				xTemp ,1,0 ) // 'Alguns produtos estão com o preço no campo "B1_PRV1" igual a zero. Corrija para ser possível gerar Pedido de Remessa'
	EndIf

EndIf
oMdlItens:GoLine( 1)

FwRestRows( aRows, oMdlGeral )

Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} At820Grv2
	Rotina para gerar as movimentação conforme as marcações realizadas 
pelo usuário

@since  	16/09/2013
@version  	P11.90
/*/
//-------------------------------------------------------------------
Static Function At820Grv2( oModel )

Local lRet := .T.

MsgRun( STR0037, STR0038, {|| lRet := At820Grv( oModel ) } ) // 'Executando separação dos equipamentos e pedidos de remessa' #### 'Aguarde...'

Return lRet 

//-------------------------------------------------------------------
/*/{Protheus.doc} At820Grv
	Rotina para gerar as movimentação conforme as marcações realizadas 
pelo usuário

@since  	16/09/2013
@version  	P11.90
/*/
//-------------------------------------------------------------------
Static Function At820Grv( oModel )

Local lRet      	:= .T.
Local lAgrupPed   	:= GetMv( 'MV_GSCLREM', , .F. )

Local nX          := 0
Local nY          := 0
Local lAtualizou   := .F.
Local nContSeeks   := 0

Local oMdlTFI     	:= oModel:GetModel('TFI_ITENS')
Local oMdlAA3     	:= oModel:GetModel('AA3_BASES')

Local cUseCli     := ''
Local cUseLoj     := ''

Local aGrvPedido   := {}
Local nPosPed      := 0
Local nPosItPed    := 0

Local aExecCabec   := {}
Local aExecItens   := {}
Local xAux        := {}
Local cTmp        := ''
Local cPedido     := ''

Private lMsErroAuto    := .F.
Private lMsHelpAuto    := .T.
Private lAutoErrNoFile := .T.

DbSelectArea('SB1')
SB1->( DbSetOrder( 1 ) ) // B1_FILIAL+B1_COD

DbSelectArea("TEW")
TEW->( DbSetOrder( 7 ) ) // TEW_FILIAL+TEW_CODEQU

DbSelectArea("AA3")
AA3->( DbSetOrder( 6 ) ) // AA3_FILIAL+AA3_NUMSER

DbSelectArea('TFI')
TFI->( DbSetOrder( 1 ) ) //TFI_FILIAL+TFI_COD

If Len( aItensOk ) > 0
	Begin Transaction
	
	For nX := 1 To Len( aItensOk )
		
		oMdlTFI:GoLine( aItensOk[nX] )
		
		If TFI->( DbSeek( xFilial('TFI')+oMdlTFI:GetValue('TFI_COD' ) ) ) .And. ;  // Posiciona no item da TFI sendo separado
			TEW->( DbSeek( xFilial('TEW')+oMdlTFI:GetValue('TFI_COD' ) ) ) .And. ;  // Posiciona na primeira movimentação a ser realizada do item da TFI
			At820CliLoj( @cUseCli, @cUseLoj, oMdlTFI:GetValue('TFI_COD' ) )  // Captura o conteúdo de cliente/loja e posiciona TFL e TFJ
			
			nPosPed := 0
			
			If lAgrupPed .And. Len( aGrvPedido ) > 0
				nPosPed := aScan( aGrvPedido, {|x| x[PED_POS_CAB,PED_CAB_CLIENTE]==cUseCli .And. x[PED_POS_CAB,PED_CAB_LOJA]==cUseLoj } )
			EndIf
			
			If nPosPed == 0
				
				aAdd( aGrvPedido, { Array( 4 )/*Cabec. Pedido*/, ;
										{ }/*Itens Pedido*/ ;
								  } )
				nPosPed := Len( aGrvPedido )
				
				//----------------------------------------------
				//------ Preenche os dados do cabeçalho do pedido
					aGrvPedido[nPosPed, PED_POS_CAB, PED_CAB_ORCAMENTO ] := TFJ->TFJ_CODIGO
					aGrvPedido[nPosPed, PED_POS_CAB, PED_CAB_CLIENTE ]   := cUseCli
					aGrvPedido[nPosPed, PED_POS_CAB, PED_CAB_LOJA ]      := cUseLoj
					aGrvPedido[nPosPed, PED_POS_CAB, PED_CAB_CONDPG ]    := TFJ->TFJ_CONDPG
				//----------------------------------------------
				//----------------------------------------------
			EndIf
			
			// Atualizar campo de separação da TFI
			RecLock( 'TFI', .F. )
				TFI->TFI_SEPARA := '1' // Separado = '1 - Sim'
			TFI->( MsUnlock() )

			// Alterar Base de atendimento
			//  - Status
			//  - Cliente/Loja
			//  - Dt Início/Final
			//  - Local
			For nY := 1 To oMdlAA3:Length()
				
				oMdlAA3:GoLine( nY )
				
				If oMdlAA3:GetValue('AA3_FLAG')
				
					If AA3->( DbSeek( xFilial('AA3')+oMdlAA3:GetValue('AA3_NUMSER') ) ) .And. ;
						SB1->( DbSeek( xFilial('SB1')+oMdlAA3:GetValue('AA3_CODPRO') ) )
						
						lAtualizou := .F.
						
							aAdd( xAux, { 'AA3_STATUS', '07' } ) // Status = "Equipamento Separado"
							aAdd( xAux, { 'AA3_CODCLI', cUseCli } )
							aAdd( xAux, { 'AA3_LOJA'  , cUseLoj } )
							aAdd( xAux, { 'AA3_INALOC', oMdlTFI:GetValue('TFI_PERINI' ) } )
							aAdd( xAux, { 'AA3_FIALOC', oMdlTFI:GetValue('TFI_PERFIM' ) } )
							aAdd( xAux, { 'AA3_CODLOC', oMdlTFI:GetValue('TFI_LOCAL' ) } )
							
						lRet := At800Status( @cTmp, xAux, xFilial('AA3')+oMdlAA3:GetValue('AA3_NUMSER') )
							aSize( xAux, 0)
							xAux := {}

						// Atualizar a movimentação do equipamento com: 
						//  - Num. de Série
						//  - Dt Separção
						While !lAtualizou .And. lRet
							
							//  Verifica se está na mesma sequência de itens gerados para movimentação
							// deste orçamento de serviços
							If TEW->TEW_CODEQU == oMdlTFI:GetValue('TFI_COD' )
								
								If TEW->TEW_PRODUT == oMdlAA3:GetValue('AA3_CODPRO') .And. Empty( TEW->TEW_BAATD ) 
								
									xAux := {}
									
									aAdd( xAux, { 'TEW_BAATD', oMdlAA3:GetValue('AA3_NUMSER') } )
									aAdd( xAux, { 'TEW_DTSEPA', dDataBase } )
									
									lRet := At800AtuMov( @cTmp, xAux )
									If lRet 
										lAtualizou := .T.
										
										//----------------------------------------------
										//------ Preenche os dados do cabeçalho do pedido									
										aAdd( aGrvPedido[nPosPed, PED_POS_ITEM], Array( PED_IT_MAX_CAMPOS ) )/*Array para os dados do Item*/
										
										nPosItPed := Len( aGrvPedido[nPosPed, PED_POS_ITEM] )
									
											aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_ITEM ]      := StrZero( nPosItPed, TamSx3('C6_ITEM')[1] )
											aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_PRODUTO ]    := oMdlAA3:GetValue('AA3_CODPRO')
											aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_QUANTIDADE ] := 1
											aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_PR_VENDA ]   := SB1->B1_PRV1
											aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_PR_UNIT ]    := SB1->B1_PRV1
											aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_PR_VALOR ]   := SB1->B1_PRV1
											aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_TES ]       := oMdlTFI:GetValue('TFI_TES')
											aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_COD_EQUIP ]  := oMdlTFI:GetValue('TFI_COD')
											aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_NUM_SERIE ]  := oMdlAA3:GetValue('AA3_NUMSER')
											aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_RECNO_TEW ]  := TEW->( Recno() )
											
										//----------------------------------------------
										//----------------------------------------------
									
									Else
										lRet := .F.
										Help(,,'AT820MOV01',,STR0039 + CRLF +; // 'Atualização do movimento não foi possível'
															 STR0040 + CRLF + ;  // 'Detalhes: '
																cTmp, 1,0)
									EndIf
									
								Else
									TEW->( DbSkip() )
								EndIf
							Else
								//--------------------------------------------------------------
								//  Para produtos de kit, há necessidade de reposicionamento no
								// primeiro item e nova iteração para identificação do produto
								// a ser atualizado, quando houver mtos reposicionamentos é pq 
								// realmente aconteceu algum erro
								If nContSeeks > ( 10 * oMdlTFI:GetValue('TFI_QTDVEN') )
									// quando perceber que mudou de sequencia do item do orçamento de serviços
									// aborta a gravação 
									lRet := .F.
									Exit 
								Else
									TEW->( DbSeek( xFilial('TEW')+oMdlTFI:GetValue('TFI_COD') ) )
								EndIf
							EndIf
						End
						
					Else
						lRet := .F.
						Exit
					EndIf
					
				EndIf
				
				If !lRet
					Exit
				EndIf
			Next nY
			
			oMdlAA3:GoLine( 1 )
		Else
			lRet := .F.
			Exit
		EndIf
		
		If !lRet
			Exit
		EndIf
	Next nX
	
	oMdlTFI:GoLine( 1 )

	If lRet
		For nPosPed := 1 To Len( aGrvPedido )
			
			aSize( aExecCabec, 0 )
			aExecCabec := {}
			
			aSize( aExecItens, 0 )
			aExecItens := {}
			
			//------------------------------------------------------
			// Gerar Pedido para remessa dos equipamentos
			//------------------------------------------------------
			// Monta o cabçalho do pedido
			aAdd( aExecCabec, {'C5_TIPO'   , 'N', Nil } )
			aAdd( aExecCabec, {'C5_CLIENTE', aGrvPedido[nPosPed, PED_POS_CAB, PED_CAB_CLIENTE ], Nil})
			aAdd( aExecCabec, {'C5_LOJACLI', aGrvPedido[nPosPed, PED_POS_CAB, PED_CAB_LOJA ],Nil})
			aAdd( aExecCabec, {'C5_CONDPAG', aGrvPedido[nPosPed, PED_POS_CAB, PED_CAB_CONDPG ],Nil})
			
			For nPosItPed := 1 To Len( aGrvPedido[nPosPed, PED_POS_ITEM ] )
			
				//------------------------------------------------------
				// Monta os itens para dispara os pedidos
				aSize( xAux, 0 )
				xAux := {}
				
				aAdd( xAux, {'C6_ITEM'   , aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_ITEM ], Nil } )
				aAdd( xAux, {'C6_PRODUTO', aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_PRODUTO ],Nil } )
				aAdd( xAux, {'C6_QTDVEN' , aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_QUANTIDADE ],Nil } )
				aAdd( xAux, {'C6_PRCVEN' , aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_PR_VENDA ],Nil } )
				aAdd( xAux, {'C6_PRUNIT' , aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_PR_UNIT ],Nil } )
				aAdd( xAux, {'C6_VALOR'  , aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_PR_VALOR ],Nil } )
				aAdd( xAux, {'C6_TES'    , aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_TES ],Nil } )
				
				aAdd( aExecItens, aClone( xAux ) )
			
			Next nPosItPed
			
			If Len( aExecItens ) > 0 .And. Len( aExecCabec ) > 0
				// dispara execauto para gravação do Pedido de Remessa dos itens
				lMsErroAuto := .F.
				MsExecAuto( { |x,y,z| MATA410( x, y, z ) }, aExecCabec, aExecItens, 3 )

				If lMsErroAuto
					
					lRet := .F.
					xAux := GetAutoGrLog()
					MostraErro()
				
				Else
					// Atualizar a movimentação do equipamento com: 
					//  - Pedido
					//  - Item do Pedido
					cPedido := SC5->C5_NUM
					
					For nPosItPed := 1 To Len( aGrvPedido[nPosPed, PED_POS_ITEM ] )
						
						If TEW->( DbSeek( xFilial('TEW') + aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_COD_EQUIP ] ) )
							
							// --------------------------------------------------
							// Identifica o movimento na TFI que necessita ser atualizado
							TEW->( DbGoTo( aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_RECNO_TEW ] ) )
							
							// garante o item que deve sofrer atualização
							xAux := {}
							// --------------------------------
							// Adiciona os dados para atualização do movimento
							aAdd( xAux, { 'TEW_NUMPED', cPedido } )
							aAdd( xAux, { 'TEW_ITEMPV', aGrvPedido[ nPosPed, PED_POS_ITEM, nPosItPed, PED_IT_ITEM ] } )
						
							lRet := At800AtuMov( @cTmp, xAux )
							
							If !lRet
								Help(,,'AT820MOV02',,STR0039 + CRLF +; // 'Atualização do movimento não foi possível'
													STR0040 + CRLF + ; // 'Detalhes: '
													cTmp, 1,0)
							EndIf
							
						Else
							lRet := .F.
							Exit
						EndIf
					
					Next
					
				EndIf
				
			Else
				lRet := .F.
				Exit
			EndIf
			
		Next nPosPed
	EndIf
	
	If !lRet
		DisarmTransaction()
	EndIf
	
	End Transaction
	
	If lRet
		cRecMarcados := ''
		aSize( aItensOk, 0)
		
		//-------------------------------------------------
		// Refresh do Browse para reexecução do filtro
		oBrw:GoBottom()
		oBrw:GoTo( 1, .T.)
		oBrw:Refresh(.T.)
		lProcess := .T.
	EndIf

Else
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} At820CliLoj
	Posiciona e caputra as informações de cliente e loja do orçamento de serviços

@since  	16/09/2013
@version  	P11.90
/*/
//-------------------------------------------------------------------
Function At820CliLoj( cCodCli, cLojCli, cTFICod)

Local lRet := .F.

DbSelectArea('TFI')
TFI->( DbSetOrder( 1 ) ) //TFI_FILIAL+TFI_COD

DbSelectArea('TFL')
TFL->( DbSetOrder( 1 ) ) //TFL_FILIAL+TFL_CODIGO

DbSelectArea('TFJ')
TFJ->( DbSetOrder( 1 ) ) //TFJ_FILIAL+TFJ_CODIGO

If TFI->( DbSeek( xFilial('TFI')+cTFICod ) ) .And. ;
	TFL->( Dbseek( xFilial('TFL')+TFI->TFI_CODPAI ) ) .And. ;
	TFJ->( DbSeek( xFilial('TFJ')+TFL->TFL_CODPAI ) )
	
	cCodCli := TFJ->TFJ_CODENT
	cLojCli := TFJ->TFJ_LOJA
	
	lRet := .T.
	
EndIf

Return lRet