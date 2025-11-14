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
Local lUsrFilter := ExistBlock("MT161FIL")
Local cUsrFilter := ""

Local aLegenda:={}
Local aCoresUsr:={}
Local nX:= 0

Private aRotina := MenuDef()
Private cForLjNom:= ""
Private mvPAR01, mvPAR02, mvPAR03, mvPAR04, mvPAR05, mvPAR06, mvPAR07, mvPAR08
Private lMdText := .F.
Private cStrBMemo := ''
Private lMarkVenc := .F.


oBrowse := FWMBrowse():New()
oBrowse:SetAlias("SC8")

If ( ExistBlock("MT161LEG") )
	aCoresUsr := ExecBlock("MT161LEG",.F.,.F.,{aLegenda})
	If ( ValType(aCoresUsr) == "A" )
		aLegenda := aClone(aCoresUsr)
	EndIf
EndIf 

// Definição da legenda
Aadd(aLegenda,{ "Empty(C8_NUMPED).And.C8_PRECO<>0.And.!Empty(C8_COND)", "GREEN"	, STR0001 })//"Em Analise"//'Em Analise'
Aadd(aLegenda,{ "!Empty(C8_NUMPED)", "RED" 	, STR0002 })//"Analisada"//'Analisada'
Aadd(aLegenda,{ "C8_PRECO==0.And.Empty(C8_NUMPED)", "YELLOW" 	, STR0003 })//"Em Aberto - Não Cotada"//'Em Aberto - Não Cotada'
Aadd(aLegenda,{ "(SC8->(FieldPos('C8_ACCNUM'))>0 .And. !Empty(SC8->C8_ACCNUM) .And. !Empty(SC8->C8_NUMPED))", "BLUE" 	, STR0004 })//"Cotação do MarketPlace"//'Cotação do MarketPlace'

For nX:= 1 to Len (aLegenda) STEP 1
	If(Len(aLegenda[nX]) >= 3)
		oBrowse:AddLegend(aLegenda[nX][1],aLegenda[nX][2],aLegenda[nX][3])	
	EndIf
Next nX

oBrowse:SetDescription(STR0005) ////'Mapa de Cotação'
oBrowse:DisableDetails()

SetKey(VK_F12,{|| xPergunte("MTA161",.T.)})	
xPergunte("MTA161",.F.)						

// Ponto de entrada para filtragem da Browse
If lUsrFilter
	cUsrFilter := ExecBlock("MT161FIL",.F.,.F.,{"SC8"})
	If ValType(cUsrFilter) == "C" .And. !Empty(cUsrFilter)
		oBrowse:SetFilterDefault(cUsrFilter)
	EndIf
EndIf

oBrowse:Activate()

//-- Limpa atalho
SetKey(VK_F12,Nil)

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} xPergunte()
Prote��o de pergunta utilizada no processo do usu�rio em vari�vel privada
@since 12/12/2017
@version 1.0
@return NIL
/*/
//------------------------------------------------------------------- 
Static Function xPergunte(cPerg,lExibe)

Local nPar := 0
Local cVar := ""
Local lRet

/*INICIO - Remover ap�s release 12.1.20. Prote��o perguntas de outros cPerg - Cfme alinhamento com P.O.*/
For nPar:=1 to 99 //Limpa todos os MV_PAR
	cVar := "MV_PAR"+PadL(nPar,2,"0")
	&cVar := ""
Next nPar
/*FIM - Remover ap�s release 12.1.20. Prote��o perguntas de outros cPerg - Cfme alinhamento com P.O.*/

lRet := Pergunte(cPerg,lExibe)

If Upper(AllTrim(cPerg)) == "MTA161"
	mvPAR01 := MV_PAR01
	mvPAR02 := MV_PAR02
	mvPAR03 := MV_PAR03
	mvPAR04 := MV_PAR04
	mvPAR05 := MV_PAR05
	mvPAR06 := MV_PAR06
	mvPAR07 := MV_PAR07
	If Empty(MV_PAR08)
		mvPAR08 := 1		//DT de Entrega PC: 1=DataBase + Prazo(DEFAULT), 2=Data Necessidade
	Else
		mvPAR08 := MV_PAR08
	EndIf
EndIf

Return lRet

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
Local aAcoes	:= {}

ADD OPTION aRotina Title STR0006		Action 'PesqBrw'  		OPERATION 1 ACCESS 0 	//"Pesquisar"//'Pesquisar'
ADD OPTION aRotina Title STR0005		Action 'A161MapCot'		OPERATION 4 ACCESS 0  	//"Mapa de Cotação//'Mapa de Cotação'
ADD OPTION aRotina Title STR0079		Action "MsDocument('SC8',SC8->(RecNo()),2)"		OPERATION 2 ACCESS 0  	//"Conhecimento

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada utilizado para inserir novas opcoes no array aRotina  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("MTA161BUT")
	If ValType(aAcoes := ExecBlock( "MTA161BUT", .F., .F., {aRotina}) ) == "A"
		aRotina:= aAcoes
	EndIf
EndIf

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
Local oSize			:= FWDefSize():New(.T.)

Local aArea			:= GetArea()
Local aAreaSC8		:= SC8->(GetArea())
Local aItens		:= {}
Local aPropostas	:= {}
Local aItensC		:= {STR0008,STR0009}//"Pedido de Compra"//"Contrato"
Local aGrpComp		:= {}
Local aButtons   	:= {}
Local aButtonUsr 	:= {}

Local cTpDoc		:= If(Val(SC8->C8_TPDOC)== 1,STR0008,STR0009)//"Pedido de Compra"//"Contrato"

Local nTpDoc		
Local nX			:= 0
Local nY			:= 0

Local cBlq 
Local cCod
Local cLoja
Local nCont 		:= 0

Local lOk			:= .F.
Local lContinua		:= .T.
Local lRestCom		:= SuperGetMv("MV_RESTCOM",.F.,"N")=="S"
Local lIntPCO		:= SuperGetMV("MV_PCOINTE",.F.,"2")=="1"
Local lMT161Ok		:= .F. 

PRIVATE cCadastro	:= STR0012 //"Análise de Cotação"
PRIVATE aHeadC7		:= {}
PRIVATE aHeadC8		:= {}
PRIVATE aColsC7		:= {}
PRIVATE aColsC8		:= {}
PRIVATE _nLinC7		:= 1
PRIVATE _nLinC8		:= 1

//aCoors := FWGetDialogSize(oMainWnd)

//Valida se usuario tem permissão para fazer a analise
If lRestcom .And. !Empty(SC8->C8_GRUPCOM) .And. !VldAnCot(__cUserId,SC8->C8_GRUPCOM)
	Aviso(STR0080,STR0081+SC8->C8_GRUPCOM+ STR0082,{STR0083},2) //"Acesso Restrito"###"O  acesso  e  a utilizacao desta rotina e destinada apenas aos usuarios pertencentes ao grupo de compras : "###". com direito de analise de cotacao. "###"Voltar"
	lContinua := .F.
EndIf

If lContinua
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Iniciar lancamento do PCO                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PcoIniLan("000051")
	PcoIniLan("000052")

	If lIntPCO
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montagem das variaveis aHeadC7 e aColsC7 utilizada na integracao com PCO ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SX3")
		dbSetOrder(1)
		dbSeek("SC7")
		While ( !Eof() .And. SX3->X3_ARQUIVO == "SC7" )
			If ( X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
				AADD(aHeadC7,{ TRIM(X3Titulo()),;
					SX3->X3_CAMPO,;
					SX3->X3_PICTURE,;
					SX3->X3_TAMANHO,;
					SX3->X3_DECIMAL,;
					SX3->X3_VALID,;
					SX3->X3_USADO,;
					SX3->X3_TIPO,;
					SX3->X3_ARQUIVO,;
					SX3->X3_CONTEXT } )
			EndIf
			dbSelectArea("SX3")
			dbSkip()
		EndDo

		AADD(aColsC7,Array(Len(aHeadC7)+1))
		For nX := 1 To Len(aHeadC7)
			aColsC7[Len(aColsC7)][nX] := CriaVar(aHeadC7[nX][2],.T.)
		Next nX
		aColsC7[Len(aColsC7)][Len(aHeadC7)+1] := .F.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montagem das variaveis aHeadC8 e aColsC8 utilizada na integracao com PCO ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SX3")
		dbSetOrder(1)
		dbSeek("SC8")
		While ( !Eof() .And. SX3->X3_ARQUIVO == "SC8" )
			If ( X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
				AADD(aHeadC8,{ TRIM(X3Titulo()),;
					SX3->X3_CAMPO,;
					SX3->X3_PICTURE,;
					SX3->X3_TAMANHO,;
					SX3->X3_DECIMAL,;
					SX3->X3_VALID,;
					SX3->X3_USADO,;
					SX3->X3_TIPO,;
					SX3->X3_ARQUIVO,;
					SX3->X3_CONTEXT } )
			EndIf
			dbSelectArea("SX3")
			dbSkip()
		EndDo

		AADD(aColsC8,Array(Len(aHeadC8)+1))
		For nX := 1 To Len(aHeadC8)
			aColsC8[Len(aColsC8)][nX] := CriaVar(aHeadC8[nX][2],.T.)
		Next nX
		aColsC8[Len(aColsC8)][Len(aHeadC8)+1] := .F.

	EndIf
	
	If (ExistBlock("MA161BAR"))
		aButtonUsr := ExecBlock("MA161BAR",.F.,.F.)
		If (ValType(aButtonUsr) == "A")
			For nX := 1 To Len(aButtonUsr)
				Aadd(aButtons,aClone(aButtonUsr[nX]))
			Next nX
		EndIf
	EndIf

	DEFINE MSDIALOG oDlg TITLE cCadastro FROM oSize:aWindSize[1],oSize:aWindSize[2] TO oSize:aWindSize[3],oSize:aWindSize[4] PIXEL
	
	ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||Iif(VALIDAOK(aPropostas),(lOk := .T.,aItens:=aClone(aItens) ,aPropostas:=aClone(aPropostas),oDlg:End()),.T.)},{||lOk:= .F., oDlg:End()},,aButtons),ConstLayer(oDlg, @aItens, @aPropostas,@aItensC,@cTpDoc))
	
	If lOk .AND. ExistBlock("MT161OK")
		lMT161Ok := ExecBlock("MT161OK",.F.,.F.,{aPropostas,cTpDoc})
	  	If ValType( lMT161Ok ) == "L"
			lOk := lMT161Ok
	   	EndIf
	EndIf
	
	For nY := 1 To Len(aPropostas)
		For nX := 1 To Len(aPropostas[nY])
				If Len(aPropostas[nY][nX][1]) > 0
					cCod := Iif(!Empty(aPropostas[nY][nx][1][1]), aPropostas[nY][nx][1][1], "    ")
					cLoja := Iif(!Empty(aPropostas[nY][nx][1][2]), aPropostas[nY][nx][1][2], "    ")
				   If !Empty(cCod) .And. !Empty(cLoja)
				    	cBlq := Posicione("SA2", 1, xFilial("SA2")+cCod+cLoja, "A2_MSBLQL")
						If cBlq == '2'
							nCont++
						EndIf
					Else 
						nCont++
					EndIf
				EndIf
		Next nX
	Next nY
	If !nCont <> 0
		AVISO('Aten��o !', 'Imposs�vel analisar a cota��o, todos os fornecedores listados est�o bloqueados, por favor execute o desbloqueio de algum fornecedor para executar esta opera��o', { 'Ok' }, 1)
		lOk :=.F.
	EndIf
	
	If lOk
		nTpDoc := aScan(aItensC,{|x| x == cTpDoc})
		A161GerDoc(aItens,aPropostas,nTpDoc) //Efetua a geração do pedido de compra ou contrato
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Finaliza processo de lancamento do PCO                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PcoFinLan("000051")
	PcoFinLan("000052")
	PcoFreeBlq("000051")
	PcoFreeBlq("000052")
	
Endif

SetKey( VK_F4,{||NIL} )
SetKey( VK_F5,{||NIL} )
SetKey( VK_F6,{||NIL} )
SetKey( VK_F7,{||NIL} )

RestArea(aArea)
RestArea(aAreaSC8)

Return Nil

Static Function ConstLayer(oDlg, aItens, aPropostas,aItensC,cTpDoc)

Local oFWLayer
Local oPanel0
Local oPanel1
Local oPanel2
Local oPanel3
Local oBrowse1
Local oBrowse2
Local oBrowse3
Local oVlrFinal

Local bBlocoPE		:= {|| }

Local aCoors		:= {}
Local aRetPE		:= {}
Local aCamposPE		:= {}
Local aCposProd		:= {}

Local dDataVld		:= SC8->C8_VALIDA
Local cCotacao		:= SC8->C8_NUM

Local cFor1			:= ''
Local cFor2			:= ''
Local cCondPag1		:= SC8->C8_COND
Local cCondPag2		:= Space(30)
Local cTpFrete1		:= Space(30)
Local cTpFrete2		:= Space(30)

Local nVlrFinal		:= 0
Local nPag			:= 1
Local nNumPag		:= 0
Local nProp1		:= 0
Local nProp2		:= 0
Local nVlTot1		:= 0
Local nVlTot2		:= 0
Local nI			:= 0
Local nX			:= 0
Local nTamProp		:= 0
Local nTamProd		:= 0
Local nOpcA			:= 0
Local nCol			:= 0

