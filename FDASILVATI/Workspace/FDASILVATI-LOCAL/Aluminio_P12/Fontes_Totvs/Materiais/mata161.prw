#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "MATA161.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} MATA161()
Analise da cotação - Mapa de Cotação
@author Leonardo Quintania
@since 30/10/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function MATA161()
Local oBrowse := Nil
Local lCposObrig := SC8->(FieldPos("C8_FORNOME")) > 0 .And. SC8->(FieldPos("C8_FORMAIL")) > 0
Private aRotina := MenuDef()

If lCposObrig
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("SC8")
	
	// Definição da legenda
	oBrowse:AddLegend( "Empty(C8_NUMPED).And.C8_PRECO<>0.And.!Empty(C8_COND)", "GREEN"	, STR0001 )//"Em Analise"//'Em Analise'
	oBrowse:AddLegend( "!Empty(C8_NUMPED)", "RED" 	, STR0002 )//"Analisada"//'Analisada'
	oBrowse:AddLegend( "C8_PRECO==0.And.Empty(C8_NUMPED)", "YELLOW" 	, STR0003 )//"Em Aberto - Não Cotada"//'Em Aberto - Não Cotada'
	oBrowse:AddLegend( "(SC8->(FieldPos('C8_ACCNUM'))>0 .And. !Empty(SC8->C8_ACCNUM) .And. !Empty(SC8->C8_NUMPED)", "BLUE" 	, STR0004 )//"Cotação do MarketPlace"//'Cotação do MarketPlace'
	
	oBrowse:SetDescription(STR0005) ////'Mapa de Cotação'
	oBrowse:DisableDetails()
	oBrowse:Activate()
Else
	Aviso(STR0057,STR0089,{STR0065},2) //"Atencao"###"A rotina MATA131 esta disponivel a partir da versao 11.90."###"Ok"
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definicao do Menu
@author Leonardo Quintania
@since 30/10/2013
@version 1.0
@return aRotina (vetor com botoes da EnchoiceBar)
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aRotina := {} //Array utilizado para controlar opcao selecionada

ADD OPTION aRotina Title STR0006		Action 'PesqBrw'  		OPERATION 1 ACCESS 0 	//"Pesquisar"//'Pesquisar'
ADD OPTION aRotina Title STR0005		Action 'A161MapCot'		OPERATION 4 ACCESS 0  	//"Mapa de Cotação//'Mapa de Cotação'


Return aRotina

