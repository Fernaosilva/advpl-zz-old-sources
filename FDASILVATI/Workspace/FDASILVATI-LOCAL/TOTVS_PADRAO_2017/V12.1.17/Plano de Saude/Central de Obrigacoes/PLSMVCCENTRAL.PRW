#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "PLSMGER.CH"
#INCLUDE "FWCALENDARWIDGET.CH"

#DEFINE ID         1 // Id do Celula
#DEFINE OBJETO     2 // Objeto de Tela
#DEFINE DATADIA    3 // Data Completa da Celula
#DEFINE DIA        4 // Dia Ref. Data da Celula
#DEFINE MES        5 // Mes Ref. Data da Celula
#DEFINE ANO        6 // Ano Ref. Data da Celula
#DEFINE NSEMANO    7 // Semana do Ano Ref. Data da Celula
#DEFINE NSEMMES    8 // Semana do Mes Ref. Data da Celula
#DEFINE ATIVO      9 // É celula referente a um dia ativo
#DEFINE FOOTER    10 // É celula referente ao rodape
#DEFINE HEADER    11 // É celula referente ao Header
#DEFINE SEMANA    12 // É celula referente a semana
#DEFINE BGDefault 13 // Cod de BackGround da CelulaUser 
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC de dados para o conjunto B3A, B3U, B3C e B3D 

@return oModel	objeto model criado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
// Cria as estruturas a serem usadas no Modelo de Dados
Local oStruB3A 		:= FWFormStruct( 1, 'B3A' )
Local oStruB3U 		:= FWFormStruct( 1, 'B3U' )
Local oStruB3C 		:= FWFormStruct( 1, 'B3C' )
Local oStruB3D 		:= FWFormStruct( 1, 'B3D' )
Local oModel // Modelo de dados construído

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New( 'PLSMVCCENTRAL' )

// Adiciona ao modelo um componente de formulário
oModel:AddGrid( 'B3AMASTER', 'B3ASLAVE' , oStruB3A )
// Adiciona ao modelo componente de grid
oModel:AddGrid( 'B3UDETAIL', 'B3AMASTER', oStruB3U )
oModel:AddGrid( 'B3CDETAIL', 'B3AMASTER', oStruB3C )
oModel:AddGrid( 'B3DDETAIL', 'B3AMASTER', oStruB3D )


// Faz relacionamento entre os componentes do model
oModel:SetRelation( 'B3UDETAIL',  { 	{ 'B3U_FILIAL', 'xFilial( "B3U" )' },;
											{ 'B3U_CODOPE' , 'B3A_CODOPE' },;
											{ 'B3U_CDOBRI' , 'B3A_CODIGO' };
					}, B3U->( IndexKey( 1 ) ) )
					
oModel:SetRelation( 'B3CDETAIL',  { 	{ 'B3C_FILIAL', 'xFilial( "B3U" )' },;
											{ 'B3C_CODOPE' , 'B3A_CODOPE' },;
											{ 'B3C_CDOBRI' , 'B3A_CODIGO' };
					}, B3C->( IndexKey( 1 ) ) )

oModel:SetRelation( 'B3DDETAIL',  { 	{ 'B3D_FILIAL', 'xFilial( "B3U" )' },;
											{ 'B3D_CODOPE' , 'B3A_CODOPE' },;
											{ 'B3D_CDOBRI' , 'B3A_CODIGO' };
					}, B3D->( IndexKey( 1 ) ) )

// Adiciona a descrição do Modelo de Dados
oModel:SetDescription( 'Obrigações' )

// Adiciona a descrição dos Componentes do Modelo de Dados
oModel:GetModel( 'B3AMASTER' ):SetDescription( "Obrigações" )
oModel:GetModel( 'B3UDETAIL' ):SetDescription( "Configuração de Compromissos" )
oModel:GetModel( 'B3CDETAIL' ):SetDescription( "Contatos" )
oModel:GetModel( 'B3DDETAIL' ):SetDescription( "Compromissos" )

