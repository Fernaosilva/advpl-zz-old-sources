#Include 'Protheus.ch'
#Include 'SM4M140.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ISAMQRY.CH"
#include "MSGRAPHI.CH"
#include 'sdic.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} SM4M140
Tela para Processamento e Formação de Preço

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM4M140()
Local bCodeF12   := SetKey( VK_F12 )
Private cMarca	   := GetMark(,"SE1","E1_MARCA")

SetKey( VK_F12, { || PrcFormF12(.T.) } )

//Criando Browse principal
oBrowse := FWMBrowse():New()
oBrowse:SetAlias("SZ8")
oBrowse:SetaRotina(MainMenu())
oBrowse:SetDescription(STR0001) //Processamento de Preço
oBrowse:AddLegend( "SZ8->Z8_STATUS=='0'", "YELLOW"	, STR0002  )//"Não Aplicado"
oBrowse:AddLegend( "SZ8->Z8_STATUS=='1'", "GREEN"	, STR0003  )//"Aplicado"

oBrowse:Activate()

SetKey( VK_F12, bCodeF12 )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M140Legenda
Retorna um array com as legendas para os status de Processamentos de preço

@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function M140Legenda()
Local aLegenda   := {}
Local aRet       := {}

aLegenda := {	{"BR_AMARELO" ,	STR0002  },; //"Não Aplicado"
				{"BR_VERDE"	,	STR0003  },; //"Aplicado"
				 } 

Aadd(aRet, { {|| SZ8->Z8_STATUS=='0'}, aLegenda[1][1] } )		
Aadd(aRet, { {|| SZ8->Z8_STATUS=='1'}, aLegenda[2][1] } )			

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} PrcFormF12
Parâmetros padrões para processamento dos preços

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function PrcFormF12(lShow)
Local cPergName  := FunName()+"F12"
Local aParams    := {}

Default lShow := .F.

//1 - TES
aAdd(aParams,{	1,;									//-> Tipo do parâmetro (1-Msget)
				STR0007,;							//-> Descrição
				PadR("",TamSX3("F4_COD")[1]),;		//-> String contendo o inicializador do campo
				"",;								//-> String contendo a Picture do campo
				".T.",;								//-> String contendo a validação
				"SF4SAI",;								//-> Consulta F3
				".T.",;								//-> String contendo a validação When
				TamSX3("F4_COD")[1],;				//-> Tamanho do MsGet
				.T.})								//-> Flag .T./.F. Parâmetro Obrigatório ?

//2 - Estados
aAdd(aParams,{	1,;									//-> Tipo do parâmetro (1-Msget)
				STR0008,;							//-> Descrição
				PadR("",100),;						//-> String contendo o inicializador do campo
				"",;								//-> String contendo a Picture do campo
				".T.",;								//-> String contendo a validação
				"",;								//-> Consulta F3
				".T.",;								//-> String contendo a validação When
				100,;								//-> Tamanho do MsGet
				.F.})								//-> Flag .T./.F. Parâmetro Obrigatório ?

//3 - Incluir produtos ao aplicar
aAdd(aParams,{	4,;									//-> Tipo do parâmetro (4-CheckBox)
				STR0009,;							//-> Descrição
				.F.,;								//-> Indicador lógico contendo o inicial do check
				"",;								//-> Texto do Checkbox
				10,;								//-> Tamanho do Radio
				"",;								//-> Validação
				.F.})								//-> Flag .T./.F. Parâmetro Obrigatório ?

//4 - Calcula ICMS
aAdd(aParams,{	4,;									//-> Tipo do parâmetro (4-CheckBox)
				STR0010,;							//-> Descrição
				.T.,;								//-> Indicador lógico contendo o inicial do check
				"",;								//-> Texto do Checkbox
				10,;								//-> Tamanho do Radio
				"",;								//-> Validação
				.F.})								//-> Flag .T./.F. Parâmetro Obrigatório ?

//5 - Calcula PIS
aAdd(aParams,{	4,;									//-> Tipo do parâmetro (4-CheckBox)
				STR0011,;							//-> Descrição
				.F.,;								//-> Indicador lógico contendo o inicial do check
				"",;								//-> Texto do Checkbox
				10,;								//-> Tamanho do Radio
				"",;								//-> Validação
				.F.})								//-> Flag .T./.F. Parâmetro Obrigatório ?

