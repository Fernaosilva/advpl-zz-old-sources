#include "PROTHEUS.CH"
#include "COLORS.CH"
#include "FONT.CH"
#include "FOLDER.CH"
#include "TOPCONN.CH"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥CYINVA16  ∫ Autor ≥Carlos A. Gomes Jr. ∫ Data ≥  08/10/03   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Consulta do Historico do Contrato.                         ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP6 IDE                                                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Template Function CYINVA16

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Declaracao de Variaveis                                             ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

Local aCores    := { 	{'LFK_STATUS=="1"', 'BR_AMARELO' },; // Cores da legenda
						{'LFK_STATUS=="2" .or. Empty(LFK_STATUS)', 'DISABLE' },;
						{'LFK_STATUS=="3"', 'ENABLE'},;
						{'LFK_STATUS=="4"', 'BR_PRETO'},;
						{'LFK_STATUS=="5"', 'BR_AZUL'},;						
						{'LFK_STATUS=="6"', 'BR_MARRON'}}

ChkTemplate("LOT")

Private cCadastro := "Consulta do HistÛrico do Contrato"

Private aRotina := { 	{"Pesquisar","AxPesqui",0,1} ,;
						{"Historico","T_HScrVenda(4)",0,2} ,;
						{"Legenda","T_AxLegZK",0,7} }

Private aCampos := { 	{"Proposta"		,"LFK_PROPOS"	,"@!"},;         
                     	{"Contrato"		,"LFK_CONTRA"	,"@!"},; 
                     	{"Historico"	,"LFK_HISTRE"	,"999"},;
                     	{"Desc Hist"	,"LFK_NOMECO"	,"@!"},;
                     	{"Data"			,"LFK_DTHIST"	,""},;
                     	{"Hora"			,"LFK_HSHIST"	,"@!"},;
                     	{"Titular"		,"LFK_TITULA"	,"@!"},;
                     	{"Loja"			,"LFK_LOJA"		,"@!"} }                     	

// As variaveis abaixo tb sao utilizadas no CYINVA09/CYINVA14 para visual. na tela de liberacao
Private _nPrice, _cPrefixo := "", _aValConj := {}, oSolid, aSolid := {}, cSolid
Private oDlg, oFolder, aTitles := {"&Geral","&Parcelas"}
Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock
Private aHeader := {}, aCols := {} 
Private nOpca := 0, _NVLRPRICE := 0, _lReneg := .F.
Private lRefresh := .T., _nValTotal := 0
Private cProposta, cStatus, cContrato, dVenda, dEntrega, cLojaCli := "01" , cCliente, cNomeCli := ""
Private oGetVenda, oGetEntr, oGetCli,  _nTotal := 0, oTotal, cVend, oGetVnd, cNomeVnd := ""
Private lInclui, _nValDesc := 0, _nPerDesc := 0, _nVlrLiq := 0, _lConjAlt := .F., _nValReneg := 0
Private lAltera, lExclui, lVisual, lEdita := .T., lMostra := .F., aReneg := {.F.,.F.,.F.,.F.}
Private _cDtHist := space(8), _cHsHist := space(8)

Private cString := "LFK"
dbSelectArea(cString)
dbSetOrder(2)

//mBrowse(6,1,22,75,cString,aCampos,,,,,aCores)
mBrowse(6,1,22,75,cString,,,,,,aCores)

Return NIL

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
MONTA TELA DE VENDAS
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Template Function HScrVenda(_cTpOper)
                       
_cDtHist := DTOS(LFK->LFK_DTHIST)
_cHsHist := LFK->LFK_HSHIST

 

lInclui := IIF(_cTpOper==1,.T.,.F.)
lAltera := IIF(_cTpOper==2,.T.,.F.)
lExclui := IIF(_cTpOper==3,.T.,.F.)
lVisual := IIF(_cTpOper>=4,.T.,.F.)

If _cTpOper > 4 .and. Empty(LFK->(LFK_CONTRA))
	Alert("")
	Return
Endif

// CONTROLA A ABERTURA DOS GETS DOS CAMPOS, PARA CADA TIPO DE RENEGOCIACAO DO CONTRATO.
// O paramento _cTpOper e passado pela rotina CYINVA14

aReneg[1] := .F.
aReneg[2] := .F.
aReneg[3] := .F.
aReneg[4] := .F.

If lVisual
	lEdita  := .F.
	If Empty(LFK->LFK_CONTRA)
		lMostra := .F.
	Else
		lMostra := .T.
	Endif
Endif

aHeader := {}
aCols := {}
aCampos := {}

//Variaves utilizadas no Folder Parcelas
Private cConjunto := CriaVar("DA0_CODTAB",.F.)
Private cConjAnt  := CriaVar("DA0_CODTAB",.F.)
Private cNmConjunto := Space(40)
Private oGetConj
Private oNmConjunto
Private aHeaderGeral:= {}
Private aColsGeral 	:= {}
Private aCposGeral 	:= {}
Private aHeaderParc := {}
Private aColsParc 	:= {}
Private aCposParc 	:= {}
Private nUsaParc := nUsaGeral := 0
Private oGetParc
Private oGetJuros
Private _nJuros := 0
Private oGetApropr
Private dDtApropr := dDataBase
Private oGetMulta
Private _nmulta := 0
Private oGetDtReneg
Private oGetQtdReneg
Private oListParcelas, oGetTot, oDesc, oValDesc
Private aParcelas := {}
Private _aDiasPad := RetDiasPad()

aAdd( aParcelas, { 	"1", dDataBase,	"ENTRADA", 0, 0, "    ", " ", 0, 0})

ParcCriaHeader()
GeralCriaHeader()

If !lInclui
	MontaVariaveis()
EndIf

// Definicao da Tela
DEFINE MSDIALOG oDlg TITLE "Venda de Imoveis - " + alltrim(str(LFK->LFK_HISTRE) + " " + T_DescHistRen(LFK->LFK_HISTRE) + " em " + dtoc(LFK->LFK_DTHIST) + " as " + LFK->LFK_HSHIST) From 02,03 To 35,97 OF oMainWnd

// Definicao dos folders
@ 15,01 FOLDER oFolder size 367,230 OF oDlg PROMPTS aTitles[1],aTitles[2] PIXEL

// >>>>>> Conteudo do Folder1 <<<<<<<<<

@ 01,02 to 112,362  of oFolder:aDialogs[1] pixel

// Campos
@ 05,004 Say "Proposta" size 30,08 of oFolder:aDialogs[1] pixel
@ 05,040 Say cProposta size 30,08 of oFolder:aDialogs[1] pixel
@ 05,100 Say "Status" size 30,08 of oFolder:aDialogs[1] pixel
@ 05,120 Say cStatus SIZE 50,08 OF oFolder:aDialogs[1] PIXEL
@ 05,195 Say "Contrato" size 30,08 of oFolder:aDialogs[1] pixel
@ 05,225 Say cContrato  SIZE 30,08 OF oFolder:aDialogs[1] PIXEL

@ 20,04 Say "Data Venda" size 40,08 of oFolder:aDialogs[1] pixel
@ 20,40 MSGET oGetVenda  VAR dVenda SIZE 40,08 OF oFolder:aDialogs[1] PIXEL;
Picture "@D" When lEdita 

@ 20,100 Say "Prev. Entrega" size 50,08 of oFolder:aDialogs[1] pixel
@ 20,140 MSGET oGetEntr  VAR dEntrega SIZE 40,08 OF oFolder:aDialogs[1] PIXEL;
Picture "@D" When lEdita

@ 20,195 Say "Vendedor" size 40,08 of oFolder:aDialogs[1] pixel
@ 20,225 MSGET oGetVend  VAR cVend SIZE 40,08 OF oFolder:aDialogs[1] PIXEL;
F3 "SA3" Picture "@!" When lEdita valid BuscaVend(cVend)

@ 20,275  Say cNomeVnd size 80,08 of oFolder:aDialogs[1] pixel

@ 36,04 Say "Cliente" size 40,08 of oFolder:aDialogs[1] pixel
@ 36,40 MSGET oGetCli  VAR cCliente SIZE 40,08 OF oFolder:aDialogs[1] PIXEL;
F3 "L28" Picture "@!" When Iif(aReneg[1],.T.,lEdita) Valid BuscaNome(cCliente+cLojaCli,1)

@ 36,100  Say cNomeCli size 80,08 of oFolder:aDialogs[1] pixel

//Solidarios
CargaSolid()

@ 55,04 Say "Solidarios" size 30,08 of oFolder:aDialogs[1] pixel
@ 55,40 LISTBOX oSolid VAR cSolid Fields HEADER "Nome","CPF","Relacao","Codigo","Lj";
SIZE 320,55 ON DBLCLICK () OF oFolder:aDialogs[1] PIXEL when Iif(aReneg[1],.T.,lEdita)
oSolid:SetArray(aSolid)
oSolid:bLine := { || {aSolid[oSolid:nAt,1],aSolid[oSolid:nAt,2],aSolid[oSolid:nAt,3],aSolid[oSolid:nAt,4],aSolid[oSolid:nAt,5]} }