//-------------------------------------------------------------------
/*{Protheus.doc} A161MapCot
Função que efetua a montagem da tela de mapa de cotação
@author antenor.silva
@since 28/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function A161MapCot()

Local oDlg
Local oFWLayer
Local oPanel1
Local oPanel2
Local oPanel3
Local oBrowse1
Local oBrowse2
Local oBrowse3
Local oVlrFinal

Local aCoors		:= {}
Local aItens		:= {}
Local aPropostas	:= {}

Local dDataVld 	:= SC8->C8_VALIDA

Local cCotacao 	:= SC8->C8_NUM
Local cFor1		:= ''
Local cFor2		:= ''
Local cCondPag1	:= SC8->C8_COND
Local cCondPag2	:= Space(30)
Local cTpFrete1	:= Space(30)
Local cTpFrete2	:= Space(30)

Local nVlrFinal	:= 0
Local nPag			:= 1
Local nNumPag		:= 0
Local nProp1		:= 0
Local nProp2		:= 0
Local nVlTot1		:= 0
Local nVlTot2		:= 0
Local nI			:= 0
Local nOpcA		:= 0

Local lOk			:= .F.

Setkey( VK_F4,{||A161HisPro(aItens[oBrowse1:At()][1])})
Setkey( VK_F5,{||A161MovPag(aPropostas, @oBrowse2, @oBrowse3, IIF(nPag > 1,--nPag,1), @cFor1, @nProp1, @cCondPag1, @cTpFrete1, @nVlTot1,@cFor2, @nProp2, @cCondPag2, @cTpFrete2, @nVlTot2, @oPanel3,oBrowse1)})
Setkey( VK_F6,{||A161MovPag(aPropostas, @oBrowse2, @oBrowse3, IIF(Len(aPropostas) <= nPag,nPag,++nPag), @cFor1, @nProp1, @cCondPag1, @cTpFrete1, @nVlTot1,@cFor2, @nProp2, @cCondPag2, @cTpFrete2, @nVlTot2, @oPanel3,oBrowse1)})
SetKey( VK_F7,{||A161HisForn(aPropostas[nPag][1][1][1],aPropostas[nPag][1][1][2])})
SetKey( VK_F8,{||A161HisForn(aPropostas[nPag][2][1][1],aPropostas[nPag][2][1][2])})

A161Prop(cCotacao, @aItens, @aPropostas ) //Efetua a montagem do array para ser usado na interface do Mapa de Cotação

nNumPag := Len(aPropostas)

aCoors := FWGetDialogSize(oMainWnd)

DEFINE MSDIALOG oDlg TITLE STR0012 FROM aCoors[1],aCoors[2] TO aCoors[3],aCoors[4] PIXEL//"Análise de Cotação"

// Cria instancia do fwlayer
oFWLayer := FWLayer():New()

// Inicializa componente passa a Dialog criada,o segundo parametro é para 
// criação de um botao de fechar utilizado para Dlg sem cabeçalho 		  
oFWLayer:Init(oDlg,.F.,.T.)

// Efetua a montagem das linhas das telas
oFWLayer:addLine("LINHA1",25,.F.)
oFWLayer:addLine("LINHA2",73,.F.)

// Efetua a montagem das colunas das telas
oFWLayer:AddCollumn("BOX1",33,.T.,"LINHA1")
oFWLayer:AddCollumn("BOX2",33,.T.,"LINHA1")
oFWLayer:AddCollumn("BOX3",33,.T.,"LINHA1")

oFWLayer:AddCollumn("BOX4",33,.T.,"LINHA2")
oFWLayer:AddCollumn("BOX5",33,.T.,"LINHA2")
oFWLayer:AddCollumn("BOX6",33,.T.,"LINHA2")

// Cria a window passando, nome da coluna onde sera criada, nome da window			 	
// titulo da window, a porcentagem da altura da janela, se esta habilitada para click,	
// se é redimensionada em caso de minimizar outras janelas e a ação no click do split 
oFWLayer:AddWindow("BOX1","oPanel1",STR0013	,100,.F.,.T.,,"LINHA1",{ || })//"Dados da Cotação"
oFWLayer:AddWindow("BOX2","oPanel2",STR0014	,100,.F.,.T.,,"LINHA1",{ || })//"Dados da Proposta"
oFWLayer:AddWindow("BOX3","oPanel3",STR0014	,100,.F.,.T.,,"LINHA1",{ || })//"Dados da Proposta"

oFWLayer:AddWindow("BOX4","oPanel4",STR0016			,100,.F.,.T.,,"LINHA2",{ || })//"Produtos"
oFWLayer:AddWindow("BOX5","oPanel5",STR0017	,100,.F.,.T.,,"LINHA2",{ || })//"Item da Proposta"
oFWLayer:AddWindow("BOX6","oPanel6",STR0017	,100,.F.,.T.,,"LINHA2",{ || })//"Item da Proposta"

// Retorna o objeto do painel da Janela
oPanel1 := oFWLayer:GetWinPanel("BOX1","oPanel1","LINHA1")
oPanel2 := oFWLayer:GetWinPanel("BOX2","oPanel2","LINHA1")
oPanel3 := oFWLayer:GetWinPanel("BOX3","oPanel3","LINHA1")

oPanel4 := oFWLayer:GetWinPanel("BOX4","oPanel4","LINHA2")
oPanel5 := oFWLayer:GetWinPanel("BOX5","oPanel5","LINHA2")
oPanel6 := oFWLayer:GetWinPanel("BOX6","oPanel6","LINHA2")

// Dados da cotação
@ 7,2 SAY RetTitle("C8_NUM") OF oPanel1 PIXEL
@ 5,37 MSGET cCotacao SIZE 30,10 WHEN .F. OF oPanel1 PIXEL

@ 27,2 SAY RetTitle("C8_VALIDA") OF oPanel1 PIXEL
@ 25,37 MSGET dDataVld SIZE 50,10 WHEN .F. OF oPanel1 PIXEL

@ 47,2 SAY RetTitle("C8_TOTAL")	OF oPanel1 PIXEL
@ 45,37 MSGET oVlrFinal VAR nVlrFinal SIZE 50,10 WHEN .F. PICTURE PesqPict("SC8","C8_TOTAL") OF oPanel1 PIXEL

@ 27,92 SAY STR0019 OF oPanel1 PIXEL//'Página'
@ 25,140 MSGET nPag SIZE 20,10 VALID nPag > 0 .And. nPag <= nNumPag .And. ;
			A161MovPag(aPropostas, @oBrowse2, @oBrowse3, nPag, @cFor1, @nProp1, @cCondPag1, @cTpFrete1, @nVlTot1,@cFor2, @nProp2, @cCondPag2, @cTpFrete2, @nVlTot2,@oPanel3,oBrowse1);
				 OF oPanel1 PIXEL

@ 27,163 SAY STR0020 OF oPanel1 PIXEL//'/'
@ 25,168 MSGET nNumPag SIZE 20,10 WHEN .F. OF oPanel1 PIXEL

TButton():Create(oPanel1,63,2,STR0021,{||A161HisPro(aItens[oBrowse1:At()][1])},85,13,,,,.T.,,STR0021,,,,)//STR0022//'Histórico do Produto (F4)'
TButton():Create(oPanel1,45,120,STR0023,{|| A161MovPag(aPropostas, @oBrowse2, @oBrowse3, IIF(nPag > 1,--nPag,1), @cFor1, @nProp1, @cCondPag1, @cTpFrete1, @nVlTot1,@cFor2, @nProp2, @cCondPag2, @cTpFrete2, @nVlTot2, @oPanel3,oBrowse1 )},67,13,,,,.T.,,STR0023,,,,)//STR0024//'Página Anterior (F5)'
TButton():Create(oPanel1,63,120,STR0025 ,{|| A161MovPag(aPropostas, @oBrowse2, @oBrowse3, IIF(Len(aPropostas) <= nPag,nPag,++nPag), @cFor1, @nProp1, @cCondPag1, @cTpFrete1, @nVlTot1,@cFor2, @nProp2, @cCondPag2, @cTpFrete2, @nVlTot2, @oPanel3,oBrowse1)},67,13,,,,.T.,,STR0025,,,,)//STR0026//'Próxima Página (F6)'

// Dados do PRIMEIRO fornecedor na tela
cFor1 		:= aPropostas[1][1][1][3]
nProp1		:= aPropostas[1][1][1][4]
cCondPag1	:= aPropostas[1][1][1][5]
cTpFrete1	:= aPropostas[1][1][1][6]
nVlTot1	:= aPropostas[1][1][1][7] 

@ 7,2 SAY STR0027 OF oPanel2 PIXEL//'Fornecedor'
@ 5,35 MSGET cFor1 SIZE 153,10 WHEN .F. OF oPanel2 PIXEL

@ 27,2 SAY STR0028 OF oPanel2 PIXEL//'Proposta'
@ 25,35 MSGET nProp1 SIZE 30,10 WHEN .F. OF oPanel2 PIXEL

@ 47,2 SAY STR0029	OF oPanel2 PIXEL//'Tp. Frete'
@ 45,35 MSGET cTpFrete1 SIZE 30,10 WHEN .F. OF oPanel2 PIXEL

@ 27,90 SAY STR0030 OF oPanel2 PIXEL//'Cond. Pagto'
@ 25,125 MSGET cCondPag1 SIZE 63,10 WHEN .F. OF oPanel2 PIXEL


@ 47,90 SAY STR0031 OF oPanel2 PIXEL//'Vl. Total'
@ 45,125 MSGET nVlTot1 SIZE 63,10 WHEN .F. PICTURE PesqPict("SC8","C8_TOTAL") OF oPanel2 PIXEL

TButton():Create(oPanel2,63,35,STR0032,{||A161HisForn(aPropostas[nPag][1][1][1],aPropostas[nPag][1][1][2])},153,13,,,,.T.,,STR0032,,,,)//STR0033//'Histórico do Fornecedor (F7)'

// Dados do SEGUNDO fornecedor na tela
If !Empty(aPropostas[1,2,1])
	cFor2 		:= aPropostas[1][2][1][3]
	nProp2		:= aPropostas[1][2][1][4]
	cCondPag2	:= aPropostas[1][2][1][5]
	cTpFrete2	:= aPropostas[1][2][1][6]
	nVlTot2	:= aPropostas[1][2][1][7]  
	SetKey(VK_F8,{||A161HisForn(aPropostas[nPag][2][1][1],aPropostas[nPag][2][1][2])})	
Else
	oPanel3:lVisible := .F.
	oPanel6:lVisible := .F.
	SetKey( VK_F8,{||NIL} )
EndIf

@ 7,2 SAY STR0027 OF oPanel3 PIXEL//'Fornecedor'
@ 5,35 MSGET cFor2 SIZE 153,10 WHEN .F. OF oPanel3 PIXEL

@ 27,2 SAY STR0028 OF oPanel3 PIXEL//'Proposta'
@ 25,35 MSGET nProp2 SIZE 30,10 WHEN	 .F. OF oPanel3 PIXEL

@ 47,2 SAY STR0029	OF oPanel3 PIXEL//'Tp. Frete'
@ 45,35 MSGET cTpFrete2 SIZE 30,10 WHEN .F. OF oPanel3 PIXEL

@ 27,90 SAY STR0030 OF oPanel3 PIXEL//'Cond. Pagto'
@ 25,125 MSGET cCondPag2 SIZE 63,10 WHEN .F. OF oPanel3 PIXEL

@ 47,90 SAY STR0031 OF oPanel3 PIXEL//'Vl. Total'
@ 45,125 MSGET nVlTot2 SIZE 63,10 WHEN .F. PICTURE PesqPict("SC8","C8_TOTAL") OF oPanel3 PIXEL

TButton():Create(oPanel3,63,35,STR0039,{||A161HisForn(aPropostas[nPag][2][1][1],aPropostas[nPag][2][1][2])},153,13,,,,.T.,,STR0039,,,,)//STR0040//'Histórico do Fornecedor (F8)'

// Carga de dados dos produtos
DEFINE FWBROWSE oBrowse1 DATA ARRAY ARRAY aItens NO CONFIG  NO REPORT NO LOCATE OF oPanel4

ADD COLUMN oColumn DATA { || aItens[oBrowse1:At(),1] } TITLE STR0041 HEADERCLICK { || .T. } OF oBrowse1//"Cod. Produto"
ADD COLUMN oColumn DATA { || aItens[oBrowse1:At(),8] } TITLE STR0042 	HEADERCLICK { || .T. }	OF oBrowse1//"Descrição"
ADD COLUMN oColumn DATA { || aItens[oBrowse1:At(),3] } TITLE STR0043 PICTURE PesqPict("SC8","C8_QUANT") HEADERCLICK { || .T. } OF oBrowse1//"Quantidade"
ADD COLUMN oColumn DATA { || aItens[oBrowse1:At(),4] } TITLE STR0044 HEADERCLICK { || .T. } OF oBrowse1//"UM"
ADD COLUMN oColumn DATA { || aItens[oBrowse1:At(),5] } TITLE STR0045 HEADERCLICK { || .T. } OF oBrowse1//"Necessidade"
ADD COLUMN oColumn DATA { || aItens[oBrowse1:At(),6] } TITLE STR0046 HEADERCLICK { || .T. } OF oBrowse1//"Entrega"
ADD COLUMN oColumn DATA { || aItens[oBrowse1:At(),7] } TITLE STR0047 PICTURE PesqPict("SC8","C8_TOTAL") HEADERCLICK { || .T. } OF oBrowse1//"Valor Final"

oBrowse1:bOnMove := {|oBrowse,nMoveType,nCursorPos,nQtdLinha,nVisbleRow| A161OnMove(oBrowse1,nMoveType,nCursorPos,nQtdLinha,nVisbleRow,oBrowse2,oBrowse3)}
oBrowse1:SetLineHeight(25)

ACTIVATE FWBROWSE oBrowse1

// Carga de dados da primeira proposta na tela
DEFINE FWBROWSE oBrowse2 DATA ARRAY ARRAY aPropostas[nPag,1,2] NO CONFIG  NO REPORT NO LOCATE OF oPanel5
oBrowse2:AddMarkColumns( { || IIf( aPropostas[nPag,1,2,oBrowse2:At(),1], "AVGLBPAR1","" ) },;
						    { || A161DesMark(nPag,1,oBrowse2:At(),@aPropostas,@aItens,oBrowse1,oBrowse2,oBrowse3),;
						    								nVlrFinal:= A161CalTot(aItens),oVlrFinal:Refresh()},;
						    { || A161MarkAll(nPag,1,@aPropostas,@aItens,oBrowse1,oBrowse2,oBrowse3),;
						    								nVlrFinal:= A161CalTot(aItens),oVlrFinal:Refresh()})
						    
ADD COLUMN oColumn DATA { || IIf(!Empty(aPropostas[nPag,1,2,oBrowse2:At(),2]),Transform(aPropostas[nPag,1,2,oBrowse2:At(),4], PesqPict("SC8","C8_TOTAL")),'') } TITLE STR0048 SIZE 20 HEADERCLICK { || .T. } OF oBrowse2//'Valor Total'
ADD COLUMN oColumn DATA { || aPropostas[nPag,1,2,oBrowse2:At(),5] } PICTURE PesqPict("SC8","C8_DATPRF") Type 'D' TITLE STR0046 SIZE 20 HEADERCLICK { || .T. } OF oBrowse2//'Entrega'
ADD COLUMN oColumn DATA { || aPropostas[nPag,1,2,oBrowse2:At(),6] } PICTURE PesqPict("SC8","C8_OBS") TITLE RetTitle("C8_OBS") SIZE 20 HEADERCLICK { || .T. } OF oBrowse2

oBrowse2:bOnMove := {|oBrowse,nMoveType,nCursorPos,nQtdLinha,nVisbleRow| A161OnMove(oBrowse1,nMoveType,nCursorPos,nQtdLinha,nVisbleRow,oBrowse2,oBrowse3)}
oBrowse2:SetLineHeight(25)
ACTIVATE FWBROWSE oBrowse2

// Carga de dados da segunda proposta na tela
DEFINE FWBROWSE oBrowse3 DATA ARRAY ARRAY aPropostas[nPag,2,2] NO CONFIG  NO REPORT NO LOCATE OF oPanel6
	oBrowse3:AddMarkColumns(	{ || IIf( !Empty(aPropostas[nPag,2,2]) .And. aPropostas[nPag,2,2,oBrowse3:At(),1], 'AVGLBPAR1','' ) },;
							   	{ || A161DesMark(nPag,2,oBrowse3:At(),@aPropostas,@aItens,oBrowse1,oBrowse2,oBrowse3),;
							   								nVlrFinal:= A161CalTot(aItens), oVlrFinal:Refresh()},;
								{ || A161MarkAll(nPag,2,@aPropostas,@aItens,oBrowse1,oBrowse2,oBrowse3),;
															nVlrFinal:= A161CalTot(aItens), oVlrFinal:Refresh()})
															
ADD COLUMN oColumn DATA { || IIf(!Empty(aPropostas[nPag,2,2]) .And. !Empty(aPropostas[nPag,2,2,oBrowse3:At(),2]),Transform(aPropostas[nPag,2,2,oBrowse3:At(),4], PesqPict("SC8","C8_TOTAL")),'') } TITLE STR0048 SIZE 20 HEADERCLICK { || .T. } OF oBrowse3//'Valor Total'
ADD COLUMN oColumn DATA { || IIf(!Empty(aPropostas[nPag,2,2]),aPropostas[nPag,2,2,oBrowse3:At(),5],'') } PICTURE PesqPict("SC8","C8_DATPRF") TITLE STR0046 SIZE 20 HEADERCLICK { || .T. } OF oBrowse3//'Entrega'
ADD COLUMN oColumn DATA { || IIF(!Empty(aPropostas[nPag,2,2]),aPropostas[nPag,2,2,oBrowse3:At(),6],'') } PICTURE PesqPict("SC8","C8_OBS") TITLE RetTitle("C8_OBS") SIZE 20 HEADERCLICK { || .T. } OF oBrowse3

oBrowse3:bOnMove := {|oBrowse,nMoveType,nCursorPos,nQtdLinha,nVisbleRow| A161OnMove(oBrowse1,nMoveType,nCursorPos,nQtdLinha,nVisbleRow,oBrowse2,oBrowse3)}
oBrowse3:SetLineHeight(25)

ACTIVATE FWBROWSE oBrowse3

nVlrFinal:= A161CalTot(aItens)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||If(A161VldMap(),(lOk := .T.,aItens:=aClone(aItens) ,aPropostas:=aClone(aPropostas),oDlg:End()), oDlg:End())},{||lOk:= .F., oDlg:End()}) 

If lOk
	A161GerDoc(aItens,aPropostas) //Efetua a geração do pedido de compra
EndIf

SetKey( VK_F4,{||NIL} )
SetKey( VK_F5,{||NIL} )
SetKey( VK_F6,{||NIL} )
SetKey( VK_F7,{||NIL} )

Return Nil

//-------------------------------------------------------------------
/*{Protheus.doc} A161OnMove
Função responsavel por atualizar cursor nas linhas do Browser
@author antenor.silva
@since 28/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function A161OnMove(oBrowse1,nMoveType,nCursorPos,nQtdLinha,nVisbleRow,oBrowse2,oBrowse3)

oBrowse1:OnMove(oBrowse1:oBrowse,nMoveType,nCursorPos,nQtdLinha,nVisbleRow)
oBrowse2:OnMove(oBrowse2:oBrowse,nMoveType,nCursorPos,nQtdLinha,nVisbleRow)
oBrowse3:OnMove(oBrowse3:oBrowse,nMoveType,nCursorPos,nQtdLinha,nVisbleRow)

Return Nil

//-------------------------------------------------------------------
/*{Protheus.doc} A161Prop
Efetua montagem do array de tens para a grid fixa e o array para as propostas.

@author José Eulálio
@since 28/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function A161Prop(cNum, aItens, aPropostas )
Local nPag 		:= 1
Local nProp 		:= 1
Local nX 			:= 0
Local nPg 			:= 0
Local nNumPro 	:= 0
Local nY 			:= 1
Local nPosRef1 	:= 0
Local nPosRef2 	:= 0
Local nCusto 		:= ''
Local nPosRef 	:= 0
Local nPa 			:= 0
Local nPo 			:= 0

Local cPgto		:= ''
Local cQuery		:= ''
Local cCodRef 	:= ''
Local cMsg 		:= ''
Local cAtuPos 	:= ''

Local lWin 		:= .F.
Local lFim 		:= .F.
Local lGrdOk 		:= .F.

Local aRefImpos 	:= {}

//Query que retorna quantidade de propostas
BeginSQL Alias "SC8PRO"			
	SELECT C8_FORNECE,C8_LOJA,C8_NUMPRO
	FROM %Table:SC8%
	WHERE %NotDel% AND
		C8_FILIAL = %xFilial:SC8% AND
		C8_NUM = %Exp:cNum%
	GROUP BY C8_FORNECE,C8_LOJA,C8_NUMPRO		
EndSQL
Do While SC8PRO->(!EOF())
	nNumPro += 1
	SC8PRO->(dbSkip())
EndDo
SC8PRO->(dbCloseArea())

//Query que organiza as cotações para o Array
cQuery := "SELECT MAPA.*, SC8.C8_ITEM FITEM FROM "

cQuery += "	(SELECT * FROM "

cQuery += "		(SELECT DISTINCT C8_IDENT IDENT, "
cQuery += "			C8_PRODUTO IPROD, "
cQuery += "			C8_ITEMGRD IGRAD "
cQuery += "		FROM " +RetSQLName("SC8") +" "
cQuery += "		WHERE D_E_L_E_T_ = ' ' AND "
cQuery += "			C8_FILIAL = '" +xFilial("SC8") +"' AND "
cQuery += "			C8_NUM = '" +cNum +"') IDENTS, "
cQuery += "		(SELECT DISTINCT C8_FORNECE FCODI, "
cQuery += "			C8_LOJA FLOJA, "
cQuery += "			C8_NUMPRO FPROP "
cQuery += "		FROM " +RetSQLName("SC8") +" "
cQuery += "		WHERE D_E_L_E_T_ = ' ' AND "
cQuery += "			C8_FILIAL = '" +xFilial("SC8") +"' AND "
cQuery += "			C8_NUM = '" +cNum +"') FORNECEDORES "

cQuery += "	) MAPA "

cQuery += "LEFT JOIN " +RetSQLName("SC8") +" SC8 ON SC8.D_E_L_E_T_ = ' ' AND "
cQuery += "	SC8.C8_FILIAL = '" +xFilial("SC8") +"' AND "
cQuery += "	SC8.C8_NUM = '" +cNum +"' AND "
cQuery += "	SC8.C8_FORNECE = FCODI AND "
cQuery += "	SC8.C8_LOJA = FLOJA AND "
cQuery += "	SC8.C8_IDENT = IDENT AND "
cQuery += "	SC8.C8_PRODUTO = IPROD "

cQuery += "ORDER BY IDENT, FCODI, FLOJA, FPROP"

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SC8MAPA",.F.,.T.)

//Quantidade de páginas
nPg := Int(nNumPro / 2)
If Mod(nNumPro,2) > 0
	nPg++
EndIf

//Array para a Referência do Imposto
SX3->(dbSetOrder(1))
SX3->(dbSeek("SC8"))
While ( !SX3->(Eof()) .And. SX3->X3_ARQUIVO == "SC8" )
       nPosRef1 := At("MAFISREF(",Upper(SX3->X3_VALID))
If ( nPosRef1 > 0 )
             nPosRef1    += 10
             nPosRef2    := At(",",SubStr(SX3->X3_VALID,nPosRef1))-2
             aAdd(aRefImpos,{"SC8",SX3->X3_CAMPO,SubStr(SX3->X3_VALID,nPosRef1,nPosRef2)})
       EndIf

       SX3->(dbSkip())
EndDo

/*------- Estrutura do Array de aItens --------*/

