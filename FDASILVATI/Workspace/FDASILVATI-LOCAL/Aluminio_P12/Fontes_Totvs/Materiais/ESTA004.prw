#INCLUDE "Protheus.ch"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ESTA004.CH"

Static nNivel		:= 0
Static nNivelAnt	:= 0
Static aBrowsers	:= {}

Static cFiltro	:= ""
Static oInvent	:= InventoryVision():New()
//-------------------------------------------------------------------
/*/{Protheus.doc} ESTA004
Gestão Analitica

@author Leonardo Quintania
@since 21/12/2015
@version P12
/*/
//-------------------------------------------------------------------
Function ESTA004(cVision)
Local oDlgPrinc	:= NIL
Local oSize		:= NIL
Local oSay := Nil
Local oBreadCrumb	:= NIL
Local oRelacIN4	:= NIL

Local aButtons	:= {}
Local aCampos		:= {}
Local aRelations	:= {}
Local aPanels		:= {}
Local aLevel		:= {}
Local aPosSize	:= {}
Local aIndex		:= {}
Local aCmpIN2		:= {}
Local aSeek		:= {}

Local aCoors		:= FWGetDialogSize( oMainWnd )
Local aVisions	:= oInvent:GetVisions()
Local aCabecVlr	:= {}
Local bOK		 	:= {|| }
Local bExclui		:= {|| DelLineBrw() }
Local bAfterLine	:= {|a| AfterLineBrw(a) }
Local bKeyF12		:= NIL
Local bKeyF10		:= NIL
Local bDoubleCli	:= { || nextLevel(aPanels,oBreadCrumb,aLevel ) }
Local nX			:= 0
Local nY			:= 0
Local nI			:= 0
Local nPos 		:= AScan( aVisions , { |aItem| aItem[1] == cVision } )

Local aFiltros		:= {}//Array do Filtro
Local aFiltroIN4	:= {}

Private cCadastro	:= ""

Default cVision	:= "001"

aAdd(aFiltros,{"Itens sem Batida","STATUS == '2'","STATUS='2'",{{"STATUS","FIELD"},{"==","OPERATOR"},{"2","EXPRESSION"}}})
aAdd(aFiltros,{"Itens com Divergência","STATUS == '4'","STATUS='4'",{{"STATUS","FIELD"},{"==","OPERATOR"},{"4","EXPRESSION"}}})

aAdd(aFiltroIN4,{"Itens sem Batida","IN4_SITUAC == '2'","IN4_SITUAC='2'",{{"IN4_SITUAC","FIELD"},{"==","OPERATOR"},{"2","EXPRESSION"}}})
aAdd(aFiltroIN4,{"Itens com Divergência","IN4_SITUAC == '4'","IN4_SITUAC='4'",{{"IN4_SITUAC","FIELD"},{"==","OPERATOR"},{"4","EXPRESSION"}}})

bKeyF10 := SetKey(VK_F10)
SetKey( VK_F10,{ || SetLastLevel(aPanels ) } )

bKeyF12 := SetKey(VK_F12)
SetKey( VK_F12,{ || A007ShwF12() } )

nNivel:= 1 //-- Seta variavel com o nivel inicial

oInvent:SetVision(cVision)
oInvent:SetInventory(INF->INF_CODINV)
oInvent:Activate()

cCadastro	:= "Gestão Análitica - "+ oInvent:GetVisions()[nPos,2]

Define MsDialog oDlgPrinc Title cCadastro From aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel

//-- Cria o conteiner onde serão colocados os browses
oFWLayer := FWLayer():New()	
oFWLayer:Init( oDlgPrinc, .F., .T. )

//-- Define Painel Superior
oFWLayer:AddLine( 'UP', 09, .F. )                      	 // Cria uma "linha" com 10% da tela
oFWLayer:AddCollumn( 'ALL', 100, .T., 'UP' )            // Na "linha" criada eu crio uma coluna com 100% da tamanho dela
oPanelUP := oFWLayer:GetColPanel( 'ALL', 'UP' )        // Pego o objeto desse pedaço do container

//-- Define Painel Percentual
oFWLayer:AddLine( 'PERCENT', 07, .F. )                	 // Cria uma "linha" com 10% da tela
oFWLayer:AddCollumn( 'ALL', 100, .T., 'PERCENT' )        // Na "linha" criada eu crio uma coluna com 100% da tamanho dela
oPanelPer := oFWLayer:GetColPanel( 'ALL', 'PERCENT' )     // Pego o objeto desse pedaço do container

//-- Campos Painel Percentual
aCabecVlr := EstCalCus(INF->INF_CODINV)


nTGet1	:= EstCalPor(aCabecVlr)
oSay	:= TSay():New(07,05, {||'Andamento(%)'},oPanelPer,,,,,,.T.) //Andamento(%)
oTGet1 := TGet():New(05,45,{||nTGet1},oPanelPer,020,009,"@E 999",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.T.,.F.,,,,,, )
oSay:SetCSS(FWGetCSS(GetClassName(oSay), CSS_SAY))

nTGet2 := aCabecVlr[3]
oSay	:= TSay():New(07,120, {||'Custo de Sobras'},oPanelPer,,,,,,.T.) //Custo de Sobras
oTGet2 := TGet():New(05,163,{||nTGet2},oPanelPer,060,009,PesqPict("IN4","IN4_SOBRAC"),,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.T.,.F.,,,,,, )
oSay:SetCSS(FWGetCSS(GetClassName(oSay), CSS_SAY))