// Retorna o Modelo de dados
Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B3A

@return oView	objeto view criado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oModel := FWLoadModel( 'PLSMVCCENTRAL' )

// Cria as estruturas a serem usadas na View
Local oStruB3A 			:= FWFormStruct( 2, 'B3A' )
// Interface de visualização construída
Local oView

oView := FWFormView():New()

// Define qual Modelo de dados será utilizado
oView:SetModel( oModel )

// Adiciona no nosso View um controle do tipo formulário (antiga Enchoice)
oView:AddField( 'VIEW_B3A', oStruB3A, 'B3AMASTER' )

// Cria um "box" horizontal para receber cada elemento da view
oView:CreateHorizontalBox( 'SUPERIOR', 40 )
oView:CreateHorizontalBox( 'INFERIOR', 60 )

//Cria as Folders
oView:CreateFolder( 'PASTA_INFERIOR' ,'INFERIOR' )

// Relaciona o identificador (ID) da View com o "box" para exibição
oView:SetOwnerView( 'VIEW_B3A', 'SUPERIOR' )

// Retorna o objeto de View criado
Return oView
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSCENTOBR

Tela principal da Central de Obrigacoes

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSCENTOBR()
Local aCoors := FWGetDialogSize( oMainWnd )
Local oPanelUp
Local oFWLayerLeft
Local oPnlLft
Local oPnlRgt
Local oBrowseUp
Local oBrowseDown
Local oBrowseRight
Local oRelacB3D
Local nI
Private oDlgPrinc

B3D->(dbSetOrder(2))
// Função para carregar o cadastro de Operadoras do sistema PLS para a Central, caso exista.
PLLOADOPER()
//Essa função verifica se os compromissos do ano já foram gerados e cria os compromissos, se necessário.
PLLOADCOMP()
//Função criada para finalizar compromissos do SIB que já passaram do vencimento
PlAtuStaCo()