//aItens[n,x]: Numero do item
//aItens[n,1]: C8_PRODUTO
//aItens[n,2]: C8_IDENT
//aItens[n,3]: C8_QUANT
//aItens[n,4]: C8_ UM
//aItens[n,5]: C8_ DATPRF
//aItens[n,6]: C8_ FILENT
//aItens[n,7]: valor do produto por proposta escolhida
//aItens[n,8]: Descrição do Produto
//aItens[n,9]: Flag finalizado 

/*------- Estrutura do Array de aPropostas --------*/

//CABEÇALHO//
//aPropostas[n]			: número da página
//aPropostas[n,p]			: posição do pedido na página (1,2)
//aPropostas[n,p,1,x]	: Dados do cabeçalho da proposta 
//aPropostas[n,p,1,1 ]	: Cod Fornecedor 
//aPropostas[n,p,1,2 ]	: Loja 
//aPropostas[n,p,1,3 ]	: Nome 
//aPropostas[n,p,1,4 ]	: Proposta 
//aPropostas[n,p,1,5 ]	: Cond pagto 
//aPropostas[n,p,1,6 ]	: Frete 
//aPropostas[n,p,1,7 ]	: Valor total (soma de nCusto dos itens)
//ITENS DA PROPOSTA// 
//aPropostas[n,p,2,x]	: Itens da proposta 
//aPropostas[n,p,2,x,1]	: Flag vencendor 
//aPropostas[n,p,2,x,2]	: Item
//aPropostas[n,p,2,x,3]	: Cod produto
//aPropostas[n,p,2,x,4]	: Valor total (nCusto)
//aPropostas[n,p,2,x,5]	: Data de entrega 
//aPropostas[n,p,2,x,6]	: Observações
//aPropostas[n,p,2,x,7]	: Filial Entrega 
//aPropostas[n,p,2,x,8]	: Flag finalizado 
//aPropostas[n,p,2,x,9]	: Recno SC8 