// Imoveis
@ 115,02 to 203,362 Label "Itens da Venda" of oFolder:aDialogs[1] pixel

//Configuracoes da Getdados do Folder Geral
aHeader := {}
aCols   := {}
aHeader := aHeaderGeral
aCols   := aColsGeral
aCampos := aCposGeral
n := 1
oGet := MSGetDados():New(124,03,200,360,Iif(lEdita,3,1),"T_HA05LINOK","T_HA05TUDOOK","",.T.,,,,,,,,"T_HA05DELOK",oFolder:aDialogs[1])
oGet:oBrowse:bEditCol := {|| T_HSomaTotal() }
@ 205,230  Say "TOTAL" size 20,08 of oFolder:aDialogs[1] pixel
@ 205,280  Say oTotal Var _nTOTAL size 40,08 picture "@e 99,999,999,999.99" of oFolder:aDialogs[1] pixel
// >>>>>>> Fim Folder1 <<<<<<<<<<

// >>>>>>> Conteudo Folder2 <<<<<<<<<<
// Selecao do Conjunto
@ 05,05 Say "Condicao" size 30,08 of oFolder:aDialogs[2] pixel
@ 05,30 MSGET oGetConj VAR cConjunto SIZE 30,08 OF oFolder:aDialogs[2] PIXEL F3 "DA0" Picture "@!"  ;
When Iif(aReneg[2],.T.,lEdita) 
@ 05,80 Say cNmConjunto   of oFolder:aDialogs[2] pixel

@ 04,190 Say "Proposta" size 30,08 of oFolder:aDialogs[2] pixel
@ 04,220 Say cProposta size 30,08 of oFolder:aDialogs[2] pixel
@ 04,245 Say "Status" size 30,08 of oFolder:aDialogs[2] pixel
@ 04,265 Say cStatus size 50,08 of oFolder:aDialogs[2] pixel
@ 12,190 Say "Contrato" size 30,08 of oFolder:aDialogs[2] pixel
@ 12,220 Say cContrato SIZE 30,08 OF oFolder:aDialogs[2] PIXEL

//Getdados das Parcelas
//Configuracoes da Getdados do Folder Parcelas
aHeader := {}
aCols := {}
aHeader := aHeaderParc
aCols	:= aColsParc
aCampos := aCposParc
n := 1
oGetParc := MSGetDados():New(20,03,100,350,Iif(Iif(aReneg[2],.T.,lEdita),3,1),"T_HLinBrwParcOK()","T_HTudBrwParcOk()","+DA1_ITEM",.T.,,,,1000,,,,"T_HDelParcOk()",oFolder:aDialogs[2])
oGetParc:oBrowse:bEditCol := {|| T_HZeraDesc() }

oFolder:bChange := {|| ChangeFolder(oFolder,lInclui,oGetParc)}

//Juros
@ 110,05 Say "Juros"  size 30,08 of oFolder:aDialogs[2] pixel
@ 110,30 MSGET oGetJuros  VAR _nJuros  PICTURE "@E 999,999.99" SIZE 30,08 OF oFolder:aDialogs[2] PIXEL  When lEdita

//Data Apropriacao
@ 110,085 Say "Dt.Apropriacao"  size 37,08 of oFolder:aDialogs[2] pixel
@ 110,125 MSGET oGetApropr VAR dDtApropr SIZE 50,08 OF oFolder:aDialogs[2] PIXEL  When lEdita

//Multa Atraso
@ 129,05 Say "Multa"  size 30,08 of oFolder:aDialogs[2] pixel
@ 129,30 MSGET oGetMulta VAR _nmulta PICTURE "@E 999,999.99" SIZE 30,08 OF oFolder:aDialogs[2] PIXEL  When lEdita
     
If !Empty(LFK->LFK_DTRENE)
	//Data residuo
	@ 129,085 Say "Renegociacao"  size 35,08 of oFolder:aDialogs[2] pixel
	@ 129,125 MSGET oGetDtReneg  VAR LFK->LFK_DTRENE SIZE 35,08 OF oFolder:aDialogs[2] PIXEL  When .F.
    @ 129,162 MSGET oGetQtdReneg VAR LFK->LFK_QTDREN SIZE 13,08 OF oFolder:aDialogs[2] PIXEL  When .F.	
Endif

//Botao para recalculo
@ 150,114 BUTTON "&Recalculo" SIZE 60,12 OF oFolder:aDialogs[2] Pixel ACTION HRecalcValores(.T.) when lEdita
@ 163,114 BUTTON "Resi&duo"   SIZE 60,12 OF oFolder:aDialogs[2] Pixel ACTION MostraRes() when lMostra
@ 176,114 BUTTON "C&orrecao"  SIZE 60,12 OF oFolder:aDialogs[2] Pixel ACTION MostraCorr() when lMostra
@ 189,114 BUTTON "&Financeiro"  SIZE 60,12 OF oFolder:aDialogs[2] Pixel ACTION MostraParc() when lMostra

@ 155,005 to 200,105 Label "Valores" of oFolder:aDialogs[2] pixel
@ 165,010 Say Iif(aReneg[2],"Saldo   ","Imoveis ") of oFolder:aDialogs[2] pixel
@ 165,050 MSGET oGetTot VAR _nTotal PICTURE "@e 999,999,999.99" SIZE 50,08 OF oFolder:aDialogs[2] PIXEL  When .F.
@ 175,010 Say "Desconto " of oFolder:aDialogs[2] pixel
@ 175,050 MSGET oDesc VAR _nValDesc PICTURE "@e 999,999,999.99" SIZE 50,08 OF oFolder:aDialogs[2] PIXEL  When .F.
@ 185,010 Say "Total " of oFolder:aDialogs[2] pixel
@ 185,050 MSGET oValDesc VAR _nVlrLiq PICTURE "@e 999,999,999.99" SIZE 50,08 OF oFolder:aDialogs[2] PIXEL  When .F.

//ListBox das Parcelas
@ 110,180 LISTBOX oListParcelas FIELDS HEADER 	"Par",;
												"Vencto",;
												"Tipo",;
												"Vlr Orig" SIZE 170,090 OF oFolder:aDialogs[2] PIXEL

oListParcelas:SetArray( aParcelas )
oListParcelas:bLine := {|| {	aParcelas[oListParcelas:nAt,1],;
								aParcelas[oListParcelas:nAt,2],;
								aParcelas[oListParcelas:nAt,3],;
								aParcelas[oListParcelas:nAt,4]}}

// >>>>>>> Fim Folder2 <<<<<<<<<<

ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||nopca:=1,If(T_HVLDGRAVA(),oDlg:End(),nOpca :=0)},{||nOpca :=0,oDlg:End()}),;
ChangeFolder(oFolder,lInclui,oGetParc))

_lConjAlt := .F.

Return NIL


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
LEGENDA DO CONTRATO
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Template Function AxLegZK()
Local aLegenda := {	{"BR_AMARELO","Proposta"} ,;
					{"DISABLE","Proposta Bloqueada"},;
					{"ENABLE","Contrato Gerado"},;
					{"BR_PRETO","Proposta Cancelada"},;
					{"BR_AZUL","Contrato Encerrado"},;
					{"BR_MARRON","Contrato Cancelado"}}
					
BrwLegenda(cCadastro,"Legenda",aLegenda) // Legenda

Return .T.


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
CARREGA OS SOLIDARIOS DO CONTRATO PARA A MATRIZ DO LISTBOX
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function CargaSolid()
Local aArea := GetArea()
aSolid := {}

DbSelectArea("LFJ")
DbSetOrder(1)
If DbSeek( xFilial("LFJ") + _cDtHist + _cHsHist + cProposta )
	While !Eof() .and.  xFilial("LFJ") == LFJ->LFJ_FILIAL .and. DTOS(LFJ->LFJ_DTHIST) == _cDtHist .and. LFJ->LFJ_HSHIST == _cHsHist .and. LFJ->LFJ_PROPOS == cProposta
		SA1->(DbSetOrder(1))
		SA1->(DbSeek( xFilial("SA1") + LFJ->LFJ_CODSOL + LFJ->LFJ_LJSOLI ))
		AADD(aSolid,{SA1->A1_NOME,SA1->A1_CGC,LFJ->LFJ_GRAU,LFJ->LFJ_CODSOL,LFJ->LFJ_LJSOLI,LFJ->LFJ_CONJU,LFJ->LFJ_LJCONJ,LFJ->LFJ_CIVIL})
		LFJ->(DbSkip())
	End
Endif

AADD(aSolid,{Space(Len(SA1->A1_NOME)),Space(Len(SA1->A1_CGC)),Space(Len(LFJ->LFJ_GRAU)),Space(Len(LFJ->LFJ_CODSOL)),Space(Len(LFJ->LFJ_LJSOLI)),Space(Len(SA1->A1_COD)),Space(Len(SA1->A1_LOJA)),Space(Len(SA1->A1_CYCIVIL))})
RestArea(aArea)