//6 - Calcula COFINS
aAdd(aParams,{	4,;									//-> Tipo do parâmetro (4-CheckBox)
				STR0012,;							//-> Descrição
				.F.,;								//-> Indicador lógico contendo o inicial do check
				"",;								//-> Texto do Checkbox
				10,;								//-> Tamanho do Radio
				"",;								//-> Validação
				.F.})								//-> Flag .T./.F. Parâmetro Obrigatório ?

//7 - Precisão
aAdd(aParams,{	1,;									//-> Tipo do parâmetro (4-CheckBox)
				STR0036,;							//-> Descrição
				2,;									//-> String contendo o inicializador do campo
				"",;								//-> String contendo a Picture do campo
				"m4m140vlprs()",;					//-> String contendo a validação
				"",;								//-> Consulta F3
				".T.",;								//-> String contendo a validação When
				15,;								//-> Tamanho do MsGet
				.F.})								//-> Flag .T./.F. Parâmetro Obrigatório ?
If lShow
	ShowParams(aParams, cPergName, STR0013)
EndIf
LoadParams(cPergName, aParams)

Return aParams

//-------------------------------------------------------------------
/*/{Protheus.doc} MainMenu
Criação de Menu da rotina

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MainMenu()
Local aRet       := {}

ADD OPTION aRet	TITLE STR0004	ACTION 'SM4M140New'	OPERATION 3  ACCESS 0 //"Novo"
ADD OPTION aRet	TITLE STR0005	ACTION 'SM4M140Rep'	OPERATION 4  ACCESS 0 //"Reprocessar"
ADD OPTION aRet	TITLE STR0006	ACTION 'SM4M140Pri()'	OPERATION 7  ACCESS 0 //"Imprimir"
ADD OPTION aRet	TITLE STR0043	ACTION { || PrcFormF12(.T.) } OPERATION 0  ACCESS 0 //"Parâmetros"

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} PriceProwNew
Chamada de Novo Processamento

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM4M140New
Local aParams    := PrcFormF12()
Local oFormer    := GetPrcForm(aParams)
//Peruntas produto
Local aPergs     := GetPergs()
//Formato de cada item: { Título do campo, Expressão a exibir }
Local aHeader    := {;
						{ "Produto", "B1_CODPROD" } ;
					,	{ "Descrição", "B1_DESCRI" } ;
					,	{ "Grupo", "B1_CODGRP" } ;
					}
//Definir filtro com base nas perguntas. Exemplo: "B1_FILIAL == ?xFilial('SB1')? .And. B1_CODPROD >= ?MV_PAR01?"
Local cFiltro    := "B1_FILIAL == ?xFilial('SB1')? .And. B1_CODPROD >= ?MV_PAR01?" ;
				+	" .And. B1_CODPROD <= ?MV_PAR02? .And. B1_CODGRP >= ?MV_PAR03?" ;
				+	" .And. B1_CODGRP <= ?MV_PAR04?"
//Definir nome da pergunta
Local cPergName  := FunName()+"New"
//Definir título das janelas a exibir
Local cTitle     := STR0014
Local aProds
Local nI

//Chamar filtro de seleção de Produtos
aProds := DoFilter(aPergs, aHeader, "SB1", cFiltro, 1, cPergName, cTitle)

If Len(aProds) > 0

	//Exibir tela de configuração de parâmetros do cabeçalho
	If CabParam(oFormer)
	
		//Preencher a tabela oFormer:cItems com a permutação de aProds e os Estados que devem ser processados
		Processa({|| AddingProd(aProds, oFormer) })
		
		If oFormer:HasLog()
			VisLog(STR0015, oFormer:GetLog())
		EndIf
		
		//Exibir tela de resultado
		ShowRes(oFormer)
	EndIf
EndIf

oFormer:Finish()
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CalcImps
Retorna um array com os impostos que deverão ser calculados, a partir de uma array
de parâmetros de F12

@param aParams, array, Parâmetros de F12

@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CalcImps(aParams)
Local aRet       := {}

If aParams[4][3]
	aAdd(aRet, "ICMS")
EndIf
If aParams[5][3]
	aAdd(aRet, "COFINS")
EndIf
If aParams[6][3]
	aAdd(aRet, "PIS")
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AddingProd
Função para carga inicial de produtos na classe de formação de preço

@param aProds, array, Produtos a inserir
@param oFormer, object, intância de PriceFormer

@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AddingProd(aProds, oFormer)
Local nI

ProcRegua(Len(aProds))
For nI := 1 To Len(aProds)
	IncProc(STR0016+aProds[nI][1])
	oFormer:AddProd(aProds[nI][1])
Next

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SM4M140Reproc
Atualziação do processamento selecionado

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM4M140Reproc
Local aParams    := PrcFormF12()
Local oFormer := GetPrcForm(aParams)
oFormer:Load(SZ8->Z8_CODIGO, SZ8->Z8_BASE)
//Exibir tela de resultado
ShowRes(oFormer)

oFormer:Finish()
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SM4M140Pri
Rotina para impressão de processamento

@param oFormer, object, Instância de PriceFormer
@param lNew, logic, Verdadeiro se for um registro que está sendo incluído, falso caso contrário

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM4M140Pri(oFormer, lNew)
Local aParams    := PrcFormF12()
Default lNew := .F.

If oFormer == nil
	oFormer := GetPrcForm(aParams)
	oFormer:Load(SZ8->Z8_CODIGO, SZ8->Z8_BASE)
EndIf

If lNew
	SM4C230(oFormer, "", dDataBase())
Else
	SM4C230(oFormer, SZ8->Z8_CODIGO, SZ8->Z8_DATA)
EndIf
//Se oFormer foi informado, usar as tabelas temporárias dele como base para o relatório
//Do contrário, instanciar um oFormer e carregar as informações necessárias
//Os métodos oFormer:GetCost() e oFormer:GetPrice() podem ser usadas para facilitar
//A montagem do relatório

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetPergs
Retorna as perguntas a serem feitas para filtrar os produtos

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetPergs()
Local aPergs     := {}

aAdd(aPergs,{	1,;									//-> Tipo do parâmetro (1-Msget)
				STR0017,;							//-> Descrição
				PadR("",TamSX3("D2_CODPROD")[1]),;	//-> String contendo o inicializador do campo
				"",;								//-> String contendo a Picture do campo
				".T.",;								//-> String contendo a validação
				"SB1",;								//-> Consulta F3
				".T.",;								//-> String contendo a validação When
				(TamSX3("B1_CODPROD")[1])*4 + 15,;			//-> Tamanho do MsGet
				.F.})								//-> Flag .T./.F. Parâmetro Obrigatório ?

aAdd(aPergs,{	1,;									//-> Tipo do parâmetro (1-Msget)
				STR0018,;							//-> Descrição
				PadR("",TamSX3("B1_CODPROD")[1]),;	//-> String contendo o inicializador do campo
				"",;								//-> String contendo a Picture do campo
				".T.",;								//-> String contendo a validação
				"SB1",;								//-> Consulta F3
				".T.",;								//-> String contendo a validação When
				(TamSX3("B1_CODPROD")[1])*4 + 15,;			//-> Tamanho do MsGet
				.T.})								//-> Flag .T./.F. Parâmetro Obrigatório ?

aAdd(aPergs,{	1,;									//-> Tipo do parâmetro (1-Msget)
				STR0019,;							//-> Descrição
				PadR("",TamSX3("B1_CODGRP")[1]),;	//-> String contendo o inicializador do campo
				"",;								//-> String contendo a Picture do campo
				".T.",;								//-> String contendo a validação
				"SBM",;								//-> Consulta F3
				".T.",;								//-> String contendo a validação When
				TamSX3("B1_CODGRP")[1]*4 + 15,;			//-> Tamanho do MsGet
				.F.})								//-> Flag .T./.F. Parâmetro Obrigatório ?

aAdd(aPergs,{	1,;									//-> Tipo do parâmetro (1-Msget)
				STR0020,;							//-> Descrição
				PadR("",TamSX3("B1_CODGRP")[1]),;	//-> String contendo o inicializador do campo
				"",;								//-> String contendo a Picture do campo
				".T.",;								//-> String contendo a validação
				"SBM",;								//-> Consulta F3
				".T.",;								//-> String contendo a validação When
				TamSX3("B1_CODGRP")[1]*4 + 4,;			//-> Tamanho do MsGet
				.T.})								//-> Flag .T./.F. Parâmetro Obrigatório ?

Return aPergs

//-------------------------------------------------------------------
/*/{Protheus.doc} CabParam
Função para chamar a manutenção de parâmetros/configurações de cabeçalho