/*------- -------------------------------------- --------*/
//Adiciona Array com quantidade de páginas, propostas e cabeçalho e itens de proposta pra cada
For nX := 1 To nPg	
	aAdd(aPropostas,{{{},{}},{{},{}}})
Next nX

//Array de Itens na grid de Produtos
While SC8MAPA->(!Eof())
	
	SC8->(dbSetOrder(4))
	SC8->(dbSeek(xFilial("SC8")+cNum+SC8MAPA->IDENT))
		
	cProduto	:= SC8->C8_PRODUTO
	
	If SC8->C8_GRADE == 'S'
		MatGrdPrRf(@cProduto,.T.)
		cDesc 	:= MaGetDescGrd(cProduto) //Recupera nome do produto	
	Else
		cDesc 	:= Posicione("SB1",1,xFilial("SB1")+cProduto,"B1_DESC")
	EndIf

	//Preenche Array do Item								 
	aAdd(aItens, {cProduto,SC8->C8_IDENT,SC8->C8_QUANT,SC8->C8_UM,SC8->C8_DATPRF,SC8->C8_FILENT,0,cDesc,!Empty(SC8->C8_NUMPED)} )
	
	//Inicia a posição do Array aPropostas
	nPag := 1
	nProp:= 1			
	
	//Quebra do While de Propostas
	cQuebra := SC8->(C8_NUM+C8_IDENT) 
	
	//SC8->(dbSetOrder(1))
	SC8->(dbSetOrder(1))
	While !SC8MAPA->(EOF()) .And. SC8MAPA->(cNum+IDENT) == cQuebra	
		
		//Adiciona posição no Array na primeira passagem
		If Empty(SC8MAPA->IGRAD) .Or. SC8MAPA->IGRAD == StrZero(1,Len(SC8MAPA->IGRAD))
			aAdd(aPropostas[nPag,nProp,2],{})
		EndIf		
				
		//Tratamento para Preenche Array de aPropostas
		If SC8->(dbSeek(xFilial("SC8")+cNum+SC8MAPA->(FCODI+FLOJA+FITEM+FPROP+IGRAD)))
			
			//Inicia o Valor
			lWin := .F.
			lFim := .F.
			//Verifica se tem numero de pedido e marca como vencedor
			If !Empty(SC8->C8_NUMPED)
				//Marca como Finalizado
				lFim := .T.
				//Marca como Vencedor/Perdedor				
				If SC8->C8_NUMPED # Replicate('X',Len(SC8->C8_NUMPED))
					lWin := .T.					
				Else
					lWin := .F.					
				EndIf
								
			EndIf
			
			//Calcula o Custo para o valor total do produto
			MaFisIni(SC8->C8_FORNECE,SC8->C8_LOJA,"F","N","R")
			MaFisIniLoad(1)
			For nY := 1 To Len(aRefImpos)
			     MaFisLoad(aRefImpos[nY,3],SC8->(FieldGet(FieldPos(aRefImpos[nY,2]))),1)
			Next nY
			MaFisEndLoad(1)
			nCusto := Ma160Custo("SC8",1)
			MaFisEnd()
			
			// Tratamento para adicionar cabeçalho somente uma vez
			If Empty(aPropostas[nPag,nProp,1])
				//Recupera condição de pagamento
				cPgto := Posicione("SE4",1,xFilial("SE4")+SC8->C8_COND,"E4_DESCRI")
				//Preenche Array do Cabeçalho
				aPropostas[nPag,nProp,1] := {SC8->C8_FORNECE,SC8->C8_LOJA,SC8->C8_FORNOME	,SC8->C8_NUMPRO,cPgto,SC8->C8_TPFRETE,0}
			EndIf
			
			//Tratamento para Itens de Grade
			If SC8->C8_GRADE == 'S'
				cCodRef := SC8->C8_PRODUTO
				cFrnRef := SC8->C8_FORNECE
				cLojRef := SC8->C8_LOJA
				lReferencia := MatGrdPrRf(@cCodRef,.T.)
					
					//Caso exista Item de Grade, apenas soma nCusto ao produto existente na Proposta				
					If !Empty(aPropostas[nPag,nProp,2]) .And. !Empty(aPropostas[nPag,nProp,2,1]) .And. (nPosRef := aScan(aPropostas[nPag,nProp,2], {|x| x[3] == cCodRef} )) > 0 					
						aPropostas[nPag,nProp,2,nPosRef,4] += nCusto
						//Soma nCusto no Valor total do Cabeçalho
						aPropostas[nPag,nProp,1,7] += nCusto										
					Else
						//Preenche Array dos Produtos de cada proposta
						aTail(aPropostas[nPag,nProp,2]) := {lWin, SC8->C8_ITEM, cCodRef, nCusto, (DATE()+SC8->C8_PRAZO), SC8->C8_OBS,SC8->C8_FILENT,lFim,SC8->(Recno())}
						//Soma nCusto no Valor total do Cabeçalho
						aPropostas[nPag,nProp,1,7] += nCusto
					EndIf
				//EndIf
			Else
				//Preenche Array dos Produtos de cada proposta						
				aTail(aPropostas[nPag,nProp,2]) := {lWin, SC8->C8_ITEM, SC8->C8_PRODUTO, nCusto, (DATE()+SC8->C8_PRAZO), SC8->C8_OBS,SC8->C8_FILENT,lFim,SC8->(Recno())}
				//Soma nCusto no Valor total do Cabeçalho
				aPropostas[nPag,nProp,1,7] += nCusto
								       
			EndIf
		ElseIf Empty(SC8MAPA->IGRAD)			
			//Preenche Vazio Array de aProspostas, caso não hava o produto para aquela proposta
			aTail(aPropostas[nPag,nProp,2]) := {.F.,'' , '', 0, '', '','',.F.,''}			
		EndIf		
		
		If lWin
			aItens[Len(aItens),7]:= aPropostas[nPag,nProp,2,Len(aPropostas[nPag,nProp,2]),4] 					
		EndIf

		//Preenche variáveis para verificar se é uma proposta (fornecedor) diferente
		cAtuPos := SC8MAPA->(FCODI+FLOJA+FITEM)
		
		//Skip para a próxima linha da busca
		SC8MAPA->(dbSkip())
		
		//Atualiza a posição do Array, caso não seja o mesmo item de Grade		
		If (SC8MAPA->(FCODI+FLOJA+FITEM)) # cAtuPos			
			If nProp == 1
				nProp := 2										
			Else
				nPag++
				nProp := 1				
			EndIf
		EndIf
		
	EndDo	