Return NIL

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
BUSCA NO CADASTRO DE CLIENTE SA1
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function BuscaNome(cChave,nChama)
Local _lRet := .T., _nReg,	_cCod, _cLj, _cCivil

SA1->(DbSetOrder(1))
If SA1->(DbSeek(xFilial("SA1") + cChave))
	If nChama == 1  // titular
		cNomeCli := SA1->A1_NOME
		If SA1->A1_CYCIVIL $ "C/O" .and. !Empty(SA1->A1_CYCONJU)
			aSolid := {}
			_nReg   := SA1->(Recno())
			_cCod   := SA1->A1_COD
			_cLj    := SA1->A1_LOJA
			_cCivil := SA1->A1_CYCIVIL
			SA1->(DbSetOrder(1))
			SA1->(DbSeek( xFilial("SA1") + SA1->A1_CYCONJU + SA1->A1_CYLJCNJ ))
			AADD(aSolid,{SA1->A1_NOME,SA1->A1_CGC,Iif(SA1->A1_CYCIVIL == "C","CONJUG","COMPAN"),SA1->A1_COD,SA1->A1_LOJA,_cCod,_cLj,_cCivil})
			SA1->(DbGoTop())
			AADD(aSolid,{Space(Len(SA1->A1_NOME)),Space(Len(SA1->A1_CGC)),Space(Len(LFJ->LFJ_GRAU)),Space(Len(LFJ->LFJ_CODSOL)),Space(Len(SA1->A1_LOJA)),Space(Len(SA1->A1_COD)),Space(Len(SA1->A1_LOJA)),Space(Len(SA1->A1_CYCIVIL))})
			If oSolid <> NIL
				oSolid:SetArray(aSolid)
				oSolid:bLine := { || {aSolid[oSolid:nAt,1],aSolid[oSolid:nAt,2],aSolid[oSolid:nAt,3],aSolid[oSolid:nAt,4],aSolid[oSolid:nAt,5]} }
				oSolid:Refresh()
			Endif
		Endif
	Else
		cNome := SA1->A1_NOME
	Endif
Else
	If nChama == 1
		Alert("Cliente nao cadastrado. Verifique.")
	Else
		Alert("Solidario nao localizado no cadastro de clientes. Verifique.")
	Endif
	_lRet := .F.
Endif
Return _lRet


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
CHAMA A FUNCAO HSomaTotal()
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Template Function HA05LINOK()
T_HSomaTotal()
Return .t.

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
CHAMA A FUNCAO HSomaTotal()
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Template Function HA05TUDOOK()
Local _i, _lRet := .T.
T_HSomaTotal()
For _i := 1 to Len(aCols)
	If aCols[_i,Len(aHeader)+1] == .F.  // Linha ativa
		_lRet := T_HVldImovel(aCols[_i,1])
	Endif
Next
Return _lRet

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
CHAMA A FUNCAO HSomaTotal()
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Template Function HA05DELOK()
T_HSomaTotal()
Return .t.

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
SOMA A COLUNA TOTAL DO aCols E ATUALIZA A VARIAVEL _nTotal
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Template Function HSomaTotal()
Local _i

_nTotal := 0
For _i := 1 to Len(aCols)
	If aCols[_i,Len(aHeader)+1] == .F.  // Linha ativa
		_nTotal += aCols[_i,5]
	Endif
	oTotal:Refresh()
Next

Return .t.

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
VALIDA IMOVEL
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Template Function HVldImovel(cChave)
Local _i
Local _lRet := .T.

If Len(Alltrim(cChave)) <= 2
	_lRet := .F.
Endif

If _lRet
	LE8->(DbSeek(xFilial("LE8")+cChave))
	If LE8->LE8_STATUS <> "LV" .and. LE8->LE8_STATUS <> "RE"
		Alert("O Imovel "+cChave+" nao pode ser vendido.Verifique.")
		_lRet := .F.
	Endif
	
	If LE8->LE8_STATUS == "RE"
		Alert("ATENCAO"+CHR(13)+"O Imovel "+cChave+" se encontra reservado em outra proposta.")
	Endif
Endif

If _lRet
	For _i := 1 to Len(aCols)
		If aCols[_i,Len(aHeader)+1] == .F.  // Linha ativa
			If aCols[_i,1] == cChave
				Alert("O Imovel "+cChave+" ja esta adicionado a venda.")
				_lRet := .F.
			Endif
		Endif
	Next
Endif

Return _lRet

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
BUSCA VENDEDOR
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function BuscaVend()
Local _lRet := .T.

SA3->(DbSetOrder(1))
If SA3->(DbSeek(xFilial("SA3")+cVend))
	cNomeVnd := SA3->A3_NOME
Else
	Alert("Vendedor nao cadastrado")
	_lRet := .F.
Endif

Return _lRet


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
MONTA O aHeaderParc PARA AS PARCELAS
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function ParcCriaHeader()
Local _cX3Valid := ""
nUsaParc := 0
aHeaderParc := {}

dbSelectArea("SX3")
DbSetOrder(1)
dbSeek("DA1")
While !Eof() .And. (x3_arquivo == "DA1")
	If X3USO(X3_USADO) .And. cNivel >= x3_nivel  .AND.  X3_CAMPO <> "DA1_CODTAB" .AND. X3_CAMPO <> "DA1_DESTAB"
		
		//Para adicionar o campo Valor no Browse (apos o percentual)
		If Upper(Alltrim(X3_TITULO)) == "%"
			Aadd(aHeaderParc,{ "Valor", "Valor", "@E 999,999,999.99",14, 2,"T_HVLDVALOR()",CHR(0)+CHR(0)+CHR(1),"N", "","" } )
			Aadd( aCposParc, x3_campo )
			nUsaParc++
		EndIf
		
		//Para adicionar o campo Data 1.o Vencto no Browse
		If Upper(Alltrim(X3_CAMPO)) == "DA1_CYVENC"
			Aadd(aHeaderParc,{ "Dt 1.o Vcto", "DT1VCTO", "",8, 0,"T_HVLDDTVENC()",CHR(0)+CHR(0)+CHR(1),"D", "","" } )
			Aadd( aCposParc, x3_campo )
			nUsaParc++
		EndIf
		
		//Para adicionar o campo Data da correcao no Browse
		If Upper(Alltrim(X3_CAMPO)) == "DA1_CYRESI"
			Aadd(aHeaderParc,{ "Dt Correcao", "DT1CORR", "",8, 0,"",CHR(0)+CHR(0)+CHR(1),"D", "","" } )
			Aadd( aCposParc, x3_campo )
			nUsaParc++
		EndIf
		
		//Para adicionar o campo Data de vencimento do residuo
		If Upper(Alltrim(X3_CAMPO)) == "DA1_ATIVO"
			Aadd(aHeaderParc,{ "Dt.Residuo", "DT1RESID", "",8, 0,"",CHR(0)+CHR(0)+CHR(1),"D", "","" } )
			Aadd( aCposParc, x3_campo )
			nUsaParc++
		EndIf
		nUsaParc++
		
		If Upper(Alltrim(X3_CAMPO)) == "DA1_QTDLOT"
			_cX3Valid := "T_HVLDPER()"
		Else
			_cX3Valid := x3_valid
		EndIf
		
		Aadd(aHeaderParc,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, _cX3Valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context } )
		Aadd( aCposParc, x3_campo )
	EndIf
	dbSkip()
End

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
MONTA O aHeader DO FOLDER GERAL
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function GeralCriaHeader()
nUsaGeral := 0
aHeaderGeral := {}

dbSelectArea("SX3")
DbSetOrder(1)
dbSeek("LFL")
While !Eof() .And. (x3_arquivo == "LFL")
	If X3USO(X3_USADO) .And. cNivel >= x3_nivel .AND. X3_BROWSE == "S"
		nUsaGeral++
		Aadd(aHeaderGeral,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, x3_valid,;
		x3_usado, x3_tipo, x3_arquivo,x3_context } )
		Aadd( aCposGeral, x3_campo )
	EndIf
	dbSkip()
End

aColsGeral := Array(1, nUsaGeral+1)


nUsado:= 0
dbSelectArea("SX3")
DbSetOrder(1)
dbSeek("LFL")
While !Eof() .And. (x3_arquivo == "LFL")
	If X3USO(X3_USADO) .And. cNivel >= x3_nivel .AND. X3_BROWSE == "S"
		nUsado++
		If x3_tipo == "C"
			aColsGeral[1][nUsado] := SPACE(x3_tamanho)
		ElseIf x3_tipo == "N"
			aColsGeral[1][nUsado] := 0
		ElseIf x3_tipo == "D"
			aColsGeral[1][nUsado] := CTOD("  /  /  ")
		ElseIf x3_tipo == "M"
			aColsGeral[1][nUsado] := ""
		Else
			aColsGeral[1][nUsado] := .F.
		EndIf
		If x3_context == "V"
			aColsGeral[1][nUsado] := CriaVar(ALLTRIM(X3_CAMPO),.F.)
		EndIf
	EndIf
	dbSkip()