nTGet3 := aCabecVlr[4]
oSay	:= TSay():New(07,240, {||'Custo de Faltas'},oPanelPer,,,,,,.T.) //Custo de Faltas
oTGet3 := TGet():New(05,280,{||nTGet3},oPanelPer,060,009,PesqPict("IN4","IN4_SOBRAC"),,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.T.,.F.,,,,,, )
oSay:SetCSS(FWGetCSS(GetClassName(oSay), CSS_SAY))

nTGet4 :=	(nTGet2 - nTGet3)
oSay	:=	TSay():New(07,360, {||'Divergência(C)'},oPanelPer,,,,,,.T.) //Divergência(C)
oTGet4 :=	TGet():New(05,400,{||nTGet4},oPanelPer,060,009,PesqPict("IN4","IN4_SOBRAC"),,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.T.,.F.,,,,,, )
oSay:SetCSS(FWGetCSS(GetClassName(oSay), CSS_SAY))

//-- Define Painel Meio
oFWLayer:AddLine( 'MEIO', 5, .F. )                      	 // Cria uma "linha" com 40% da tela
oFWLayer:AddCollumn( 'ALL', 100, .T., 'MEIO' )            // Na "linha" criada eu crio uma coluna com 100% da tamanho dela
oPanelMeio := oFWLayer:GetColPanel( 'ALL', 'MEIO' )       // Pego o objeto desse pedaço do container

//-- Painel Inferior
oFWLayer:AddLine( 'DOWN', 79, .F. )                     // Cria uma "linha" com 50% da tela
oFWLayer:AddCollumn( 'ALL' 	,  100 , .T., 'DOWN' )  
oPanelDown := oFWLayer:GetColPanel( 'ALL'	, 'DOWN' )

oMaster := MsMGet():New("INF",INF->(Recno()),2,,,,{"INF_CODINV","INF_DTREFE","INF_CPLANO"},{0,0,50,50},,3,,,,oPanelUP)
oMaster:oBox:align := CONTROL_ALIGN_ALLCLIENT

nNiveis	:= Len(oInvent:GetLevels())
aBrowsers	:= Array(nNiveis)
aRelations	:= Array(nNiveis)
aPanels	:= Array(nNiveis)

oBreadCrumb := FWBreadCrumb():New(oPanelMeio)
oBreadcrumb:SetAction( {|x,y| SetLevel(x,aPanels,oBreadcrumb,aLevel )  } )
oBreadcrumb:Activate()

For nX:=1 To Len(aBrowsers)
	aPanels[nX]:= tPanel():New(0,0,,oPanelDown,,,,,,0,0)
	aPanels[nX]:Align := CONTROL_ALIGN_ALLCLIENT
	aPanels[nX]:lVisible:= .F.
	
	If nX == nNiveis
		bDoubleCli	:= { ||  } 
	EndIf
	
	DEFINE FWBROWSE aBrowsers[nX]  DATA TABLE ALIAS oInvent:GetTable(nX) DESCRIPTION oInvent:GetLevels()[nX] DOUBLECLICK bDoubleCli NO CONFIG  NO REPORT NO LOCATE FILTER OF aPanels[nX]
	aCampos:= oInvent:GetFields(nX)
	aBrowsers[nX]:SetDelete(.T.,bExclui)
	aBrowsers[nX]:SetAfterAddLine(bAfterLine)
	
	aCmpIN2 := oInvent:GetRelQuery()
	aArea := SX3->(GetArea())
	aRelation:= oInvent:GetDownRelation(nX)
	aItens	:= {}
	aSeek	:= {}
	cTitulo:= ""
	
	If nX # nNiveis
		For nI:= 1 To Len(aRelation)
			AAdd( aIndex , aRelation[nI,1] )
			nPosCmp := AScan( aCmpIN2 , { |aItem| aItem[1] == aRelation[nI,1] } )
			SX3->(dbSetOrder(2))
			SX3->(dbSeek(aCmpIN2[nPosCmp,2]))
			Aadd( aItens , {"",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_TITULO,SX3->X3_PICTURE} )
			If Empty(cTitulo)
				cTitulo += AllTrim(SX3->X3_TITULO)
			Else
				cTitulo += "+" + AllTrim(SX3->X3_TITULO)
			EndIf
			
		Next nI
		RestArea(aArea)
	
		Aadd( aSeek , { cTitulo , aClone(aItens),1 } ) 
	   	aBrowsers[nX]:SetSeek(,aSeek)
	EndIf

	For nY := 1 To Len(aCampos)
		cVar:= ("oColumn"+AllTrim(Str(nY)))
	
		ADD COLUMN &(cVar) DATA &( '{ || ' + aCampos[nY,1] + ' }' ) TITLE aCampos[nY,2] SIZE aCampos[nY,3] READVAR "M->"+aCampos[nY,1]  OF aBrowsers[nX]
		If aCampos[nY,4] //-- Permite alterar campo
			&(cVar):SetEdit(.T.)
		EndIf
		
		If !Empty(aCampos[nY,5]) //-- Insere consulta F3 caso tenha
			&(cVar):SetF3(aCampos[nY,5])
		EndIf
		
	Next nY
	
	If nX <> 1 .And. nX <> nNiveis //-- Não coloca relacionamento no primeiro e ultimo nivel
		//-- Relacionamento entre os Browses
		aRelations[nX]:= FWBrwRelation():New()
		aRelations[nX]:AddRelation( aBrowsers[nX-1], aBrowsers[nX], oInvent:GetUpRelation(nX) )
		aRelations[nX]:Activate()
	EndIf
	
	aBrowsers[nX]:Activate()
	