@param oFormer, object, Instância de PriceFormer
@param oMark, object, MarkBrowse a ser atualizado

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CabParam(oFormer, oMark)

Return TrtParams(oFormer, 1, oMark)

//-------------------------------------------------------------------
/*/{Protheus.doc} IteParams
Função para chamar a manutenção de parâmetros/configurações de item

@param oFormer, object, Instância de PriceFormer
@param oMark, object, MarkBrowse a ser atualizado

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ItemsParam(oFormer, oMark)

Return TrtParams(oFormer, 2, oMark)

//-------------------------------------------------------------------
/*/{Protheus.doc} TrtParams
Função que exibe a tela de resultado do processamento, onde o usuário pode
editar as informações, salvá-las ou aplicá-las

@param oFormer, object, Instância de PriceFormer
@param nTipo, numeric, Tipo da tela 1 - Cabeçalho, 2 - Item
@param oMark, object, MarkBrowse a ser atualizado

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function TrtParams(oFormer, nTipo, oMark)
Local cTitle    := IIF(nTipo == 1, STR0021, STR0022+oFormer:CurrentID())
Local cBase     := IIF(nTipo == 1,  Padr(oFormer:cBase, 1), (oFormer:cItems)->ZA_BASE)
Local cTabCombo := IIF(nTipo == 1,  "SZ8", "SZA")
Local cFldCombo := IIF(nTipo == 1,  "Z8_BASE", "ZA_BASE")
Local cAddField := IIF(nTipo == 1,  "Z9_ITEM", "ZB_ITEM")
Local nTop      := 17
Local lRet      := .F.
Local aDefCosts := IIF(nTipo == 1, aClone(oFormer:aDefCosts), oFormer:GetItCosts())
Local cTabela
Local aHead
Local bConfirm
Local bEnd
Local oGetDad
Local oCombo
Local oDlg
Local nI