End

aColsGeral[1][nUsado+1] := .F.

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
ATUALIZA O aHeader E aCols DA PASTA QUE ESTA RECEBENDO O FOCO E GRAVAR O 
aHeader E aCols DA PASTA QUE PERDEU O FOCO
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function ChangeFolder(oFolder,lInclui,oGetParc)

If oFolder:nOption == 1 //Folder Geral
	//Grava Configuracoes da Getdados do Folder Parcelas
	aHeaderParc := aHeader
	aColsParc := aCols
	aCposParc := aCampos
	
	//Configuracoes da getdados do folder Geral
	aHeader := aHeaderGeral
	aCols   := aColsGeral
	aCampos := aCposGeral
	        
	If aReneg[2] .and. _nValTotal > 0 // aditivo
       _nValReneg := _nTotal
	   _nTotal    := _nValTotal	   
	   _nValTotal := 0	   
	Endif
	
	oGet:ForceRefresh()
	
ElseIf oFolder:nOption == 2 //Folder Parcelas
	//Grava Configuracoes da Getdados do Folder Geral
	aHeaderGeral := aHeader
	aColsGeral   := aCols
	aCposGeral 	 := aCampos
	
	//Configuracoes da Getdados do Folder Parcelas
	aHeader := aHeaderParc
	aCols	:= aColsParc
	aCampos := aCposParc

	If aReneg[2] .and. _nValTotal == 0 // aditivo
	   _nValTotal := _nTotal
	   _nTotal    := _nValReneg
	Endif
	
	oGetParc:ForceRefresh()
	
	AtualizaDesc()
	
	//Funcao para calcular o valor das parcelas
	If _nTotal > 0 .and. !Empty(cConjunto)
		HRecalcValores(.T.)
	Endif
EndIf

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
RECALCULA OS VALORES DAS PARCELAS TANTO NO GETDADOS DO CONJUNTO QUANTO DAS 
PARCELA DO LISTBOX. NECESSARIO QUE O aHeader E O aCols, ESTEJAM POSICIONADOS
PARA O FOLDER PARCELAS
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function HRecalcValores(_bVisual)

Local ni,nj,_i
Local _aColsTmp 	:= {}
Local _nQtParcelas 	:= 0
Local _nVlTotParc  	:= 0
Local _nVlUnitParc 	:= 0
Local _cCdTipo  	:= ""
Local _cNmTipo  	:= ""
Local _nDias1Vencto	:= 0
Local _dVenctoParc	:= Ctod("")
Local _cDia 		:= ""
Local _nMes 		:= 0 
Local _nAno 		:= 0
Local _nTotPer 		:= 0
Local _nVlrOrig
Local _nParcPrice 	:= 0
Local _nPrincip 	:= 0

_NVLRPRICE 	:= 0
_aValConj 	:= {}

If oFolder:nOption == 1 .AND. _bVisual //Folder Geral
	Alert("Nao È possivel recalcular as parcelas estando no folder Geral.")
	Return .F.
EndIf

_nPosSeq      := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_ITEM"})
_nPosParcelas := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_PRCVEN"})
_nPosPerc	  := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_QTDLOT"})
_nPosValor	  := aScan(aHeaderParc,{|e|Trim(e[2])=="Valor"})
_nPosDt1Vcto  := aScan(aHeaderParc,{|e|Trim(e[2])=="DT1VCTO"})
_nPosDt1CORR  := aScan(aHeaderParc,{|e|Trim(e[2])=="DT1CORR"})
_nPosDt1RESI  := aScan(aHeaderParc,{|e|Trim(e[2])=="DT1RESID"})
_nPosParcRes  := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYPARC"})
_nPosDia1Venc := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYVENC"})
_nPosCdTipo   := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYTIPO"})
_nPosNmTipo   := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYDSTP"})
_nPosPrice    := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYPRIC"})
_nPosFPrc     := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYFPRC"})
_nPosTPrc     := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYTPRC"})
_nPosForma    := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYFORM"})
_nPosResiduo  := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYRESI"})
_nPosIndice   := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYIND"})

//Verificacao se os percentuais de valores resultam no valor total
If Len(aColsParc) > 0
	For ni:=1 to Len(aColsParc)
		If aColsParc[ni][nUsaParc+1]
			Loop
		EndIf
		_nTotPer := _nTotPer + aColsParc[ni][_nPosPerc]
	Next
	If _nTotPer <> 100
		Alert("Soma dos itens È diferente do valor total da venda. Nao sera efetuado o recalculo das parcelas")
		Return .F.
	EndIf
EndIf

//Primeiro atualizo os valores do Conjunto
For ni:=1 to Len(aColsParc)
	If aColsParc[ni][nUsaParc+1]
		Loop
	EndIf
	
	//Valor
	aColsParc[ni][_nPosValor] := Round(((_nTotal - _nValDesc) * aColsParc[ni][_nPosPerc] / 100),2)
	//Data do 1.o Vencto
	If Empty(aColsParc[ni][_nPosDt1Vcto]) .and. !Empty(aColsParc[ni][_nPosDia1Venc])
		aColsParc[ni][_nPosDt1Vcto] :=  Ret1Vencto(Iif(aReneg[2],dDataBase,dVenda), aColsParc[ni][_nPosDia1Venc])
	EndIf
	If Empty(aColsParc[ni][_nPosDt1Vcto])
		aColsParc[ni][_nPosDt1Vcto] :=  dDataBase
	EndIf
	
	If Empty(aColsParc[ni][_nPosDt1Corr])
		aColsParc[ni][_nPosDt1Corr] := T_CalcDtCorr(Iif(aReneg[2],dDataBase,dVenda),aColsParc[ni][_nPosIndice])
	Endif
	
	If aColsParc[ni][_nPosResiduo] == "N"
		aColsParc[ni][_nPosParcRes]  := 0
		aColsParc[ni][_nPosDt1Resid] := ctod("")
	Endif
	
	If Empty(aColsParc[ni][_nPosDt1Resid]) .and. aColsParc[ni][_nPosParcRes] > 0
		//Data de Vencto do residuo baseado na data do vencimento da primeira parcela
		//+ a quantidade de parcelas que acumula residuo
		//		_dVenctoResi := LFN->LFN_PRIMVE  // Alteracao solicitada para tratar a data da
		_dVenctoResi := Iif(aReneg[2],dDataBase,dVenda)          //  venda - Douglas 16/07/03
		_cDia := Strzero(Day(_dVenctoResi),2)
		_nMes := Month(_dVenctoResi) + aColsParc[ni][_nPosParcRes] //(LFN->LFN_PARCRE-1)
		_nAno := Year(_dVenctoResi)
		If _nMes > 12
			_nAno += Int(_nMes/12)
			_nMes := (_nMes - 12)
		Endif
		_dVenctoResi := StoD(Str(_nAno,4)+Strzero(_nMes,2)+ _cDia)
		aColsParc[ni][_nPosDt1Resid] := _dVenctoResi
	Endif
Next

//--------------------------+
// Atualizacao das Parcelas |
//--------------------------+
aParcelas := {}
//_aColsParc := ASORT(aColsParc,,, { |x,y| x[2] < y[2] })

//LayOut do Array aParcelas
// 1 - Item
// 2 - Vencto
// 3 - Tipo
// 4 - Valor