Next nX

aPanels[1]:lVisible:= .T. //-- Seta primeiro panel para aparecer

cFiltro := "IN4_CODINV == '"+INF->INF_CODINV+"'"
aBrowsers[Len(aBrowsers)]:SetFilterDefault( cFiltro ) 

Aadd( aButtons, {"PCO_ITINC", {||A009Inclui()}	, "Incluir Unitário"	, "Incluir Unitário"	, {|| .T.}} )
Aadd( aButtons, {"DEF_BAT"	, {||Est04BatOk()	}	, "Define.Bat.Válida", "Define.Bat.Válida", {|| .T.}} )
Aadd( aButtons, {"INCLUIR"	, {||A004DesvIn()	}	, "Incluir"			, "Incluir"			, {|| .T.}} )
Aadd( aButtons, {"ALTERAR"	, {||A004DesvUp()	}	, "Alterar"			, "Alterar"			, {|| .T.}} )
Aadd( aButtons, {"EXCLUIR"	, {||A004DesvDe()	}	, "Excluir"			, "Excluir"			, {|| .T.}} ) 
Aadd( aButtons, {"SUBOPERA"	, {||A004SubOp()	}	, "Sub. Operador"		, "Sub. Operador"		, {|| .T.}} )
Aadd( aButtons, {"NOVCONT"	, {||A004NovCon()	}	, "Nova Contagem"		, "Nova Contagem"		, {|| .T.}} )

For nX:=1 To Len(aFiltros) 
	For nY:=1 To Len(aBrowsers)
		If nY == Len(aBrowsers)
			//--Último Browse IN4
			aBrowsers[nY]:oFWFilter:AddLevel(aFiltroIN4[nX][1],aFiltroIN4[nX][2],aFiltroIN4[nX][3],aFiltroIN4[nX][4])
		Else	
			aBrowsers[nY]:oFWFilter:AddLevel(aFiltros[nX][1],aFiltros[nX][2],aFiltros[nX][3],aFiltros[nX][4])
		Endif
	Next nY
Next nX
Activate MsDialog oDlgPrinc ON INIT (EnchoiceBar(oDlgPrinc,{||lOk:=.T.,oDlgPrinc:End()},{||oDlgPrinc:End()},           ,@aButtons,,,.F.,.F.,.F.,.F.,.F.)) CENTERED

oInvent:DeActivate()

SetKey(VK_F10,bKeyF10)
SetKey(VK_F12,bKeyF12)

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} SetLevel
Função auxiliar para tratamento quando o clique do BreadCrumb é disparado
@param cID     		ID do item do BreadCrumb
@param aPanels 		Array com os Panels criado pela visão
@param oBreadcrumb 	Objeto da classe BreadCrumb
@param aLevel  		Array com itens do path do BreadCrumb
	
@author Leonardo Quintania
@since 29/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SetLevel( cID,aPanels,oBreadcrumb,aLevel,lRecursivo ) 
Local nPos 			:= AScan( aLevel , { |aItem| aItem[1] == cID } )
Local cLevel			:= cValToChar(Len(aLevel))
Default lRecursivo	:= .F.

aPanels[nNivel]:lVisible:= .F. //--  Deixa o Browse anterior desabilitado
nNivelAnt:= 0
//-- Redimensiona o array de acordo com o item clicado
If nPos > 0
	aLevel := ASize( aLevel , nPos )
	cFiltro := "IN4_CODINV == '"+INF->INF_CODINV+"'"
	cFiltro += oInvent:GetFilter(nPos)
	aBrowsers[Len(aBrowsers)]:SetFilterDefault( cFiltro )
ElseIf cID == "HOME" //DEFAULT do BREADCRUMB
	aLevel := ASize( aLevel , 0 )
	cFiltro := "IN4_CODINV == '"+INF->INF_CODINV+"'"
	aBrowsers[Len(aBrowsers)]:SetFilterDefault( cFiltro )
EndIf

nPos++
aFields:= oInvent:GetFields(nPos) 
cTable	:= oInvent:GetTable(nPos)

While Empty((cTable)-> &( aFields[1,1] ) )  //-- Caso esteja vazio pula para o proximo nivel
	nPos++
	aFields:= oInvent:GetFields(nPos) 
	cTable	:= oInvent:GetTable(nPos)
EndDo

nNivel:= nPos
aPanels[nNivel]:lVisible:= .T. //--  Deixa o Browse atual habilitado

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} nextLevel
Função auxiliar para ir para o próximo nível do BreadCrumb

@param aPanels 		Array com os Panels criado pela visão
@param oBreadcrumb 	Objeto da classe BreadCrumb
@param aLevel  		Array com itens do path do BreadCrumb
	
@author Leonardo Quintania
@since 29/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function nextLevel(aPanels,oBreadCrumb,aLevel,lRecussivo )
Local aLevels		:= oInvent:GetLevelsSing() //-- Singular
Local aFields		:= oInvent:GetFields(nNivel) 
Local aFieldsPrx	:= IIF( nNivel < Len(aLevels),oInvent:GetFields(nNivel+1),{}) 
Local aRelatCont	:= oInvent:GetUpRelation(Len(aBrowsers)) //Relation de Contagem
Local cTable		:= oInvent:GetTable(nNivel)
Local cTablePrx	:= IIF( nNivel < Len(aLevels),oInvent:GetTable(nNivel+1),"")
Local cLevel		:= cValToChar(Len(aLevel))
Local nI			:= 0
Local lManual		:= .F.