If Len(aDefCosts) > 0
	For nI := 1 To Len(aDefCosts)
		aDel(aDefCosts[nI], 1)
		aDefCosts[nI][4] := .F.
	Next
EndIf

DEFINE MSDIALOG oDlg FROM 0,0 TO 220,495 PIXEL TITLE cTitle

If nTipo == 1
	aHead := CriaAhead("SZ9","Z9_FILIAL/Z9_CODIGO/Z9_ITEM")
	If Len(aDefCosts) == 0
		dbSelectArea("SZ9")
		aDefCosts := CriaACols("SZ9", aHead)
	EndIf

	cTabela    := IIF(EMPTY(oFormer:cPrcTable), Padr("", TamSX3("Z8_TABELA")[1]), oFormer:cPrcTable)
	@  nTop + 1,  7 SAY STR0023 Of oDlg PIXEL SIZE 54 ,9
	DicInput(oDlg, nTop, 50, "SZ8", "Z8_TABELA", @cTabela)
	nTop += 15
Else
	aHead := CriaAhead("SZB","ZB_FILIAL/ZB_CODIGO/ZB_ITEMPRO/ZB_ITEM")
	If Len(aDefCosts) == 0
		dbSelectArea("SZB")
		aDefCosts := CriaACols("SZB", aHead)
	EndIf
EndIf

bEnd := {|| oDlg:End(), .T. }
bConfirm  := {|| VldCusto(oFormer, aDefCosts, cBase, nTipo) }

@  nTop + 1,  7 SAY STR0024 Of oDlg PIXEL SIZE 54 ,9
DicInput(oDlg, nTop, 40, cTabCombo, cFldCombo, @cBase)

nTop += 15