Local nPercent1
Local nPercent2
Local nAltura

Local lSugere
Local aPropPE		:= {}

If Type("mvPAR03") == "U"
	Private mvPAR01
	Private mvPAR02
	Private mvPAR03
	Private mvPAR04
	Private mvPAR05
	Private mvPAR06
	Private mvPAR07
	xPergunte("MTA161",.F.)
EndIf

If ValType(mvPAR03) == "C"
	lSugere := .F.
Else
	lSugere := mvPAR03==1
EndIf

Setkey( VK_F4,{||A161HisPro(aItens[oBrowse1:At()][1])})
Setkey( VK_F5,{||A161MovPag(aPropostas, @oBrowse2, @oBrowse3, IIF(nPag > 1,--nPag,1), @cFor1, @nProp1, @cCondPag1, @cTpFrete1, @nVlTot1,@cFor2, @nProp2, @cCondPag2, @cTpFrete2, @nVlTot2, @oPanel3,oBrowse1)})
Setkey( VK_F6,{||A161MovPag(aPropostas, @oBrowse2, @oBrowse3, IIF(Len(aPropostas) <= nPag,nPag,++nPag), @cFor1, @nProp1, @cCondPag1, @cTpFrete1, @nVlTot1,@cFor2, @nProp2, @cCondPag2, @cTpFrete2, @nVlTot2, @oPanel3,oBrowse1)})
SetKey( VK_F7,{||A161HisForn(aPropostas[nPag][1][1][1],aPropostas[nPag][1][1][2])})
SetKey( VK_F8,{||A161HisForn(aPropostas[nPag][2][1][1],aPropostas[nPag][2][1][2])})

A161Prop(cCotacao, @aItens, @aPropostas ) //Efetua a montagem do array para ser usado na interface do Mapa de Cotação

// Ponto de entrada para adicionar campos nas grids de dados das propostas dos fornecedores
If ExistBlock("MT161CPO")
	nTamProp := Len(aPropostas[1,1,2,1])
	nTamProd := Len(aItens[1])
	aRetPE := ExecBlock("MT161CPO",.F.,.F.,{aPropostas,aItens})
	If ValType(aRetPE) == "A"
		aPropostas := aRetPE[1]
		aCamposPE  := aRetPE[2]
		aItens     := aRetPE[3]
		aCposProd  := aRetPE[4]
	EndIf
EndIf

nNumPag := Len(aPropostas)

oPanel0:= tPanel():New(0,0,,oDlg,,,,,,0,0)
oPanel0:Align := CONTROL_ALIGN_ALLCLIENT

// Cria instancia do fwlayer
oFWLayer := FWLayer():New()

// Inicializa componente passa a Dialog criada,o segundo parametro é para 
// criação de um botao de fechar utilizado para Dlg sem cabeçalho 		  
oFWLayer:Init(oPanel0,.F./*,.T.*/)

oPanel0:ReadClientCoors(.T.,.T.)
nAltura := oPanel0:nHeight

nPercent1 := (210 * 100) / nAltura
nPercent2 := 100 - nPercent1 

// Efetua a montagem das linhas das telas

oFWLayer:addLine("LINHA1",nPercent1,.T.)
oFWLayer:addLine("LINHA2",nPercent2,.F.)

// Efetua a montagem das colunas das telas
oFWLayer:AddCollumn("BOX1",34,.T.,"LINHA1")
oFWLayer:AddCollumn("BOX2",33,.T.,"LINHA1")
oFWLayer:AddCollumn("BOX3",33,.T.,"LINHA1")

oFWLayer:AddCollumn("BOX4",34,.T.,"LINHA2")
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

@ 47,2 SAY STR0074  OF oPanel1 PIXEL //"Valor Final"
@ 45,37 MSGET oVlrFinal VAR nVlrFinal SIZE 50,10 WHEN .F. PICTURE PesqPict("SC8","C8_TOTAL") OF oPanel1 PIXEL

@ 7,96 SAY RetTitle("C8_TPDOC") OF oPanel1 PIXEL
@ 5,120 MSCOMBOBOX cTpDoc ITEMS aItensC SIZE 68,14 WHEN aScan(aItens,{|x| x[9] == .F.  }) >0 OF oPanel1 PIXEL

@ 27,96 SAY STR0019 OF oPanel1 PIXEL//'Página'
@ 25,120 MSGET nPag SIZE 20,10 VALID nPag > 0 .And. nPag <= nNumPag .And. ;
			A161MovPag(aPropostas, @oBrowse2, @oBrowse3, nPag, @cFor1, @nProp1, @cCondPag1, @cTpFrete1, @nVlTot1,@cFor2, @nProp2, @cCondPag2, @cTpFrete2, @nVlTot2,@oPanel3,oBrowse1);
				 OF oPanel1 PIXEL

@ 27,143 SAY STR0020 OF oPanel1 PIXEL//'/'
@ 25,148 MSGET nNumPag SIZE 20,10 WHEN .F. OF oPanel1 PIXEL

TButton():Create(oPanel1,63,2,STR0021,{||A161HisPro(aItens[oBrowse1:At()][1])},85,13,,,,.T.,,STR0021,,,,)//STR0022//'Histórico do Produto (F4)'
TButton():Create(oPanel1,45,120,STR0023,{|| A161MovPag(aPropostas, @oBrowse2, @oBrowse3, IIF(nPag > 1,--nPag,1), @cFor1, @nProp1, @cCondPag1, @cTpFrete1, @nVlTot1,@cFor2, @nProp2, @cCondPag2, @cTpFrete2, @nVlTot2, @oPanel3,oBrowse1 )},67,13,,,,.T.,,STR0023,,,,)//STR0024//'Página Anterior (F5)'
TButton():Create(oPanel1,63,120,STR0025 ,{|| A161MovPag(aPropostas, @oBrowse2, @oBrowse3, IIF(Len(aPropostas) <= nPag,nPag,++nPag), @cFor1, @nProp1, @cCondPag1, @cTpFrete1, @nVlTot1,@cFor2, @nProp2, @cCondPag2, @cTpFrete2, @nVlTot2, @oPanel3,oBrowse1)},67,13,,,,.T.,,STR0025,,,,)//STR0026//'Próxima Página (F6)'

// Dados do PRIMEIRO fornecedor na tela
	if !Empty(aPropostas[1][1][1])
		cFor1 		:= aPropostas[1][1][1][3]
		nProp1		:= aPropostas[1][1][1][4]
		cCondPag1	:= aPropostas[1][1][1][5]
		cTpFrete1	:= A161DscFrt(aPropostas[1][1][1][6])
		nVlTot1	:= aPropostas[1][1][1][7] 
	Else
		oPanel3:lVisible := .F.
		oPanel6:lVisible := .F.
		SetKey( VK_F8,{||NIL} )
	EndIf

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
	cTpFrete2	:= A161DscFrt(aPropostas[1][2][1][6])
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

ADD COLUMN oColumn DATA { || IIf(oBrowse1:At()  > 0 .and. oBrowse1:At() <= Len(aItens) , aItens[oBrowse1:At(),1] ,Nil) } TITLE STR0041 HEADERCLICK { || .T. } OF oBrowse1//"Cod. Produto"
ADD COLUMN oColumn DATA { || IIf(oBrowse1:At()  > 0 .and. oBrowse1:At() <= Len(aItens) , aItens[oBrowse1:At(),8], Nil) } TITLE STR0042 	HEADERCLICK { || .T. }	OF oBrowse1//"Descrição"
ADD COLUMN oColumn DATA { || IIf(oBrowse1:At()  > 0 .and. oBrowse1:At() <= Len(aItens) , aItens[oBrowse1:At(),3], Nil) } TITLE STR0043 PICTURE PesqPict("SC8","C8_QUANT") HEADERCLICK { || .T. } OF oBrowse1//"Quantidade"
ADD COLUMN oColumn DATA { || IIf(oBrowse1:At()  > 0 .and. oBrowse1:At() <= Len(aItens) , aItens[oBrowse1:At(),4], Nil)} TITLE STR0044 HEADERCLICK { || .T. } OF oBrowse1//"UM"
ADD COLUMN oColumn DATA { || IIf(oBrowse1:At()  > 0 .and. oBrowse1:At() <= Len(aItens) , aItens[oBrowse1:At(),5], Nil) } TITLE STR0045 HEADERCLICK { || .T. } OF oBrowse1//"Necessidade"
ADD COLUMN oColumn DATA { || IIf(oBrowse1:At()  > 0 .and. oBrowse1:At() <= Len(aItens) , aItens[oBrowse1:At(),6], Nil) } TITLE STR0046 HEADERCLICK { || .T. } OF oBrowse1//"Entrega"
ADD COLUMN oColumn DATA { || IIf(oBrowse1:At()  > 0 .and. oBrowse1:At() <= Len(aItens) , aItens[oBrowse1:At(),7], Nil) } TITLE STR0047 PICTURE PesqPict("SC8","C8_TOTAL") HEADERCLICK { || .T. } OF oBrowse1//"Valor Final"

For nX := 1 To Len(aCposProd)
	If TAMSX3(aCposProd[nX])[3] == 'M'
		nCol := 12+nX
		ADD COLUMN oColumn DATA {||'Memo'} PICTURE '@!' TITLE RetTitle(aCposProd[nX]) SIZE 20 HEADERCLICK { || .T. } DOUBLECLICK {|| ShowBMemo(@aPropostas[nPag,1,2], @oBrowse1)}   OF oBrowse1
	Else 
		bBlocoPE := &( "{ || IIf(oBrowse1:At()  > 0 .and. oBrowse1:At() <= Len(aItens) , aItens[oBrowse1:At()," + cValToChar(nTamProd+nX) + "],Nil )}" )
		ADD COLUMN oColumn DATA bBlocoPE TITLE RetTitle(aCposProd[nX]) HEADERCLICK { || .T. } OF oBrowse1
	EndIf
Next nX

oBrowse1:bOnMove := {|oBrowse,nMoveType,nCursorPos,nQtdLinha,nVisbleRow| A161OnMove(oBrowse,nMoveType,nCursorPos,nQtdLinha,nVisbleRow,oBrowse1,oBrowse2,oBrowse3)}
oBrowse1:SetLineHeight(35) // Alterado para 35 para alinhar corretamente as linhas entre os 3 browses.

ACTIVATE FWBROWSE oBrowse1

// Carga de dados da primeira proposta na tela
DEFINE FWBROWSE oBrowse2 DATA ARRAY ARRAY aPropostas[nPag,1,2] NO CONFIG  NO REPORT NO LOCATE OF oPanel5
oBrowse2:AddMarkColumns( { || IIf(oBrowse2:At()  > 0 .and. oBrowse2:At() <= Len(aItens) , IIf( aPropostas[nPag,1,2,oBrowse2:At(),1], "AVGLBPAR1","" ) ,Nil)},;
						    { || IIf(oBrowse2:At()  > 0 .and. oBrowse2:At() <= Len(aItens) , A161DesMark(nPag,1,oBrowse2:At(),@aPropostas,@aItens,oBrowse1,oBrowse2,oBrowse3,.F.),Nil),;
						    								nVlrFinal:= A161CalTot(aItens),oVlrFinal:Refresh()},;
						    { || A161MarkAll(nPag,1,@aPropostas,@aItens,oBrowse1,oBrowse2,oBrowse3),;
						    								nVlrFinal:= A161CalTot(aItens),oVlrFinal:Refresh()})
						    
ADD COLUMN oColumn DATA { || IIf(oBrowse2:At()  > 0 .and. oBrowse2:At() <= Len(aItens) , IIf(!Empty(aPropostas[nPag,1,2,oBrowse2:At(),2]),Transform(aPropostas[nPag,1,2,oBrowse2:At(),4], PesqPict("SC8","C8_TOTAL")),''),Nil)} TITLE STR0048 SIZE 20 HEADERCLICK { || .T. } OF oBrowse2//'Valor Total'
ADD COLUMN oColumn DATA { || IIf(oBrowse2:At()  > 0 .and. oBrowse2:At() <= Len(aItens) , aPropostas[nPag,1,2,oBrowse2:At(),5],Nil) } PICTURE PesqPict("SC8","C8_DATPRF") Type 'D' TITLE STR0046 SIZE 20 HEADERCLICK { || .T. } OF oBrowse2//'Entrega'
ADD COLUMN oColumn DATA {||'Memo'} PICTURE '@!' TITLE RetTitle("C8_OBS") SIZE 20 HEADERCLICK { || .T. } DOUBLECLICK {|| ShowBMemo(@aPropostas[nPag,1,2], @oBrowse2)}   OF oBrowse2

