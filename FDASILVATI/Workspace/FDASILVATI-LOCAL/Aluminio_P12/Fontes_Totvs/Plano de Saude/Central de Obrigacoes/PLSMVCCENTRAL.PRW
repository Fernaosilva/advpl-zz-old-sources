#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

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
	oFWLayer:AddCollumn( 'COLLEFT', 50, .T., 'LINE' )
	oFWLayer:AddCollumn( 'COLRIGHT', 50, .T., 'LINE' )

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
		
	//Divide o lado direito em 2 linhas. Em cima ficarão os controles de navegação e embaixo o calendário
	oFWLayerRight:AddLine( 'LINEUPRIGHT', 10, .F. )
	oFWLayerRight:AddLine( 'LINEDOWNRIGHT', 90, .F. )
	//Novamente para cada linha uma coluna de 100%
	oFWLayerRight:AddCollumn( 'COLTOP' , 100, .T., 'LINEUPRIGHT' )
	oFWLayerRight:AddCollumn( 'COLDOWN' , 100, .T., 'LINEDOWNRIGHT' )
	
	oPnlRgtUp := oFWLayerRight:GetColPanel( 'COLTOP' , 'LINEUPRIGHT' ) // Pego o objeto do pedaço esquerdo
	oPnlRgtDown := oFWLayerRight:GetColPanel( 'COLDOWN' , 'LINEDOWNRIGHT' ) // Pego o objeto do pedaço esquerdo
	
	dDate= Date()
	nMes = Month(dDate)
	nAno = Year(dDate)
	
	//Calendario
	oCalend := Nil
	oCalend := FWCalendar():New( nMes, nAno )
	oCalend:SetHeader("Compromisso de " + oCalend:cRef)
	oCalend:aNomeCol    := { 'Domingo', 'Segunda', 'Terça', 'Quarta', 'Quinta', 'Sexta', 'Sábado', 'Semana' }
	oCalend:lWeekColumn := .F. // Exibe ou nao a coluna de semana
	oCalend:lFooterLine := .F. // Exibe ou nao o rodape
	oCalend:Activate( oPnlRgtDown )//Atribuindo conteúdo as datas
	
	//Preenche calendário	
	PlsFillCld(@oCalend,nMes,nAno)
	
	//Crio os botões de navegação
	@ 05, 015 Button oBtnAnt Prompt 'Anterior' Size 25, 10 Of oPnlRgtUp Pixel Action (iif(nMes=1,nAno -= 1,),iif(nMes=1,nMes := 12 ,nMes -= 1), oCalend:SetCalendar( oPnlRgtDown, alltrim(str(nMes)), alltrim(str(nAno)) ),oSay:cCaption := oCalend:cRef, PLSFILLCLD(@oCalend,nMes,nAno) )
	@ 06, (oPnlRgtUp:nWidth /4 ) - 010 SAY oSay PROMPT OemToAnsi(oCalend:cRef) SIZE 120,009 OF oPnlRgtUp PIXEL COLOR CLR_BLUE
	@ 05, (oPnlRgtUp:nWidth / 2 ) - 35 Button oBtnProx Prompt 'Próximo' Size 25, 10 Of oPnlRgtUp Pixel Action (iif(nMes=12,nAno += 1,),iif(nMes=12,nMes := 1 ,nMes += 1), oCalend:SetCalendar( oPnlRgtDown, alltrim(str(nMes)),alltrim(str(nAno)) ),oSay:cCaption := oCalend:cRef,PLSFILLCLD(@oCalend,nMes,nAno)  )
	
	//
	// Divide a coluna da esquerda em 2. Em cima ficarão as Obrigações e embaixo ficarão os compromissos
	//
	oFWLayerLeft:AddLine( 'LEFTUP', 50, .F. )
	oFWLayerLeft:AddLine( 'LEFTDOWN', 50, .F. )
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
Function PLSFILLCLD(oCalend,nMes,nAno)
Local aItens := {}
Local dData := CTOD("01/"+ AllTrim(StrZero(nMes,2))+"/"+ AllTrim(StrZero(nAno,4)))
Local dDataSeg := CTOD( "01/" + AllTrim(StrZero(iif(nMes=12,1 ,nMes + 1),2));
							+"/" + AllTrim(Str(iif(nMes=12,nAno + 1,nAno))) )
Local cDesObri := ""
Local nI
Local cSql

cSql := " select B3D_CODOPE,B3D_CDOBRI,B3D_VCTO,B3D_REFERE"
cSql += " from "+RetSqlName("B3D")
cSql += " where "
cSql += " B3D_FILIAL = '"+xFilial("B3D")+"' "
cSql += " AND B3D_VCTO BETWEEN '"+ DTOS(dData) +"' AND " + "'"+ DTOS(dDataSeg) +"'"
cSql += " AND D_E_L_E_T_ = ' ' "
PlsQuery(cSql,'trbB3D')

Do While !trbB3D->(Eof())
	
	nPos := aScan(aItens,{|x| x[1] == trbB3D->B3D_VCTO })

	cDesObri := AllTrim(Posicione("B3A",1,xFilial("B3D")+trbB3D->(B3D_CODOPE+B3D_CDOBRI),"B3A_DESCRI"))
	If nPos > 0
		aAdd(aItens[nPos][2],cDesObri + " - " + trbB3D->B3D_REFERE  )	
	Else
		aAdd(aItens,{trbB3D->B3D_VCTO, { cDesObri + " - " + trbB3D->B3D_REFERE } } )
	EndIf
	
	TRBB3D->(DbSkip())
	
EndDo

TRBB3D->(DbCloseArea())
DbSelectArea("B3D")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limpa as celulas do calendario.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 To Len( oCalend:aCell )
	If oCalend:aCell[nI][ATIVO]
		oCalend:SetInfo( oCalend:aCell[nI][ID], {} )
		oCalend:aCell[nI][OBJETO]:oListBoxContent:Cargo := {}
	EndIf
Next

For nI := 1 To Len( aItens )	

	//Encontra em qual célula está sendo exibida a data e adiciona o item 
	nPos := aScan(oCalend:aCell,{|x| x[DATADIA] == aItens[nI][1] })
	If nPos > 0 
		oCalend:SetInfo( oCalend:aCell[nPos][ID], aItens[nI,2] )	
	EndIf
	
Next

Return Nil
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