Default lRecussivo	:= .F.

If !lRecussivo
	nNivelAnt:= 0
	//Adiciona o novo nível no Array
	AAdd( aLevel , { cLevel , aLevels[nNivel] +":"+ AllTrim( (cTable)-> &( aFields[1,1] ) ) } )
	aPanels[nNivel]:lVisible:= .F. //--  Deixa o Browse anterior desabilitado
	//Altera o path do BreadCrumb
	oBreadcrumb:SetPath( aLevel )
	cFiltro := "IN4_CODINV == '"+INF->INF_CODINV+"'""
	cFiltro += oInvent:GetFilter(nNivel)
	aBrowsers[Len(aBrowsers)]:SetFilterDefault( cFiltro )
EndIf

If !Empty(cTablePrx)
	If ( cTablePrx == "IN4" .Or. (cTablePrx)->MANUAL == '1' ) 
		lManual:= .T.
	EndIf
	
	If Empty((cTablePrx)-> &( aFieldsPrx[1,1] )) .Or. lManual  //-- Caso esteja vazio pula para o proximo nivel
		nNivel++ //-- Pula para o proximo nivel
		nextLevel(aPanels,oBreadCrumb,aLevel,.T. ) //-- Recursividade chamando um nivel que tiver
	Else
		nNivel++ //-- Passa para o proximo nivel
		aPanels[nNivel]:lVisible:= .T. //--  Deixa o Browse atual habilitado
	EndIf
Else
	aPanels[nNivel]:lVisible:= .T. //--  Deixa o Browse atual habilitado
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} SetLastLevel
Função auxiliar para ir para o ultimo nível através do F10

@param aPanels 		Array com os Panels criado pela visão
@param oBreadcrumb 	Objeto da classe BreadCrumb
@param aLevel  		Array com itens do path do BreadCrumb
	
@author Leonardo Quintania
@since 29/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function SetLastLevel(aPanels )

If Empty(nNivelAnt) 
	nNivelAnt:= nNivel //-- Backup do nivel anterior
	aPanels[nNivel]:lVisible:= .F. //--  Deixa o Browse atual desabilitado
	aPanels[5]:lVisible:= .T. //--  Deixa o Browse de Contagem habilitado
	nNivel:= 5
Else
	aPanels[nNivelAnt]:lVisible:= .T. //--  Deixa o Browse  habilitado
	aPanels[5]:lVisible:= .F. //--  Deixa o Browse atual desabilitado
	nNivel:= nNivelAnt
	nNivelAnt:= 0
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} DelLineBrw
Função auxiliar para editar registros do Browser

@author Leonardo Quintania
@since 29/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DelLineBrw()
Local cInvent := INF->INF_CODINV
Local cTable	:= oInvent:GetTable(nNivel)
Local cMsg		:= "Deseja realmente realizar a exclusão da linha selecionada?"

If MsgYesNo( cMsg, "Atenção" )
	ESTXMTQRY(MODEL_OPERATION_DELETE,nNivel,oInvent)
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} AfterLineBrw
Função auxiliar para editar registros do Browser

@author Leonardo Quintania
@since 29/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function AfterLineBrw(a) 
Local aRelFields	:= {}
Local aNiveis		:= oInvent:GetLevels()
Local cTable		:= ""
Local cTableDes	:= oInvent:GetTable(nNivel)
Local cTableOri	:= ""

Local nX			:= 0
Local nY			:= 0

For nX:=1 To nNivel-1 //-- Percorre os niveis anteriores
	cTableOri:= oInvent:GetTable(nX) //-- Pega o nivel anterior para gravar a chave
	aRelFields	:= oInvent:GetFilterFields(nX) //-- Pega campos chave
	For nY:=1 To Len(aRelFields)
		RecLock(cTableDes,.F.)
		(cTableDes)-> &( aRelFields[nY,2] ) :=  AllTrim((cTableOri)-> &( aRelFields[nY,2] ) )
		(cTableDes)->(MsUnlock())
	Next nY
Next nX

For nX:=nNivel To Len(aNiveis)-1 //-- Percorre os niveis anteriores
	cTable:= oInvent:GetTable(nX) //-- Pega o nivel anterior para gravar a chave
	RecLock(cTable,.F.)
	(cTable)->MANUAL := "1"
	(cTable)->(MsUnlock())
Next nX
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definicao do Modelo
@author Leonardo Quintania
@since 24/08/2015
@version 1.0
@return oModel
/*/
//-------------------------------------------------------------------
Static Function ModelDef()  

Local oStruIN4	:= FWFormStruct( 1,'IN4')
Local oModel		:= Nil 

oModel:= MPFormModel():New("ESTA004", /*Pre-Validacao*/,/*Pos-Validacao*/,{ |oModel| A004Commit( oModel ) },/*Cancel*/)
 
oModel:AddFields("IN4MASTER",/*cOwner*/ , oStruIN4)	

oModel:SetPrimaryKey( {} )

oModel:GetModel("IN4MASTER"):SetDescription("Manutenção da Contagem") //Manutenção da Contagem
oModel:SetActivate( { |oModel| A004ActMod( oModel ) } )

Return oModel 