For nX := 1 To Len(aCamposPE)
	If TAMSX3(aCamposPE[nX])[3] == 'M'
		nCol := 12+nX
		ADD COLUMN oColumn DATA {||'Memo'} PICTURE '@!' TITLE RetTitle(aCamposPE[nX]) SIZE 20 HEADERCLICK { || .T. } DOUBLECLICK {|| ShowBMemo(@aPropostas[nPag,1,2], @oBrowse2)}   OF oBrowse2
	Else 
		bBlocoPE := &( "{ || aPropostas[nPag,1,2,oBrowse2:At()," + cValToChar(nTamProp+nX) + "] }" )
		ADD COLUMN oColumn DATA bBlocoPE PICTURE PesqPict("SC8",aCamposPE[nX]) TITLE RetTitle(aCamposPE[nX]) SIZE 20 HEADERCLICK { || .T. } OF oBrowse2
	EndIf
Next nX

oBrowse2:bOnMove := {|oBrowse,nMoveType,nCursorPos,nQtdLinha,nVisbleRow| A161OnMove(oBrowse,nMoveType,nCursorPos,nQtdLinha,nVisbleRow,oBrowse1,oBrowse2,oBrowse3)}
oBrowse2:SetLineHeight(35) // Alterado para 35 para alinhar corretamente as linhas entre os 3 browses.
oBrowse2:SetBlkBackColor({||IIf(oBrowse2:At()  > 0 .and. oBrowse2:At() <= Len(aItens) ,  IIf(Empty(aPropostas[nPag,1,2,oBrowse2:At(),5]), CLR_LIGHTGRAY, Nil) ,Nil)})

ACTIVATE FWBROWSE oBrowse2

// Carga de dados da segunda proposta na tela
DEFINE FWBROWSE oBrowse3 DATA ARRAY ARRAY aPropostas[nPag,2,2] NO CONFIG  NO REPORT NO LOCATE OF oPanel6
	oBrowse3:AddMarkColumns(	{ || IIf(oBrowse3:At()  > 0 .and. oBrowse3:At() <= Len(aItens),IIf( !Empty(aPropostas[nPag,2,2]) .And. aPropostas[nPag,2,2,oBrowse3:At(),1], 'AVGLBPAR1','' ),Nil) },;
							   	{ || A161DesMark(nPag,2,oBrowse3:At(),@aPropostas,@aItens,oBrowse1,oBrowse2,oBrowse3,.F.),;
							   								nVlrFinal:= A161CalTot(aItens), oVlrFinal:Refresh()},;
								{ || A161MarkAll(nPag,2,@aPropostas,@aItens,oBrowse1,oBrowse2,oBrowse3),;
															nVlrFinal:= A161CalTot(aItens), oVlrFinal:Refresh()})
															
ADD COLUMN oColumn DATA { || IIf(oBrowse3:At()  > 0 .and. oBrowse3:At() <= Len(aItens),IIf(!Empty(aPropostas[nPag,2,2]) .And. !Empty(aPropostas[nPag,2,2,oBrowse3:At(),2]),Transform(aPropostas[nPag,2,2,oBrowse3:At(),4], PesqPict("SC8","C8_TOTAL")),''),Nil) } TITLE STR0048 SIZE 20 HEADERCLICK { || .T. } OF oBrowse3//'Valor Total'
ADD COLUMN oColumn DATA { || IIf(oBrowse3:At()  > 0 .and. oBrowse3:At() <= Len(aItens),IIf(!Empty(aPropostas[nPag,2,2]),aPropostas[nPag,2,2,oBrowse3:At(),5],''),Nil) } PICTURE PesqPict("SC8","C8_DATPRF") TITLE STR0046 SIZE 20 HEADERCLICK { || .T. } OF oBrowse3//'Entrega'															
ADD COLUMN oColumn DATA {||'Memo'} PICTURE '@!' TITLE RetTitle("C8_OBS") SIZE 20 HEADERCLICK { || .T. } DOUBLECLICK {|| ShowBMemo(@aPropostas[nPag,2,2], @oBrowse3)}   OF oBrowse3

For nX := 1 To Len(aCamposPE)
	If TAMSX3(aCamposPE[nX])[3] == 'M'
		nCol := 12+nX
		ADD COLUMN oColumn DATA {||'Memo'} PICTURE '@!' TITLE RetTitle(aCamposPE[nX]) SIZE 20 HEADERCLICK { || .T. } DOUBLECLICK {|| ShowBMemo(@aPropostas[nPag,2,2], @oBrowse3)}   OF oBrowse3
	Else 
		bBlocoPE := &( "{ || aPropostas[nPag,2,2,oBrowse3:At()," + cValToChar(nTamProp+nX) + "] }" )
		ADD COLUMN oColumn DATA bBlocoPE PICTURE PesqPict("SC8",aCamposPE[nX]) TITLE RetTitle(aCamposPE[nX]) SIZE 20 HEADERCLICK { || .T. } OF oBrowse3
	EndIf
Next nX

oBrowse3:bOnMove := {|oBrowse,nMoveType,nCursorPos,nQtdLinha,nVisbleRow| A161OnMove(oBrowse,nMoveType,nCursorPos,nQtdLinha,nVisbleRow,oBrowse1,oBrowse2,oBrowse3)}
oBrowse3:SetLineHeight(35) // Alterado para 35 para alinhar corretamente as linhas entre os 3 browses.
oBrowse3:SetBlkBackColor({|| IIf(oBrowse3:At()  > 0 .and. oBrowse3:At() <= Len(aItens),IIf(Empty(aPropostas[nPag,2,2,oBrowse3:At(),5]), CLR_LIGHTGRAY, Nil),Nil) })


ACTIVATE FWBROWSE oBrowse3

// -----------------------------------------------------------------------
// Sugestão do Vencedor
// -----------------------------------------------------------------------
If lSugere
	If mvPAR05 == 0 .And. mvPAR06 == 0 .And. mvPAR07 == 0 
		Help("",1,"A161CotVen",,STR0084,4,1)	
	Else
		A161CotVen(aItens,aPropostas,oBrowse1,oBrowse2,oBrowse3)
	EndIf
EndIf

If ExistBlock("MT161PRO")
	aPropPE := ExecBlock("MT161PRO",.F.,.F.,{aPropostas})
	If ( ValType(aPropPE) == "A" )
		aPropostas := aClone(aPropPE)
		
		oBrowse1:Refresh(.F.) // .F. para nao posicionar no primeiro registro apos a atualizacao.
		oBrowse2:Refresh(.F.) // .F. para nao posicionar no primeiro registro apos a atualizacao.
		oBrowse3:Refresh(.F.) // .F. para nao posicionar no primeiro registro apos a atualizacao.
	EndIf
EndIf

nVlrFinal:= A161CalTot(aItens)

oPanel1:Refresh()
oVlrFinal:Refresh() // Atualiza o campo Valor Final.

Return


//-------------------------------------------------------------------
/*{Protheus.doc} A161OnMove
Função responsavel por atualizar cursor nas linhas do Browser
@author antenor.silva
@since 28/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function A161OnMove(oBrowse,nMoveType,nCursorPos,nQtdLinha,nVisbleRow,oBrowse1,oBrowse2,oBrowse3)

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
Local cMT161CIT	:= ''

Local lWin 		:= .F.
Local lFim 		:= .F.
Local lGrdOk 		:= .F.

Local aRefImpos 	:= {}

Local nP     := 0
Local nR     := 0
Local nI     := 0
Local nDif   := 0
Local nPosId := 0

Local aPags   := {} // Armazena a pagina e proposta utilizada para cada fornecedor.
Local nArmPg  := 0 // Controle do AScan.
Local nUltPag := 0 // Ultima pagina utilizada por um fornecedor.
Local nUltPro := 0 // Ultima proposta utilizada por um fornecedor.

Local aAreaSC8 := SC8->(GetArea())

SC8->(dbSetOrder(1))

//Query que retorna quantidade de propostas
BeginSQL Alias "SC8PRO"			
	SELECT DISTINCT C8_FORNECE,C8_LOJA,C8_NUMPRO, C8_FORNOME
	FROM %Table:SC8%
	WHERE %NotDel% AND
		C8_FILIAL = %xFilial:SC8% AND
		C8_NUM = %Exp:cNum%		
EndSQL
Do While SC8PRO->(!EOF())
	nNumPro += 1
	SC8PRO->(dbSkip())
EndDo
SC8PRO->(dbCloseArea())

//Query que organiza as cotações para o Array
cQuery := "SELECT C8_PRODUTO, "
cQuery += "R_E_C_N_O_ SC8REC, "
cQuery += "C8_IDENT, "
cQuery += "C8_ITEMGRD, "
cQuery += "C8_NUMPRO, "
cQuery += "C8_QUANT, "
cQuery += "C8_UM, "
cQuery += "C8_DATPRF, "
cQuery += "C8_FILENT, "
cQuery += "C8_NUMPED, "
cQuery += "C8_NUMCON, "
cQuery += "C8_FORNECE, "
cQuery += "C8_LOJA, "
cQuery += "C8_ITEM, "
cQuery += "C8_NUM, "
cQuery += "C8_COND, "
cQuery += "C8_FORNOME, "
cQuery += "C8_TPFRETE, "
cQuery += "C8_PRAZO, "
cQuery += "C8_ITEMSC "
cQuery += "FROM " + RetSQLName("SC8") + " "
cQuery += "WHERE D_E_L_E_T_ = ' ' AND "
cQuery += "C8_FILIAL = '" + xFilial("SC8") + "' AND "
cQuery += "C8_NUM = '" + cNum + "' "

If ExistBlock("MT161CIT")
	cMT161CIT := ExecBlock( "MT161CIT", .f., .f.)
	cQuery +=  IIF(VALTYPE(cMT161CIT) == 'C',cMT161CIT,'')
Endif

cQuery += "ORDER BY C8_IDENT, C8_PRODUTO, C8_NUMPRO, C8_FORNECE, C8_LOJA, C8_FORNOME"

cQuery := ChangeQuery(cQuery)

AtuForNome(cQuery)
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
		
		nPosRef1 += 10
		nPosRef2 := At(",", SubStr(SX3->X3_VALID, nPosRef1)) - 2

		AAdd(aRefImpos,{"SC8", SX3->X3_CAMPO, SubStr(SX3->X3_VALID, nPosRef1, nPosRef2)})
		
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
//aItens[n,10]: Fornecedor
//aItens[n,11]: Loja
//aItens[n,12]: Item
//aItens[n,13]: Numero da proposta
//aItens[n,14]: Item da solicitacao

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
//aPropostas[n,p,2,x]		: Itens da proposta 
//aPropostas[n,p,2,x,1]		: Flag vencendor (lWin)
//aPropostas[n,p,2,x,2]		: Item (SC8->C8_ITEM)
//aPropostas[n,p,2,x,3]		: Cod produto (SC8->C8_PRODUTO)
//aPropostas[n,p,2,x,4]		: Valor total (nCusto)
//aPropostas[n,p,2,x,5]		: Data de entrega ((DATE()+SC8->C8_PRAZO))
//aPropostas[n,p,2,x,6]		: Observa��es (SC8->C8_OBS)
//aPropostas[n,p,2,x,7]		: Filial Entrega (SC8->C8_FILENT)
//aPropostas[n,p,2,x,8]		: Flag finalizado (lFim) 
//aPropostas[n,p,2,x,9]		: Recno SC8 (SC8->(Recno()))
//aPropostas[n,p,2,x,10]	: Ident. (SC8->C8_IDENT)
//aPropostas[n,p,2,x,11]	: Total de Itens da Cota��o (Len(aItens))
//aPropostas[n,p,2,x,12]	: Nro. da Proposta (SC8->C8_NUMPRO)

/*------- -------------------------------------- --------*/
//Adiciona Array com quantidade de páginas, propostas e cabeçalho e itens de proposta pra cada
For nX := 1 To nPg	
	aAdd(aPropostas,{{{},{}},{{},{}}})
Next nX

// Variaveis de controle da pagina e proposta na tela.
nPag    := 1
nProp   := 1
nUltPag := nPag
nUltPro := nProp