// Por conjunto
For ni:=1 to Len(aColsParc)
	If aColsParc[ni][nUsaParc+1]
		Loop
	EndIf
	
	//Valores
	_nQtParcelas := aColsParc[ni][_nPosParcelas]
	_nVlTotParc  := aColsParc[ni][_nPosValor]
	_cCdTipo  	 := Alltrim(aColsParc[ni][_nPosCdTipo])
	_cNmTipo  	 := Alltrim(aColsParc[ni][_nPosNmTipo])
	
	DbSelectArea("LFD")
	DbSetOrder(1)
	DbSeek(xFilial("LFD")+_cCdTipo)
	
	_nIntevalDias:= LFD->LFD_INTERV 	
	
	If aColsParc[ni][_nPosFPrc] == 0 .and. aColsParc[ni][_nPosTPrc] > 0
		aColsParc[ni][_nPosFPrc] := T_CoefPrice(aColsParc[ni][_nPosTPrc],_nIntevalDias,aHeaderParc[_nPosFPrc,5])
	Endif
	
	_nPrice  := (aColsParc[ni][_nPosFPrc] / 100)
	
	If aColsParc[ni][_nPosPrice] == "S"  // Calculo Price

		nBegin := Iif(aColsParc[ni][_nPosDia1Venc]=="1",0,1)

		// Analisa a necessidade de corrigir o valor financiado ate a data de vencto.		
		If !Empty(aColsParc[ni][_nPosIniPr]) .And. aColsParc[ni][_nPosDt1Vcto] > aColsParc[ni][_nPosIniPr]
			nPeri       := INT((aColsParc[ni][_nPosDt1Vcto] - aColsParc[ni][_nPosIniPr])/30)
			nTaxaMes    := T_CoefPrice(aColsParc[ni][_nPosTPrc],1,aHeaderParc[_nPosFPrc,5]) / 100
			_nVlTotParc := Round(_nVlTotParc*((1+nTaxaMes)^nPeri),2)
		EndIf

		_nVlUnitParc	:= T_CalcPrice(_nPrice,_nQtParcelas,_nVlTotParc,nBegin)	
		
	Else
		_nVlUnitParc	:= Round((_nVlTotParc/_nQtParcelas),2)
		Aadd(_aValConj,0)
		_nParcPrice		:= 0
		_nPrincip 		:= 0
	Endif
	
	//Datas
	_dVenctoParc := aColsParc[ni][_nPosDt1Vcto]
	
	_cDia := SubStr(Dtos(_dVenctoParc),7,2)   //Dia que sera replicado para todas as parcelas
	
	_nPriceCnj  := 0

	// Preenche o vetor das parcelas
	For nj:=1 to _nQtParcelas
		
		// SEM PRICE
		If aColsParc[ni][_nPosPrice] == "N"
			//Caso seja a ultima parcela, verifico se e necessario alterar o valor
			If nj == _nQtParcelas
				If _nVlTotParc <> (_nVlUnitParc * _nQtParcelas)
					_nVlUnitParc := _nVlUnitParc + (_nVlTotParc - (_nVlUnitParc * _nQtParcelas) )
				EndIf
			EndIf
			_nPrincip   := _nVlUnitParc
		Endif
		
		_dVenctoParc := StoD(SubStr(DtoS(_dVenctoParc),1,6) + RetDiaValido(_cDia,Strzero(Month(_dVenctoParc),2)))
		
		// COM PRICE		
		If aColsParc[ni][_nPosPrice] == "S"
			
			// PRINCIPAL DA PARCELA
			_nPrincip   := Round((_nVlUnitParc/((1+(_nPrice)) ^ (_nQtParcelas+1-nj))),2)
			
			// PRICE DA PARCELA
			_nParcPrice := 	_nVlUnitParc - _nPrincip
			_NVLRPRICE  += _nParcPrice
			_nPriceCnj  += _nParcPrice
			
		Endif
		
		aAdd( aParcelas, { "   ",; 
							_dVenctoParc,;
							_cNmTipo,;
							Transform(_nVlUnitParc,"@e 999,999,999.99"),;
							_nVlUnitParc,;
							Strzero(val(aColsParc[ni][_nPosSeq]),2)+_cCdTipo,;
							aColsParc[ni][_nPosForma],;
							_nParcPrice,;
							_nPrincip})
		
		//Data de Vencto da proxima parcela
		_nMes := Month(_dVenctoParc) + _nIntevalDias
		_nAno := Year(_dVenctoParc)
		
		If _nMes > 12
			_nAno += Int(_nMes/12)
			_nMes := _nMes - 12
		Endif
		
		_dVenctoParc := StoD(Str(_nAno,4)+Strzero(_nMes,2)+ RetDiaValido(_cDia,Strzero(_nMes,2)))
	Next    
	
	If aColsParc[ni][_nPosPrice] == "S"
		Aadd(_aValConj,_nPriceCnj)
		_nPriceCnj := 0
	Endif
Next

ASORT(aParcelas,,, { |x,y| x[2] < y[2] }) 

For _i := 1 to Len(aParcelas)
   	aParcelas[_i,1] := 	Strzero(_i,3)
Next

If _bVisual
	oListParcelas:SetArray( aParcelas )
	oListParcelas:bLine := {|| {	aParcelas[oListParcelas:nAt,1],;
									aParcelas[oListParcelas:nAt,2],;
									aParcelas[oListParcelas:nAt,3],;
									aParcelas[oListParcelas:nAt,4]}}
	
	oListParcelas:Refresh()
	
	aCols := aColsParc
	
	oGetParc:Refresh()
EndIf

Return .T.

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
RETORNA O VENCIMENTO DA PRIMEIRA PARCELA VERIFICANDO O DIA. CASO O PARAMETRO
MV_CYDIAVC ESTEJA PREENCHIDO, UTILIZO AS OPCOES QUE ESTAO CADASTRADAS
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function Ret1Vencto(_dVencto,_nPer)
Local _nMes, _nAno, _cDia, _cRetVencto

_cDia := Right(Dtos(_dVencto),2)
_nMes := Month(_dVencto) + _nPer
_nAno := Year(_dVencto)

If _nMes > 12
	_nAno += Int(_nMes/12)
	_nMes := _nMes - 12
Endif

_cRetVencto := StoD(Str(_nAno,4)+Strzero(_nMes,2)+ RetDiaValido(_cDia,Strzero(_nMes,2)))

Return _cRetVencto


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
RETORNA UM ARRAY CONTENDO DIAS PADROES CADASTRADO NO PARAMETRO MV_CYDIAVC
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function RetDiasPad()
Local ni
Local _cMV_CYDIAVC := ""
Local _aRet := {}
Local _cNumDia := ""

//Criacao do parametro MV_CYDIAVC que contem os dias padroes de vencimento (caso o parametro esteje em branco
//o dia do vencimento sera o dia da primeira parcela do tipo
DbSelectArea("SX6")
DbSetOrder(1)
If !DbSeek(xFilial("SX6")+"MV_CYDIAVC")
	Reclock("SX6",.T.)
	Replace X6_VAR		With	"MV_CYDIAVC"
	Replace X6_TIPO		With	"C"
	Replace X6_DESCRIC	With	"Dias padroes para vencimento das parcelas"
	Replace X6_DESC1	With	"Separados por / "
	Replace X6_CONTEUD	With	""
	Replace X6_CONTSPA	With	""
	Replace X6_CONTENG	With	""
	Replace X6_PROPRI	With	"U"
	MsUnLock()
EndIf

_cMV_CYDIAVC := Alltrim(GetMV("MV_CYDIAVC"))

If !Empty(_cMV_CYDIAVC)
	For ni:=1 to Len(_cMV_CYDIAVC)
		If SubStr(_cMV_CYDIAVC,ni,1) == "/"
			If !Empty(_cNumDia)
				AAdd(_aRet, Val(_cNumDia))
			EndIf
			_cNumDia := ""
		Else
			_cNumDia := _cNumDia + SubStr(_cMV_CYDIAVC,ni,1)
		EndIF
	Next
EndIF

If !Empty(_cNumDia)
	AAdd(_aRet, Val(_cNumDia))
EndIf

Return _aRet


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
RETORNA O DIA VALIDO DO MES  
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function RetDiaValido(_cDia,_cMes)

Do Case
	Case _cMes == "01"
		If _cDia > "31"
			_cDia := "31"
		EndIf
	Case _cMes == "02"
		If _cDia > "28"
			_cDia := "28"
		EndIf
	Case _cMes == "03"
		If _cDia > "31"
			_cDia := "31"
		EndIf
	Case _cMes == "04"
		If _cDia > "30"
			_cDia := "30"
		EndIf
	Case _cMes == "05"
		If _cDia > "31"
			_cDia := "31"
		EndIf
	Case _cMes == "06"
		If _cDia > "30"
			_cDia := "30"
		EndIf
	Case _cMes == "07"
		If _cDia > "31"
			_cDia := "31"
		EndIf
	Case _cMes == "08"
		If _cDia > "31"
			_cDia := "31"
		EndIf
	Case _cMes == "09"
		If _cDia > "30"
			_cDia := "30"
		EndIf
	Case _cMes == "10"
		If _cDia > "31"
			_cDia := "31"
		EndIf
	Case _cMes == "11"
		If _cDia > "30"
			_cDia := "30"
		EndIf
	Case _cMes == "12"
		If _cDia > "31"
			_cDia := "31"
		EndIf
EndCase

Return _cDia


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
VALIDA O VALOR DO TIPO DO CONJUNTO PARA AJUSTE AUTOMATICO DO PERCENTUAL
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Template Function HVLDVALOR()
Local _bRet := .T.
Local _nPosPerc	  := aScan(aHeader,{|e|Trim(e[2])=="DA1_QTDLOT"})
Local _nPosValor  := aScan(aHeader,{|e|Trim(e[2])=="Valor"})

Local _nVlPerc := Round(((100 * M->Valor) / (_nTotal - _nValDesc)),5)

M->DA1_QTDLOT := _nVlPerc
aColsParc[n][_nPosPerc] := _nVlPerc

Return .T.

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
VALIDA A DATA DE VENCIMENTO DA PARCELA NA DIGITACAO
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Template Function HVLDDTVENC()
Local _bRet := .T.

If (M->DT1VCTO < (dDataBase - 7) .or. M->DT1VCTO < Iif(aReneg[2],dDataBase,dVenda)) .and. !Empty(M->DT1VCTO)
	Alert("Data de vencimento invalida")
	_bRet := .F.