Define MsDialog oDlgPrinc Title 'Central de Obrigações' From aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel

	//Cria o conteiner
	oFWLayer := FWLayer():New()
	oFWLayer:Init( oDlgPrinc, .F., .T. )

	//Crio a linha principal da tela
	oFWLayer:AddLine( 'LINE', 100, .F. )
	//Divido a linha em 2 colunas.. a esquerda ficarão os grids e a direita a agenda
	oFWLayer:AddCollumn( 'COLLEFT', 70, .T., 'LINE' )
	oFWLayer:AddCollumn( 'COLRIGHT', 30, .T., 'LINE' )

	//pega o objeto da coluna da esqueda
	oPnlLft := oFWLayer:GetColPanel( 'COLLEFT', 'LINE' )
	//pega o objeto da coluna da direita
	oPnlRgt := oFWLayer:GetColPanel( 'COLRIGHT', 'LINE' )

	//
	// Cria um conteiner para cada coluna
	//
	oFWLayerLeft := FWLayer():New()
	oFWLayerLeft:Init( oPnlLft, .F., .T. )
	oFWLayerRight := FWLayer():New()
	oFWLayerRight:Init( oPnlRgt, .F., .T. )
	
	//
	// Lado Direito Calendário
	//
		
	//Cria a linha do lado direito
	oFWLayerRight:AddLine( 'LINEDOWNRIGHT', 100, .F. )
	//Uma coluna de 100%
	oFWLayerRight:AddCollumn( 'COLDOWN' , 100, .T., 'LINEDOWNRIGHT' )
	
	oPnlRgtDown := oFWLayerRight:GetColPanel( 'COLDOWN' , 'LINEDOWNRIGHT' ) // Pego o objeto do pedaço esquerdo
	
	dDate= dDataBase
	nMes = Month(dDate)
	nAno = Year(dDate)
	
	//Calendario
	oCalend := Nil
	
	oCalend := FWCalendarWidget():New( oPnlRgtDown )
	oCalend:SetbRefresh( { || PlsFillCld(oCalend:GetDate(),@oCalend) } )
	oCalend:SetbRightClick( { | oItem | CentralRClick( oItem )} )		
	oCalend:Activate()
	
	//
	// Divide a coluna da esquerda em 2. Em cima ficarão as Obrigações e embaixo ficarão os compromissos
	//
	oFWLayerLeft:AddLine( 'LEFTUP', 35, .F. )
	oFWLayerLeft:AddLine( 'LEFTDOWN', 65, .F. )
	//Para cada nova linha é necesário criar uma nova coluna. Nesse caso de 100%
	oFWLayerLeft:AddCollumn( 'COLTOP', 100, .T., 'LEFTUP' )
	oFWLayerLeft:AddCollumn( 'COLDOWN' , 100, .T., 'LEFTDOWN' )
	oPnlLftUp := oFWLayerLeft:GetColPanel( 'COLTOP', 'LEFTUP' )
	oPnlLftDown := oFWLayerLeft:GetColPanel( 'COLDOWN' , 'LEFTDOWN' ) // Pego o objeto do pedaço esquerdo
	
	//
	// FWmBrowse Superior Obrigações
	//
	oBrowseUp:= FWmBrowse():New()
	// Aqui se associa o browse ao componente de tela
	oBrowseUp:SetOwner( oPnlLftUp )
	
	oBrowseUp:SetDescription( "Obrigações" )
	oBrowseUp:SetAlias( 'B3A' )
	
	// Define de onde virao os botoes deste browse
	oBrowseUp:SetMenuDef( 'PLSMVCOBRIGAC' )
	oBrowseUp:SetProfileID( '1' )
	oBrowseUp:ForceQuitButton()
	oBrowseUp:DisableDetails()
	oBrowseUp:SetWalkthru(.F.)
	oBrowseUp:SetAmbiente(.F.)
	oBrowseUp:Activate()
	
	//
	// FWmBrowse Inferior Compromissos
	//
	
	oBrowseDown:= FWMBrowse():New()
	oBrowseDown:SetOwner( oPnlLftDown )
	oBrowseDown:SetDescription( 'Compromissos' )
	oBrowseDown:SetMenuDef( 'PLSMVCCOMPROM' ) //Chamar MenuDef dos compromissos
	oBrowseDown:DisableDetails()
	oBrowseDown:SetAlias( 'B3D' )
	
	//1=Em Processamento;2=Criticado;3=Pronto para o Envio;4=Em processamento ANS;5=Criticado pela ANS;6=Finalizado
	oBrowseDown:AddLegend( "B3D_STATUS=='1'", "YELLOW", "Em Processamento" )
	oBrowseDown:AddLegend( "B3D_STATUS=='2'", "RED", "Criticado" )
	oBrowseDown:AddLegend( "B3D_STATUS=='3'", "BLUE", "Pronto para o Envio" )
	oBrowseDown:AddLegend( "B3D_STATUS=='4'", "ORANGE", "Em processamento ANS" )
	oBrowseDown:AddLegend( "B3D_STATUS=='5'", "BLACK", "Criticado pela ANS" )
	oBrowseDown:AddLegend( "B3D_STATUS=='6'", "GREEN", "Finalizado" )
	
	oBrowseDown:SetProfileID( '2' )
	oBrowseDown:SetAmbiente(.F.)
	oBrowseDown:SetWalkthru(.F.)
	oBrowseDown:Activate()
	//Crio o relacionamento entre os Grids
	
	oRelacB3D:= FWBrwRelation():New()
	oRelacB3D:AddRelation( oBrowseUp , oBrowseDown , { 	{ 'B3D_FILIAL', 'xFilial( "B3D" )' },;
																{ 'B3D_CODOPE' , 'B3A_CODOPE' },;
																{ 'B3D_CDOBRI' , 'B3A_CODIGO' };
															} )
	oRelacB3D:Activate()

	Activate MsDialog oDlgPrinc Center