//--------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definicao da View 
@author Leonardo Quintania
@since 19/08/2015
@version 1.0
@return oView
/*/
//--------------------------------------------------------------------
Static Function ViewDef()  

Local oModel		:= FWLoadModel ( "ESTA004" )     //Carrega model definido
Local oStruCab	:= FWFormStruct(2, "IN4", {|cCampo| AllTrim(cCampo) $ "IN4_CODPRO|IN4_DESCPR|IN4_LOCAL|IN4_LOTECT|IN4_NUMLOT|IN4_LOCALI|IN4_NUMSER|IN4_QTDCON|IN4_QTDSIS|IN4_DIVERG|IN4_CODOPE|IN4_CODDIG"})//Estrutura Grid Contagens
Local oView		:= FWFormView():New()

oView:SetModel(oModel)  
oView:AddField("VIEW_CABEC", oStruCab,  "IN4MASTER")  

oView:CreateHorizontalBox("CABEC", 100)
oView:SetOwnerView("VIEW_CABEC", "CABEC")

Return oView

//------------------------------------------------------------------
/*/{Protheus.doc} EST004Inc()
Inclusão de registros na IN4
@author Leonardo Quintania
@since 24/02/2016
@version 1.0
@return oModel
/*/
Function EST004Inc()

FWExecView ("Incluir", "ESTA004", MODEL_OPERATION_INSERT ,/*oDlg*/ , {||.T.}, /*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ , /*bCancel*/ )//"Incluir"

Return .T.

//------------------------------------------------------------------
/*/{Protheus.doc} EST004Upd()
Alteração de registros na IN4
@author Leonardo Quintania
@since 24/02/2016
@version 1.0
@return oModel
/*/
Function EST004Upd()

FWExecView ("Alterar", "ESTA004", MODEL_OPERATION_UPDATE ,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ , /*bCancel*/ )//"Incluir"

Return .T.

//------------------------------------------------------------------
/*/{Protheus.doc} EST004Del()
Alteração de registros na IN4
@author Leonardo Quintania
@since 24/02/2016
@version 1.0
@return oModel
/*/
Function EST004Del()

FWExecView ("Excluir", "ESTA004", MODEL_OPERATION_DELETE ,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ , /*bCancel*/ )//"Incluir"

Return .T.

//------------------------------------------------------------------
/*/{Protheus.doc} A004ActMod()
Efetua o load no outro model
@author Leonardo Quintania
@since 24/02/2016
@version 1.0
@return oModel
/*/
//------------------------------------------------------------------
Function A004ActMod(oModel)
Local oModelIN4	:= oModel:GetModel("IN4MASTER")
Local aRelFields	:= {}
Local cTableOri	:= ""
Local nOperation	:= oModel:GetOperation()
Local cInvent		:= INF->INF_CODINV
Local cDtRefe		:= INF->INF_DTREFE
Local nX			:= 0
Local nY			:= 0

If nOperation == MODEL_OPERATION_INSERT

	oModelIN4:LoadValue("IN4_CODINV",cInvent)
	oModelIN4:LoadValue("IN4_DTREFE",cDtRefe)
	
	For nX:=1 To nNivel-1 //-- Percorre os niveis anteriores
		cTableOri:= oInvent:GetTable(nX) //-- Pega o nivel anterior para gravar a chave
		aRelFields	:= oInvent:GetFilterFields(nX) //-- Pega campos chave
		For nY:=1 To Len(aRelFields)
			Do Case
				Case aRelFields[nY,2] $ "CODPRO"
					oModelIN4:SetValue("IN4_CODPRO",(cTableOri)->CODPRO)
					
				Case aRelFields[nY,2] $ "CODARM"
					oModelIN4:SetValue("IN4_LOCAL",(cTableOri)->CODARM)
					
				Case aRelFields[nY,2] $ "LOTE"
					oModelIN4:SetValue("IN4_LOTECT",(cTableOri)->LOTE)
					
				Case aRelFields[nY,2] $ "SUBLOTE"
					oModelIN4:SetValue("IN4_NUMLOT",(cTableOri)->SUBLOTE)
					
				Case aRelFields[nY,2] $ "ENDERECO"
					oModelIN4:SetValue("IN4_LOCALI",(cTableOri)->ENDERECO)
					
				Case aRelFields[nY,2] $ "NSERIE"
					oModelIN4:SetValue("IN4_NUMSER",(cTableOri)->NSERIE)
					
			EndCase
		Next nY
	Next nX
EndIf

Return .T.
//-------------------------------------------------------------------
/*/{Protheus.doc} A004DesvIn()
Efetua desvio da inclusão tabelas temporarias e de contagem

@author Leonardo Quintania

@since  18/11/2015
@version 1.0

/*/
//-------------------------------------------------------------------	
Static Function A004DesvIn()
Local nLevels	:= Len(oInvent:GetLevels())
 
If nNivel < nLevels
	A007Inc() // Tabela Temporaria
Else
	EST004Inc() // IN4
EndIf 

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} A004DesvUp()
Efetua desvio da alteração tabelas temporarias e de contagem

@author Leonardo Quintania

@since  18/11/2015
@version 1.0