Endif

Return _bRet


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
VALIDA % DO TIPO DO CONJUNTO PARA AJUSTE AUTOMATICO DO VALOR
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Template Function HVLDPER()

Local _bRet 	  := .T.
Local _nPosPerc	  := aScan(aHeader,{|e|Trim(e[2])=="DA1_QTDLOT"})
Local _nPosValor  := aScan(aHeader,{|e|Trim(e[2])=="Valor"})

Local _nVlDesc := Round(((_nTotal - _nValDesc) * M->DA1_QTDLOT / 100),2)

M->Valor := _nVlDesc
aColsParc[n][_nPosValor] := _nVlDesc

Return _bRet

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
VALIDACAO ANTES DA GRAVACAO 
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Template Function HVldGrava()
Local _i
Local _lRet := .T., nPos, nSoma := 0

If Empty(cCliente)
	Alert("Informe o cliente")
	_lRet := .F.
Endif

If _nTotal <= 0
	Alert("Nenhum imovel foi associado a venda")
	_lRet := .F.
Endif

If Empty(cConjunto)
	Alert("Escolha um conjunto de pagamento")
	_lRet := .F.
Endif

nPos := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_QTDLOT"})

For _i := 1 to Len(aColsParc)
    If aColsParc[_i,Len(aHeaderParc)+1] == .F.       // linha ativa
    	nSoma += aColsParc[_i,nPos]
    Endif	
Next

If nSoma > 100
Alert("Soma do % das parcelas esta maior que 100")
	_lRet := .F.
Endif

If nSoma < 100
	Alert("Soma do % das parcelas esta menor que 100")
	_lRet := .F.
Endif

// valida se titular menor sem responsavel maior
If SA1->A1_PESSOA <> "J"
	_nIdadeTit := CalcIdade(SA1->A1_DTNASC)
	
	If _nIdadeTit < 18
		_lRet := .F.
		For _i := 1 to Len(aSolid)
			If !Empty(aSolid[_i,4])
				SA1->(DbSeek(xFilial("SA1")+aSolid[_i,4]+aSolid[_i,5]))
				If CalcIdade(SA1->A1_DTNASC) >= 18
					_lRet := .T.
				Endif
			Endif
		Next
		If !_lRet
			Alert("Titular menor de 18 anos. Insira um solidario maior como responsavel.")
		Endif
	Endif
Endif

// Obriga a digitacao de um representante qdo. titular for PJ
If SA1->A1_PESSOA == "J" .and. Len(aSolid) == 1 .and. Empty(aSolid[1,1])
	Alert("Informe ao menos um representante legal como solidario")
	_lRet := .F.
Endif

Return _lRet

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
ZERA VARIAVEIS DE DESCONTO
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Template Function HZeraDesc()

cConjunto := "GN "
cConjAnt  := "GN "
_lConjAlt := .T.
_nPerDesc := 0
_nValDesc := 0
_nVlrLiq  := _nTotal

oTotal:Refresh()
oDesc:Refresh()
oValDesc:Refresh()

HRecalcValores(.T.)
oGetConj:Refresh()

Return .T.

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
ATUALIZA VARIAVEIS DE DESCONTO
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function  AtualizaDesc()

If !_lConjAlt .and. !Empty(cConjunto)
	_nPerDesc := DA0->DA0_DESC
	_nValDesc := Round((_nTotal * (_nPerDesc/100)),2)
Endif

_nVlrLiq  := (_nTotal - _nValDesc)

Return NIL

                                                                               
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
ALIMENTA VARIAVEIS PARA VISUALIZACAO DO CONTRATO
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function MontaVariaveis()

Local nX
Local aArea := GetArea()
//********************************************************************************
//************************** Dados da Prodosta ***********************************
//********************************************************************************
cProposta 		:= LFK->LFK_PROPOS
cContrato  	 	:= LFK->LFK_CONTRA
cCliente 		:= LFK->LFK_TITULA
cLojaCli 		:= LFK->LFK_LOJA
cVend 			:= LFK->LFK_VEND
dVenda 			:= LFK->LFK_DTVEND
dEntrega 		:= LFK->LFK_DTPREV
_nJuros 		:= LFK->LFK_JUROS
_nmulta 		:= LFK->LFK_MULTA
//dDtCorrecao 	:= LFK->LFK_DTCORR
dDtApropr 		:= LFK->LFK_APROPR
//dVctoRes 		:= LFK->LFK_RESIDU
cConjunto   	:= LFK->LFK_CONJUN
cConjAnt    	:= cConjunto
_nValDesc		:= LFK->LFK_VALDES
_nPerDesc		:= LFK->LFK_DESC
_nTotal			:= LFK->LFK_TOTAL + _nValDesc
           
LFM->(DbSetOrder(1))
LFM->(DbSeek(xFilial("LFM") + _cDtHist + _cHsHist + LFK->LFK_PROPOS))

If LFK->LFK_VALDES > 0
	DbSelectArea("DA0")
	DbSetOrder(1)
	DbSeek(xFilial("DA0")+cConjunto)
Else
	_lConjAlt := .T.                                
Endif

cStatus := T_DescStatus(LFK->LFK_STATUS)

BuscaVend(cVend)
BuscaNome(cCliente+cLojaCli,1)

//********************************************************************************
//************************** Dados dos produtos **********************************
//********************************************************************************
aColsGeral := {}
nCols := 0
DbSelectArea("LFL")
DbSetOrder(1)
DbSeek(xFilial("LFL")+_cDtHist + _cHsHist + cProposta)
While !EOF() .AND. LFL->LFL_FILIAL == xFilial("LFL") .AND. DTOS(LFL->LFL_DTHIST) == _cDtHist .and. LFL->LFL_HSHIST == _cHsHist .AND. LFL->LFL_PROPOS == cProposta  
	//Posiciona Informacoes do Imoves para montagem do acols
	DbSelectArea("LE8")
	DbSetOrder(1)
	DbSeek(xFilial("LE8")+LFL->LFL_IMOVEL)
	
	//Posiciona Informacoes do Status para montagem do acols
	DbSelectArea("SX5")
	DbSetOrder(1)
	DbSeek(xFilial("SX5")+"IT"+LE8->LE8_STATUS)
	
	DbSelectArea("LFL")
	
	aAdd(aColsGeral,Array(nUsaGeral+1))
	nCols ++
	
	For nX := 1 To nUsaGeral
		If ( aHeaderGeral[nX][10] != "V")
			aColsGeral[nCols][nX] := FieldGet(FieldPos(aHeaderGeral[nX][2]))
		Else
			aColsGeral[nCols][nX] := CriaVar(aHeaderGeral[nX][2],.T.)
		Endif
		
		If Alltrim(aHeaderGeral[nX][2]) == "LFL_DESC"
			aColsGeral[nCols][nX] := LE8->LE8_DESC
		EndIf
		If Alltrim(aHeaderGeral[nX][2]) == "LFL_VALOR"
			aColsGeral[nCols][nX] := Round((LFL->LFL_VLRM2*LFL->LFL_AREA),2)
		EndIf
		If Alltrim(aHeaderGeral[nX][2]) == "LFL_STATUS"
			aColsGeral[nCols][nX] := SX5->X5_DESCRI
		EndIf
		
	Next nX
	
	aColsGeral[nCols][nUsaGeral+1] := .F.
	
	DbSelectArea("LFL")
	dbSkip()
EndDo()