//Array de Itens na grid de Produtos
While SC8MAPA->(!EOF())
	
	//Quebra do While de Propostas
	cQuebra := SC8MAPA->(C8_PRODUTO)
	
	While !SC8MAPA->(EOF()) .And. SC8MAPA->(C8_PRODUTO) == cQuebra
		
		SC8->(DbGoTo(SC8MAPA->SC8REC))
		
		cProduto := SC8MAPA->C8_PRODUTO
		
		If SC8->C8_GRADE == 'S'
			MatGrdPrRf(@cProduto, .T.)
			
			cDesc := MaGetDescGrd(cProduto) //Recupera nome do produto
				
		Else
			
			cDesc := Posicione("SC1", 1, xFilial("SC1")+SC8->C8_NUMSC+SC8->C8_ITEMSC, "C1_DESCRI")
			
		EndIf
		
		nPosPro := AScan(aItens, {|i| i[1] + i[2] == SC8MAPA->C8_PRODUTO + SC8MAPA->C8_IDENT})
		
		If nPosPro == 0
			
			AAdd(aItens, {cProduto, SC8MAPA->C8_IDENT, SC8MAPA->C8_QUANT, SC8MAPA->C8_UM, SToD(SC8MAPA->C8_DATPRF), SC8MAPA->C8_FILENT, 0, cDesc, !Empty(SC8MAPA->C8_NUMPED), SC8MAPA->C8_FORNECE, SC8MAPA->C8_LOJA, SC8MAPA->C8_ITEM, SC8MAPA->C8_NUMPRO, SC8MAPA->C8_ITEMSC })
			
		Else
			
			If aItens[nPosPro][10] == SC8MAPA->C8_FORNECE .And. !Empty(SC8MAPA->C8_FORNECE) .And. aItens[nPosPro][11] == SC8MAPA->C8_LOJA .And. !Empty(SC8MAPA->C8_LOJA) .And. aItens[nPosPro][13] == SC8MAPA->C8_NUMPRO
				
				AAdd(aItens, {cProduto, SC8MAPA->C8_IDENT, SC8MAPA->C8_QUANT, SC8MAPA->C8_UM, SToD(SC8MAPA->C8_DATPRF), SC8MAPA->C8_FILENT, 0, cDesc, !Empty(SC8MAPA->C8_NUMPED), SC8MAPA->C8_FORNECE, SC8MAPA->C8_LOJA, SC8MAPA->C8_ITEM, SC8MAPA->C8_NUMPRO, SC8MAPA->C8_ITEMSC })
				
			EndIf
			
		EndIf
		
		// Controle de paginas para o caso de produtos cotados somente para alguns fornecedores dentro da mesma cotacao.
		nArmPg := AScan(aPags, {|f| f[1] == SC8MAPA->C8_FORNECE .And. f[2] == SC8MAPA->C8_LOJA .And. f[5] == SC8MAPA->C8_NUMPRO .AND. f[6] == SC8MAPA->C8_FORNOME})
		
		If nArmPg == 0 .Or. (nArmPg > 0 .And. Empty(SC8MAPA->C8_FORNECE) .And. Empty(SC8MAPA->C8_LOJA) .AND. Empty(SC8MAPA->C8_FORNOME))
			
			nPag  := nUltPag
			nProp := nUltPro
			
			If !(nPag == 1 .And. Len(aPags) == 0)
				
				If nProp == 1
					
					nProp := 2
					
				Else
					
					nPag++
					
					nProp := 1
					
				EndIf
				
			EndIf
			
			AAdd(aPags, {SC8MAPA->C8_FORNECE, SC8MAPA->C8_LOJA, nPag, nProp, SC8MAPA->C8_NUMPRO, SC8MAPA->C8_FORNOME })
			
			nUltPag := nPag
			nUltPro := nProp
			
		Else
			
			nPag  := aPags[nArmPg][3] 
			nProp := aPags[nArmPg][4]
			
		EndIf
		
		//Adiciona posição no Array na primeira passagem
		If Empty(SC8MAPA->C8_ITEMGRD) .Or. SC8MAPA->C8_ITEMGRD == StrZero(1, Len(SC8MAPA->C8_ITEMGRD))
			
			AAdd(aPropostas[nPag, nProp, 2], {})
			
		EndIf		
		
		//Tratamento para Preenche Array de aPropostas
		SC8->(DbSetOrder(1))
		If SC8->(DbSeek(xFilial("SC8")+cNum+SC8MAPA->(C8_FORNECE+C8_LOJA+C8_ITEM+C8_NUMPRO+C8_ITEMGRD)))
		
			//Tratamento para quando possuir mais de um fornecedor novo na cotação
			If SC8->(Recno()) <> SC8MAPA->SC8REC
				SC8->(DbGoTo(SC8MAPA->SC8REC))
			Endif
			
			//Inicia o Valor
			lWin := .F.
			lFim := .F.
			
			//Verifica se tem numero de pedido e marca como vencedor
			If !Empty(SC8->C8_NUMPED) .Or. !Empty(SC8->C8_NUMCON)
				
				//Marca como Finalizado
				lFim := .T.
				
				//Marca como Vencedor/Perdedor				
				If SC8->C8_NUMPED # Replicate('X', Len(SC8->C8_NUMPED)) .Or.;
					(SC8->C8_NUMCON # Replicate('X', Len(SC8->C8_NUMCON)) .And. !Empty(SC8->C8_NUMCON))
					
					lWin := .T.
					
				Else
					
					lWin := .F.
										
				EndIf
				
			EndIf
			
			//Calcula o Custo para o valor total do produto
			MaFisIni(SC8->C8_FORNECE, SC8->C8_LOJA, "F", "N", "R")
			MaFisIniLoad(1)
			
			For nY := 1 To Len(aRefImpos)
				
				MaFisLoad(aRefImpos[nY, 3], SC8->(FieldGet(FieldPos(aRefImpos[nY, 2]))), 1)
				
			Next nY
			
			MaFisEndLoad(1)
			
			nCusto := Ma160Custo("SC8",1)
			
			MaFisEnd()
			
			// Tratamento para adicionar cabeçalho somente uma vez
			If Empty(aPropostas[nPag, nProp, 1])
				
				//Recupera condição de pagamento
				cPgto := Posicione("SE4", 1, xFilial("SE4")+SC8->C8_COND, "E4_DESCRI")
				
				//Preenche Array do Cabeçalho
				aPropostas[nPag, nProp, 1] := {SC8->C8_FORNECE, SC8->C8_LOJA, SC8->C8_FORNOME, SC8->C8_NUMPRO, cPgto, SC8->C8_TPFRETE, 0}
				
			EndIf
			
			//Tratamento para Itens de Grade
			If SC8->C8_GRADE == 'S'
				
				cCodRef := SC8->C8_PRODUTO
				cFrnRef := SC8->C8_FORNECE
				cLojRef := SC8->C8_LOJA
				
				lReferencia := MatGrdPrRf(@cCodRef, .T.)
				
				//Caso exista Item de Grade, apenas soma nCusto ao produto existente na Proposta				
				If !Empty(aPropostas[nPag, nProp, 2]) .And. !Empty(aPropostas[nPag, nProp, 2, 1]) .And. Type("aPropostas[nPag, nProp, 2, 3]") <> 'U' .And. (nPosRef := AScan(aPropostas[nPag, nProp, 2], {|x| x[3] == cCodRef} )) > 0
					
					aPropostas[nPag, nProp, 2, nPosRef, 4] += nCusto
					
					//Soma nCusto no Valor total do Cabeçalho
					aPropostas[nPag, nProp, 1, 7] += nCusto
					
				Else
					
					//Preenche Array dos Produtos de cada proposta
					aTail(aPropostas[nPag, nProp, 2]) := {lWin, SC8->C8_ITEM, cCodRef, nCusto, (DATE()+SC8->C8_PRAZO), SC8->C8_OBS, SC8->C8_FILENT, lFim, SC8->(Recno()), SC8->C8_IDENT, Len(aItens), SC8->C8_NUMPRO}
					
					//Soma nCusto no Valor total do Cabeçalho
					aPropostas[nPag, nProp, 1, 7] += nCusto
					
				EndIf
				
			Else
				
				//Preenche Array dos Produtos de cada proposta						
				aTail(aPropostas[nPag, nProp, 2]) := {lWin, SC8->C8_ITEM, SC8->C8_PRODUTO, nCusto, (DATE()+SC8->C8_PRAZO), SC8->C8_OBS, SC8->C8_FILENT, lFim, SC8->(Recno()), SC8->C8_IDENT, Len(aItens), SC8->C8_NUMPRO}
				
				//Soma nCusto no Valor total do Cabeçalho
				aPropostas[nPag, nProp, 1, 7] += nCusto
				
			EndIf
			
		ElseIf Empty(SC8MAPA->C8_ITEMGRD)
			
			//Preenche Vazio Array de aProspostas, caso não hava o produto para aquela proposta
			aTail(aPropostas[nPag, nProp, 2]) := {.F., SC8->C8_ITEM, SC8->C8_PRODUTO, 0, CToD('//'), '', '', .F., 0, SC8->C8_IDENT, Len(aItens)}
			
		EndIf
		
		If lWin
			
			aItens[Len(aItens), 7] := aPropostas[nPag, nProp, 2, Len(aPropostas[nPag, nProp, 2]), 4]
			
		EndIf
		
		//Preenche variáveis para verificar se é uma proposta (fornecedor) diferente
		cAtuPos := SC8MAPA->(C8_FORNECE+C8_LOJA+C8_NUMPRO)
		
		//Skip para a próxima linha da busca
		SC8MAPA->(DbSkip())
		
	EndDo
		
EndDo

// Tratamento para incluir linhas em branco no array aProposta, pois podemos ter uma proposta com mais produtos do que a outra e itens que n�o pertencem a todas as propostas
For nP := 1 To Len(aPropostas)
	For nR := 1 To Len(aPropostas[nP])
		If Len(aPropostas[nP][nR][2]) < Len(aItens)
			aAux := {}
			// Varre o array de itens
			For nI := 1 To Len(aItens)
				//Busca pela posicao do item na proposta
				nPosId := AScan(aPropostas[nP, nR, 2], {|i| i[10] == aItens[nI][2]  })
				If nPosId > 0 //Caso encontre o item na proposta, adiciona no array auxiliar
					aAdd(aAux,aPropostas[nP, nR, 2, nPosId])
				Else// Caso nao encontre, adiciona uma linha em branco
					aAdd(aAux,{.F., aItens[nI][2] , aItens[nI][1], 0, CToD('//'), '', '', .F., 0, '', 0, ''})
				EndIf
			Next nI
			//Substitui o array da proposta, pelo array organizado
			aPropostas[nP, nR, 2] := aClone(aAux)	
		EndIf
	Next nR
Next nP

SC8MAPA->(DbCloseArea())

SC8->(RestArea(aAreaSC8))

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
Function A161GerDoc(aItens,aPropostas,nTipDoc)
Local cAliasSC8	:= 'SC8'
Local cProduto	:= ''
Local cVencedor	:= ''
Local cSeek		:= ''
Local cNumCot		:= SC8->C8_NUM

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
Local aSC8			:= {}
Local aWinProp	:= {}
Local aButtons	:= {}
Local aArea		

Local lRet			:= .T.
Local lExit		:= .F.
Local lClicB		:= A131VerInt()
Private cCadastro	:= STR0052//'Cadastro de Fornecedores'
Private aHeadSCE	:= {}
SX3->(dbSetOrder(1))
SX3->(dbSeek("SCE"))
While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == "SCE"
	If ( X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL ) .Or. AllTrim(SX3->X3_CAMPO) == "CE_NUMPRO"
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
	SX3->(dbSkip())
EndDo
//	Adiciona os campos de Alias e Recno
ADHeadRec("SCE",aHeadSCE)

//Realiza preenchimento no array aSC8 para utilização na função MaAvalCOT.

For nX:= 1 To Len(aItens)
	
	If !aItens[nX,9]
		AADD(aSC8,{} 		)
		AADD(aWinProp,{}	)
		
		nItem 	:= Len(aSC8)
		nWin 	:= Len(aWinProp)
		
		For nY:= 1 To Len(aAux)	 //Array aPropostas desconsiderando paginas
			For nZ:= 1 To Len(aAux[nY,2]) //Array de Itens das aPropostas
				If aItens[nX,2] == aAux[nY,2,nZ,10]	//Verifico se existe proposta para o item posicionado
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
								
							AADD(aSC8[nItem,nIProp],{'C8_ITEM'		, SC8->C8_ITEM		} )
							AADD(aSC8[nItem,nIProp],{'C8_NUMPRO'	, SC8->C8_NUMPRO		} )
							AADD(aSC8[nItem,nIProp],{'C8_PRODUTO'	, SC8->C8_PRODUTO		} )
							AADD(aSC8[nItem,nIProp],{'C8_COND'		, SC8->C8_COND		} )
							AADD(aSC8[nItem,nIProp],{'C8_FORNECE'	, SC8->C8_FORNECE		} )
							AADD(aSC8[nItem,nIProp],{'C8_LOJA'		, SC8->C8_LOJA		} )
							AADD(aSC8[nItem,nIProp],{'C8_NUM'		, SC8->C8_NUM			} )
							AADD(aSC8[nItem,nIProp],{'C8_ITEMGRD'	, SC8->C8_ITEMGRD		} )
							AADD(aSC8[nItem,nIProp],{'C8_NUMSC'	, SC8->C8_NUMSC		} )
							AADD(aSC8[nItem,nIProp],{'C8_ITEMSC'	, SC8->C8_ITEMSC		} )	
							AADD(aSC8[nItem,nIProp],{'C8_FILENT'	, SC8->C8_FILENT		} )				
							AADD(aSC8[nItem,nIProp],{'C8_DATPRF'	, SC8->C8_DATPRF		} )
							AADD(aSC8[nItem,nIProp],{'C8_OBS'		, aAux[nY, 2, nZ, 6]	} )
							AADD(aSC8[nItem,nIProp],{'SC8RECNO'	, SC8->(Recno())		} )		
							If !aAux[nY,2,nZ,8] //Flag de Finalizado
								aitem := array(Len(aHeadSCE)) 
								nIWin := Len(aSC8[nWin])
					
								nPosCE 		:= AScan(aHeadSCE, {|x| x[2] == "CE_NUMPRO"})
								If nPosCE <> 0 .and. nPosCE <= 12
									aItem[nPosCE] := SC8->C8_NUMPRO
								EndIf
								
								nPosCE 		:= AScan(aHeadSCE, {|x| x[2] == "CE_QUANT"})
								If nPosCE <> 0 .and. nPosCE <= 12
									If cVencedor == SC8->(C8_FORNECE+C8_LOJA) .and. aAux[nY,2,nZ,1] 			//Verifica se é o fornecedor vencedor posicionado
										aItem[nPosCE] := SC8->C8_QUANT
										cVencedor:= ''
										aAux[nY,2,nZ,1] :=.F.
									Else
										aItem[nPosCE]   := 0				 		 //CE_QUANT com quantidade zero para marcar XXXXXXXX
										cVencedor:= ''
									EndIf
								EndIf
								
								nPosCE 		:= AScan(aHeadSCE, {|x| x[2] == "CE_FORNECE"})
								If nPosCE <> 0 .and. nPosCE <= 12
									aItem[nPosCE] := SC8->C8_FORNECE
								EndIf
								
								nPosCE 		:= AScan(aHeadSCE, {|x| x[2] == "CE_LOJA"})
								If nPosCE <> 0 .and. nPosCE <= 12
									aItem[nPosCE] := SC8->C8_LOJA
								EndIf
								
								nPosCE 		:= AScan(aHeadSCE, {|x| x[2] == "CE_MOTIVO"})
								If nPosCE <> 0 .and. nPosCE <= 12
									aItem[nPosCE] := SC8->C8_MOTIVO
								EndIf
								
								nPosCE 		:= AScan(aHeadSCE, {|x| x[2] == "CE_ENTREGA"})
								If nPosCE <> 0 .and. nPosCE <= 12
									If mvPAR08 == 2
										aItem[nPosCE] := SC8->C8_DATPRF
									Else
										aItem[nPosCE] := (Date()+SC8->C8_PRAZO)
									EndIf
								EndIf
								
								nPosCE 		:= AScan(aHeadSCE, {|x| x[2] == "CE_REGIST"})
								If nPosCE <> 0 .and. nPosCE <= 12
									aItem[nPosCE] := 0
								EndIf
								
								nPosCE 		:= AScan(aHeadSCE, {|x| x[2] == "CE_ITEMGRD"})
								If nPosCE <> 0 .and. nPosCE <= 12
									aItem[nPosCE] := SC8->C8_ITEMGRD
								EndIf
						
								nPosCE 		:= AScan(aHeadSCE, {|x| x[2] == "CE_ITEMCOT"})
								If nPosCE <> 0 .and. nPosCE <= 12
									aItem[nPosCE] := SC8->C8_ITEM
								EndIf
								
								nPosCE 		:= AScan(aHeadSCE, {|x| x[2] == "CE_NUMCOT"})
								If nPosCE <> 0 .and. nPosCE <= 12
									aItem[nPosCE] := SC8->C8_NUM
								EndIf

								nPosCE 		:= AScan(aHeadSCE, {|x| x[2] == "CE_ALI_WT"})
								If nPosCE <> 0
									aItem[nPosCE] :=  'SC8'
								EndIf

								nPosCE 		:= AScan(aHeadSCE, {|x| x[2] == "CE_REC_WT"})
								If nPosCE <> 0
									aItem[nPosCE] := SC8->(Recno())							
								EndIf

							   AADD(aWinProp[nWin],aItem )
							EndIf
							If !lReferencia
								Exit
							Else
								SC8->(dbSkip())
								lExit:= .T.
							EndIf							
						EndDo	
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

aArea := GetArea()
Begin Transaction

	If nTipDoc == 1
		//Pedido de Compra
		If lRet .And. Len(aSC8) > 0 .And. ( MaAvalCOT(cAliasSC8, nEvento, aSC8, aHeadSCE, aWinProp, iif(mvPAR08==2,.T.,.F.), Nil, {|| .T.}) ) //Executa função que gera pedidos de compra.
			EvalTrigger()
			While ( GetSX8Len() > nSaveSX8 )
				ConfirmSx8()		
			EndDo
		Else
			While ( GetSX8Len() > nSaveSX8 )
				RollBackSx8()
			EndDo
		EndIf          		
	Else
		If lRet .And. A161Cntr(aWinProp)
			While ( GetSX8Len() > nSaveSX8 )
					ConfirmSx8()		
			EndDo
		Else
			While ( GetSX8Len() > nSaveSX8 )
				RollBackSx8()
			EndDo
		EndIf
	EndIf 	

	//Ponto de entrada para Workflow
	If ExistBlock( "MT160WF" )
		SC8->(dbSetOrder(1))
		SC8->(dbSeek(xFilial("SC8")+cNumCot))
		ExecBlock( "MT160WF", .f., .f., { cNumCot } )
	EndIf 	

	SC8->(dbSetOrder(4))
	SC8->(dbSeek(xFilial("SC8")+cNumCot))
	While !SC8->(Eof()) .AND. SC8->C8_NUM == cNumCot
		RecLock("SC8",.F.)
			SC8->C8_TPDOC := CvalToChar(nTipDoc)
		MsUnlock()
		SC8->(dbSkip())
	EndDo
End Transaction 

If lClicB
	A311RegCot(cNumCot,2)
Endif
RestArea( aArea )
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

	If xPergunte("FIC030",.T.) 	
		Finc030("Fc030Con")
	EndIf

	xPergunte("MTA161",.F.)		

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
Static Function A161DesMark(nPag,nProp,nLinha,aPropostas,aItens,oBrowse1,oBrowse2,oBrowse3,lObs)
Local nX := 0
Local nY := 0
Local nZ := 0
Local aAux	:= {}
lMarkVenc := .F.

If !lObs
	lMarkVenc := .T.
EndIf

If !Empty(aPropostas[nPag,nProp,2,nLinha,2])
	If aPropostas[nPag, nProp, 2, nLinha, 4] > 0
		If !aPropostas[nPag,nProp,2,nLinha,8] //Verifica se na linha selecionada existe algum flag de finalizado.
			aPropostas[nPag,nProp,2,nLinha,1]:= !aPropostas[nPag,nProp,2,nLinha,1]
			If lObs
				
				aPropostas[nPag,nProp,2,nLinha,6]:= AllTrim(aPropostas[nPag,nProp,2,nLinha,6]) // ENCERRADO AUTOMATICAMENTE
				
			EndIf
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
		
			If SuperGetMV("MV_PCOINTE",.F.,"2")=="1"
				SC8->(dbGoTo(aPropostas[nPag,nProp,2,nLinha,9]))
				SC1->(DbSetOrder(1))
				SC1->(dbSeek(xFilial("SC1")+SC8->(C8_NUMSC+C8_ITEMSC)))
				If !A161PcoVld(!aPropostas[nPag,nProp,2,nLinha,1])
					PcoFreeBlq('000051')
					PcoFreeBlq('000052')
					
					aPropostas[nPag,nProp,2,nLinha,1] := .F.
					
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
			EndIf
			
		EndIf
		
		oBrowse1:Refresh(.F.) // .F. para nao posicionar no primeiro registro apos a atualizacao.
		oBrowse2:Refresh(.F.) // .F. para nao posicionar no primeiro registro apos a atualizacao.
		oBrowse3:Refresh(.F.) // .F. para nao posicionar no primeiro registro apos a atualizacao.
		
	Endif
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
Local lDesmark := .F.

For nX :=1 To Len(aPropostas[nPag,nProp,2])
	If !aPropostas[nPag,nProp,2,nX,1]
		lDesmark := .T.
	EndIf
Next nX

For nX :=1 To Len(aPropostas[nPag,nProp,2])	
	If !aPropostas[nPag,nProp,2,nX,8] .And. !Empty(aPropostas[nPag,nProp,2,nX,2])
		If lDesmark
			If !aPropostas[nPag,nProp,2,nX,1]
				A161DesMark(nPag,nProp,nX,@aPropostas,@aItens,oBrowse1,oBrowse2,oBrowse3,.F.)
			Endif
		Else
			If aPropostas[nPag,nProp,2,nX,1]
				A161DesMark(nPag,nProp,nX,@aPropostas,@aItens,oBrowse1,oBrowse2,oBrowse3,.F.)
			Endif
		Endif
	EndIf
Next nX


oBrowse1:Refresh(.F.)
oBrowse2:Refresh(.F.)
oBrowse3:Refresh(.F.)
	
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
 
	If !Empty(aPropostas[nPagina][1][1]) // Comentado, pois esta impedindo o avanco das paginas em alguns casos.
       		lTam := !Empty(aPropostas[nPagina,2,1])

		oBrowse2:SetArray(aPropostas[nPagina,1,2])
       		oBrowse2:Refresh(.F.) // .F. para nao posicionar no primeiro registro apos a atualizacao.
              	
		cFor1 		:= aPropostas[nPagina][1][1][3]
		nProp1		:= aPropostas[nPagina][1][1][4]
		cCondPag1	:= aPropostas[nPagina][1][1][5]
		cTpFrete1	:= A161DscFrt(aPropostas[nPagina][1][1][6])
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
			oBrowse3:Refresh(.F.) // .F. para nao posicionar no primeiro registro apos a atualizacao.
			SetKey( VK_F8,{||A161HisForn(aPropostas[nPagina][2][1][1],aPropostas[nPagina][2][1][2])})	
	          	
	       cFor2 		:= aPropostas[nPagina][2][1][3]
			nProp2		:= aPropostas[nPagina][2][1][4]
			cCondPag2	:= aPropostas[nPagina][2][1][5]
			cTpFrete2	:= A161DscFrt(aPropostas[nPagina][2][1][6])
			nVlTot2	:= aPropostas[nPagina][2][1][7]    	            
       EndIf
       oBrowse1:Refresh(.F.) // .F. para nao posicionar no primeiro registro apos a atualizacao.
	EndIf 
       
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


//-------------------------------------------------------------------
/*/{Protheus.doc} A161Cntr()
Função para geração de Contrato a partir do Mapa de Cotação
@Param aWinProp Array com resultado das cotações para a geração do 
		contrato
@author Flavio Lopes Rasta 
@since 09/01/2014
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function A161Cntr(aWinProp)
Local aArea := GetArea()
Local lRet		:= .T.
Local aDados		:= A161Oderna(aWinProp)
Local oModel300 	:= FWLoadModel( "CNTA300" )
Local cTpPla	:= SuperGetMV("MV_TPPLA", .T., "")
Local nGravou
Local nTpContr	:= 1	

If Len(aDados) > 0
	CNL->(dbSetOrder(1))
	If	Empty(cTpPla)
		Help("",1,"MV_TPPLA",,STR0066,4,1)	//" Parâmetro não Preenchido. É necessário preencher o parâmetro MV_TPPLA com um Tipo de Planilha válido para a geração dos contratos"
		lRet	:= .F.
	ElseIf CNL->( ! DbSeek(xFilial("CNL")+cTpPla) )
		Help("",1,STR0067,,STR0068,4,1)//"Planilha Inválida"//"É necessário preencher o parâmetro MV_TPPLA com um Tipo de Planilha válido para a geração dos contratos"
		lRet	:= .F.
	Endif
	If lRet
		If Len(aDados) > 1
		nTpContr	:= Aviso(STR0069,STR0070,{STR0071,STR0072})//"Tipo do Contrato"//"Será gerado um contrato em Conjunto(todos os fornecedores) ou Individual(um por fornecedor)?"//"Conjunto"//"Individual"
		Endif
		If nTpContr == 1
			oModel300:SetOperation(3)                                 
			oModel300:Activate()
			Begin Transaction
				nGravou  := FWExecView (STR0073 , "CNTA300" , MODEL_OPERATION_INSERT ,, {||.T.},,,,,,, A161MdlCot(oModel300,aDados) )//'Incluir'
				A161AtSC8(aDados,CN9->CN9_NUMERO)
				If nGravou == 1
					lRet := .F.
					DisarmTransaction()
				Endif
			End Transaction
		Else
			nGravou  := A161MdlFor(aDados)
		Endif
	EndIf
Else
	lRet:= .F.
Endif		
RestArea( aArea )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A161Oderna()
Função para geração de Contrato a partir do Mapa de Cotação
@Param aWinProp Array com resultado das cotações para a geração do 
		contrato
@author Flavio Lopes Rasta 
@since 09/01/2014
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function A161Oderna(aWinProp)

Local aWinners	:=	{}
Local aFornece	:=	{}
Local aDados		:=	{}
Local nPosQuant	:=  0
Local nPosForn	:=  0
Local nPosLoj		:=  0
Local cFornCor	 
Local cLojaCor
Local nX,nY

//Busca os Fornecedores vencedores da cotação
nPosQuant := AScan(aHeadSCE, {|x| x[2] == "CE_QUANT"})

For nX:=1 To Len(aWinProp)
	For nY:=1 To Len(aWinProp[nX])
		If aWinProp[nX][nY][nPosQuant] > 0
			AADD(aWinners,aWinProp[nX][nY])
		Endif
	Next	
Next

If Len(aWinners) > 0
	// Agrupa vencedores por fornecedor 
	For nX:=1 To Len(aWinners)
	    nPosForn	  := AScan(aHeadSCE, {|x| x[2] == "CE_FORNECE"})
	    nPosLoj	  := AScan(aHeadSCE, {|x| x[2] == "CE_LOJA"})
		cFornCor := aWinners[nX][nPosForn]		
		cLojaCor := aWinners[nX][nPosLoj]
		If aScan(aFornece,{|x| x[1]+x[2] == cFornCor+cLojaCor }) == 0
			Aadd(aDados,cFornCor)
			Aadd(aDados,cLojaCor)
			For nY:=1 To Len(aWinners)
				If cFornCor == aWinners[nY][nPosForn] .And. cLojaCor == aWinners[nY][nPosLoj]
					Aadd(aDados,aWinners[nY])
				Endif 
			Next
			Aadd(aFornece,aDados)
			aDados := {}
		Endif
	Next
Endif
	
Return aFornece

//-------------------------------------------------------------------
/*/{Protheus.doc} A161MdlCot()
Função para geração de Contrato a partir do Mapa de Cotação
@Param aWinProp Array com resultado das cotações para a geração do 
		contrato
@author Flavio Lopes Rasta 
@since 09/01/2014
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function A161MdlCot(oModel300,aDados)

Local aArea := GetArea()
Local nX,nY
Local oCN9Master	:= oModel300:GetModel('CN9MASTER')
Local oCNADetail	:= oModel300:GetModel('CNADETAIL')
Local oCNBDetail	:= oModel300:GetModel('CNBDETAIL')
Local oCNCDetail	:= oModel300:GetModel('CNCDETAIL')
Local oCNZDetail	:= oModel300:GetModel('CNZDETAIL')

Local cItem		:= Replicate("0", (TamSx3('CNB_ITEM')[1]))
Local cItPla		:= Replicate("0",(TamSx3('CNA_NUMERO')[1]))
Local cTpPla	:= SuperGetMV("MV_TPPLA", .T., "")
Local cItemRat
Local lRateio		:= .F.
Local cSeekCNZ
Local nPosNumCot := AScan(aHeadSCE, {|x| x[2] == "CE_NUMCOT"})
Local nPosForn   := AScan(aHeadSCE, {|x| x[2] == "CE_FORNECE"})
Local nPosLoj	   := AScan(aHeadSCE, {|x| x[2] == "CE_LOJA"})
Local nPosItCot  := AScan(aHeadSCE, {|x| x[2] == "CE_ITEMCOT"})
Local nPosNPro   := AScan(aHeadSCE, {|x| x[2] == "CE_NUMPRO"})
Local nPosItGrd  := AScan(aHeadSCE, {|x| x[2] == "CE_ITEMGRD"})
Local nPosQuant  := AScan(aHeadSCE, {|x| x[2] == "CE_QUANT"})

// Popula o modelo do contrato
oCN9Master:SetValue('CN9_ESPCTR',"1")//Contrato de Compra
oCN9Master:SetValue('CN9_DTINIC',dDataBase)
oCN9Master:SetValue('CN9_UNVIGE',"4")//Ideterminada
oCN9Master:SetValue('CN9_NUMCOT',SC8->C8_NUM)
cItPla	:= soma1(cItPla)

For nX:=1 To Len(aDados)
	cItem		:= Replicate("0", (TamSx3('CNB_ITEM')[1]))
	cItem	:= soma1(cItem)
	If nX > 1
		oCNCDetail:AddLine()
		oCNADetail:AddLine()
		cItPla	:= soma1(cItPla)
	Endif
	oCNCDetail:SetValue('CNC_CODIGO',aDados[nX][1])
	oCNCDetail:SetValue('CNC_LOJA',aDados[nX][2])
	oCNADetail:SetValue('CNA_FORNEC',aDados[nX][1])
	oCNADetail:SetValue('CNA_LJFORN',aDados[nX][2])
	oCNADetail:SetValue('CNA_TIPPLA',cTpPla)
	oCNADetail:SetValue('CNA_NUMERO',cItPla)			
	//oCNADetail:SetValue('CNA_DTINI',)
	For nY:=3 To Len(aDados[nX])
		If nY > 3
			oCNBDetail:AddLine()
			cItem	:= soma1(cItem)
		Endif		
	
		//oCNBDetail:SetValue('CNB_ITEM',cItem)
		SC8->(dbSetOrder(1))
		//C8_NUM+CO_FORNECE+C8_LOJA+C8_ITEM+C8_NUMPRO+C8_ITEMGRD
		SC8->(DbSeek(xFilial('SC8')+aDados[nX][nY][nPosNumCot]+aDados[nX][nY][nPosForn]+aDados[nX][nY][nPosLoj]+aDados[nX][nY][nPosItCot]+aDados[nX][nY][nPosNPro]))
		
		oCNBDetail:SetValue('CNB_ITEM',cItem)
		oCNBDetail:SetValue('CNB_PRODUT',SC8->C8_PRODUTO)			
		oCNBDetail:SetValue('CNB_QUANT',aDados[nX][nY][nPosQuant])
		oCNBDetail:SetValue('CNB_NUMSC',SC8->C8_NUMSC)
		oCNBDetail:SetValue('CNB_ITEMSC',SC8->C8_ITEMSC)
		oCNBDetail:SetValue('CNB_VLUNIT',SC8->C8_PRECO)
		oCNBDetail:SetValue('CNB_VLTOTR',SC8->C8_TOTAL)
		oCNBDetail:SetValue('CNB_IDENT',SC8->C8_IDENT)
		oCNBDetail:SetValue('CNB_DESC',((SC8->C8_VLDESC/SC8->C8_TOTAL)*100))

		
		//Verifica se possui rateio
		SCX->(DbSetOrder(1))
		lRateio := SCX->(dbSeek(cSeekCNZ := xFilial("SCX")+SC8->(C8_NUMSC+C8_ITEMSC)))
		If lRateio
			cItemRat := Replicate("0", (TamSx3('CNZ_ITEM')[1]))
			While SCX->(!Eof()) .And. SCX->(CX_FILIAL+CX_SOLICIT+CX_ITEMSOL) == cSeekCNZ 
				If cItemRat <> Replicate("0", (TamSx3('CNZ_ITEM')[1]))
					oCNZDetail:AddLine()		
				EndIf
				cItemRat := Soma1(cItemRat)
						
				oCNZDetail:SetValue('CNZ_ITEM',cItemRat)
				oCNZDetail:SetValue('CNZ_PERC',SCX->CX_PERC)
				oCNZDetail:SetValue('CNZ_CC',SCX->CX_CC)		
				oCNZDetail:SetValue('CNZ_CONTA',SCX->CX_CONTA)
				oCNZDetail:SetValue('CNZ_ITEMCT',SCX->CX_ITEMCTA)
				oCNZDetail:SetValue('CNZ_CLVL',SCX->CX_CLVL)
				SCX->(dbSkip())			
			End			
		Else
			SC1->(dbSeek(xFilial("SC1")+SC8->(C8_NUMSC+C8_ITEMSC)))
			oCNBDetail:SetValue('CNB_CC',SC1->C1_CC)
			oCNBDetail:SetValue('CNB_CLVL',SC1->C1_CLVL)		
			oCNBDetail:SetValue('CNB_CONTA',SC1->C1_CONTA)
			oCNBDetail:SetValue('CNB_ITEMCT',SC1->C1_ITEMCTA)																											
		EndIf					
	Next
Next

oCNADetail:GoLine(1)
oCNBDetail:GoLine(1) 
oCNCDetail:GoLine(1) 
oCNZDetail:GoLine(1) 

If ExistFunc('CN300BlqCot')
	CN300BlqCot(oModel300)
Else
	CNTA300BlMd(oModel300:GetModel('CNBDETAIL'),.T.)
	CNTA300BlMd(oModel300:GetModel('CNZDETAIL'),.T.)
	CNTA300BlMd(oModel300:GetModel('CNCDETAIL'),.T.)
	CNTA300BlMd(oModel300:GetModel('CNADETAIL'),.T.,.T.)
EndIf

RestArea( aArea )

Return oModel300
//-------------------------------------------------------------------
/*/{Protheus.doc} A161MdlFor()
Função para geração de Contrato a partir do Mapa de Cotação
@Param aWinProp Array com resultado das cotações para a geração do 
		contrato
@author Flavio Lopes Rasta 
@since 09/01/2014
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function A161MdlFor(aDados)
Local aForn	:= {}
Local lRet	:= .F.
Local nGravou
Local nX
Local oModel300 	

Begin Transaction

	For nX:=1 To Len(aDados)
		 
		oModel300 	:= FWLoadModel( "CNTA300" )
		oModel300:SetOperation(3)                                 
		oModel300:Activate()
		nGravou := FWExecView (STR0073 , "CNTA300" , MODEL_OPERATION_INSERT ,, {||.T.},,,,,,, A161MdlCot(oModel300,{aDados[nX]}))//'Incluir'
		A161AtSC8({aDados[nX]},CN9->CN9_NUMERO)
		If nGravou == 1
			lRet := .F.
			DisarmTransaction()
			Exit
		Endif
		oModel300 	:= Nil 
	Next
	
End Transaction

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A161AtSC8()
Função para atualização da cotação
após geração do contrato
@Param aWinProp Array com resultado das cotações para a geração do 
		contrato
@author Flavio Lopes Rasta 
@since 09/01/2014
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function A161AtSC8(aDados,cContrato)
Local aArea := GetArea()
Local cChavSC8
Local cNumSC8
Local cItem 
Local lRet := .F.
Local nX,nY
Local nPosNumCot := AScan(aHeadSCE, {|x| x[2] == "CE_NUMCOT"})
Local nPosForn   := AScan(aHeadSCE, {|x| x[2] == "CE_FORNECE"})
Local nPosLoj	   := AScan(aHeadSCE, {|x| x[2] == "CE_LOJA"})
Local nPosItCot  := AScan(aHeadSCE, {|x| x[2] == "CE_ITEMCOT"})
Local nPosNPro   := AScan(aHeadSCE, {|x| x[2] == "CE_NUMPRO"})
Local nPosItGrd  := AScan(aHeadSCE, {|x| x[2] == "CE_ITEMGRD"})
Local nPosQuant  := AScan(aHeadSCE, {|x| x[2] == "CE_QUANT"})

For nX:= 1 To Len(aDados)
	For nY:=3 To Len(aDados[nX])
		cChavSC8	:= xFilial('SC8')+aDados[nX][nY][nPosNumCot]+aDados[nX][nY][nPosForn]+aDados[nX][nY][nPosLoj]+aDados[nX][nY][nPosItCot]+aDados[nX][nY][nPosNPro]
		cItem		:= aDados[nX][nY][nPosItCot] 
		cNumSC8	:= aDados[nX][nY][nPosNumCot]
		SC8->(dbSetOrder(1))
		SC8->(DbSeek(xFilial('SC8')+cNumSC8))
		//Encerra cotação
		While !SC8->(Eof()) .And. SC8->C8_NUM == cNumSC8 
			RecLock("SC8",.F.)
			If SC8->(C8_FILIAL+C8_NUM+C8_FORNECE+C8_LOJA+C8_ITEM)== cChavSC8
				SC8->C8_NUMCON := cContrato
				SC8->C8_NUMPED := Replicate("X", (TamSx3('C8_NUMPED')[1]))	
			Else
				If Empty(SC8->C8_NUMCON) .And. SC8->C8_ITEM == cItem
					SC8->C8_NUMCON := Replicate("X", (TamSx3('C8_NUMCON')[1]))
					SC8->C8_NUMPED := Replicate("X", (TamSx3('C8_NUMPED')[1]))		
				Endif
			Endif
			MsUnlock()
			SC8->(DbSkip())
		EndDo
	Next
Next

RestArea( aArea )
Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} A161DscFrt()
Função para descrever o frete
após geração do contrato

@author Flavio Lopes Rasta 
@since 22/07/2014
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function A161DscFrt(cTpFrete)
	Local cRet:=""
	
	If cTpFrete == 'C'
		cRet := STR0075 //"CIF"
	ElseIf cTpFrete == 'F'
		cRet := STR0076 //"FOB"
	ElseIf cTpFrete == 'T'
		cRet := STR0077 //"Terceiros"
	ElseIf cTpFrete == 'R'
		cRet := STR0092 //"Remetente"
	ElseIf cTpFrete == 'D'
		cRet := STR0093 //"Destinat."
	ElseIf cTpFrete == 'S' .OR. Empty(cTpFrete)
		cRet := STR0078 //"Sem Frete"
	Endif

Return cRet

Static Function ShowBMemo(aItem, oBrowse)
Local oEditor := nil
Local oSize 	:= nil
Local oDlMemo := nil
Local nRecno 	:= aItem[oBrowse:NAT][9]
Local cString := aItem[oBrowse:NAT][6]
Local cTxtAnt := aItem[oBrowse:NAT][6]

Local bOk     := {|| TRATAMOT(oDlMemo, @cString, nRecno, cTxtAnt), aItem[oBrowse:NAT][6] := @cString}
Local bCancel := {|| oDlMemo:End() }
cStrBMemo := cString
	
	DEFINE MSDIALOG oDlMemo FROM 180, 180 TO 550, 700 TITLE 'MEMO' PIXEL 
	
	oEditor := tMultiget():new(30,0,{|u| if( pCount()>0,cString := u, cString)},oDlMemo,263,155,,,,,,.T.)
    
	ACTIVATE MSDIALOG oDlMemo CENTERED ON INIT EnchoiceBar(oDlMemo, bOk, bCancel)

Return .T.

/*------- Estrutura do Array aPrdXFor --------*/

//aPrdXFor[n,X]: Produto
//aPrdXFor[n,X,Y]: Fornecedor
//aPrdXFor[n,X,Y,1]: Preço
//aPrdXFor[n,X,Y,2]: Prazo
//aPrdXFor[n,X,Y,3]: Nota
//aPrdXFor[n,X,Y,4]: Nota Final (menor vence)
//aPrdXFor[n,X,Y,5]: Referência ao aProposta
//aPrdXFor[n,X,Y,5,1]: página
//aPrdXFor[n,X,Y,5,2]: Referência ao aProposta
//aPrdXFor[n,X,Y,5,3]: Referência ao aProposta

/*------- Estrutura do Array de aPrdMinMax --------*/

//aPrdXFor[n,X]: Produto
//aPrdXFor[n,X,1]: Maior Nota
//aPrdXFor[n,X,2]: Menor Nota
//aPrdXFor[n,X,3]: Qtd. Part
//aPrdXFor[n,X,4]: Média
//aPrdXFor[n,X,5]: Melhor Fator


//-------------------------------------------------------------------
/*/{Protheus.doc} A161CotVen()
Sugestão da cotação vencedora

@author guilherme.pimentel
 
@since 04/11/2015
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function A161CotVen(aItens, aPropostas,oBrowse1,oBrowse2,oBrowse3)

Local aPrdXFor	:= {}
Local aPrdMinMax	:= {}
Local aAux 		:= {}
Local aRank 		:= {}
Local aForVenc 	:= {}

Local nX := 1
Local nY := 1
Local nZ := 1
Local nJ := 1
Local nC := 1
Local nI := 0

Local nMax := 1
Local nMin := 1

Local aPosPrc := {}
Local aPosPrz := {}
Local aPosNot := {}

Local nMenPrc := 0 // Menor preco.
Local nMenPrz := 0 // Menor prazo.
Local nMaiNot := 0 // Maior nota.

Local lAchou := .F.

Local aBkpRank := {}

// -----------------------------------------------------------------------
// Montagem do array de Produtos X Propostas e de Valores Máximos e Minimos
// -----------------------------------------------------------------------

For nX := 1 To Len(aItens)
	
	aAdd(aPrdXFor, {aItens[nX,1]} )
	
	aAdd(aPrdMinMax, {aItens[nX,1]} )
	aAdd(aPrdMinMax[nX], {,,0,0,0} ) // Preço
	aAdd(aPrdMinMax[nX], {,,0,0,0} ) // Prazo
	aAdd(aPrdMinMax[nX], {,,0,0,0} ) // Nota
	
	For nY := 1 To Len(aPropostas)
		//Verificação das duas propostas
		For nJ := 1 To 2
			//Verificação de todos os itens das propostas
			For nZ := 1 To Len(aPropostas[nY][nJ][2])
				//Se encontrar proposta para aquele produto adiciona no Array
				If aPropostas[nY][nJ][2][nZ][3] == aItens[nX,1] .And. aPropostas[nY][nJ][2][nZ][10] == aItens[nX,2]
					
					//Adiciona o Fornecedor
					aAdd(aAux,aPropostas[nY][nJ][1][1]+"|"+aPropostas[nY][nJ][1][2]+"|"+aPropostas[nY][nJ][1][3])//C�digo+Loja+Nome
					aAdd(aAux,{})
					
					//Adiciona itens
					aAdd(aAux[2],aPropostas[nY][nJ][1][4]) //Proposta
					aAdd(aAux[2],aPropostas[nY][nJ][2][nZ][4]) //Preço
					aAdd(aAux[2],A161DToI(aPropostas[nY][nJ][2][nZ][5])) // Prazo
					
					If SA5->(DbSeek(xFilial("SA5")+aPropostas[nY][nJ][1][1]+aPropostas[nY][nJ][1][2]+aItens[nX,1])) //Filial+Fornecedor+Loja+Produto
						aAdd(aAux[2],SA5->A5_NOTA) //Nota
					Else
						aAdd(aAux[2],0) //Nota
					EndIf
					
					aAdd(aAux[2],0) //Nota Final
					
					aAdd(aAux[2],{nY,nJ,nZ}) //Referência ao aProposta
					
					//Verificação de máximo e minimo para o Item adicionado
					A161MinMax(aPropostas[nY][nJ],aPropostas[nY][nJ][2][nZ],@aPrdMinMax[nX],nZ)
					
				EndIf
			 			
				If !Empty(aAux)
					aAdd(aPrdXFor[nX],aAux)
					aAux := {}
				EndIf
			
			Next nZ
					
		Next nJ
		
	Next nY
	
Next nX


// -----------------------------------------------------------------------
// Fator de multiplicação e Colocação da Nota de cada forncedor
// -----------------------------------------------------------------------

// Todos os Produtos
For nX := 1 To Len(aPrdXFor)
	// Todos os Fornecedores
	For nY := 2 to Len(aPrdXFor[nX]) 
		//Todos os quesitos
		For nZ := 2 to Len(aPrdXFor[nX][nY])
			//Preço
			aPrdXFor[nX][nY][nZ][2] := aPrdXFor[nX][nY][nZ][2] * aPrdMinMax[nX][2][4]
			If (aPrdXFor[nX][nY][nZ][2] < aPrdMinMax[nX][2][5] .And. aPrdXFor[nX][nY][nZ][2] > 0) .Or. aPrdMinMax[nX][2][5] == 0
				aPrdMinMax[nX][2][5] := aPrdXFor[nX][nY][nZ][2]
			EndIf 
			
			//Prazo
			aPrdXFor[nX][nY][nZ][3] := aPrdXFor[nX][nY][nZ][3] * aPrdMinMax[nX][3][4]
			If (aPrdXFor[nX][nY][nZ][3] < aPrdMinMax[nX][3][5] .And. aPrdXFor[nX][nY][nZ][3] > 0)  .Or. aPrdMinMax[nX][3][5] == 0 
				aPrdMinMax[nX][3][5] := aPrdXFor[nX][nY][nZ][3] 
			EndIf
			
			//Nota
			aPrdXFor[nX][nY][nZ][4] := aPrdXFor[nX][nY][nZ][4] * aPrdMinMax[nX][4][4]
			If aPrdXFor[nX][nY][nZ][4] > aPrdMinMax[nX][4][5] .Or. aPrdMinMax[nX][4][5] == 0
				aPrdMinMax[nX][4][5] := aPrdXFor[nX][nY][nZ][4] 
			EndIf
		Next nZ	
	Next nY
Next nX

// -----------------------------------------------------------------------
// Necessário mais uma verificação para aplicação do fator de multiplicação
// após identificação da melhor proposta e aplicação do peso
// -----------------------------------------------------------------------

// Todos os Produtos
For nX := 1 To Len(aPrdXFor)
	// Todos os Fornecedores
	For nY := 2 to Len(aPrdXFor[nX]) 
		//Todos os quesitos
		For nZ := 2 to Len(aPrdXFor[nX][nY])
			//Preço
			aPrdXFor[nX][nY][nZ][2] := If(mvPAR05==0,0,(aPrdXFor[nX][nY][nZ][2] / aPrdMinMax[nX][2][5]) * mvPAR05)
			
			//Prazo
			aPrdXFor[nX][nY][nZ][3] := If(mvPAR06==0,0,(aPrdXFor[nX][nY][nZ][3] / aPrdMinMax[nX][3][5]) * mvPAR06)
			
			//Nota
			aPrdXFor[nX][nY][nZ][4] := If(mvPAR07==0,0,(aPrdMinMax[nX][4][5] / aPrdXFor[nX][nY][nZ][4]) * mvPAR07)
			
			//Soma das Notas - Somente se a nota de pre�o for maior do que zero para n�o prejudicar a an�lise quando o fornecedor n�o respondeu a proposta
			If aPrdXFor[nX][nY][nZ][2] > 0
				aPrdXFor[nX][nY][nZ][5] := aPrdXFor[nX][nY][nZ][2] + aPrdXFor[nX][nY][nZ][3] + aPrdXFor[nX][nY][nZ][4]
			Else
				aPrdXFor[nX][nY][nZ][5] := 0
			EndIf 
		Next nZ	
	Next nY
Next nX


// -----------------------------------------------------------------------
// Escolha do vencedor - Por Item
// obs: Sera verifica os propostas de cada fornecedor por produtos
//	e caso seja encontrada uma proposta melhor a primeira será substituida
// -----------------------------------------------------------------------
If mvPAR04 == 1
	// Todos os Produtos
	aAux := {}
	For nX := 1 To Len(aPrdXFor)
		nMenPrc := 0 // Menor preco.
		nMenPrz := 0 // Menor prazo.
		nMaiNot := 0 // Maior nota.
		
		aPosPrc := {}
		aPosPrz := {}
		aPosNot := {}
		
		aAux := {}
		aAdd(aForVenc,{aPrdXFor[nX][1]})	
		
		// Todos os Fornecedores
		For nY := 2 to Len(aPrdXFor[nX])
			
			Aadd(aPrdXFor[nX][nY][2], {0, 0, 0}) // Armazena os pesos de cada criterio.
			
			For nC := Len(aPrdXFor[nX]) To 2 Step -1
				
				// Preco.
				If (aPrdXFor[nX][nY][2][2] < aPrdXFor[nX][nC][2][2] .And. aPrdXFor[nX][nY][2][2] < nMenPrc .And. aPrdXFor[nX][nY][2][2] > 0) .Or. nMenPrc == 0  
					
					If aPrdXFor[nX][nY][2][2] > 0
						
						aPrdXFor[nX][nY][2][7][1] := mvPAR05 // Preco.
						
					EndIf
					
					nMenPrc := aPrdXFor[nX][nY][2][2]
					
					If Len(aPosPrc) > 0
						
						aPrdXFor[aPosPrc[1]][aPosPrc[2]][2][7][1] := 0
						
					EndIf
					
					aPosPrc := {}
					aPosPrc := {nX, nY}
					
				EndIf
				
				// Prazo.
				If (aPrdXFor[nX][nY][2][3] < aPrdXFor[nX][nC][2][3] .And. aPrdXFor[nX][nY][2][3] < nMenPrz .And. aPrdXFor[nX][nY][2][3] > 0) .Or. nMenPrz == 0 
					
					If aPrdXFor[nX][nY][2][3] > 0
						
						aPrdXFor[nX][nY][2][7][2] := mvPAR06 // Prazo.
						
					EndIf
					
					nMenPrz := aPrdXFor[nX][nY][2][3]
					
					If Len(aPosPrz) > 0
						
						aPrdXFor[aPosPrz[1]][aPosPrz[2]][2][7][2] := 0
						
					EndIf
					
					aPosPrz := {}
					aPosPrz := {nX, nY}
					
				EndIf
				
				// Nota.
				If (aPrdXFor[nX][nY][2][4] > aPrdXFor[nX][nC][2][4] .And. aPrdXFor[nX][nY][2][4] > nMaiNot) .Or. nMaiNot == 0
					
					If aPrdXFor[nX][nY][2][4] > 0
						
						aPrdXFor[nX][nY][2][7][3] := mvPAR07 // Nota.
						
					EndIf
					
					nMaiNot := aPrdXFor[nX][nY][2][4]
					
					If Len(aPosNot) > 0
						
						aPrdXFor[aPosNot[1]][aPosNot[2]][2][7][3] := 0
						
					EndIf
					
					aPosNot := {}
					aPosNot := {nX, nY}
					
				EndIf
				
				If Len(aPrdXFor[nX][nC][2]) < 7
					
					Aadd(aPrdXFor[nX][nC][2], {0, 0, 0}) // Armazena os pesos de cada criterio.
					
				EndIf
				
				If (aPrdXFor[nX][nY][2][7][1] + aPrdXFor[nX][nY][2][7][2] + aPrdXFor[nX][nY][2][7][3] >= aPrdXFor[nX][nC][2][7][1] + aPrdXFor[nX][nC][2][7][2] + aPrdXFor[nX][nC][2][7][3] .AND. (aPrdXFor[nX][nY][2][7][1] + aPrdXFor[nX][nY][2][7][2] + aPrdXFor[nX][nY][2][7][3]) != 0) .Or. Len(aPrdXFor[nX]) <= 2
					
					aAux := {}
					aAdd(aAux,aPrdXFor[nX][nY][2][5])
					aAdd(aAux,nY)
					
				EndIf
				
			Next nC
			
		Next nY
		
		//Adiciona todos os vencedores no array de vencedores por produto
		//Desconsiderando a primeira posição que a referência do melhor
		For nZ := 1 to Len(aAux)-1 
			aAdd(aForVenc[nX],aPrdXFor[nX][aAux[nZ+1]])
		Next nZ
		
	Next nX
	
	// -----------------------------------------------------------------------
	// Marcação do vencedor
	// -----------------------------------------------------------------------
	For nX := 1 To Len(aForVenc)
		
		If Len(aForVenc[nX]) > 1
			
			/*posição 1, 2, 4 do aPropostas*/
			A161DesMark(aForVenc[nX][2][2][6][1],aForVenc[nX][2][2][6][2],aForVenc[nX][2][2][6][3],aPropostas,aItens,oBrowse1,oBrowse2,oBrowse3,.T.)
			cForLjNom:= aForVenc[nX][2][1]
		EndIf
		
	Next nX
	
Else
	
	// -----------------------------------------------------------------------
	// Escolha do vencedor - Por Cotação
	// Obs: Será soma a  pontuação de cada fornecedor, formando um Ranking 
	//	com a classificação de todos os fornecedores, dividido pela quantidade
	//	de itens que ele participa
	// -----------------------------------------------------------------------
	
	// Todos os Produtos
	For nX := 1 To Len(aPrdXFor)
		
		// Todos os Fornecedores
		For nY := 2 to Len(aPrdXFor[nX])
			aAux := {}	
			
			If Empty(aRank) .Or. (nZ := aScan(aRank,{|x| x[1] = aPrdXFor[nX][nY][1]+"|"+aPrdXFor[nX][nY][2][1]})) == 0
				
				aAdd(aAux,aPrdXFor[nX][nY][2][5]) //Pontuação
				aAdd(aAux,1)//Quantidade de Itens
				
				aAdd(aRank,{aPrdXFor[nX][nY][1]+"|"+aPrdXFor[nX][nY][2][1],aAux}) // Fornecedor+Proposta
				
			ElseIf aPrdXFor[nX][nY][2][5] > 0
				//Aumenta a pontuação
				aRank[nZ][2][1] := aRank[nZ][2][1] + aPrdXFor[nX][nY][2][5]
				//Aumenta a quantidade de itens
				aRank[nZ][2][2] := aRank[nZ][2][2]++
			EndIf
			
		Next nY
	
	Next nX
	
	aBkpRank := AClone(aRank)
	aRank    := {}
	
	// Somente aceita propostas que atendam todos os produtos.
	For nI := 1 To Len(aBkpRank)
		
		If Len(aItens) == aBkpRank[nI][2][2]
			
			Aadd(aRank, aBkpRank[nI])
			
		EndIf
		
	Next nI
	
	aBkpRank := AClone(aRank)
	aRank    := {}
	
	// Somente aceita propostas com pontua��o maior do que zero
	For nI := 1 To Len(aBkpRank)
		
		If aBkpRank[nI][2][1] > 0 
			
			Aadd(aRank, aBkpRank[nI])
			
		EndIf
		
	Next nI
	
	// Divide a pontuacao pela quantidade de itens.
	For nX :=1 To len(aRank)
		aRank[nX][2][1] := aRank[nX][2][1] / aRank[nX][2][2]
	Next nX
	
	// Ordena pela maior pontuacao.
	ASORT(aRank, , , { | x,y | x[2][1] < y[2][1] } )
	
	
	// -----------------------------------------------------------------------
	// Marcação do vencedor
	// -----------------------------------------------------------------------
	
	// Todos os Produtos
	For nX := 1 to Len(aPrdXFor)
		lAchou := .F.
		// Verifica os vencedores pela ordem
		For nZ := 1 to Len(aRank)
			// Todos os Fornecedores
			For nY := 2 To Len(aPrdXFor[nX])
				// Compara fornecedor e proposta
				If aPrdXFor[nX][nY][1]+"|"+aPrdXFor[nX][nY][2][1] == aRank[nZ][1]
					
					A161DesMark(aPrdXFor[nX][nY][2][6][1],aPrdXFor[nX][nY][2][6][2],aPrdXFor[nX][nY][2][6][3],aPropostas,aItens,oBrowse1,oBrowse2,oBrowse3,.T.)
					lAchou := .T.
					Exit
				EndIf
			Next nZ
			
			// Caso ja tenha marcado o vencedor nao verifica os demais
			If lAchou
				Exit
			EndIf
		Next nY
	Next nX
	
EndIf

oBrowse1:LineRefresh()
oBrowse2:LineRefresh()
oBrowse3:LineRefresh()

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} A161MinMax()
Verificação de máximos e minimo para todos os critérios avaliados