/*/
//-------------------------------------------------------------------	
Static Function A004DesvUp()
Local nLevels	:= Len(oInvent:GetLevels())
 
If nNivel < nLevels
		Help( ,, 'A004DesvUp',, "Não é permitido a alteração de itens do nível selecionado." , 1, 0 ) //"Não é permitido a alteração de itens do nível selecionado."
Else
	//Verifica se existe alguma contagem posicionada
	If !(Empty(IN4->IN4_CODINV))
		EST004Upd()
	Else
		Help( ,, 'A004DesvUp2',, "Não existe nenhuma contagem posicionada para a alteração." , 1, 0 )
	EndIf
EndIf 

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} A004DesvDe()
Efetua desvio da inclusão tabelas temporarias e de contagem

@author Leonardo Quintania

@since  18/11/2015
@version 1.0

/*/
//-------------------------------------------------------------------	
Static Function A004DesvDe()
Local nLevels	:= Len(oInvent:GetLevels())
 
If nNivel < nLevels
	Help( ,, 'A004DesvDe',, "Não é permitido a exclusão de itens do nível selecionado." , 1, 0 ) //"Não é permitido a deleção de itens do nível selecionado." 
Else
	//Verifica se existe alguma contagem posicionada
	If !(Empty(IN4->IN4_CODINV))
		EST004Del()
	Else
		Help( ,, 'A004DesvDe2',, "Não existe nenhuma contagem posicionada para a exclusão." , 1, 0 )
	EndIf
EndIf 

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} A007Inc()
Inclusão de registros nas tabelas temporarias

@author Leonardo Quintania

@since  18/11/2015
@version 1.0

/*/
//-------------------------------------------------------------------	
Static Function A007Inc()
Local oBrwMark	:= NIL
Local cAliasBrw	:= "INV"+INF->INF_CODINV+RetCodUsr() //-- Codigo do inventario e do usuario
Local aStru		:= {}
Local aCoors		:= FWGetDialogSize( oMainWnd )
Local aButtons	:= {}
Local aColumns	:= {}	
Local bOk			:= {|| lConfirmou:= A004Confirm(cAliasBrw,oDlgMark) }
Local nX			:= 0
Local lConfirmou	:= .F. 

If FWExecView ("Incluir", "ESTA007", MODEL_OPERATION_INSERT,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,{||.T.} /*bCancel*/ ) == 0
	
	MsgRun("Pesquisando produtos...","Aguarde...",{|| lRet:= A001GerIn2(.T.)})//"Aguarde..."//"Pesquisando produtos
	
	AADD( aButtons, {"HISTORIC", bOk , "Confirmar", "Confirmar" , {|| .T.}} )
	
	aStru		:= (cAliasBrw)->(dbStruct())
	
	For nX := 1 To Len(aStru)
		If !aStru[nX][1] $ "INV_MARK, INV_FILIAL, INV_CODINV, INV_DTREFE "
			cVar	:= StrTran(aStru[nX][1],"INV_","IN2_")
			
			AAdd(aColumns,FWBrwColumn():New())
			aColumns[Len(aColumns)]:SetData( &("{||"+aStru[nX][1]+"}") )
			aColumns[Len(aColumns)]:SetTitle(RetTitle(cVar)) 
			aColumns[Len(aColumns)]:SetSize(aStru[nX][3]) 
			aColumns[Len(aColumns)]:SetDecimal(aStru[nX][4])
			aColumns[Len(aColumns)]:SetPicture("@!") 		
		EndIf
	Next nX 

	Define MsDialog oDlgMark Title "Produtos" From aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel
	
	oBrwMark:= FWMarkBrowse():New()
	oBrwMark:SetDescription("Registros com contagens")
	oBrwMark:SetAlias(cAliasBrw)
	oBrwMark:SetOwner(oDlgMark)
	oBrwMark:SetFieldMark("INV_MARK")
	oBrwMark:AllMark() //marca todos os registros na markbrowse
	oBrwMark:SetWalkThru(.F.)
	oBrwMark:SetAmbiente(.F.)
	oBrwMark:SetMenuDef("")
	oBrwMark:SetColumns(aColumns)
	oBrwMark:Activate()
	
	Activate MsDialog oDlgMark ON INIT (EnchoiceBar(oDlgMark,{||lOk:=.T.,oDlgMark:End()},{||oDlgMark:End()}, ,@aButtons,,,.F.,.F.,.F.,.F.,.F.)) CENTERED
	
	If !lConfirmou
		A007DelIN3()
	Endif
	
	If lConfirmou
		// - Incluir registros nas tabelas temporárias
		ESTXTbTmp(INF->INF_CODINV,'INV',4,.T.)
		
		// - Incluir registros nas tabelas In2 e IN4
		aChaveIN := {}
		ESTIN2IN4(MODEL_OPERATION_INSERT,"INV"+INF->INF_CODINV+RetCodUsr(),oInvent,aChaveIN,INF->INF_SITUAC)
	EndIf
	
	(cAliasBrw)->(dbCloseArea())
	If MsFile("INV"+INF->INF_CODINV+RetCodUsr(),Nil,__cRDD)
		ESTXCriaTb("INV"+INF->INF_CODINV+RetCodUsr(),NIL,NIL,.T.) //-- Deleta tabela fisica
	Endif 	
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} A007ShwF12()
Apresenta filtro do browse

@author Leonardo Quintania

@since  18/11/2015
@version 1.0

/*/
//-------------------------------------------------------------------	
Static Function A007ShwF12()

aBrowsers[nNivel]:oFWFilter:FilterBar()	

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} A004Confirm()
Efetua operações na tabela temporaria

@author Leonardo Quintania

@since  18/11/2015
@version 1.0

/*/
//-------------------------------------------------------------------	
Static Function A004Confirm(cTable,oDlgMark)
Local cQuery	:= ""
Local lRet		:= .T.