Return NIL

//---------------------------------------------------------------------------
/*/{Protheus.doc} CentralRClick

Funcao chamada ao clicar com o botao direito

@sample	CentralRClick( oItem )

@param		oItem - Item do calendário sobre o qual foi clicado com o botão direito 

@return	Nenhum

@author	Thiago Tavares
@since		03/05/2014
@version	P12
/*/
//---------------------------------------------------------------------------
Function CentralRClick( oItem )

Local aMenu := {}
	
If oItem <> nil
	cId := oItem:cId
	nPos := 1
	//-------------------------------------------------------
	// Quando clicou com o direito sobre algum agendamento
	//-------------------------------------------------------
	nTam := tamSX3("B3D_CODOPE")[1]
	cCodOpe := SubStr(cId,nPos,nTam)
	nPos += nTam
	
	nTam := tamSX3("B3D_CDOBRI")[1]
	cCodObr := SubStr(cId,nPos,nTam)
	nPos += nTam
	
	nTam := tamSX3("B3D_CODIGO")[1]
	cCodCmp := SubStr(cId,nPos,nTam)
	nPos += nTam
	
	nTam := tamSX3("B3D_ANO")[1]
	cAno := SubStr(cId,nPos,nTam)
	
	aAdd( aMenu, { "Gerar XML"		, "PLCLDROT('PLCNXMLSIP','" 	+ cCodOpe + "','" + cCodObr + "','" + cCodCmp + "','" + cAno + "')" } )			// "Alterar"
	aAdd( aMenu, { "Exp Crít CSV"	, "PLCLDROT('PlExpCriNIO','" 	+ cCodOpe + "','" + cCodObr + "','" + cCodCmp + "','" + cAno + "')" } )			// "Alterar"
	aAdd( aMenu, { "Críticas"		, "PLCLDROT('PLSMVCCRITICA','"	+ cCodOpe + "','" + cCodObr + "','" + cCodCmp + "','" + cAno + "')" } )

EndIf
	
Return aMenu

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLCLDROT

Conta a quantidade de criticas de um compromisso 

@return nQtdCri	Quantidade de criticas encontrada

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLCLDROT(cRotina,cCodOpe,cCodObr,cCodCmp,cAno)
Local aArea	:= B3D->(GetArea()) 
//B3D_CODOPE,B3D_CDOBRI,B3D_CODIGO,B3D_ANO
dbSelectArea("B3D")
B3D->(dbSetOrder(1))//B3D_FILIAL+B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_CODIGO
If B3D->(MsSeek(xFilial('B3D')+cCodOpe+cCodObr+cAno+cCodCmp))
	If cRotina == 'PLCNXMLSIP'
		PLCNXMLSIP(cCodOpe,cCodObr,cCodCmp,cAno)
	ElseIf cRotina == 'PlExpCriNIO'
		Processa( {||PlExpCriNIO()}, "Exportação de Críticas" , "Exportando Críticas" , .F. )
	ElseIf cRotina == 'PLSMVCCRITICA'
		FWExecView('Críticas','PLSMVCCRITICA')
	Else
		&(cRotina)
	EndIf
EndIf

B3D->(RestArea(aArea))

Return Nil


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLCOQTDCRI

Conta a quantidade de criticas de um compromisso 

@return nQtdCri	Quantidade de criticas encontrada

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLCOQTDCRI()
Local nQtdCri := 0

//TODO Mudar forma de contrar críticas