@author guilherme.pimentel
 
@Obs Estrutura do Array

aPrdXFor[n,X]: Produto
aPrdXFor[n,X,1]: Maior Nota
aPrdXFor[n,X,2]: Menor Nota
aPrdXFor[n,X,3]: Qtd. Part
aPrdXFor[n,X,4]: Média
aPrdXFor[n,X,5]: Melhor Fator
 
@since 06/11/2015
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function A161MinMax(aPropostas,aPropAux,aPrdMinMax,nZ)

// -----------------------------------------------------------------------
// Preço
// -----------------------------------------------------------------------
If (Empty(aPrdMinMax[2][1])) .Or. (aPropostas[2][nZ][4] > aPrdMinMax[2][1]) 
	aPrdMinMax[2][1] := aPropostas[2][nZ][4] 
EndIf

If (Empty(aPrdMinMax[2][2])) .Or. (aPropostas[2][nZ][4] < aPrdMinMax[2][2]) 
	aPrdMinMax[2][2] := aPropostas[2][nZ][4] 
EndIf

aPrdMinMax[2][3] := aPrdMinMax[2][3]++

If aPrdMinMax[2][1] != aPrdMinMax[2][2]
	aPrdMinMax[2][4] := (aPrdMinMax[2][1]-aPrdMinMax[2][2])/aPrdMinMax[2][3]