oGetDad := MsGetDados():New(nTop,005,105,245,aHead,3,,,"M4M140ITOK","M4M140ITOK","+"+cAddField,,,,,,,)
oGetDad:aCols := aDefCosts

ACTIVATE MSDIALOG oDlg CENTERED ON ;
	INIT EnchoiceBar(oDlg,{|| lRet := IIF( Eval(bConfirm), Eval(bEnd), .F.) }, bEnd,,)

If lRet .And. nTipo == 1
	oFormer:SetPrcTab(cTabela)
EndIf

iF ValType(oMark) == "O"
	MarkRefr(oMark)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M140ITOK
Função de validação para inserção de custos, tanto do item como do cabeçalho

@param oGetDad, object, objeto para resgate das informações da grid de custos

@return logic, Verdadeiro se for válido, falso caso contrário
@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4M140ITOK(oGetDad)
Local lRet       := .T.
Local aLine      := oGetDad:aCols[oGetDad:nAt]

If !aTail(aLine) //Se não estiver deletada
	If lRet .And. Empty(aLine[1])
		Help(2,"NOMECUSTO", STR0025,"")
		lRet := .F.
	EndIf

	If lRet .And. Empty(aLine[2])
		Help(2,"TIPOCUSTO", STR0026,"")
		lRet := .F.
	EndIf
	
	If lRet .And. aLine[3] < 0
		Help(2,"VALORCUSTO", STR0035,"")
		lRet := .F.
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} VldCusto
Valida as configurações do cabeçalho. 

@param oFormer, object, Instância de PriceFormer
@param aCosts, array, array com os custos
@param cBase, character, Base a considerar (1 - custo de reposição, 2 - Último preço de venda) 
@param nTipo, numeric, Tipo do custo 1 - Cabeçalho, 2 - Item

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function VldCusto(oFormer, aCosts, cBase, nTipo)
Local aCosts2
Local cError
Local lRet

//Pega só os não deletados
aCosts2 := XSELECT #(pTab1[1]), #(pTab1[2]), #(pTab1[3]) ;
				FROM (ARR aCosts WHERE !pTab1[4])

If nTipo == 1
	lRet := oFormer:setDefCost(aCosts2, cBase)
	cError := oFormer:GetLog() //O log inteiro
Else
	lRet := oFormer:setItCosts(aCosts2, cBase)
	cError := oFormer:GetLog(.T.) //Apenas o da linha atual
EndIf

If !Empty(cError)
	VisLog(STR0027, cError)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ShowRes
Função que exibe a tela de resultado do processamento, onde o usuário pode
editar as informações, salvá-las ou aplicá-las

@param oFormer, object, Instância de PriceFormer

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ShowRes(oFormer)
Local aParams    := PrcFormF12()
Local nI         := 0
Local aSize      := {}
Local aObjects   := {}
Local aInfo      := {}
Local aPosGet    := {}
Local aCpos      := {}
Local aButtons   := {}
Local aNaoUsado  := {}
Local cPrcPict   := "@E 999,999,999"
Local oMainApp
Local cFunAnt
Local oMsmget
Local oMark

Private lInverte   := .T.
Private opFormer   := oFormer
Private aPosObj    := {}
Private oGraphic
Private oPriDlg

If aParams[7][3] > 0
	cPrcPict += "."+Replicate("9", aParams[7][3])
EndIf

aSize 	    := MsAdvSize()                                              
AAdd(aObjects,{150,100,.T.,.F.})
AAdd(aObjects,{100,100,.T.,.T.})//120255

aInfo	    := {aSize[1],aSize[2],aSize[3],aSize[4],3,3}
aPosObj    := MsObjSize(aInfo,aObjects)

aPosGet    := MsObjGetPos(aSize[3]-aSize[1],310,;
						{{5,70,160,205,295}},;
						{6,34,200,215})

aadd(aButtons,{"RECALC",{|| ItemsParam(oFormer, oMark) }	,STR0028}) //Alterar item		
aadd(aButtons,{"RECALC",{|| CabParam(oFormer, oMark) }		,STR0029}) //Alterar cabeçalho		
aadd(aButtons,{"RECALC",{|| SM4M140Print(oFormer, .T.) }	,STR0030}) //Imprimir	
aadd(aButtons,{"RECALC",{|| Recalc(oFormer, oMark) }		,STR0031}) //Recalcular

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega array com os campos que não serão exibidos no        ³
//³ cabeçalho.                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(oFormer:cItems)