//********************************************************************************
//************************** Dados das Parcelas **********************************
//********************************************************************************
aColsParc := {}
nCols := 0
DbSelectArea("LFN")
DbSetOrder(1)
LFN->(DbSeek(xFilial("LFN") + _cDtHist + _cHsHist + cProposta))
While !EOF() .and. DTOS(LFN->LFN_DTHIST) == _cDtHist .and. LFN->LFN_HSHIST == _cHsHist .AND. LFN->LFN_FILIAL+LFN->LFN_PROPOS == xFilial("LFN")+cProposta
	aAdd(aColsParc,Array(nUsaParc+1))
	nCols ++
	
	For nX := 1 To nUsaParc
		If ( aHeaderParc[nX][10] != "V")
			aColsParc[nCols][nX] := FieldGet(FieldPos(aHeaderParc[nX][2]))
		Else
			aColsParc[nCols][nX] := CriaVar(aHeaderParc[nX][2],.T.)
		Endif
		
		Do Case
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_ITEM"
				aColsParc[nCols][nX] := LFN->LFN_SEQ
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYTIPO"
				aColsParc[nCols][nX] := LFN->LFN_TIPO
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_PRCVEN"
				aColsParc[nCols][nX] := LFN->LFN_QTDPAR
			Case Alltrim(aHeaderParc[nX][2]) == "VALOR"
				aColsParc[nCols][nX] := LFN->LFN_VALOR
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_QTDLOT"
				aColsParc[nCols][nX] := LFN->LFN_PERCEN
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYFORM"
				aColsParc[nCols][nX] := LFN->LFN_FPAGTO
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYPRIC"
				aColsParc[nCols][nX] := LFN->LFN_PRICE
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYIND"
				aColsParc[nCols][nX] := LFN->LFN_INDICE
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYRESI"
				aColsParc[nCols][nX] := LFN->LFN_RESIDU
			Case Alltrim(aHeaderParc[nX][2]) == "DT1VCTO"
				aColsParc[nCols][nX] := LFN->LFN_PRIMVE
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYVENC"
				aColsParc[nCols][nX] := LFN->LFN_MESVEN
			Case Alltrim(aHeaderParc[nX][2]) == "DT1CORR"
				aColsParc[nCols][nX] := LFN->LFN_DTCORR
			Case Alltrim(aHeaderParc[nX][2]) == "DT1RESID"
				aColsParc[nCols][nX] := LFN->LFN_DTRESI
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYPARC"
				aColsParc[nCols][nX] := LFN->LFN_PARCRE
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYTPRC"
				aColsParc[nCols][nX] := LFN->LFN_TAXAPR
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_ATIVO"
				aColsParc[nCols][nX] := "1"
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYFPRC"
				aColsParc[nCols][nX] := LFN->LFN_FATORP
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYDSTP"
				DbSelectArea("LFD")
				DbSetOrder(1)
				DbSeek(xFilial("LFD")+LFN->LFN_TIPO)
				aColsParc[nCols][nX] := LFD->LFD_DESC
		EndCase
		
	Next nX
	
	aColsParc[nCols][nUsaParc+1] := .F.
	
	DbSelectArea("LFN")
	dbSkip()
EndDo

RestArea(aArea)

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
TELA DE RESIDUO
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function MostraRes()

Local aArea := GetArea(), oDlg, aVetor := {}, oListResid, nOpca  := 0
Local _nSaldo := 0, _nResiduo := 0, _cDescTipo := space(15)

	LFM->(DbSetOrder(1))
	LFM->(DbSeek(xFilial("LFM") +_cDtHist + _cHsHist + LFK->LFK_PROPOS))

	LFO->(DbSetOrder(2))
	If LFO->(DbSeek(xFilial("LFO") + _cDtHist + _cHsHist + LFM->LFM_PREFIX + LFK->LFK_CONTRA))
		While !LFO->(Eof()) .and. DTOS(LFO->LFO_DTHIST) == _cDtHist .and. LFO->LFO_HSHIST == _cHsHist .and. LFO->LFO_NUM == LFK->LFK_CONTRA .and. LFO->LFO_PREFIX == LFM->LFM_PREFIX

			_nSaldo += (LFO->LFO_SALDO+(LFO->LFO_CYCMP+LFO->LFO_CYCMJ+LFO->LFO_CYCMFP+LFO->LFO_CYCMFJ))

			LFO->(DbSkip())
		End
	EndIf

		
	// Busca Residuo acumulado para compor o saldo do contrato
	LFN->(DbSetOrder(1))
	if LFN->(DbSeek(xFilial("LFN") + _cDtHist + _cHsHist + cProposta))
		While !EOF() .and. DTOS(LFN->LFN_DTHIST) == _cDtHist .and. LFN->LFN_HSHIST == _cHsHist .AND. LFN->LFN_FILIAL+LFN->LFN_PROPOS == xFilial("LFN")+cProposta
			_nResiduo += LFN->LFN_RESTOT
			LFN->(DbSkip())
		End
	EndIf

	_nSaldo += _nResiduo
	
	LFG->(DbSetOrder(2))
	If LFG->(DbSeek(xFilial("LFG")+LFK->LFK_CONTRA))

		While !LFG->(Eof()) .and. LFG->LFG_CONTRA == LFK->LFK_CONTRA
			LFD->(DbSeek(xFilial("LFD")+LFG->LFG_TIPO))
			Aadd(aVetor,{	Alltrim(LFD->LFD_DESC),;
									LFG->LFG_BASECO,;
									LFG->LFG_INDICE,;
									LFG->LFG_VALIND,;
									LFG->LFG_CORRME,;
									LFG->LFG_CORRAC,;
									LFG->LFG_RESIAC,;
									LFG->LFG_PARCEL,;
									LFG->LFG_DTCORR	,;
									LFG->LFG_SEQ})
			LFG->(DbSkip())
		End
		
		DEFINE MSDIALOG oDlg TITLE "[Historico] Residuo do Contrato No. "+LFK->LFK_CONTRA From 10,10 To 37,102 OF oMainWnd
		@ 013,005 LISTBOX oListResid FIELDS HEADER "Parc",;
													"Cnj",;
													"Tipo",;
													"Dt Base CM",;
													"Indice",;
													"%",;
													"Res Mes",;
													"Res Acum",;
  													"CM Res Ant",;
													"Dt CM" SIZE 361,165 OF oDlg PIXEL

		oListResid:SetArray( aVetor )
		oListResid:bLine := {|| {	aVetor[oListResid:nAt,8],;
									aVetor[oListResid:nAt,10],;
									aVetor[oListResid:nAt,1],;
									aVetor[oListResid:nAt,2],;
									aVetor[oListResid:nAt,3],;
						Transform(	aVetor[oListResid:nAt,4],"@e 999.999"),;
						Transform(	aVetor[oListResid:nAt,5],"@e 999,999.99"),;
						Transform(	aVetor[oListResid:nAt,7],"@e 999,999.99"),;
						Transform(	aVetor[oListResid:nAt,6],"@e 9,999.99"),;
									aVetor[oListResid:nAt,9]}}
	
		@182,005 to 200,105 of oDlg pixel
		@189,008 Say "Valor do Residuo:   "+Transform(_nResiduo,"@e 999,999,999,999.99") SIZE 90,20 OF oDlg PIXEL

		@182,125 to 200,225 of oDlg pixel
		@189,128 Say "Saldo do Contrato:   "+Transform(_nSaldo,"@e 999,999,999,999.99") SIZE 90,20 OF oDlg PIXEL
								
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(.T.,oDlg:End(),nOpca :=0)},{||oDlg:End()})
	Else
		Alert("Nao ha registro de residuo para esse contrato. Verifique.")
	Endif

RestArea(aArea)

Return NIL

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
TELA DE CORRECAO MONETARIA
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function MostraCorr()
Local aArea := GetArea(), oDlg, aVetor := {}, oListCorr, nOpca  := 0, _cStatus := ""

LFM->(DbSetOrder(1))
LFM->(DbSeek(xFilial("LFM") +_cDtHist + _cHsHist + LFK->LFK_PROPOS))

LF9->(DbSetOrder(1))
If LF9->(DbSeek(xFilial("LF9")+LFM->LFM_PREFIX+LFK->LFK_CONTRA))    // Prefixo+parcela
	While !LF9->(Eof()) .and. LF9->LF9_NUM == LFK->LFK_CONTRA .and. LF9->LF9_PREFIX == LFM->LFM_PREFIX
		LFD->(DbSeek(xFilial("LFD")+LF9->LF9_TIPO))

		Aadd(aVetor,{	LF9->LF9_PARCEL,;
						Alltrim(LFD->LFD_DESC),;
						LF9->LF9_BASCM,;
						LF9->LF9_CM,;
						LF9->LF9_TIPOIND,;
						LF9->LF9_INDICE,;
						LF9->LF9_DTBAS,;
						LF9->LF9_DTCM,;
						LF9->LF9_SEQ})

		LF9->(DbSkip())
	End
	
	DEFINE MSDIALOG oDlg TITLE "[Historico] Historico de Correcao do Contrato No. "+LFK->LFK_CONTRA From 10,10 To 33,90 OF oMainWnd
	@ 013,005 LISTBOX oListCorr FIELDS HEADER 	"Parc",;
												"Cnj",;
												"Tipo",;
												"Vlr Base",;
												"CM",;
												"Indice",;
												"%",;
												"Dt Base",;
												"Dt CM" SIZE 308,160 OF oDlg PIXEL
	oListCorr:SetArray( aVetor )
	oListCorr:bLine := {|| {	aVetor[oListCorr:nAt,1],;
								aVetor[oListCorr:nAt,9],;
								aVetor[oListCorr:nAt,2],;
					Transform(	aVetor[oListCorr:nAt,3],"@e 999,999.99"),;
					Transform(	aVetor[oListCorr:nAt,4],"@e 99,999.99"),;
								aVetor[oListCorr:nAt,5],;
					Transform(	aVetor[oListCorr:nAt,6],"@e 999.999"),;
								aVetor[oListCorr:nAt,7],;
								aVetor[oListCorr:nAt,8]}}
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(.T.,oDlg:End(),nOpca :=0)},{||oDlg:End()})
Else
	Alert("Valores historicos de correcao nao localizados para este contrato. Verifique.")
Endif

RestArea(aArea)
Return NIL

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
TELA DE PARCELAS
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function MostraParc()
Local aArea := GetArea(), oDlg, aVetor := {}, oListParc, nOpca  := 0, _cStatus := "", oGetTot, _nSaldo := 0, _nResiduo := 0