Else
	aPrdMinMax[2][4] := aPrdMinMax[2][1]/aPrdMinMax[2][3]
EndIf

// -----------------------------------------------------------------------
// Prazo
// -----------------------------------------------------------------------
If (Empty(aPrdMinMax[3][1])) .Or. (A161DToI(aPropAux[5]) > aPrdMinMax[3][1]) 
	aPrdMinMax[3][1] := A161DToI(aPropAux[5])
EndIf

If (Empty(aPrdMinMax[3][2])) .Or. (A161DToI(aPropAux[5]) < aPrdMinMax[3][2]) 
	aPrdMinMax[3][2] := A161DToI(aPropAux[5])
EndIf

aPrdMinMax[3][3] := aPrdMinMax[3][3]++ 

If aPrdMinMax[3][1] != aPrdMinMax[3][2]
	aPrdMinMax[3][4] := (aPrdMinMax[3][1]-aPrdMinMax[3][2])/aPrdMinMax[3][3]
Else
	aPrdMinMax[3][4] := aPrdMinMax[3][1]/aPrdMinMax[3][3]
EndIf

// -----------------------------------------------------------------------
// Nota
// -----------------------------------------------------------------------
If (Empty(aPrdMinMax[4][1])) .Or. (SA5->A5_NOTA > aPrdMinMax[4][1]) 
	aPrdMinMax[4][1] := SA5->A5_NOTA 