cQuery := " DELETE FROM " + cTable 
cQuery += " WHERE INV_MARK <> '' "

If ( TCSqlExec( cQuery ) < 0)
	lRet := .F.
	Help( ,, 'A004Confirm',, "Erro durante a exclusão de registros da tabela temporaria "  + TCSQLError() +'  ', 1, 0 ) //Erro durante a exclusão de registros da tabela temporaria  
EndIf

oDlgMark:End()
		
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A007DelIN3()
Apresenta filtro do browse

@author Leonardo Quintania

@since  18/11/2015
@version 1.0

/*/
//-------------------------------------------------------------------	
Static Function A007DelIN3()
Local cQuery	:= ""
Local nId		:= A007IdAtu(INF->INF_CPLANO)
Local lRet		:= .T.

cQuery := " DELETE FROM " +RetSQLName("IN3")  
cQuery += " WHERE IN3_FILIAL = '" + xFilial("IN3") + "'"
cQuery += " AND IN3_CPLANO= '"+INF->INF_CPLANO+"' " 
cQuery += " AND IN3_ID = "+ Str(nId) +" "

If ( TCSqlExec( cQuery ) < 0)
	lRet := .F.
	Help( ,, 'A007DelIN3',, "Erro durante a exclusão de registros da IN3  "  + TCSQLError() +'  ', 1, 0 ) //Erro durante a exclusão da tabela IN2  
EndIf	   		
		
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} A004SubOp()
Substitui operadores das contagens.

@author Flavio Lopes
@since  07/03/2016
@version 11.8

/*/
//-------------------------------------------------------------------	
Static Function A004SubOp()
Local cQuery	:= ""
Local cCodInV	:= INF->INF_CODINV  

If INF->INF_SITUAC == '02'
	If Pergunte("EST004",.T.)
	
		cQuery := "UPDATE "+ RetSQLName("IN4")+" SET IN4_CODOPE = '" + MV_PAR02 +"' " 	
		cQuery += "WHERE IN4_FILIAL ='"+xFilial("IN4")+"' AND IN4_CODINV ='"+ cCodInv +"' AND IN4_SITUAC = '0' AND "  
		cQuery += "IN4_CODOPE = '"+ MV_PAR01 +"' AND D_E_L_E_T_='' "		
			
		If MsgYesNo("Deseja realmente confirmar a substituição?","ATENÇÃO","YESNO")
			If TcSqlExec(cQuery) <> 0
				Help( ,, 'A004SubOp1',, 'Erro durante a substituição do operador ' + TCSQLError() +'  ', 1, 0 ) // 'Erro durante a substituição do operador '
				lRet:= .F.
			Else
				Aviso("Substituição de Operadores","Substituição efetuada com sucesso",{"Ok"})
				//-- Atualiza browser
				aBrowsers[nNivel]:Refresh(.T.)
			Endif
		Endif
	Endif
Else
	Help( ,, 'A004SubOp2',, 'A substituição de operadores só é permitida durante a definição de contagens', 1, 0 ) // 'A substituição de operadores só é permitida durante a definição de contagens'
EndIf

Return Nil
//-------------------------------------------------------------------
/*/{Protheus.doc} Est04BatOk()
Define a batida como Válida e as outras como inválidas

@author José Eulálio
@since  10/03/2016
@version 1.0
/*/
//-------------------------------------------------------------------	
Static Function Est04BatOk()
Local nLevels	:= Len(oInvent:GetLevels())
 
If nNivel < nLevels
	Help( ,, 'A004DesvDe',, "Não é possível definir a batida como válida neste nível." , 1, 0 ) //"Não é permitido a deleção de itens do nível selecionado." 
Else
	Est04Batid()
EndIf 

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} Est04BatOk()
Define a batida como Válida e as outras como inválidas

@author José Eulálio
@since  10/03/2016
@version 1.0
/*/
//-------------------------------------------------------------------	
Static Function Est04Batid()
Local lRet			:= .T.
Local cQuery		:= ""
Local cTableIN4	:= RetSqlName("IN4")

//Grava todas as batidas para aquele item como inválidas
cQuery		:= " UPDATE " + cTableIN4 + " SET IN4_CONTOK = '02' FROM "
cQuery		+= " (SELECT IN4_CODOPE,IN4_LOCAL,IN4_LOCALI FROM " + cTableIN4 + ") IN4 
cQuery		+= " WHERE " + cTableIN4 + ".IN4_CODINV = '" + IN4->IN4_CODINV + "' " 
cQuery		+= " 	AND " + cTableIN4 + ".IN4_CODPRO = '" + IN4->IN4_CODPRO + "' " 
cQuery		+= " 	AND " + cTableIN4 + ".IN4_LOCAL  = '" + IN4->IN4_LOCAL + "' "
cQuery		+= " 	AND " + cTableIN4 + ".IN4_LOTECT = '" + IN4->IN4_LOTECT + "' "
cQuery		+= " 	AND " + cTableIN4 + ".IN4_NUMLOT = '" + IN4->IN4_NUMLOT + "' "
cQuery		+= " 	AND " + cTableIN4 + ".IN4_LOCALI = '" + IN4->IN4_LOCALI + "' "
cQuery		+= " 	AND " + cTableIN4 + ".IN4_NUMSER = '" + IN4->IN4_NUMSER + "' "
cQuery		+= " 	AND " + cTableIN4 + ".D_E_L_E_T_ = '' "

If ( TCSqlExec( cQuery ) < 0)
	lRet := .F.
	Help( ,, 'Est04Batid',, "Erro na atualização da batida: " + TCSQLError() +'  ', 1, 0 ) //Erro durante a exclusão da tabela IN2  
EndIf	

//Grava apenas a posicionada como válida
If lRet
	RecLock("IN4",.F.)
	IN4->IN4_CONTOK := "01" //-- Batida válida
	IN4->(MsUnLock())
EndIf

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} A004Commit()


@author Flavio Lopes
@since  07/03/2016
@version 11.8

/*/
//-------------------------------------------------------------------	
Static Function A004Commit(oModel)
Local 	oModelIN4	:= oModel:GetModel("IN4MASTER")
Local nOperation := oModel:GetOperation()
Local aChave 		:= {}