B3F->(dbSetOrder(3))//B3F_FILIAL+B3F_CODOPE+B3F_CDOBRI+B3F_ANO+B3F_CDCOMP
If B3F->(MsSeek(xFilial("B3D")+B3D->(B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_CODIGO+"1")))
	Do While !B3F->(Eof()) .AND. B3F->(B3F_FILIAL+B3F_CODOPE+B3F_CDOBRI+B3F_ANO+B3F_CDCOMP+B3F_STATUS) == ;
									 B3D->(B3D_FILIAL+B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_CODIGO+"1")
	
		nQtdCri++
		B3F->(DbSkip())
		
	EndDo
EndIf

Return nQtdCri
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSFILLCLD

Preenche as datas com os respectivos compromissos

@param oCalend		Objeto do tipo calendario
@param nMes			Mes do ano 1..12
@param nAno			Ano corrente

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSFILLCLD(dDate,oCalend)
Local aItens := {}
Local cDesObri := ""
Local nI
Local cSql
Local aItems := {}

cSql := " select B3D_CODOPE,B3D_CDOBRI,B3D_VCTO,B3D_CODIGO,B3D_ANO,B3D_REFERE,R_E_C_N_O_ Recno"
cSql += " from "+RetSqlName("B3D")
cSql += " where "
cSql += " B3D_FILIAL = '"+xFilial("B3D")+"' "
cSql += " AND B3D_VCTO = '"+ DTOS(dDate) +"' "
cSql += " AND D_E_L_E_T_ = ' ' "
PlsQuery(cSql,'trbB3D')

Do While !trbB3D->(Eof())
	
	oItem := FWCalendarActivity():New()

	cDesObri := AllTrim(Posicione("B3A",1,xFilial("B3D")+trbB3D->(B3D_CODOPE+B3D_CDOBRI),"B3A_DESCRI"))
	
	oItem:SetID(allTrim(trbB3D->(B3D_CODOPE+B3D_CDOBRI+B3D_CODIGO+B3D_ANO)))
	oItem:SetTitle(cDesObri)
	oItem:SetNotes(cDesObri + " - " + trbB3D->B3D_REFERE)
	oItem:SetPriority(FWCALENDAR_PRIORITY_MEDIUM)
	oItem:SetDtIni(trbB3D->B3D_VCTO)
	oItem:SetDtFin(trbB3D->B3D_VCTO)
	oItem:SetHrIni("00:00")
	oItem:SetHrFin("02:00")
	
	aAdd(aItems,oItem)
	
	TRBB3D->(DbSkip())
	
EndDo

TRBB3D->(DbCloseArea())

Return aItems
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLLOADCOMP

Verifica se e necessario gerar os compromissos do ano

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLLOADCOMP()
Local cAno := AllTrim(StrZero(Year(dDataBase),4))
Local aArea	:= GetArea()

B3A->(dbSetOrder(1))
B3D->(dbSetOrder(1))

//Percorro todas as obrigações
If B3A->(MsSeek(xFilial("B3A")))
	Do While !B3A->(Eof())
		
		nSazon := val(B3A->B3A_SZNLDD)
		if nSazon == 1
			nSazon := 12
		ElseIf nSazon == 2
			nSazon := 6
		ElseIf nSazon == 3
			nSazon := 4
		ElseIf nSazon == 4
			nSazon := 2
		ElseIf nSazon == 5
			nSazon := 1
		End If
		
		//Verifico se a ultima obrigação está no ano vigente.
		If !B3D->(MsSeek(xFilial("B3D")+B3A->(B3A_CODOPE+B3A_CODIGO+cAno)))
			PlInComPad( cAno )
		EndIf
				

		B3A->(DbSkip())
	Enddo
EndIf
RestArea(aArea)
Return Nil

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlAtuStaCo

Finaliza compromissos do SIB que já passaram do vencimento.

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlAtuStaCo()
Local cAno 	:= AllTrim(StrZero(Year(dDataBase),4))
Local cSQL    := ""
Local cStatusAtual    := ""
Local cStatus    := "6"

Local aArea	:= GetArea()