EndIf

If (Empty(aPrdMinMax[4][2])) .Or. (SA5->A5_NOTA < aPrdMinMax[4][2]) 
	aPrdMinMax[4][2] := SA5->A5_NOTA 
EndIf

aPrdMinMax[4][3] := aPrdMinMax[4][3]++ 

If aPrdMinMax[4][1] != aPrdMinMax[4][2]
	aPrdMinMax[4][4] := (aPrdMinMax[4][1]-aPrdMinMax[4][2])/aPrdMinMax[4][3]
Else
	aPrdMinMax[4][4] := aPrdMinMax[4][1]/aPrdMinMax[4][3]
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} A161DToI()
Conversão de Data pra Inteiro

@author guilherme.pimentel
 
@since 11/11/2015
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function A161DToI(dDate)
Local nRet := 0
Local nDia := 0
Local nMes := 0
Local nAno := 0 

nDia := Day(dDate)
nMes := Month(dDate) * 30
nAno := Year(dDate) * 365

nRet := nDia + nMes + nAno

Return nRet

//-------------------------------------------------------------------
/*{Protheus.doc} A161PcoVld
Valida bloqueios na integracao com SIGAPCO

@author Carlos Capeli
@since 13/11/2015
@version P12.1.7
*/
//-------------------------------------------------------------------