AADD(aChave,{'IN2_CODPRO'	,oModelIN4:GetValue("IN4_CODPRO")})
AADD(aChave,{'IN2_LOCAL'		,oModelIN4:GetValue("IN4_LOCAL")})
AADD(aChave,{'IN2_LOCALI'	,oModelIN4:GetValue("IN4_LOCALI")})
AADD(aChave,{'IN2_NUMSER'	,oModelIN4:GetValue("IN4_NUMSER")})
AADD(aChave,{'IN2_LOTECT'	,oModelIN4:GetValue("IN4_LOTECT")})
AADD(aChave,{'IN2_NUMLOT'	,oModelIN4:GetValue("IN4_NUMLOT")})

Do Case
	Case nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE
		If oModelIN4:GetValue("IN4_DIVERG") > 0 
			ESTSTTEMP(oInvent,INF->INF_CODINV,4,1,aChave,'IN4')
			
			AADD(aChave,{'IN2_FILIAL'	,xFilial("IN2")})
			AADD(aChave,{'IN2_CODINV'	,oModelIN4:GetValue("IN4_CODINV")})
			AADD(aChave,{'IN2_DTREFE'	,oModelIN4:GetValue("IN4_DTREFE")})
			ESTIN2IN4(MODEL_OPERATION_UPDATE,INF->INF_CODINV,oInvent,aChave,,,'2')
		EndIf	
			
	Case nOperation == MODEL_OPERATION_DELETE
			//-- Query para verificar quais filtros serão utilizados
			BeginSQL Alias "IN4TMP"
				SELECT  Count(IN4_CODINV)
				FROM %Table:IN4% IN4
			WHERE IN4_FILIAL = %xFilial:IN2%
				AND IN4_CODINV = %Exp:oModelIN4:GetValue("IN4_CODINV")%
				AND IN4_DTREFE = %Exp:oModelIN4:GetValue("IN4_DTREFE")%
				AND IN4_CODPRO = %Exp:oModelIN4:GetValue("IN4_CODPRO")%
				AND IN4_LOCAL	 = %Exp:oModelIN4:GetValue("IN4_LOCAL")%
				AND IN4_LOTECT = %Exp:oModelIN4:GetValue("IN4_LOTECT")%
				AND IN4_CODINV = %Exp:oModelIN4:GetValue("IN4_CODINV")%
				AND IN4_NUMLOT = %Exp:oModelIN4:GetValue("IN4_NUMLOT")%
				AND IN4_LOCALI = %Exp:oModelIN4:GetValue("IN4_LOCALI")%
				AND IN4_NUMSER = %Exp:oModelIN4:GetValue("IN4_NUMSER")%
				AND IN4.%NotDel%  
			EndSQL
			
			If IN4TMP->(Eof())
				ESTIN2IN4(MODEL_OPERATION_UPDATE,INF->INF_CODINV,oInvent,aChave,,,,'3')
			EndIf
			
			IN4TMP->(dbCloseArea())
		
EndCase

FwFormCommit(oModel)

//-- Atualiza browser
aBrowsers[nNivel]:Refresh(.T.)


Return .T. 

//-------------------------------------------------------------------
/*/{Protheus.doc} A004NovCon()


@author Bruno Schmidt
@since  07/03/2016
@version 11.8
/*/
//-------------------------------------------------------------------	
Static Function A004NovCon(oModel)
Local nLevels	:= Len(oInvent:GetLevels())
Local cQuery := ""
 
If nNivel < nLevels
	Help( ,, 'A004DesvUp',, "Não é permitido a gerar nova contagem do nível selecionado." , 1, 0 ) //"Não é permitido a alteração de itens do nível selecionado."
Else
	cQuery := "INSERT INTO "+RetSqlName("IN4")
	cQuery +=	"(IN4_FILIAL,IN4_CODINV,IN4_DTREFE,IN4_CODPRO,IN4_LOCAL,IN4_LOTECT,IN4_NUMLOT,IN4_LOCALI,IN4_NUMSER) "
	cQuery +=	" VALUES ('" + IN4->IN4_FILIAL + "','" + IN4->IN4_CODINV+ "','" + DTOS(IN4->IN4_DTREFE) + "','" + IN4->IN4_CODPRO+ "','" +IN4->IN4_LOCAL+ "','" +IN4->IN4_LOTECT+ "','" +IN4->IN4_NUMLOT+ "','" +IN4->IN4_LOCALI+ "','" +IN4->IN4_NUMSER+"')"
	If ( TCSqlExec( cQuery ) < 0)
		FWWriteLog( "IN4", TCSQLError(), 1, .F.  )
	Else
		Est03In4At(IN4->IN4_CODINV)
		aBrowsers[nNivel]:Refresh(.T.)	
	EndIf
EndIf 