EndDo

SC8MAPA->(dbCloseArea())

Return NIL

//-------------------------------------------------------------------
/*{Protheus.doc} A161GerDoc
Função responsavel por gerar pedidos utilizando a função MaAvalCot
@param aItens Array de Itens da cotação
@param aPropostas Array de propostas da cotação
@author Leonardo Quintania
@since 29/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function A161GerDoc(aItens,aPropostas)
Local cAliasSC8	:= 'SC8'
Local cProduto	:= ''
Local cVencedor	:= ''
Local cSeek		:= ''

Local nEvento 	:= 4
Local nSaveSX8  	:= GetSX8Len()
Local nX			:= 0
Local nY			:= 0
Local nZ			:= 0
Local nRet			:= 0
Local nItem		:= 0
Local nIProp		:= 0
Local nWin			:= 0
Local nIWin		:= 0

Local aAux			:= A161SemPag(aPropostas) //Retira o array de paginas deixando as propostas sequenciais
Local aHeadSCE	:= {}
Local aSC8			:= {}
Local aWinProp	:= {}
Local aButtons	:= {}

Local lRet			:= .T.
Local lExit		:= .F.
Private cCadastro	:= STR0052//'Cadastro de Fornecedores'

SX3->(dbSetOrder(1))
SX3->(dbSeek("SCE"))
While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == "SCE"
	If ( X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL ) .Or. AllTrim(SX3->X3_CAMPO) == "CE_NUMPRO"
		If !(AllTrim(SX3->X3_CAMPO) $ "CE_NUMCOT;CE_ITEMCOT")
			AADD(aHeadSCE,{ TRIM(X3Titulo()),;
				Trim(SX3->X3_CAMPO),;
				SX3->X3_PICTURE,;
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID,;
				SX3->X3_USADO,;
				SX3->X3_TIPO,;
				SX3->X3_ARQUIVO,;
				SX3->X3_CONTEXT } )
		Endif
	EndIf
	SX3->(dbSkip())
EndDo

//Realiza preenchimento no array aSC8 para utilização na função MaAvalCOT.

For nX:= 1 To Len(aItens)
	
	If !aItens[nX,9]
		AADD(aSC8,{} 		)
		AADD(aWinProp,{}	)
		
		nItem 	:= Len(aSC8)
		nWin 	:= Len(aWinProp)
		
		For nY:= 1 To Len(aAux)	 //Array aPropostas desconsiderando paginas
		
			For nZ:= 1 To Len(aAux[nY,2]) //Array de Itens das aPropostas
			
				If aItens[nX,1] == aAux[nY,2,nZ,3] .And. aItens[nX,6] ==  aAux[nY,2,nZ,7] //Verifico se existe proposta para o item posicionado
				
					SC8->(dbGoTo(aAux[nY,2,nZ,9])) //Posiciono no SC8 para verificar se o fornecedor está preenchido
					
					If aAux[nY,2,nZ,1] //Verifico se foi marcado o item como vencedor
						cVencedor:= SC8->(C8_FORNECE+C8_LOJA)
						If Empty(cVencedor)//Se estiver em branco esse fornecedor é um participante e deve ser cadastrado como fornecedor
							aButtons:= {STR0053,STR0054,STR0055,STR0056} //STR0053,STR0054,STR0055,STR0056//'Sim'//'Não'//'Sim p/ Todos'//'Não p/ Todos'
							If nRet < 3 //'Sim','Não','Sim p/ Todos'
								nRet:= Aviso(STR0057,STR0058+ aAux[nY,2,nZ,2]	+' - '+ AllTrim(aAux[nY,2,nZ,3]) +' - '+AllTrim(aItens[nX,8])+STR0059+AllTrim(aAux[nY,1,3])+STR0060,aButtons,2)//'Atenção'//'O item '//' teve como ganhador um participante não cadastrado como fornecedor ('//'). Deseja cadastrá-lo agora? Em caso negativo, este item da cotação não será finalizado.'
							EndIf
							
							If nRet==1 .Or. nRet==3 //'Sim','Sim p/ Todos'
								lRet := (A020WebbIc({ {"A2_NREDUZ",SC8->C8_FORNOME},{"A2_EMAIL",SC8->C8_FORMAIL} })) == 1
								If lRet
									A161AtuCot(SC8->C8_FORNOME,SA2->A2_COD,SA2->A2_LOJA)
									cVencedor:= SA2->(A2_COD+A2_LOJA)
								EndIf
								
							Else					
								lRet:= .F.
							EndIf
						EndIf
					
					EndIf
					
					If lRet
						
						cRefer := SC8->C8_PRODUTO
						lReferencia := MatGrdPrRf(@cRefer,.T.) .And. AllTrim(cRefer) == AllTrim(aItens[nX,1]) 
						
						If lReferencia 
							SC8->(dbSetOrder(4))//C8_FILIAL+C8_NUM+C8_IDENT+C8_PRODUTO
							cSeek := xFilial('SC8')+SC8->(C8_NUM+C8_IDENT) 
							SC8->(dbSeek(cSeek)) 
						EndIf
						
						While !lReferencia .Or. (!SC8->(EOF()) .And. SC8->(C8_FILIAL+C8_NUM+C8_IDENT) == cSeek) 
							AADD(aSC8[nItem],{})
							nIProp := Len(aSC8[nItem])
								
							AADD(aSC8[nItem,nIProp],{'C8_ITEM'		, SC8->C8_ITEM	} )
							AADD(aSC8[nItem,nIProp],{'C8_NUMPRO'	, SC8->C8_NUMPRO	} )
							AADD(aSC8[nItem,nIProp],{'C8_PRODUTO'	, SC8->C8_PRODUTO	} )
							AADD(aSC8[nItem,nIProp],{'C8_COND'		, SC8->C8_COND	} )
							AADD(aSC8[nItem,nIProp],{'C8_FORNECE'	, SC8->C8_FORNECE	} )
							AADD(aSC8[nItem,nIProp],{'C8_LOJA'		, SC8->C8_LOJA	} )
							AADD(aSC8[nItem,nIProp],{'C8_NUM'		, SC8->C8_NUM		} )
							AADD(aSC8[nItem,nIProp],{'C8_ITEMGRD'	, SC8->C8_ITEMGRD	} )
							AADD(aSC8[nItem,nIProp],{'C8_NUMSC'	, SC8->C8_NUMSC	} )
							AADD(aSC8[nItem,nIProp],{'C8_ITEMSC'	, SC8->C8_ITEMSC	} )	
							AADD(aSC8[nItem,nIProp],{'C8_FILENT'	, SC8->C8_FILENT	} )				
							AADD(aSC8[nItem,nIProp],{'SC8RECNO'	, SC8->(Recno())	} )		
							If !aAux[nY,2,nZ,8] //Flag de Finalizado
								AADD(aWinProp[nWin],{} )
								nIWin := Len(aSC8[nWin])
								
								AADD(aWinProp[nWin,nIWin] , SC8->C8_NUMPRO			) //CE_NUMPRO
								AADD(aWinProp[nWin,nIWin] , SC8->C8_FORNECE			) //CE_FORNECE
								AADD(aWinProp[nWin,nIWin] , SC8->C8_LOJA	 			) //CE_LOJA
								If cVencedor == SC8->(C8_FORNECE+C8_LOJA) 			//Verifica se é o fornecedor vencedor posicionado
									AADD(aWinProp[nWin,nIWin] , SC8->C8_QUANT	 		) //CE_QUANT
									cVencedor:= ''
								Else
									AADD(aWinProp[nWin,nIWin] , 0				 		) //CE_QUANT com quantidade zero para marcar XXXXXXXX
									cVencedor:= ''
								EndIf
								AADD(aWinProp[nWin,nIWin] , SC8->C8_MOTIVO 			) //CE_MOTIVO
								AADD(aWinProp[nWin,nIWin] , (Date()+SC8->C8_PRAZO) 	) //CE_ENTREGA
								AADD(aWinProp[nWin,nIWin] , 0				 			) //CE_REGIST
								AADD(aWinProp[nWin,nIWin] , SC8->C8_ITEMGRD			) //CE_ITEMGRD
								AADD(aWinProp[nWin,nIWin] , SC8->C8_ITEM				) //CE_ITEMCOT
								AADD(aWinProp[nWin,nIWin] , SC8->C8_NUM				) //CE_NUMCOT
								AADD(aWinProp[nWin,nIWin] , 'SC8'						) //CE_ALI_WT
								AADD(aWinProp[nWin,nIWin] , SC8->(Recno())			) //CE_REC_WT
							EndIf
							
							If !lReferencia
								Exit
							Else
								SC8->(dbSkip())
								lExit:= .T.
							EndIf							
						End	
					
					Else
						If nRet > 2 //'Sim p/ Todos','Não p/ Todos'
							Aviso(STR0061,STR0062+AllTrim(aAux[nY,1,3])+STR0063+ aAux[nY,2,nZ,2]	+' - '+ AllTrim(aAux[nY,2,nZ,3]) +' - '+AllTrim(aItens[nX,8])+STR0064,{STR0065})//'Atenção'//'O cadastro do participante '//' foi cancelado e a cotação do item '//' não será finalizada.'//'Ok'
						EndIf
						lExit:= .T.
					EndIf
					
				EndIf
				If lExit
					Exit
				EndIf
			Next nZ
			If lExit
				Exit
			EndIf	
		Next nY
		
	EndIf
	
Next nX

Begin Transaction
	If lRet .And. !Empty(aSC8) .And. ( MaAvalCOT(cAliasSC8, nEvento, aSC8, aHeadSCE, aWinProp, .F., Nil, {|| .T.}) ) //Executa função que gera pedidos de compra.
		EvalTrigger()
		While ( GetSX8Len() > nSaveSX8 )
			ConfirmSx8()		
		EndDo
	Else
		While ( GetSX8Len() > nSaveSX8 )
			RollBackSx8()
		EndDo
	EndIf          		

End Transaction 

Return NIL

//-------------------------------------------------------------------
/*{Protheus.doc} A161SemPag
Função responsavel por desconsiderar numero de pagina no array de aProposta
@param aPropostas Array de propostas da cotação
@author Leonardo Quintania
@since 30/10/2013
@version P11.90
*/
//-------------------------------------------------------------------