For nI := 1 TO FCount()
	If	(FieldName(nI) <> "Z8_TABELA")
		aAdd(aNaoUsado,FieldDic(FieldName(nI),SD_FFIELD,"SZ8"))
	EndIf   
Next		

// Infomar os campos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos apresentados no MsSelect.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aCpos,GetDicHead("SZA", "ZA_OK",," "))
Aadd(aCpos,GetDicHead("SZA", "ZA_PRODUTO"))
Aadd(aCpos,GetDicHead("SB1", "B1_DESCRI", "GraphDescri()"))
Aadd(aCpos,GetDicHead("SZA", "ZA_ESTADO"))
Aadd(aCpos,GetDicHead("SZA", "ZA_PRECO",,,cPrcPict))
Aadd(aCpos,GetDicHead("SZA", "ZA_PRECOAN"))
Aadd(aCpos,GetDicHead("SZA", "ZA_CUSTO"))

lTela := (aSize[3]<570) .and. IsPlugin() //Verifica se o programa foi iniciado pelo SmartClient ActiveX

Define MsDialog oPriDlg Title STR0032 From aSize[7],00 To aSize[6],aSize[5] OF oMainWnd Pixel   

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ MsSelect Itens da formação de preço                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	oMainApp := GetMainApp()
	cFunAnt := oMainApp:cFunName
	oMainApp:cFunName := "SM4M140"
	GraphDescri()
	oMark:= MsSelect():New(oFormer:cItems,"ZA_OK",,aCpos,/*@lInverte*/,@cMarca,{IIF(lTela,aPosObj[1,3]/2,aPosObj[1,3]),aPosObj[1,2],aPosObj[2,3],aPosObj[2,4]},,,,{||Inverte(oMark, oFormer, cMarca)})
	//oMark:bAval := { || GrvMark(oFormer, cMarca,@lInverte)}
	oMark:oBrowse:lhasMark := .T.
	MarkRefr(oMark, .T.)     
	oMainApp:cFunName := cFunAnt

Activate MsDialog oPriDlg On Init (EnchoiceBar(oPriDlg,{|| m4m140Grv(oFormer, 0, oPriDlg)},{||oPriDlg:End()},,aButtons)) Center

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SavePrc
Função para salvar os dados de um processamento de preço

@param oFormer, object, Instância de PriceFormer

@return logic, Verdadeiro se foi executado com sucesso, falso caso contrário
@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SavePrc(oFormer)

Return ProcFormer(oFormer, {|| oFormer:Save() }, ;
		"Preços salvos com sucesso!", ;
		"Problemas ao salvar os preços", oFormer:GetLog())