cSQL := " SELECT "
cSQL += " B3D.R_E_C_N_O_ Recno"
cSQL += " FROM "
cSQL += RetSqlName("B3D") + " B3D, " + RetSqlName("B3A") + " B3A "
cSQL += " WHERE "
cSQL += " B3A_FILIAL = '"+xFilial("B3A")+"' "
cSQL += " AND B3D_FILIAL = '"+xFilial("B3D")+"' "
cSQL += " AND B3A_TIPO = '2' "
cSQL += " AND B3A_ATIVO = '1' "
cSQL += " AND B3D_CODOPE = B3A_CODOPE "
cSQL += " AND B3D_CDOBRI = B3A_CODIGO "
cSQL += " AND B3D_TIPOBR = B3A_TIPO "
cSQL += " AND B3D_STATUS <> '6' "
cSQL += " AND B3D_VCTO < '" + DTOS(dDataBase) + "' "
cSQL += " AND B3A.D_E_L_E_T_ = ''  "
cSQL += " AND B3D.D_E_L_E_T_ = ''  "

PLSQuery(cSQL,"TRBCOM")

While ! TRBCOM->(Eof())
	
	B3D->(DbGoto(TRBCOM->Recno))
	cStatusAtual := B3D->B3D_STATUS 
	Reclock("B3D",.F.)
		B3D->B3D_STATUS := cStatus 
	MsUnlock()
	//Gravar histórico da mudança de fase
	PlCompHist(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_ANO,B3D->B3D_CODIGO,cStatusAtual,cStatus)
	TRBCOM->(DbSkip())
Enddo

TRBCOM->(DbCloseArea())


RestArea(aArea)

Return Nil

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLLOADOPER

Carrega Operadoras do sistema PLS para a Central de Obrigações

@author Roger C
@since 13/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PlLoadOper()
Local cSQL    := ""
Local aArea	:= GetArea()

cSQL := " SELECT BA0_SUSEP, BA0_CGC, BA0_NOMINT, BA0_MODOPE, R_E_C_N_O_ AS Recno "
cSQL += " FROM "
cSQL += RetSqlName("BA0") + " BA0 "
cSQL += " WHERE "
cSQL += " BA0_FILIAL = '"+xFilial("BA0")+"' "
cSQL += " AND BA0_SUSEP > '      ' "
cSQL += " AND BA0_FLGCEN < '1' "
cSQL += " AND BA0.D_E_L_E_T_ = ' '  "

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBOPE",.F.,.T.)
TcSetField("TRBOPE", "Recno",  "N", 16, 2 )

While ! TRBOPE->(Eof())
	
	BA0->(DbGoto(TRBOPE->Recno))
	If !B2R->(msSeek(xFilial('B2R')+TRBOPE->BA0_SUSEP,.F.))
		RecLock('B2R',.T.)
		B2R->B2R_FILIAL	:= xFilial('B2R')
		B2R->B2R_SUSEP	:= TRBOPE->BA0_SUSEP
		B2R->B2R_CGC	:= TRBOPE->BA0_CGC
		B2R->B2R_NOMINT	:= TRBOPE->BA0_NOMINT
		B2R->B2R_NOMFAN	:= TRBOPE->BA0_NOMINT
		Do Case
			Case TRBOPE->BA0_MODOPE == '04' 
				B2R->B2R_MODOPE	:= '3'		// Administradoras
			Case TRBOPE->BA0_MODOPE $ '05/06'
				B2R->B2R_MODOPE	:= '2'		// Cooperativas
			OtherWise
				B2R->B2R_MODOPE	:= '1'		// Demais Modalidades
		EndCase
		B2R->(msUnlock())

		// Marca BA0 exportado para a B2R
		Reclock("BA0",.F.)
		BA0->BA0_FLGCEN := '1' 
		BA0->(MsUnlock())

	EndIf
	TRBOPE->(DbSkip())

Enddo

TRBOPE->(DbCloseArea())

RestArea(aArea)

Return