Function A161SemPag(aPropostas)
Local aAux	:= {}
Local nX	:=	0
Local nY	:= 	0

For nX:= 1 To Len(aPropostas)

	For nY:= 1 To Len(aPropostas[nX])

		aAdd(aAux, aPropostas[nX,nY] )

	Next nY

Next nX

Return aAux

//-------------------------------------------------------------------
/*{Protheus.doc} A161HisForn
Função responsavel por trazer o histórico do fornecedor
@author antenor.silva
@since 30/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function A161HisForn(cFornece,cLoja)
Local aArea	:= GetArea()

SA2->(dbSetOrder(1))
If SA2->(dbSeek(xFilial('SA2')+cFornece+cLoja))

	If Pergunte("FIC030",.T.)
		Finc030("Fc030Con")
	EndIf

	Pergunte("MTA160",.F.)

EndIf

RestArea(aArea)

Return NIL

//-------------------------------------------------------------------
/*{Protheus.doc} 
Função responsavel por trazer o histórico do produto
@author antenor.silva
@since 30/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function A161HisPro(cProduto)
Local aArea	:=	GetArea()

MaFisSave()
MaFisEnd()

If !AtIsRotina("MACOMVIEW")
	If !Empty(cProduto)
		MaComView(cProduto)
	EndIf
EndIf

MaFisRestore()

RestArea(aArea)

Return NIL

//-------------------------------------------------------------------
/*{Protheus.doc} A161VldMap
Efetua Validação nos dados do Mapa de Cotação
@author Leonardo Quintania
@since 30/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function A161VldMap()
Local lRet	:= .T.


Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} A161DesMark
Desmarcar as propostas na seleção
@param nPag Pagina da proposta Atual para desconsiderar da seleção
@param nProp Numero da proposta Atual para desconsiderar da seleção
@param nLinha Linha da proposta Atual 
@param aPropostas Array de Propostas disponivel
@author Leonardo Quintania
@since 28/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function A161DesMark(nPag,nProp,nLinha,aPropostas,aItens,oBrowse1,oBrowse2,oBrowse3)
Local nX := 0

If !Empty(aPropostas[nPag,nProp,2,nLinha,2])
	If !aPropostas[nPag,nProp,2,nLinha,8] //Verifica se na linha selecionada existe algum flag de finalizado.
		aPropostas[nPag,nProp,2,nLinha,1]:= !aPropostas[nPag,nProp,2,nLinha,1]
		If aPropostas[nPag,nProp,2,nLinha,1]
			aItens[nLinha,7] := aItens[nLinha,7] + aPropostas[nPag,nProp,2,nLinha,4]
		Else
			aItens[nLinha,7] := aItens[nLinha,7] - aPropostas[nPag,nProp,2,nLinha,4]
		EndIf
		For nX :=1 To Len(aPropostas)
			If aPropostas[nX,1,2,nLinha,1] .Or. (!Empty(aPropostas[nX,2,2]) .And. aPropostas[nX,2,2,nLinha,1])
				If nX # nPag .Or. nProp == 2
					If aPropostas[nX,1,2,nLinha,1]
						aPropostas[nX,1,2,nLinha,1] := .F.
						aItens[nLinha,7] := aItens[nLinha,7] - aPropostas[nX,1,2,nLinha,4]
					EndIf
				EndIf
				If (nX # nPag .Or. nProp == 1) .And. !Empty(aPropostas[nX,2,2])
					If aPropostas[nX,2,2,nLinha,1]
						aPropostas[nX,2,2,nLinha,1] := .F.
						aItens[nLinha,7] := aItens[nLinha,7] - aPropostas[nX,2,2,nLinha,4]
					EndIf
				EndIf
			EndIf
		Next nX
	EndIf		
	oBrowse1:LineRefresh()
	oBrowse2:LineRefresh()
	oBrowse3:LineRefresh()
EndIf

Return NIL

//-------------------------------------------------------------------
/*{Protheus.doc} A161MarkAll
Efetua a marcação de todos os itens da grid da proposta atual

@author Leonardo Quintania
@since 28/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function A161MarkAll(nPag,nProp,aPropostas,aItens,oBrowse1,oBrowse2,oBrowse3)
Local nX := 0

For nX :=1 To Len(aPropostas[nPag,nProp,2])	
	If !aPropostas[nPag,nProp,2,nX,8] .And. !Empty(aPropostas[nPag,nProp,2,nX,2])
		A161DesMark(nPag,nProp,nX,@aPropostas,@aItens,oBrowse1,oBrowse2,oBrowse3)
	EndIf
	
Next nX


oBrowse1:Refresh(.T.)
oBrowse2:Refresh(.T.)
oBrowse3:Refresh(.T.)
	
Return NIL

//-------------------------------------------------------------------
/*{Protheus.doc} A161CalTot
Calcula valor total da analise da cotação

@author Leonardo Quintania
@since 28/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function A161CalTot(aItens)
Local nX 		:= 1
Local nTotal	:= 0

For nX :=1 To Len(aItens)
	nTotal+= aItens[nX,7]

Next nX


Return nTotal

//-------------------------------------------------------------------
/*{Protheus.doc} A161MovPag
Altera a pagina de propostas da cotação
@author Antenor Silva
@since 28/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function A161MovPag(aPropostas, oBrowse2, oBrowse3, nPagina, cFor1, nProp1, cCondPag1, cTpFrete1, nVlTot1, cFor2, nProp2, cCondPag2, cTpFrete2, nVlTot2,oPanel3,oBrowse1)
Local lTam	:= 0

If (Len(aPropostas) >= nPagina) .And. (nPagina > 0) 

       lTam := !Empty(aPropostas[nPagina,2,1])
			
		oBrowse2:SetArray(aPropostas[nPagina,1,2])
       oBrowse2:Refresh(.T.)
              
		cFor1 		:= aPropostas[nPagina][1][1][3]
		nProp1		:= aPropostas[nPagina][1][1][4]
		cCondPag1	:= aPropostas[nPagina][1][1][5]
		cTpFrete1	:= aPropostas[nPagina][1][1][6]
		nVlTot1	:= aPropostas[nPagina][1][1][7] 
              
       If !lTam
			//Esconde o segundo browse
	       oPanel3:lVisible := .F.
	       oBrowse3:Hide()
	       SetKey(VK_F8,{||Nil})
       Else
	       oBrowse3:Show()
	       oPanel3:lVisible := .T.
			oBrowse3:SetArray(aPropostas[nPagina,2,2])
			oBrowse3:Refresh(.T.)
			SetKey( VK_F8,{||A161HisForn(aPropostas[nPagina][2][1][1],aPropostas[nPagina][2][1][2])})	
	          	
	       cFor2 		:= aPropostas[nPagina][2][1][3]
			nProp2		:= aPropostas[nPagina][2][1][4]
			cCondPag2	:= aPropostas[nPagina][2][1][5]
			cTpFrete2	:= aPropostas[nPagina][2][1][6]
			nVlTot2	:= aPropostas[nPagina][2][1][7]    	            
       EndIf
       oBrowse1:Refresh(.T.)
EndIf 
Return NIL

//-------------------------------------------------------------------
/*{Protheus.doc} A161AtuCot
Função que efetua atualização com o numero do fornecedor que foi cadastrado
@param cForNome Nome do fornecedor participante
@param cNewFor Codigo do fornecedor que foi cadastrado 
@param cNewLoj Loja do fornecedor que foi cadastrado 
@author Leonardo Quintania
@since 28/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function A161AtuCot(cForNome,cNewFor,cNewLoj)
Local cFornece:= CriaVar("C8_FORNECE",.F.)
Local aAreaSC8 := SC8->(GetArea())

BeginSQL Alias 'SC8TMP'
		
	SELECT R_E_C_N_O_ SC8RECNO
	FROM %Table:SC8% SC8
	WHERE SC8.%NotDel% AND
	SC8.C8_FILIAL = %xFilial:SC8% AND
	SC8.C8_FORNOME = %Exp:cForNome% AND
	SC8.C8_FORNECE = %Exp:cFornece%

EndSql

//Percorrer o resultado do select
While !SC8TMP->(EOF())
	SC8->(dbGoto(SC8TMP->SC8RECNO))
	RecLock("SC8",.F.)
	SC8->C8_FORNECE	:= cNewFor
	SC8->C8_LOJA		:= cNewLoj
	SC8->(MsUnlock())

	SC8TMP->(dbSkip())	
EndDo

SC8TMP->(dbCloseArea())

RestArea(aAreaSC8)

Return NIL