//-------------------------------------------------------------------
/*/{Protheus.doc} ApplyPrc
Função para aplicar os preços em uma tabela de preços

@param oFormer, object, Instância de PriceFormer

@return logic, Verdadeiro se foi executado com sucesso, falso caso contrário
@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ApplyPrc(oFormer)
Local aParams    := PrcFormF12()
Local aOutput    := {}
Local lRet       := oFormer:Apply(,aParams[3][3],@aOutput)
Local cLog       := ""
IF lRet
	If Empty(aOutput[1])
		cLog += STR0039+CRLF+Replicate("*", 50)+CRLF
		lRet := .F.
	Else
		cLog += STR0040+CRLF+Replicate("*", 50)+CRLF
		cLog += aOutput[1]+Replicate("*", 50)+CRLF
		cLog += STR0041+CRLF+Replicate("*", 50)+CRLF
	EndIf
	cLog += aOutput[2]+Replicate("*", 50)
	VisLog(STR0042, cLog)
Else
	VisLog(cLog, oFormer:GetLog())
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Recalc
Função para recalcular os impsotos e preços de um processamento de preço

@param oFormer, object, Instância de PriceFormer
@param oMark, object, MarkBrowse a ser atualizado

@return logic, Verdadeiro se foi executado com sucesso, falso caso contrário
@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Recalc(oFormer, oMark)
Local lRet := ProcFormer(oFormer, {|| oFormer:Process(1) }, ;
		"Preços recalculados com sucesso!", ;
		"Problemas ao recalcular os preços", oFormer:GetLog())

MarkRefr(oMark)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ProcFormer
Função para um processamento qualquer de uma oFormer e para o resgate e exibição da mensagem de erro,
caso exista 

@param oFormer, object, Instância de PriceFormer
@param bFormer, codeblock, Bloco de código a executar
@param cSuccess, character, Mensagem a exibir no caso de sucesso
@param cLog, character, Mensagem a exibir no caso de log

@return Verdadeiro se foi executado com sucesso, falso caso contrário
@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ProcFormer(oFormer, bFormer, cSuccess, cLog)
Local lRet       := Eval(bFormer)
IF lRet
	MsgInfo(cSuccess)
Else
	VisLog(cLog, oFormer:GetLog())
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} m4m140Grv
Função chamada pelo botão confirmar da tela de resultado de processamento

@param oFormer, object, Instância de PriceFormer
@param nOption, numeric, Opção a executar (1 - Salvar, 2 - Aplicar). 0 caso seja necessário perguntar (Padrão)
@param oPriDlg, object, Janela de onde a função foi chamada

@return logic, Verdadeiro se foi executado com sucesso, falso caso contrário
@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function m4m140Grv(oFormer, nOption, oPriDlg)
Local lRet       := .F.

Default nOption := 0

If Empty(nOption)
	nOption := IIF(MsgYesNo("Deseja aplicar os preços agora?"), 2, 1)
EndIf

If nOption == 1
	lRet := SavePrc(oFormer)
ElseIf nOption == 2
	lRet := ApplyPrc(oFormer)
EndIf

If lRet .And. ValType(oPriDlg) == "O"
	oPriDlg:End()
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GrvMark
Marca e desmarca o registro

@param oFormer, object,  Instância de PriceFormer
@param cMarca, character, caracter de marcação
@param lInverte, logic, Inverte

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GrvMark(oFormer, cMarca,lInverte) 

dbSelectArea(oFormer:cItems)
RecLock(oFormer:cItems,.F.)
If (oFormer:cItems)->ZA_OK == cMarca
	(oFormer:cItems)->ZA_OK := "  "
Else                     
	(oFormer:cItems)->ZA_OK := cMarca
EndIf
(oFormer:cItems)->(MsUnlock())        

lInverte := !lInverte      

Return(.T.) 

//-------------------------------------------------------------------
/*/{Protheus.doc} Inverte
Inverte a marcação do registro

@param oMark, object, Markbrowse a atualizar
@param oFormer, object, Instância de PriceFormer
@param cMarca, character, caracter de marcação

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Inverte(oMark, oFormer, cMarca)

Local nReg := 0     

nReg := (oFormer:cItems)->(Recno())

dbSelectArea(oFormer:cItems)
dbGoTop()
While (oFormer:cItems)->(!Eof())
	GrvMark(oFormer, cMarca)
	(oFormer:cItems)->(dbSkip())
EndDo   
(oFormer:cItems)->(dbGoto(nReg))

MarkRefr(oMark)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GetGraph
Retorna o gráfico representando os custos do item

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetGraph(nLin, nCol, nWidth, nHeight, oPriDlg, oFormer)
Local aCosts   := oFormer:GetItCosts(.T.)
Local aColor  := {255,0,0}
//sf Cria o gráfico
Local oGraphic
Local nSerie
Local nI
  
If Len(aCosts) > 0
	aCosts := XSELECT #(Round(oFormer:GetCost(m4m140cst[2], .T.), 2)) ;
					, #(m4m140cst[2]+"( "+Alltrim(Str(Round(oFormer:GetCost(m4m140cst[2]), 2), 15, 2))+", "+;
										Alltrim(Str(Round(oFormer:GetCost(m4m140cst[2], .T.), 2), 15, 2))+"%)") ;
				FROM (ARR aCosts ALIAS m4m140cst)
EndIf