Static Function A161PcoVld(lDeleta)

Local aAreaAnt	:= GetArea()
Local lRetPCO		:= .T.
Local lRetorno	:= .T.
Local nX		:= 0

Default lDeleta := .F.

// Verifica se Solicitacao de Compra possui rateio e gera lancamentos no PCO
SCX->(dbSetOrder(1))
If SCX->(MsSeek(xFilial("SCX")+SC1->(C1_NUM+C1_ITEM)))
	While SCX->(!Eof()) .And. SCX->(CX_FILIAL+CX_SOLICIT+CX_ITEMSOL) == xFilial("SCX")+SC1->(C1_NUM+C1_ITEM)

		lRetPCO := PcoVldLan('000051','03',,,lDeleta)	// Solicitacao de compras - Rateio por CC na cotacao
		If !lRetPCO
			lRetorno := .F.
		EndIf

		SCX->(DbSkip())
	End
EndIf

// Inclusao de pedido de compras por cotacao"
lRetPCO := PcoVldLan('000052','02',,,lDeleta)
If !lRetPCO
	lRetorno := .F.
EndIf

RestArea(aAreaAnt)

Return lRetorno

/*--------------------------------------------
Trata o campo memo de observacao.
--------------------------------------------*/

Static Function TRATAMOT(oDlMemo, cTexto, nRecno, cTxtAnt)
Local aArea    := SC8->(GetArea())
Local lMot := GetNewPar("MV_MOTIVOK",.F.)
Local cTxtAnt //texto anterior a abertura do editor
Local lTracker	:= FwIsInCallStack("MATRKSHOW") 

SC8->(dbGoTo(nRecno))
RecLock("SC8",.F.)
SC8->C8_OBS := cTexto
SC8->(dbSkip())
MsUnlock()

If lMot
	If Empty(cTexto)
		Alert(STR0094) //"Preencher o campo de observacao"
	Else
		oDlMemo:End()
	EndIf
Else
	oDlMemo:End()
EndIf

If lTracker
	If Type("lMarkVenc") == "U"
		lMarkVenc := .F.
	Endif
Endif

If lMot .And. lMarkVenc
	If !cTxtAnt == cTexto
		lMdText := .T.
	EndIf
EndIf

RestArea(aArea)

Return

/*--------------------------------------------
Valida a tela de analise da cotacao.
--------------------------------------------*/

Static Function VALIDAOK(aPropostas)

Local aArea    := GetArea()
Local aAreaSc8 := SC8->(GetArea())

Local lRet := .T.
Local lMot := GetNewPar("MV_MOTIVOK",.F.)

Local nP := 0
Local nI := 0
Local nH := 0

Local lTracker	:= FwIsInCallStack("MATRKSHOW")

If lTracker
	If Type("lMarkVenc") == "U"
		lMarkVenc := .F.
	Endif
Endif

If lMot .And. lMarkVenc == .T. .And. lMdText == .F.
	lRet := .F.
EndIf

If lRet
	For nP := 1 To Len(aPropostas)
		For nI := 1 To Len(aPropostas[nP])
			For nH := 1 To Len(aPropostas[nP][nI][2])
				// Trava no registro da SC8 para verificar se o item ja foi encerrado anteriormente.
				// Caso ja tenha pedido, nao verifica observacao, pois pode ser um encerramento parcial.
				// Ou o parametro pode ser ativo durante o processo de analise da cotacao.
				SC8->(DbGoTo(aPropostas[nP, nI, 2, nH, 9]))
				
				If aPropostas[nP, nI, 2, nH, 1] .And. lMot .And. Empty(aPropostas[nP, nI, 2, nH, 6]) .And. Empty(SC8->C8_NUMPED)
					If !Empty(cForLjNom)
						If aPropostas[nP, nI, 1, 1]+"|"+aPropostas[nP, nI, 1, 2]+"|"+aPropostas[nP, nI, 1, 3] <> cForLjNom 
							lRet := .F.
						EndIf
					Endif	
				EndIf
			Next nH
		Next nI
	Next nP
Else
	Aviso("A160MOTIVO", STR0091)
EndIf

RestArea(aArea)
RestArea(aAreaSc8)

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} AtuForNome(cQuery)
Ajusta o campo nome do fornecedor (C8_FORNOME), para cotacoes que 
vieram migradas da versão 11 
@author Leonardo Bratti
@since 28/08/2017
@version P12.1.16
*/
//-------------------------------------------------------------------

Static Function AtuForNome(cQuery)

Local aAreaSC8 := SC8->(GetArea())

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SC8NMFOR",.F.,.T.)
While SC8NMFOR->(!EOF())
	If Empty(SC8NMFOR->(C8_FORNOME))
	 	If SC8->(DbSeek(xFilial("SC8")+SC8NMFOR->(C8_NUM+C8_FORNECE+C8_LOJA+C8_ITEM+C8_NUMPRO+C8_ITEMGRD)))
	 		RecLock("SC8",.F.)
				SC8->C8_FORNOME := Posicione("SA2",1,xFilial("SA2")+SC8NMFOR->(C8_FORNECE+C8_LOJA),"A2_NREDUZ")
			MsUnlock()
		Endif
	EndIf
	SC8NMFOR->(DbSkip())
EndDo
SC8NMFOR->(DbCloseArea())
SC8->(RestArea(aAreaSC8))

Return