LFM->(DbSetOrder(1))
LFM->(DbSeek(xFilial("LFM") + _cDtHist + _cHsHist + LFK->LFK_PROPOS))

LFO->(DbSetOrder(2))
If LFO->(DbSeek(xFilial("LFO") + _cDtHist + _cHsHist + LFM->LFM_PREFIX + LFK->LFK_CONTRA))
	While !LFO->(Eof()) .and. DTOS(LFO->LFO_DTHIST) == _cDtHist .and. LFO->LFO_HSHIST == _cHsHist .and. LFO->LFO_NUM == LFK->LFK_CONTRA .and. LFO->LFO_PREFIX == LFM->LFM_PREFIX
		LFD->(DbSeek(xFilial("LFD")+LFO->LFO_CYTIPO))

        LFM->(DbSetOrder(2))
        LFM->(DbSeek(xFilial("LFM") + _cDtHist + _cHsHist + LFO->LFO_PREFIX + LFK->LFK_PROPOS + LFO->LFO_PARCEL))
        
        LFN->(DbSetOrder(1))
        LFN->(DbSeek(xFilial("LFN") + _cDtHist + _cHsHist + LFM->LFM_PROPOS + Substr(LFM->LFM_CNDPAG,1,2))) 
		
		If LFO->LFO_SALDO == 0
			_cStatus := "Baixada"
		Else
			If LFO->LFO_SALDO == LFO->LFO_VALOR
				_cStatus := "Em Aberto"
			Else
				_cStatus := "Parcial"
			Endif
		Endif
  

		Aadd(aVetor,{	LFO->LFO_PARCEL,;
				Alltrim(LFD->LFD_DESC),;
						LFO->LFO_VENCRE,;
						_cStatus,;
						LFO->LFO_VALOR,;
					   (LFO->LFO_SALDO+LFO->LFO_CYCMP+LFO->LFO_CYCMJ),;
						LFO->LFO_VALLIQ,;
						LFO->LFO_BAIXA,;
						LFO->LFO_CYCMP+LFO->LFO_CYCMJ,;
						LFO->LFO_DESCON,;
						LFO->LFO_MULTA,;
						LFO->LFO_JUROS,;
						LFO->LFO_PREFIX,;
						LFO->LFO_NUM,;
						LFO->LFO_CYCMAT,;
						LFO->LFO_VENCTO})
		
		_nSaldo += (LFO->LFO_SALDO+LFO->LFO_CYCMP+LFO->LFO_CYCMJ)
		
		LFO->(DbSkip())
	End
	
	// Busca Residuo acumulado para compor o saldo do contrato
	LFN->(DbSetOrder(1))
  	If LFN->(DbSeek(xFilial("LFN") + _cDtHist + _cHsHist + LFK->LFK_PROPOS))
    	While LFN->LFN_FILIAL == xFilial("LFN") .and. DTOS(LFN->LFN_DTHIST) == _cDtHist .and. LFN->LFN_HSHIST == _cHsHist .and. LFK->LFK_PROPOS == LFN->LFN_PROPOS;
	          .and. !LFN->(Eof())
              _nResiduo := LFN->LFN_RESTOT
              LFN->(DbSkip())
    	End
	Endif

    _nSaldo += _nResiduo
              
	DEFINE MSDIALOG oDlg TITLE "[Historico] Parcelas/Financeiro do Contrato No. "+LFK->LFK_CONTRA From 05,10 To 32,90 OF oMainWnd

	@ 179,005 to 203,105 of oDlg pixel
	@ 188,008 Say "Valor do Residuo:   "+Transform(_nResiduo,"@e 999,999,999,999.99") SIZE 90,20 OF oDlg PIXEL

	@ 179,125 to 203,225 of oDlg pixel
	@ 188,128 Say "Saldo do Contrato:   "+Transform(_nSaldo,"@e 999,999,999,999.99") SIZE 90,20 OF oDlg PIXEL

	@ 014,005 LISTBOX oListParc FIELDS HEADER 	"Parc.",;
												"Tipo",;
												"Vencto",;
												"Vencto Real",;
												"Status",;
												"Vlr Base",;
												"Correcao",;
												"Vlr Parcela",;
												"Vlr Baixa",;
												"Data Baixa",;
												"Desconto",;
												"Multa",;
												"Mora",;
												"CM Atraso" SIZE 310,162 ON DBLCLICK (HistBaixa(aVetor[oListParc:nAt,13],aVetor[oListParc:nAt,14],aVetor[oListParc:nAt,1])) OF oDlg PIXEL

	oListParc:SetArray( aVetor )
	oListParc:bLine := {||{aVetor[oListParc:nAt,1],;
							aVetor[oListParc:nAt,2],;
						    aVetor[oListParc:nAt,16],;	
							aVetor[oListParc:nAt,3],;
							aVetor[oListParc:nAt,4],;
				Transform(	aVetor[oListParc:nAt,5],"@e 9,999,999.99"),;
				Transform(	aVetor[oListParc:nAt,9],"@e 9,999,999.99"),;
				Transform(	aVetor[oListParc:nAt,6],"@e 9,999,999.99"),;
				Transform(	aVetor[oListParc:nAt,7],"@e 9,999,999.99"),;
						  	aVetor[oListParc:nAt,8],;
				Transform(	aVetor[oListParc:nAt,10],"@e 9,999,999.99"),;
				Transform(	aVetor[oListParc:nAt,11],"@e 9,999,999.99"),;
				Transform(	aVetor[oListParc:nAt,12],"@e 9,999,999.99"),;
				Transform(	aVetor[oListParc:nAt,15],"@e 9,999,999.99")}}

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(.T.,oDlg:End(),nOpca :=0)},{||oDlg:End()})
Else
	Alert("Nao foram localizadas as parcelas do contrato no Financeiro. Verifique.")
Endif

RestArea(aArea)
Return NIL

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹ FUNCTION ‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
CALCULO DE IDADE
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function CalcIdade(_nDtNasc)
if !Empty(_nDtNasc)
	if _nDtNasc < ctod("01/01/50")
		_nIdadeTit := 21
	Else
		_nIdadeTit := ((date() - _nDtNasc) / 365)
	EndIf
Else
	_nIdadeTit := 21
EndIf
Return _nIdadeTit

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
MOSTA O HISTORICO DE BAIXAS DA PARCELA
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function HistBaixa(_cPref,_cNum,_cParc)
Local aVetor := {}, aArea := GetArea(), oDlg, oListParc

// BUSCA AS BAIXAS DO TITULO

SE5->(DbSetOrder(7))
If SE5->(DbSeek(xFilial("SE5")+_cPref+_cNum+_cParc))
	While SE5->E5_PREFIXO == _cPref .and.;
		SE5->E5_NUMERO == _cNum .and.;
		SE5->E5_PARCELA == _cParc .and. !SE5->(Eof())
		
		If SE5->E5_RECPAG == "R" .and. SE5->E5_TIPODOC == "VL"  .And. Empty(SE5->E5_CYESTOR)
			Aadd(aVetor,{SE5->E5_DATA,SE5->E5_VALOR,SE5->E5_VLDESCO,SE5->E5_VLMULTA,(SE5->E5_VLJUROS-SE5->E5_CYACRES)})
		Endif
		
		SE5->(DbSkip())
	End
	
	If !Empty(aVetor)
		DEFINE MSDIALOG oDlg TITLE "[Historico] Baixas da Parcela "+_cParc+" Contrato No. "+LFK->LFK_CONTRA From 15,15 To 28,85 OF oMainWnd

		@ 018,005 LISTBOX oListParc FIELDS HEADER 	"Data",;
													"Valor",;
													"Desconto",;
													"Multa",;
													"Mora" SIZE 267,077 OF oDlg PIXEL
		oListParc:SetArray( aVetor )
		oListParc:bLine := {|| {	aVetor[oListParc:nAt,1],;
						Transform(	aVetor[oListParc:nAt,2],"@e 9,999,999.99"),;
						Transform(	aVetor[oListParc:nAt,3],"@e 9,999,999.99"),;
						Transform(	aVetor[oListParc:nAt,4],"@e 9,999,999.99"),;
						Transform(	aVetor[oListParc:nAt,5],"@e 9,999,999.99")}}

		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(.T.,oDlg:End(),nOpca :=0)},{||oDlg:End()})
	Endif
Else
	Alert("Baixas nao localizadas no arquivo de movimentacao")
Endif

RestArea(aArea)

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
VALIDACAO DA LINHA DA GETDADOS DAS PARCELAS
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Template Function HLinBrwParcOK()
Return .T.

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
VALIDACAO DE TODAS AS LINHAS DA GETDADOS DAS PARCELAS
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Template Function HTudBrwParcOk()
Return .T.

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
VALIDACAO DA EXCLUSAO DA LINHA DA GETDADOS DAS PARCELAS
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Template Function HDelParcOk()
Return .T.