If (oFormer:cItems)->ZA_CUSTO > 0 .Or. Len(aCosts) > 0
	oGraphic := TMSGraphic():New( nLin, nCol,oPriDlg,,,RGB(239,239,239),nWidth, nHeight)

	oGraphic:SetTitle(STR0033, STR0034 + oFormer:CurrentID(), CLR_HRED, A_LEFTJUST, GRP_TITLE )
	oGraphic:SetMargins(2,6,6,6)
	oGraphic:SetLegenProp(GRP_SCRRIGHT, CLR_LIGHTGRAY, GRP_AUTO,.T.)
	
	nSerie := oGraphic:CreateSerie( GRP_PIE ) // GRP_PIE=10

	oGraphic:Add(nSerie, Round(oFormer:PercBase(), 2), ;
				"Custo base ( "+Alltrim(Str(Round((oFormer:cItems)->ZA_CUSTO, 2), 15, 2))+", "+;
								Alltrim(Str(Round(oFormer:PercBase(), 2), 15, 2))+"%)", NextColor(@aColor))
	
	For nI := 1 To Len(aCosts)
		oGraphic:Add(nSerie, aCosts[nI, 1], aCosts[nI, 2], NextColor(@aColor) )
	Next

EndIf

Return oGraphic

//-------------------------------------------------------------------
/*/{Protheus.doc} NextColor
Gira as cores do RGB para gerar diferentes cores para um gráfico
Espera-se que o boot inicial seja 255, 0,0
O giro segue a seguinte lógica:
Passagem:
(255, 0, 0) -> (0, 255, 0) -> (0, 0, 255)
Duplo 255
->(255,0,255)->(255,255,0)->(0,255,255)
Aumento de 200 do valor diferente de 255 e volta do início
->(255, 200, 200)->(200, 255, 200)-> ...

@param aColor, array, Matriz que guardará os valores RGB

@return A cor da vez. Sempre a última recebida por parâmetro
@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function NextColor(aColor)
Local nRet := RGB(aColor[1], aColor[2], aColor[3])
Local nAux
If aColor[3] == 255
	If aColor[2] == 255
		aColor[2] := (aColor[1] + 200) % 256
		aColor[3] := aColor[2]
		aColor[1] := 255
	ElseIf aColor[1] == 255
		nAux := aColor[2]
		aColor[2] := aColor[3]
		aColor[3] := nAux
	Else
		aColor[1] := 255
	EndIf
Else
	nAux := aColor[3]
	aColor[3] := aColor[2]
	aColor[2] := aColor[1]
	aColor[1] := nAux
EndIf

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GraphDescri
Renderiza o gráfico do item e depois retorna a descrição do produto

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GraphDescri()

If Type("lNoGraphic") == "U" .Or. !lNoGraphic

IF oGraphic != nil
	FreeObj(oGraphic)
EndIf

	oGraphic := GetGraph(aPosObj[1,1],aPosObj[1,2],aPosObj[1,4],(IIF (lTela,aPosObj[1,3]/2,aPosObj[1,3])), oPriDlg, opFormer)
EndIf

Return Posicione('SB1',1,ZA_PRODUTO,'B1_DESCRI')

//-------------------------------------------------------------------
/*/{Protheus.doc} MarkRefr
Refresh no Mark evitando a criação do gráfico

@param oMark, objeto, Instância do mark a atualizar
@param lGoTop, logic, Determina se deve posicionar no topo ou não no mark

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function MarkRefr(oMark, lGoTop)

Private lNoGraphic := .T.
Default lGoTop := .F.
oMark:oBrowse:Refresh(lGoTop)
lNoGraphic := .F.

GraphDescri()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetPrcForm
Instancia PriceFormer a partir dos parâmetros passados

@param aParams, array, parâmetros de F12 da tela

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetPrcForm(aParams)

Return PriceFormer():New(aParams[1, 3], aParams[2, 3], CalcImps(aParams), cMarca, aParams[7, 3])

//-------------------------------------------------------------------
/*/{Protheus.doc} m4m140vlprs
Validação da precisão

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function m4m140vlprs()
Local lRet      := .T.

If MV_PAR07 > 5
	Help(2,"PRECISAO", STR0037, STR0038)
	lRet := .F.
EndIf

Return lRet