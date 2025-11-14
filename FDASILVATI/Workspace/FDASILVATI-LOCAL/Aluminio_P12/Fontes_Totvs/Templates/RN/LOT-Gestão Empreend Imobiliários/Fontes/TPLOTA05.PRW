#include "PROTHEUS.CH"
#include "COLORS.CH"
#include "FONT.CH"
#include "FOLDER.CH"

/*                      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVA05  ºAutor  ³Carlos A. Gomes Jr. º Data ³  13/03/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Tela de venda de imoveis. Com utilizacao de cond. de pagto  º±±
±±º          ³padronizada (DA0/DA1) ou montagem on-line.                  º±±
±±º          ³Gravacao LEB/LEC/LF7/LF8/LEA                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template Gestao de Empreendimentos Imobiliarios - LOT      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function CYINVA05()

Local aCores    := { 	{'LEB_STATUS=="1"', 'BR_AMARELO' },; // Cores da legenda
						{'LEB_STATUS=="2" .or. Empty(LEB_STATUS)', 'DISABLE' },;
						{'LEB_STATUS=="3"', 'ENABLE'},;
						{'LEB_STATUS=="4"', 'BR_PRETO'},;
						{'LEB_STATUS=="5"', 'BR_AZUL'},;						
						{'LEB_STATUS=="6"', 'BR_MARRON'}}

ChkTemplate("LOT")

Private cCadastro := "Propostas/Contratos"
Private aRotina   := { 	{"Pesquisar","AxPesqui",0,1} ,;
						{"Visualizar","T_ScrVenda(4)",0,2} ,;
						{"Incluir","T_ScrVenda(1)",0,3} ,;
						{"Alterar","T_ScrVenda(2)",0,4} ,;
						{"Excluir","T_ScrVenda(3)",0,5} ,;
						{"Contrato","T_Impressao()",0,6} ,;
						{"Legenda","T_AxLegZ5",0,7} }
Private  aCampos  := {}

// As variaveis abaixo tb sao utilizadas no CYINVA09/CYINVA14 para visual. na tela de liberacao
Private _nPrice, _cPrefixo := "", _aValConj := {}, oSolid, aSolid := {}, cSolid
Private oDlg, oFolder, aTitles := {"&Geral","&Parcelas"}
Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecTemplate
Private aHeader := {}, aCols := {} 
Private nOpca := 0, _NVLRPRICE := 0, _lReneg := .F.
Private lRefresh := .T., _nValTotal := 0
Private cProposta, cStatus, cContrato, dVenda, dEntrega, cLojaCli := "01" , cCliente, cNomeCli := "", _cAASS := "S"
Private oGetVenda, oGetEntr, oGetCli,  _nTotal := 0, oTotal, cVend, oGetVnd, cNomeVnd := ""
Private lInclui, _nValDesc := 0, _nPerDesc := 0, _nVlrLiq := 0, _lConjAlt := .F., _nValReneg := 0
Private lAltera, lExclui, lVisual, lEdita := .T., lMostra := .F., aReneg := {.F.,.F.,.F.,.F.}
Private	_aANTVALOR 	 := {}

dbSelectArea("LEB")
dbSetOrder(1)

mBrowse(6,1,22,75,"LEB",,,,,,aCores )  // Browse inicial

Return NIL

// ---------------------------------------------------------------------------
// Rotina de venda
Template Function ScrVenda(_cTpOper)
Local cNatReneg := T_LOTVerNat(2)

_nValReneg := 0
_nValTotal := 0

If Empty(cNatReneg)
	Return .F.
EndIf

lInclui := IIF(_cTpOper==1,.T.,.F.)
lAltera := IIF(_cTpOper==2,.T.,.F.)
lExclui := IIF(_cTpOper==3,.T.,.F.)
lVisual := IIF(_cTpOper>=4,.T.,.F.)

If _cTpOper > 4 .and. Empty(LEB->(LEB_CONTRA))
	Alert("Contrato não encontrado!")
	Return
Endif

// CONTROLA A ABERTURA DOS GETS DOS CAMPOS, PARA CADA TIPO DE RENEGOCIACAO DO CONTRATO.
// O paramento _cTpOper e passado pela rotina CYINVA14

aReneg[1] := .F.
aReneg[2] := .F.
aReneg[3] := .F.
aReneg[4] := .F.

Do Case
	Case _cTpOper == 101 	// CESSAO
		aReneg[1] := .T.           
		if LEB->LEB_STATUS <> "3"
			Alert("Nao é permitido efetuar Cessao para contrato com Status diferente de Contrato Gerado. Verifique!")
			Return Nil
		EndIf
	Case _cTpOper == 102	// ADITIVO
		aReneg[2] := .T.
	Case _cTpOper == 103	// DISTRATO
		aReneg[3] := .T.
	Case _cTpOper == 104	// QUITACAO
		aReneg[4] := .T.
EndCase
// --------------------------------------------------

If lInclui .or. lAltera
	lEdita := .T.
	lMostra := .F.
Endif

If lExclui
	lEdita  := .F.
	lMostra := .F.
Endif

If lVisual
	lEdita  := .F.
	If Empty(LEB->LEB_CONTRA)
		lMostra := .F.
	Else
		lMostra := .T.
	Endif
Endif

aHeader := {}
aCols := {}
aCampos := {}

If lAltera .and. LEB->LEB_STATUS <> "1" .and. LEB->LEB_STATUS <> "2"
	Alert("A proposta nao pode ser alterada devido ao seu status atual")
	Return NIL
Endif

If lExclui .and. LEB->LEB_STATUS <> "1" .and. LEB->LEB_STATUS <> "2"
	Alert("A proposta nao pode ser cancelada devido ao seu status atual")
	Return NIL
Endif

//Variaves utilizadas no Folder Parcelas
Private cConjunto 	:= CriaVar("DA0_CODTAB",.F.)
Private cConjAnt  	:= CriaVar("DA0_CODTAB",.F.)

Private cNmConjunto := Space(40)
Private oNmConjunto
Private oGetConj

Private aSLDADITIVO  := {} // Array com a composicao do saldo do aditivo (saldo, principal, CM, CMFix, Price, Mora, Multa, CMAtraso)
Private aHeaderGeral := {}
Private aColsGeral 	 := {}
Private aCposGeral 	 := {}
Private aHeaderParc  := {}
Private aColsParc 	 := {}
Private aCposParc 	 := {}
Private nUsaParc 	 := nUsaGeral := 0
Private oGetParc
Private oGetJuros
Private _nJuros 	 := 0
Private oGetApropr
Private dDtApropr 	 := dDataBase
Private oGetMulta
Private _nmulta 	 := 0
Private oGetDtReneg
Private oGetQtdReneg
Private oListParcelas, oGetTot, oDesc, oValDesc
Private aParcelas 	:= {}
Private aZ7Parcelas := {}
Private _aDiasPad 	:= RetDiasPad()

aAdd( aParcelas, 	{	"1", dDataBase, "ENTRADA", 0, 0, "    ", " ", 0, 0})

ParcCriaHeader()
GeralCriaHeader()

_cAASS := "S"	// Analitico ou Sintetico

If !lInclui
	MontaAlteracao()
Else // lInclui
	cProposta := GetSX8Num("LEB","LEB_PROPOS")
	cContrato := Space(6)
	cStatus   := T_DescStatus("1")
	dVenda    := dDataBase
	dEntrega  := dDataBase
	cVend     := Space(6)
	cNomeVnd  := ""
	cCliente  := Space(6)
	cNomeCli  := ""
	_nPerDesc := 0
	_nValDesc := 0
	_nVlrLiq  := _nTotal
	_nJuros   := GetMv("MV_CYJUROS")
	_nmulta   := GetMv("MV_CYMULTA")
EndIf

// Definicao da Tela
DEFINE MSDIALOG oDlg TITLE "Venda de Imoveis" From 02,03 To 35,97 OF oMainWnd

// Definicao dos folders
@ 15,01 FOLDER oFolder size 367,230 OF oDlg PROMPTS aTitles[1],aTitles[2] PIXEL

// >>>>>> Conteudo do Folder1 <<<<<<<<<

@ 01,02 to 112,362  of oFolder:aDialogs[1] pixel

// Campos
@ 05,004 Say "Proposta:" size 30,08 of oFolder:aDialogs[1] pixel
@ 05,040 Say cProposta size 30,08 of oFolder:aDialogs[1] pixel
@ 05,100 Say "Status:" size 30,08 of oFolder:aDialogs[1] pixel
@ 05,120 Say cStatus SIZE 50,08 OF oFolder:aDialogs[1] PIXEL
@ 05,195 Say "Contrato:" size 30,08 of oFolder:aDialogs[1] pixel
@ 05,225 Say cContrato  SIZE 30,08 OF oFolder:aDialogs[1] PIXEL

@ 22,04 Say "Data Venda" size 40,08 of oFolder:aDialogs[1] pixel
@ 20,40 MSGET oGetVenda  VAR dVenda SIZE 40,08 OF oFolder:aDialogs[1] PIXEL;
Picture "@D" When lEdita Valid VldDtVenda()

@ 22,100 Say "Prev. Entrega" size 50,08 of oFolder:aDialogs[1] pixel
@ 20,140 MSGET oGetEntr  VAR dEntrega SIZE 40,08 OF oFolder:aDialogs[1] PIXEL;
Picture "@D" When lEdita

@ 22,195 Say "Vendedor" size 40,08 of oFolder:aDialogs[1] pixel
@ 20,225 MSGET oGetVend  VAR cVend SIZE 40,08 OF oFolder:aDialogs[1] PIXEL;
F3 "SA3" Picture "@!" When lEdita valid BuscaVend(cVend)

@ 20,275  Say cNomeVnd size 80,08 of oFolder:aDialogs[1] pixel

@ 38,04 Say "Cliente" size 40,08 of oFolder:aDialogs[1] pixel
@ 36,40 MSGET oGetCli  VAR cCliente SIZE 40,08 OF oFolder:aDialogs[1] PIXEL;
F3 "L28" Picture "@!" When Iif(aReneg[1],.T.,lEdita) Valid BuscaNome(cCliente+cLojaCli,1)

@ 36,100  Say cNomeCli size 80,08 of oFolder:aDialogs[1] pixel

//Solidarios
CargaSolid()

@ 55,04 Say "Solidarios" size 30,08 of oFolder:aDialogs[1] pixel
@ 55,40 LISTBOX oSolid VAR cSolid Fields HEADER "Nome","CPF","Relacao","Codigo","Lj";
SIZE 320,55 ON DBLCLICK (aSolid:=ManutSoli(),oSolid:Refresh()) OF oFolder:aDialogs[1] PIXEL when Iif(aReneg[1],.T.,lEdita)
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
oGet := MSGetDados():New(124,03,200,360,Iif(lEdita,3,1),"T_A05LINOK","T_A05TUDOOK",,.T.,,,,,"T_FIELDOK","T_FIELDOK2",,"T_A05DELOK",oFolder:aDialogs[1])
oGet:oBrowse:bEditCol := {|| T_SomaTotal()}
@ 205,230  Say "TOTAL" size 20,08 of oFolder:aDialogs[1] pixel
@ 205,280  Say oTotal Var _nTOTAL size 40,08 picture "@e 99,999,999,999.99" of oFolder:aDialogs[1] pixel
// >>>>>>> Fim Folder1 <<<<<<<<<<

// >>>>>>> Conteudo Folder2 <<<<<<<<<<
// Selecao do Conjunto
if !Empty(cConjunto) .AND. Empty(cNmConjunto)
	DbSelectArea("DA0")
	DbSetOrder(1)
	If DbSeek(xFilial("DA0")+cConjunto)
		cNmConjunto	:= DA0->DA0_DESCRI
	EndIf
EndIf

@ 07,05 Say "Condição" size 30,08 of oFolder:aDialogs[2] pixel
@ 05,30 MSGET oGetConj VAR cConjunto SIZE 30,08 OF oFolder:aDialogs[2] PIXEL F3 "DA0" Picture "@!"  ;
When Iif(aReneg[2],.T.,lEdita) Valid Iif(oFolder:nOption == 2,VldConj(cConjunto,oGetParc),.T.)

@ 05,60 MSGET oNmConjunto VAR cNmConjunto SIZE 90,08 OF oFolder:aDialogs[2] PIXEL When .F.

@ 04,190 Say "Proposta:" size 30,08 of oFolder:aDialogs[2] pixel
@ 04,220 Say cProposta size 30,08 of oFolder:aDialogs[2] pixel
@ 04,245 Say "Status:" size 30,08 of oFolder:aDialogs[2] pixel
@ 04,265 Say cStatus size 50,08 of oFolder:aDialogs[2] pixel
@ 12,190 Say "Contrato:" size 30,08 of oFolder:aDialogs[2] pixel
@ 12,220 Say cContrato SIZE 30,08 OF oFolder:aDialogs[2] PIXEL

//Getdados das Parcelas
aHeader := {}
aCols 	:= {}
aHeader := aHeaderParc
aCols	:= aColsParc
aCampos := aCposParc
n := 1
oGetParc := MSGetDados():New(20,03,100,360,Iif(Iif(aReneg[2],.T.,lEdita),3,1),"T_LinBrwParcOK()","T_TudBrwParcOk()","+DA1_ITEM",.T.,,,,1000,,,,"T_DelParcOk()",oFolder:aDialogs[2])
oGetParc:oBrowse:bEditCol := {|| T_ZeraDesc() }

oFolder:bChange := {|| ChangeFolder(oFolder,lInclui,oGetParc)}

//Juros
@ 112,05 Say "Juros"  size 30,08 of oFolder:aDialogs[2] pixel
@ 110,21 MSGET oGetJuros  VAR _nJuros  PICTURE "@E 999.99" SIZE 15,08 OF oFolder:aDialogs[2] PIXEL  When lEdita
             
//Data Apropriacao
@ 112,068 Say "Apropriação"  size 50,08 of oFolder:aDialogs[2] pixel
@ 110,104 MSGET oGetApropr VAR dDtApropr SIZE 30,08 OF oFolder:aDialogs[2] PIXEL  When lEdita

//Multa Atraso
@ 126,05 Say "Multa"  size 30,08 of oFolder:aDialogs[2] pixel
@ 124,21 MSGET oGetMulta VAR _nmulta PICTURE "@E 999.99" SIZE 15,08 OF oFolder:aDialogs[2] PIXEL  When lEdita
     
If !Empty(LEB->LEB_DTRENE)
	//Data residuo
	@ 126,068 Say "Renegociação"  size 35,08 of oFolder:aDialogs[2] pixel
	@ 124,104 MSGET oGetDtReneg  VAR LEB->LEB_DTRENE SIZE 30,08 OF oFolder:aDialogs[2] PIXEL  When .F.
    @ 124,139 MSGET oGetQtdReneg VAR LEB->LEB_QTDREN SIZE 13,09 OF oFolder:aDialogs[2] PIXEL  When .F.	
Endif

//Botao para recalculo
@150,100 BUTTON "&Recalculo"  	SIZE 50,12 OF oFolder:aDialogs[2] Pixel ACTION RecalcValores(.T.) when lEdita
@163,100 BUTTON "Resi&duo"    	SIZE 50,12 OF oFolder:aDialogs[2] Pixel ACTION T_MostraRes(.T.)	when lMostra
@176,100 BUTTON "C&orrecao"   	SIZE 50,12 OF oFolder:aDialogs[2] Pixel ACTION MostraCorr() 		when lMostra
@189,100 BUTTON "&Financeiro" 	SIZE 50,12 OF oFolder:aDialogs[2] Pixel ACTION MostraParc() 		when lMostra
@203,270 BUTTON "Status"  		   SIZE 45,12 OF oFolder:aDialogs[2] Pixel ACTION MostraStatus() 	   when lVisual
@203,316 BUTTON "Ana./Sint."  	SIZE 45,12 OF oFolder:aDialogs[2] Pixel ACTION CargaZ7("B") 		when lVisual

If aReneg[2]
	@203,224 BUTTON "Comp.Saldo"  	SIZE 45,12 OF oFolder:aDialogs[2] Pixel ACTION MostraCompSld()	//when lVisual
EndIf

@155,005 to 200,95 Label "Valores" of oFolder:aDialogs[2] pixel
@167,010 Say Iif(aReneg[2],"Saldo   ","Imoveis ") of oFolder:aDialogs[2] pixel
@165,040 MSGET oGetTot VAR _nTotal PICTURE "@e 999,999,999.99" SIZE 50,08 OF oFolder:aDialogs[2] PIXEL  When .F.
@177,010 Say "Desconto " of oFolder:aDialogs[2] pixel
@175,040 MSGET oDesc VAR _nValDesc PICTURE "@e 999,999,999.99" SIZE 50,08 OF oFolder:aDialogs[2] PIXEL  When .F.
@187,010 Say "Total " of oFolder:aDialogs[2] pixel
@185,040 MSGET oValDesc VAR _nVlrLiq PICTURE "@e 999,999,999.99" SIZE 50,08 OF oFolder:aDialogs[2] PIXEL  When .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
LISTBOX DAS PARCELAS
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

If lVisual .and. !aReneg[2]

	CargaZ7("F")

	@110,155 LISTBOX oListParcelas FIELDS HEADER 	"Par",;
													"Vencto",;
													"St",;  
													"Tipo",;
													"Vl Orig",;
													"Vl Reneg",;													
													"Vl Pricipal",;
													"Price",;
													"Neg p/Quit";  
													SIZE 205,090 OF oFolder:aDialogs[2] PIXEL

	oListParcelas:SetArray( aZ7Parcelas )
	oListParcelas:bLine := {|| {	aZ7Parcelas[oListParcelas:nAt,1],;
									aZ7Parcelas[oListParcelas:nAt,2],;
									aZ7Parcelas[oListParcelas:nAt,7],;																		
									aZ7Parcelas[oListParcelas:nAt,3],;
									aZ7Parcelas[oListParcelas:nAt,4],;
									aZ7Parcelas[oListParcelas:nAt,13],;																		
									aZ7Parcelas[oListParcelas:nAt,14],;
									aZ7Parcelas[oListParcelas:nAt,9],;																		
									aZ7Parcelas[oListParcelas:nAt,12]}}

Else
	@110,155 LISTBOX oListParcelas FIELDS HEADER 	"Par",;
													"Vencto",;
													"Tipo",;
													"      Valor";
													SIZE 205,090 OF oFolder:aDialogs[2] PIXEL
//	                			             		ON DBLCLICK(_cProd := aVetor[oLbx:nAt,3],oDlg:End())

	oListParcelas:SetArray( aParcelas )
	oListParcelas:bLine := {|| {	aParcelas[oListParcelas:nAt,1],;
									aParcelas[oListParcelas:nAt,2],;
									aParcelas[oListParcelas:nAt,3],;
									aParcelas[oListParcelas:nAt,4]}}
EndIf
								
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
FIM DO FOLDER 2
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||nopca:=1,If(T_VLDGRAVA(),oDlg:End(),nOpca :=0)},{||nOpca :=0,oDlg:End()}),;
ChangeFolder(oFolder,lInclui,oGetParc)) CENTER

If nOpca == 1 // Gravacao
	If lInclui .or. lAltera
		ConfirmSX8()
		GravaProp(cNatReneg)
	Endif
	
	If lExclui
		
		// Libera para venda os imoveis
		LEC->(DbSetOrder(1))
		If LEC->(DbSeek(xFilial("LEC") + LEB->LEB_PROPOS))
			While !Eof() .and.  xFilial("LEC") == LEC->LEC_FILIAL .and. LEC->LEC_PROPOS == LEB->LEB_PROPOS
		
				LE8->(DbSetOrder(1))
				If LE8->(DbSeek(xFilial("LE8") + LEC->LEC_IMOVEL))
					RecLock("LE8",.F.)
					LE8->LE8_STATUS := "LV"
					LE8->(MsunLock())
				EndIf
				
				LEC->(DbSkip())
			End
		Endif
		
		T_StatusProposta(LEB->LEB_PROPOS,"4")
		
	Endif
	
	//  Gravacao das tipos de renegociacoes
	Do Case
		Case _cTpOper == 101 	// CESSAO
			MsAguarde( {|| T_GrvHist(101,cProposta,.T.)}, "Aguarde...", "Realizando a Gravação do Histórico..." )
			MsAguarde( {|| Cessao() }, "Aguarde...", "Realizando Acertos nos Dados Financeiros..." )
		Case _cTpOper == 102	// ADITIVO
			MsAguarde( {|| T_GrvHist(102,cProposta,.F.)}, "Aguarde...", "Realizando a Gravação do Histórico..." )
			MsAguarde( {|| GravaProp(cNatReneg) }, "Aguarde...", "Gravando Adtivo..." )
			_lReneg := .F.
		Case _cTpOper == 103	// DISTRATO
			T_DISTRATO()
		Case _cTpOper == 104	// QUITACAO
			T_QUITACAO()
	EndCase
Else
	If lInclui
		RollBackSX8()
	Endif
Endif

_lConjAlt := .F.

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
CARGA NO ARRAY DE PARCELAS COM BASE NO Z7
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CargaZ7(_cOrigem)
Local _cDescTipo := space(15)
  
	if _cOrigem = "B"
		if _cAASS = "S"
			_cAASS := "A"
		Else
			_cAASS := "S"
		EndIf
	EndIf
	
	aZ7Parcelas := {}

   	LF7->(DbSetOrder(1))      
 	If LF7->(DbSeek(xFilial("LF7")+cProposta))    
  	   	While LF7->LF7_FILIAL == xFilial("LF7") .and. LF7->LF7_PROPOS == cProposta .and. !LF7->(Eof())		
   	
			DbSelectArea("LFD")
			DbSetOrder(1)
			DbSeek(xFilial("LFD")+SUBSTR(LF7->LF7_CNDPAG,3,2))
	        
	        if LF7->LF7_ORIGEM == "R"
	        	_cDescTipo	:= "RESIDUO"
			else 
				_cDescTipo	:=	SUBSTR(LFD->LFD_DESC,1,15)
			endIf

	   		if _cAASS = "S" .AND. LF7->LF7_VALOR > 0

		   		aAdd( aZ7Parcelas, {	LF7->LF7_PARCEL,; 
										LF7->LF7_VENCTO,;
		   								substr(_cDescTipo,1,10),;
										TRANSFORM(LF7->LF7_VALOR,"@e 9,999,999.99"),;
										LF7->LF7_VALOR,;
										LF7->LF7_CNDPAG,;
										LF7->LF7_STATUS,;
										LF7->LF7_PREFIX,;
										TRANSFORM(LF7->LF7_PRICE,"@e 9,999,999.99"),;
										LF7->LF7_PRICE,;
										LF7->LF7_PRINCI,;
										LF7->LF7_QUITAR,;
										TRANSFORM(LF7->LF7_VLRENE,"@e 9,999,999.99"),;
										TRANSFORM(LF7->LF7_PRINCI,"@e 9,999,999.99")})
			ElseIf _cAASS = "A"
		   		
		   		aAdd( aZ7Parcelas, {	LF7->LF7_PARCEL,; 
										LF7->LF7_VENCTO,;
		   								SUBSTR(LFD->LFD_DESC,1,10),;
										TRANSFORM(LF7->LF7_VALOR,"@e 9,999,999.99"),;
										LF7->LF7_VALOR,;
										LF7->LF7_CNDPAG,;
										LF7->LF7_STATUS,;
										LF7->LF7_PREFIX,;
										TRANSFORM(LF7->LF7_PRICE,"@e 9,999,999.99"),;
										LF7->LF7_PRICE,;
										LF7->LF7_PRINCI,;
										LF7->LF7_QUITAR,;
										TRANSFORM(LF7->LF7_VLRENE,"@e 9,999,999.99"),;
										TRANSFORM(LF7->LF7_PRINCI,"@e 9,999,999.99")})
			EndIf
				
			LF7->(DbSkip())
		End
	
	EndIf
        
	// Carrega o Array com a visao analitica quando estiver zerado
	if Len(aZ7Parcelas) = 0

		_cAASS := "A"	   	
	   	
	   	LF7->(DbSetOrder(1))      
 		If LF7->(DbSeek(xFilial("LF7")+cProposta))    
  		   	While LF7->LF7_FILIAL == xFilial("LF7") .and. LF7->LF7_PROPOS == cProposta .and. !LF7->(Eof())		
   	
				DbSelectArea("LFD")
				DbSetOrder(1)
				DbSeek(xFilial("LFD")+SUBSTR(LF7->LF7_CNDPAG,3,2))
	
	   			aAdd( aZ7Parcelas, {	LF7->LF7_PARCEL,; 
										LF7->LF7_VENCTO,;
		   								SUBSTR(LFD->LFD_DESC,1,10),;
										TRANSFORM(LF7->LF7_VALOR,"@e 9,999,999.99"),;
										LF7->LF7_VALOR,;
										LF7->LF7_CNDPAG,;
										LF7->LF7_STATUS,;
										LF7->LF7_PREFIX,;
										TRANSFORM(LF7->LF7_PRICE,"@e 9,999,999.99"),;
										LF7->LF7_PRICE,;
										LF7->LF7_PRINCI,;
										LF7->LF7_QUITAR,;
										TRANSFORM(LF7->LF7_VLRENE,"@e 9,999,999.99"),;
										TRANSFORM(LF7->LF7_PRINCI,"@e 9,999,999.99")})
				
				LF7->(DbSkip())
			End
	
		EndIf

	EndIf
	
	ASORT(aZ7Parcelas,,, { |x,y| x[1] < y[1] })
	
	If _cOrigem = "B"
		oListParcelas:SetArray( aZ7Parcelas )
		oListParcelas:bLine := {|| {	aZ7Parcelas[oListParcelas:nAt,1],;
										aZ7Parcelas[oListParcelas:nAt,2],;
										aZ7Parcelas[oListParcelas:nAt,7],;																		
										aZ7Parcelas[oListParcelas:nAt,3],;
										aZ7Parcelas[oListParcelas:nAt,4],;
										aZ7Parcelas[oListParcelas:nAt,13],;																		
										aZ7Parcelas[oListParcelas:nAt,14],;
										aZ7Parcelas[oListParcelas:nAt,9],;																		
										aZ7Parcelas[oListParcelas:nAt,12]}}
		oListParcelas:Refresh()	
	EndIf
	
Return


// Legenda do cadastro
Template Function AxLegZ5()
Local aLegenda := {	{"BR_AMARELO","Proposta"} ,;
					{"DISABLE","Proposta Bloqueada"},;
					{"ENABLE","Contrato Gerado"},;
					{"BR_PRETO","Proposta Cancelada"},;
					{"BR_AZUL","Contrato Encerrado"},;
					{"BR_MARRON","Contrato Cancelado"}}
					
BrwLegenda(cCadastro,"Legenda",aLegenda) // Legenda
Return .T.

///
////// Rotinas de tratamento de solidarios
///
// Carrega os solidarios do contrato para a matriz do listbox
Static Function CargaSolid()
Local aArea := GetArea()
aSolid := {}

DbSelectArea("LEA")
DbSetOrder(1)
If DbSeek( xFilial("LEA") + cProposta )                       
	While !Eof() .and.  xFilial("LEA") == LEA->LEA_FILIAL .and. LEA->LEA_PROPOS == cProposta
		SA1->(DbSetOrder(1))
		SA1->(DbSeek( xFilial("SA1") + LEA->LEA_CODSOL + LEA->LEA_LJSOLI ))
		AADD(aSolid,{	SA1->A1_NOME,;
						SA1->A1_CGC,;
						LEA->LEA_GRAU,;
						LEA->LEA_CODSOL,;
						LEA->LEA_LJSOLI,;
						LEA->LEA_CONJU,;
						LEA->LEA_LJCONJ,;
						LEA->LEA_CIVIL}) 
		LEA->(DbSkip())
	End
Endif

AADD(aSolid,	{Space(Len(SA1->A1_NOME)),;
				Space(Len(SA1->A1_CGC)),;
				Space(Len(LEA->LEA_GRAU)),;
				Space(Len(LEA->LEA_CODSOL)),;
				Space(Len(LEA->LEA_LJSOLI)),;
				Space(Len(SA1->A1_COD)),;
				Space(Len(SA1->A1_LOJA)),;
				Space(Len(SA1->A1_CYCIVIL))})
RestArea(aArea)
Return NIL

// Rotina de manutencao de solidarios
Static Function ManutSoli()
Local aArea := GetArea(), oDlg, oGetSol, oGetLoj, oGetRela,;
cSolid 	:= space(6),;
cLoja  	:= "01",;
cRela  	:= space(6),;
nOpca  	:= 0,;
nLinha 	:= oSolid:nAt,;
lStatus := "A",;
_nElem  := oSolid:nRowPos
Private oGetNome, cNome  := space(40)

If Empty(aSolid[nLinha,1])
	lStatus := "I"
Else
	cNome  := aSolid[nLinha,1]
	cRela  := aSolid[nLinha,3]
	cSolid := aSolid[nLinha,4]
	cLoja  := aSolid[nLinha,5]
Endif

DEFINE MSDIALOG oDlg TITLE "Solidarios" From 12,03 To 21,57 OF oMainWnd

@ 18,05 Say "Solidario" size 30,08 of oDlg pixel
@ 18,30 MSGET oGetSol  VAR cSolid SIZE 12,08 OF oDlg PIXEL;
F3 "SA1" Picture "@!" When lEdita .and. cSolid <> cCliente Valid BuscaNome(cSolid+cLoja,2) .and. VldSolid(cSolid+cLoja,_nElem)

@ 35,05 Say "Nome" size 30,08 of oDlg pixel
@ 35,30 MSGET oGetNome  VAR cNome SIZE 152,08 OF oDlg PIXEL When  .F.

@ 50,05 Say "Relacao" size 30,08 of oDlg pixel
@ 50,30 MSGET oGetRela  VAR cRela SIZE 12,08 OF oDlg PIXEL;
F3 "IX" Picture "@!"  When lEdita Valid ExistCpo("SX5","IX"+cRela,1)

If lStatus == "A"
	DEFINE SBUTTON FROM 17, 134 TYPE 3 ACTION (ExclSolid(nLinha),oDlg:End()) ENABLE OF oDlg
Else
	DEFINE SBUTTON FROM 17, 134 TYPE 3 ACTION (ExclSolid(),oDlg:End()) DISABLE OF oDlg
Endif
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(.T.,oDlg:End(),nOpca :=0)},{||oDlg:End()}) CENTER

If nOpca == 1  // Confirmacao
	SA1->(DbSetOrder(1))  // titular
	SA1->(DbSeek(xFilial("SA1")+cCliente+cLojaCli))
	_cPessoaTit := SA1->A1_PESSOA
	If SA1->A1_PESSOA == "F"
		_nIdadeTit := CalcIdade(SA1->A1_DTNASC)
	Endif
	
	SA1->(DbSeek(xFilial("SA1")+cSolid+cLoja))
	aSolid[nLinha,1] := SA1->A1_NOME
	aSolid[nLinha,2] := SA1->A1_CGC
	aSolid[nLinha,3] := cRela
	aSolid[nLinha,4] := cSolid
	aSolid[nLinha,5] := cLoja
	aSolid[nLinha,6] := SA1->A1_CYCONJU
	aSolid[nLinha,7] := SA1->A1_CYLJCNJ
	aSolid[nLinha,8] := SA1->A1_CYCIVIL
	
	If SA1->A1_CYCIVIL $ "C/O" .and. !Empty(SA1->A1_CYCONJU) .and. _cPessoaTit <> "J" .and. _nIdadeTit > 18
		_nReg := SA1->(Recno())
		_cCod   := SA1->A1_COD
		_cLj    := SA1->A1_LOJA
		_cCivil := SA1->A1_CYCIVIL
		SA1->(DbSetOrder(1))
		SA1->(DbSeek( xFilial("SA1") + SA1->A1_CYCONJU + SA1->A1_CYLJCNJ ))
		AADD(aSolid,	{SA1->A1_NOME,;
						SA1->A1_CGC,;
						Iif(SA1->A1_CYCIVIL == "C","CONJUG","COMPAN"),;
						SA1->A1_COD,;
						SA1->A1_LOJA,;
						_cCod,;
						_cLj,;
						_cCivil})
		SA1->(DbGoTop())
		If oSolid <> NIL
			oSolid:SetArray(aSolid)
			oSolid:bLine := { || {aSolid[oSolid:nAt,1],aSolid[oSolid:nAt,2],aSolid[oSolid:nAt,3],aSolid[oSolid:nAt,4],aSolid[oSolid:nAt,5]} }
			oSolid:Refresh()
		Endif
	Endif
	
	If lStatus == "I"
		AADD(aSolid,{	Space(Len(SA1->A1_NOME)),;
						Space(Len(SA1->A1_CGC)),;
						Space(Len(LEA->LEA_GRAU)),;
						Space(Len(LEA->LEA_CODSOL)),;
						Space(Len(LEA->LEA_LJSOLI)),;
						Space(Len(LEA->LEA_CONJU)),;
						Space(Len(LEA->LEA_LJCONJ)),;
						Space(Len(LEA->LEA_CIVIL))})
	Endif
Endif

RestArea(aArea)
Return aSolid

// Busca no cadastro de cliente SA1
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
			AADD(aSolid,{Space(Len(SA1->A1_NOME)),Space(Len(SA1->A1_CGC)),Space(Len(LEA->LEA_GRAU)),Space(Len(LEA->LEA_CODSOL)),Space(Len(SA1->A1_LOJA)),Space(Len(SA1->A1_COD)),Space(Len(SA1->A1_LOJA)),Space(Len(SA1->A1_CYCIVIL))})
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

// Apaga os campos do Solidario
Static Function ExclSolid(nLinha)
Local _i,_j, aCopia := {}, _cConjuge, aArea := GetArea()

If aSolid[nLinha,6] == cCliente
	Alert("Conjuge do titular nao pode ser retirado")
	RestArea(aArea)
	Return .F.
Endif

aCopia := aClone(aSolid)
aSolid := {}

_cConjuge := aCopia[nLinha,6]
For _j := 1 to Len(aCopia)
	If !Empty(aCopia[_j,1]) .and. _j  <> nLinha .and. aCopia[_j,4] <> _cConjuge
		AADD(aSolid,{aCopia[_j,1],aCopia[_j,2],aCopia[_j,3],aCopia[_j,4],aCopia[_j,5],aCopia[_j,6],aCopia[_j,7],aCopia[_j,8]})
	Endif
Next

AADD(aSolid,{Space(Len(SA1->A1_NOME)),Space(Len(SA1->A1_CGC)),Space(Len(LEA->LEA_GRAU)),Space(Len(LEA->LEA_CODSOL)),Space(Len(SA1->A1_LOJA)),Space(Len(SA1->A1_COD)),Space(Len(SA1->A1_LOJA)),Space(Len(SA1->A1_CYCIVIL))})
If oSolid <> NIL
	oSolid:SetArray(aSolid)
	oSolid:bLine := { || {aSolid[oSolid:nAt,1],aSolid[oSolid:nAt,2],aSolid[oSolid:nAt,3],aSolid[oSolid:nAt,4],aSolid[oSolid:nAt,5]} }
	oSolid:Refresh()
Endif

RestArea(aArea)
Return .T.

Static Function VldSolid(cChave,_nElem)
Local _i, _lRet := .T.
If cCliente+cLojaCli == cChave
	Alert("Solidario nao pode ser igual ao titular.")
	_lRet := .F.
Endif

For _i := 1 to Len(aSolid)
	If aSolid[_i,4]+aSolid[_i,5] == cChave .and. _i <> _nElem
		Alert("Solidario ja associado a esse documento.")
		_lRet := .F.
	Endif
Next

Return _lRet

//
// fim do tratamento de solidarios
//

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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Monta o aHeaderPArc para as Parcelas                       
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ParcCriaHeader()
Local _i
Local _cX3Valid := ""
Local aTemp 	:= {}
Local aOrdem    := {}

nUsaParc 	:= 0
aHeaderParc := {}

// Carga dos campos utilizados no conjunto das parcelas - 
// Respeita a ordem do array para a sequencia de visualizacao 
aOrdem := {	"DA1_ITEM",; 	//Item
 			"DA1_CYTIPO",;	//Tipo
 			"DA1_CYDSTP",;	//Descricao
		 	"DA1_PRCVEN",;	//Parcelas"
			"Valor",;		//Valor
		 	"DA1_QTDLOT",;	//%"
		 	"DA1_CYFORM",;	//Forma pgto.
			"DT1VCTO",;		//Dt 1.o Vcto
		 	"DA1_CYPRIC",;	//Price - S/N
		 	"DA1_CYDTPR",;	//Price por Begin ou End                  Mes 1o. Vnc
		 	"DA1_CYINPR",;  //Dt Inicio Price
		 	"DA1_CYTPRC",;	//Taxa Price
		 	"DA1_CYFPRC",;	//Coef. Price
			"DA1_CYIND",;	//Indice
			"DT1CORR",;		//Dt Correcao
		 	"DA1_CYRESI",;	//Residuo -S/N
			"DA1_CYPARC",;	//Parc Residuo
			"DT1RESID",;	//Dt.Residuo
		 	"DA1_ATIVO"}	//Ativo

Aadd(aTemp,{ "Dt 1.o Vcto", "DT1VCTO", "",8, 0,"T_VLDDTVENC()",CHR(0)+CHR(0)+CHR(1),"D", "","", aScan(aOrdem,{|e| UPPER(TRIM(e))==UPPER("DT1VCTO")}) } )
//Aadd( aCposParc, "DA1_CYVENC" )
nUsaParc++
Aadd(aTemp,{ "Dt Correcao", "DT1CORR", "",8, 0,"",CHR(0)+CHR(0)+CHR(1),"D", "","", aScan(aOrdem,{|e| UPPER(TRIM(e))==UPPER("DT1CORR")}) } )
//Aadd( aCposParc, "DA1_CYRESI" )
nUsaParc++
Aadd(aTemp,{ "Dt.Residuo", "DT1RESID", "",8, 0,"",CHR(0)+CHR(0)+CHR(1),"D", "","", aScan(aOrdem,{|e| UPPER(TRIM(e))==UPPER("DT1RESID")}) } )
//Aadd( aCposParc, "DA1_ATIVO" )
nUsaParc++
Aadd(aTemp,{ "Valor", "Valor", "@E 999,999,999.99",14, 2,"T_VLDVALOR()",CHR(0)+CHR(0)+CHR(1),"N", "","", aScan(aOrdem,{|e| UPPER(TRIM(e))==UPPER("Valor")}) } )
//Aadd( aCposParc, "DA1_QTDLOT" )
nUsaParc++

dbSelectArea("SX3")
DbSetOrder(1)
dbSeek("DA1")
While !Eof() .And. (x3_arquivo == "DA1")
	If X3USO(X3_USADO) .And. cNivel >= x3_nivel .AND. !(AllTrim(Upper(X3_CAMPO)) $ "DA1_CODTAB,DA1_CYVENC,DA1_DESTAB")
		
		nUsaParc++
		
		If Upper(Alltrim(X3_CAMPO)) == "DA1_QTDLOT"
			_cX3Valid := "T_VLDPER()"
		Else
			_cX3Valid := x3_valid
		EndIf
		
		Aadd(aTemp,{   	TRIM(X3Titulo()),; 
						x3_campo,; 
						x3_picture,;
						x3_tamanho,; 
						x3_decimal,; 
						_cX3Valid,;
						x3_usado,; 
						x3_tipo,; 
						x3_arquivo,; 
						x3_context,;
						aScan(aOrdem,{|e| UPPER(TRIM(e))==UPPER(TRIM(x3_campo))}) })
								
		Aadd( aCposParc, x3_campo )
	EndIf
	
	SX3->(dbSkip())
End

ASORT(aTemp,,, { |x,y| x[11] < y[11] }) 

For _i := 1 to Len(aTemp)
	if aTemp[_i,11] > 0	// Bloqueia apresentacao de campos nao relacionados ao Template de Loteamento
		Aadd(aHeaderParc,{ 	aTemp[_i,01],; 
							aTemp[_i,02],; 
							aTemp[_i,03],;
							aTemp[_i,04],; 
							aTemp[_i,05],; 
							aTemp[_i,06],;
							aTemp[_i,07],; 
							aTemp[_i,08],; 
							aTemp[_i,09],; 
							aTemp[_i,10]}) 
	endif
Next               	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CriaHeaderGeralºAutor³Carlos A. Gomes Jr. º Data ³  03/21/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta aHeader do folder geral                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeralCriaHeader()
nUsaGeral := 0
aHeaderGeral := {}

dbSelectArea("SX3")
DbSetOrder(1)
dbSeek("LEC")
While !Eof() .And. (x3_arquivo == "LEC")
	If X3USO(X3_USADO) .And. cNivel >= x3_nivel .AND. X3_BROWSE == "S"
		nUsaGeral++
		Aadd(aHeaderGeral,{TRIM(X3Titulo()),; 
							x3_campo,; 
							x3_picture,;
							x3_tamanho,;
							x3_decimal,; 
							x3_valid,;
							x3_usado,; 
							x3_tipo,; 
							x3_arquivo,;
							x3_context })
							
		Aadd( aCposGeral, x3_campo )
	EndIf
	dbSkip()
End

aColsGeral := Array(1, nUsaGeral+1)

nUsado:= 0
dbSelectArea("SX3")
DbSetOrder(1)
dbSeek("LEC")
While !Eof() .And. (x3_arquivo == "LEC")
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Funcao para atualizar o aHeader e aCols da pasta que esta  
recebendo o foco e gravar aHeader e aCols da pasta que     
perdeu o foco                                              
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
		RecalcValores(.T.)
	Endif
EndIf

//oGetParc:ForceRefresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Validacao do conjunto selecionado e Montagem do Browse de  
parcelas                                                  
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldConj(cConjunto,oGetParc)

Local nX
Local bRet := .T.
Local nCols := 0
Local _i, _lRet := .T., nPosValor := 0, nPosVlrM2 := 0, nPosVlM2Ori := 0

If Empty(cConjunto)
	Alert("Informe um conjunto valido!")
	Return .F.
EndIf

     
// Verifica a consistencia dos itens do contrato.
nPosVlrM2   := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VLRM2"})
nPosValor   := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VALOR"})
nPosVlM2Ori := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VLM2OR"})

For _i := 1 to Len(aColsGeral)		
	If aColsGeral[_i,Len(aHeaderGeral)+1] == .F.  // Linha ativa
		nPosVlrM2   := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VLRM2"})
		nPosVlM2Ori := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VLM2OR"})
   	
		if aColsGeral[_i,nPosVlM2Ori] > aColsGeral[_i,nPosVlrM2]
			Alert("Valor do M2 para o Lote: " + aColsGeral[_i,1] + " inferior ao Permitido. Valor minimo de " + Transform(aColsGeral[_i,nPosVlM2Ori],"@e 9,999,999.99") + ". Verifique na Pasta Geral os Itens de Venda do Contrato, caso contrario nao sera possivel gravar o contrato.")
		EndIf
	Endif
Next

//Se nao alterou o conjunto nao altero o aCols para nao perder os dados digitados
If cConjunto == cConjAnt
	Return .T.
EndIf

cConjAnt := cConjunto
_lConjAlt := .F.

DbSelectArea("DA0")
DbSetOrder(1)
If DbSeek(xFilial("DA0")+cConjunto)
//	cNmConjunto	:= DA0->DA0_CODTAB + " - " + DA0->DA0_DESCRI
	cNmConjunto	:= DA0->DA0_DESCRI
	oNmConjunto:Refresh()	
Else
	Alert("Nao existe conjunto com o codigo digitado!")
	cNmConjunto	:= Space(40)
	oNmConjunto:Refresh()
	Return .F.
EndIf

AtualizaDesc()

//+------------------------------------------------------
//| Monta o aCols conforme o conjunto selecionado
//+------------------------------------------------------
aColsParc := {}
dbSelectArea("DA1")
dbSetOrder(3)
dbSeek(xFilial("DA1")+cConjunto)
While !Eof() .And. xFilial("DA1") == DA1->DA1_FILIAL .And. DA1->DA1_CODTAB == cConjunto
	aAdd(aColsParc,Array(Len(aHeader)+1))
	nCols ++
	
	For nX := 1 To Len(aHeader)
		If aHeader[nX][2] == "Valor"
			aColsParc[nCols][nX] := 0
		ElseIf aHeader[nX][2] == "DT1VCTO"
			aColsParc[nCols][nX] := Ctod("")
		ElseIf aHeader[nX][2] == "DT1CORR"
			aColsParc[nCols][nX] := Ctod("")
		ElseIf aHeader[nX][2] == "DT1RESID"
			aColsParc[nCols][nX] := Ctod("")
		ElseIf aHeader[nX][2] == "DA1_CYDTPR"
			aColsParc[nCols][nX] := "1"
		ElseIf aHeader[nX][2] == "DA1_CYINPR"
			aColsParc[nCols][nX] := Ctod("")
		Else
			aColsParc[nCols][nX] := FieldGet(FieldPos(aHeaderParc[nX][2]))
		EndIf
	Next nX
	
	aColsParc[nCols][Len(aHeader)+1] := .F.
	dbSkip()
End

RecalcValores(.T.)


Return bRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Validacao da linha da getdados das parcelas             
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function LinBrwParcOK()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Validacao de todas as linhas da getdados das parcelas      
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function TudBrwParcOk()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Validacao de da exclusao da linha da getdados das parcelas
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function DelParcOk()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Funcao para recalcular os valores das parcelas tanto no   
getdados do conjunto como das parcelas do listbox              
necessario que o aHeader e o aCols estejam posicionados     
para o Folder Parcelas                                         
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RecalcValores(_bVisual)

Local _xx,ni,nj,_i
Local _aColsTmp 		:= {}
Local _nQtParcelas 		:= 0
Local _nVlTotParc  		:= 0
Local _nVlUnitParc 		:= 0
Local _cCdTipo  		:= ""
Local _cNmTipo  		:= ""
Local _nDias1Vencto		:= 0
Local _dVenctoParc		:= Ctod("")
Local _cDia 			:= ""
Local _nMes 			:= 0 
Local _nAno 			:= 0
Local _nParcPrice 		:= 0
Local _nPrincip 		:= 0                 
Local _nPeri			:= 0
Local nBegin            := 0

_NVLRPRICE 	:= 0
_aValConj 	:= {}

If oFolder:nOption == 1 .AND. _bVisual //Folder Geral
	Alert("Nao é possivel recalcular as parcelas estando no folder Geral.")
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
_nPosDia1Venc := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYDTPR"})
_nPosIniPr    := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYINPR"})
_nPosCdTipo   := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYTIPO"})
_nPosNmTipo   := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYDSTP"})
_nPosPrice    := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYPRIC"})
_nPosFPrc     := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYFPRC"})
_nPosTPrc     := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYTPRC"})
_nPosForma    := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYFORM"})
_nPosResiduo  := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYRESI"})
_nPosIndice   := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYIND"})

//Primeiro atualizo os valores do Conjunto
For ni:=1 to Len(aColsParc)
	If aColsParc[ni][Len(aHeaderParc)+1]
		Loop
	EndIf
	
	//Valor
	aColsParc[ni][_nPosValor] := Round(((_nTotal - _nValDesc) * aColsParc[ni][_nPosPerc] / 100),2)
	If Empty(aColsParc[ni][_nPosDt1Vcto])
		aColsParc[ni][_nPosDt1Vcto] :=  dDataBase
	EndIf

	If Empty(aColsParc[ni][_nPosDt1Corr])
		if aReneg[2] 
			aColsParc[ni][_nPosDt1Corr] := dDataBase
		Else
			aColsParc[ni][_nPosDt1Corr] := dVenda
		EndIf
	Endif

	
	If aColsParc[ni][_nPosResiduo] == "N"
		aColsParc[ni][_nPosParcRes]  := 0
		aColsParc[ni][_nPosDt1Resid] := ctod("")
	Endif
	
	If Empty(aColsParc[ni][_nPosDt1Resid]) .and. aColsParc[ni][_nPosParcRes] > 0
		// Data de Vencto do residuo baseado na data do vencimento da primeira parcela
		// + a quantidade de parcelas que acumula residuo
		// _dVenctoResi := LF8->LF8_PRIMVE  // Alteracao solicitada para tratar a data da
		_dVenctoResi := Iif(aReneg[2],dDataBase,dVenda)          //  venda - Douglas 16/07/03

		_cDia := Strzero(Day(_dVenctoResi),2)
		_nMes := Month(_dVenctoResi) 
		_nAno := Year(_dVenctoResi)

		For _xx := 1 to aColsParc[ni][_nPosParcRes]
	 		_nMes += 1
	 		if _nMes > 12
	 			_nMes := 1
	 			_nAno += 1       
			EndIf	
		Next

		_dVenctoResi := StoD(Str(_nAno,4)+Strzero(_nMes,2)+ _cDia)

		aColsParc[ni][_nPosDt1Resid] := _dVenctoResi
	Endif
Next

//--------------------------+
// Atualizacao das Parcelas |
//--------------------------+
aParcelas := {}

//LayOut do Array aParcelas
// 1 - Item
// 2 - Vencto
// 3 - Tipo
// 4 - Valor

// Por conjunto
For ni:=1 to Len(aColsParc)
	If aColsParc[ni][Len(aHeaderParc)+1]
		Aadd(_aValConj,0)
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
			_nPrincip   := Iif(aColsParc[ni][_nPosDia1Venc]=="2" .And. nj = 1, _nVlUnitParc, Round((_nVlUnitParc/((1+(_nPrice)) ^ (_nQtParcelas+1-nj))),2) )
			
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

		_nMes := Month(_dVenctoParc)
		_nAno := Year(_dVenctoParc)

		For _xx := 1 to _nIntevalDias
	 		_nMes += 1
	 		if _nMes > 12
	 			_nMes := 1
	 			_nAno += 1       
			EndIf	
		Next

		_dVenctoParc := StoD(Str(_nAno,4)+Strzero(_nMes,2)+ RetDiaValido(_cDia,Strzero(_nMes,2)))
	Next    
	
	If aColsParc[ni][_nPosPrice] == "S"
		Aadd(_aValConj,_nPriceCnj)
		_nPriceCnj := 0
	Endif
Next

ASORT(aParcelas,,, { |x,y| x[2] < y[2] }) 

For _i := 1 to Len(aParcelas)
   	aParcelas[_i,1] := Strzero(_i,3)
Next

If _bVisual                
	if lVisual .and. !aReneg[2]
		oListParcelas:SetArray( aZ7Parcelas )
		oListParcelas:bLine := {|| {	aZ7Parcelas[oListParcelas:nAt,1],;
										aZ7Parcelas[oListParcelas:nAt,2],;
										aZ7Parcelas[oListParcelas:nAt,7],;																		
										aZ7Parcelas[oListParcelas:nAt,3],;
										aZ7Parcelas[oListParcelas:nAt,4],;
										aZ7Parcelas[oListParcelas:nAt,13],;																		
										aZ7Parcelas[oListParcelas:nAt,14],;
										aZ7Parcelas[oListParcelas:nAt,9],;																		
										aZ7Parcelas[oListParcelas:nAt,12]}}										
	Else
		oListParcelas:SetArray( aParcelas )
		oListParcelas:bLine := {|| {	aParcelas[oListParcelas:nAt,1],;
										aParcelas[oListParcelas:nAt,2],;
										aParcelas[oListParcelas:nAt,3],;
										aParcelas[oListParcelas:nAt,4]}}	
	EndIf	
	
	oListParcelas:Refresh()
	
	aCols := aColsParc
	
	oGetParc:Refresh()
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Funcao para retornar um array contendo os dias padroes    
cadastrados no parametro MV_CYDIAVC                        
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
	Replace X6_PROPRI	With	"T"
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Funcao para retornar o dia valido do mes                 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Validacao na digitacao do valor do tipo do conjunto para   
ajuste automatico do percentual                            
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function VLDVALOR()
Local _bRet := .T.
Local _nPosPerc	  := aScan(aHeader,{|e|Trim(e[2])=="DA1_QTDLOT"})
Local _nPosValor  := aScan(aHeader,{|e|Trim(e[2])=="Valor"})

Local _nVlPerc := Round(((100 * M->Valor) / (_nTotal - _nValDesc)),aHeader[_nPosPerc,5])

M->DA1_QTDLOT := _nVlPerc
aColsParc[n][_nPosPerc] := _nVlPerc

Return .T.

//Validacao da data de vencimento da parcela na digitacao
Template Function VLDDTVENC()
Local _bRet := .T.

If (M->DT1VCTO < (dDataBase - 7) .or. M->DT1VCTO < Iif(aReneg[2],dDataBase,dVenda)) .and. !Empty(M->DT1VCTO)
	Alert("Data de vencimento invalida")
	_bRet := .F.
Endif

Return _bRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
Validacao na digitacao do percentual do tipo do conjunto   
para ajuste automatico do valor                            
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function VLDPER()
Local _bRet 	  := .T.
Local _nPosPerc	  := aScan(aHeader,{|e|Trim(e[2])=="DA1_QTDLOT"})
Local _nPosValor  := aScan(aHeader,{|e|Trim(e[2])=="Valor"})
Local _i, nPosValor := 0, nPosVlrM2 := 0, nPosVlM2Ori := 0
Local _nVlDesc := Round(((_nTotal - _nValDesc) * M->DA1_QTDLOT / 100),2)
Local _lFlagSet := .F., nPosDtResid := 0

M->Valor := _nVlDesc
aColsParc[n][_nPosValor] := _nVlDesc

Return _bRet

//Validacao antes da gravacao
Template Function VldGrava()

Local _i
Local _lRet := .T., nPos, _nSoma := 0

If Empty(cCliente)
	Alert("Informe o cliente")
	_lRet := .F.
Endif

If _nTotal <= 0
	Alert("Nenhum imovel foi associado a venda")
	_lRet := .F.
Endif

nPosVlrM2   := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VLRM2"})
nPosValor   := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VALOR"})
nPosVlM2Ori := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VLM2OR"})

For _i := 1 to Len(aColsGeral)		
	If aColsGeral[_i,Len(aHeaderGeral)+1] == .F.  // Linha ativa
		nPosVlrM2   := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VLRM2"})
		nPosVlM2Ori := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VLM2OR"})
   	
		if aColsGeral[_i,nPosVlM2Ori] > aColsGeral[_i,nPosVlrM2]
			Alert("Valor do M2 para o Lote: " + aColsGeral[_i,1] + " inferior ao Permitido. Valor minimo de " + Transform(aColsGeral[_i,nPosVlM2Ori],"@e 9,999,999.99") + ". Verifique na Pasta Geral os Itens de Venda do Contrato, caso contrario nao sera possivel gravar o contrato.")
			_lRet := .F.		
		EndIf
	Endif
Next

_lFlagSet := .F.
nPosCyResid  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "DA1_CYRESI"})
nPosDtResid  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "DT1RESID"})
For _i := 1 to Len(aColsParc)		
	If aColsParc[_i,Len(aHeaderParc)+1] == .F.  // Linha ativa
		if aColsParc[_i,nPosCyResid] = "S"
			if !_lFlagSet 
				_dDtResid := aColsParc[_i,nPosDtResid]
				_lFlagSet := .T.
			endIf
			
			if aColsParc[_i,nPosDtResid] <> _dDtResid
				Alert("Não podem haver datas diferente de resíduo! Verifique.")
				_lRet := .F.		
			EndIf
		EndIf
	Endif
Next

// Consiste a data da primeira parcela
_nPosDt1Vcto  := aScan(aHeaderParc,{|e|Trim(e[2])=="DT1VCTO"})
For _i := 1 to Len(aColsParc)		
	If aColsParc[_i,Len(aHeaderParc)+1] == .F.  // Linha ativa
		if aColsParc[_i,_nPosDt1Vcto] < dDataBase
			If !MsgYesNo("Data de Vencimento da Primeira Parcela inferior a data corrente. Gera Proposta assim mesmo?","Confirmação")	    		   
				_lRet := .F.		
			EndIf
		EndIf
	Endif
Next

// Consiste o indice do conjunto
_nPosIndice   := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_CYIND"})
For _i := 1 to Len(aColsParc)		
	If aColsParc[_i,Len(aHeaderParc)+1] == .F.  // Linha ativa
		if Empty(aColsParc[_i,_nPosIndice])
			If !MsgYesNo("Nao foi informado o INDICE de correcao do conjunto. Gera Proposta assim mesmo?","Confirmação")	    		   
				_lRet := .F.		
			EndIf
		EndIf
	Endif
Next

If Empty(cConjunto)
	Alert("Escolha um conjunto de pagamento")
	_lRet := .F.
Endif

nPos := aScan(aHeaderParc,{|e|Trim(e[2])=="DA1_QTDLOT"})
For _i := 1 to Len(aColsParc)
    If aColsParc[_i,Len(aHeaderParc)+1] == .F.       // linha ativa
    	_nSoma += aColsParc[_i,nPos]
    Endif	
Next
If _nSoma < 99.999 .OR. _nSoma > 100.001
	Alert("A soma dos itens é " + Alltrim(Transform(_nSoma,"@E 999.999")) + "% do valor total da venda. Verifique!")
	_lRet := .F.
EndIf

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

If _lRet .and. lAltera
	RecalcValores(.f.) //Chamo a rotina de recalculo para gerar o array aparcelas corretamente
EndIf

Return _lRet


// Gravacao dos arquivos da proposta
Static Function GravaProp(cNatReneg)
Local _i, _nArea, aArea := GetArea(), _dVenctoResi, _cDia, _nMes, _nAno, _nPeso, _nQuant := 0
Local _cContrato, _cGrpPart, _nUltParc := 0, _nReneg := 0

//Caso for uma alteracao chamo rotina para excluir todos os registros originais diretamente do banco
If lAltera
	ExclBanco()
	lInclui := .T.
EndIF

If aReneg[2]  // ADITIVO                
   LEB->(DbSetOrder(1))
   LEB->(DbSeek(xFilial("LEB")+cProposta))

   LEC->(DbSetOrder(1))
   LEC->(DbSeek(xFilial("LEC")+cProposta))
   
   LE8->(DbSetOrder(1))
   LE8->(DbSeek(xFilial("LE8")+LEC->LEC_IMOVEL))
   _cGrpPart := LE8->LE8_PARTRE
   LE8->(DbSeek(xFilial("LE8")+Substr(LEC->LEC_IMOVEL,1,1)))
   
   _cContrato := LEB->LEB_CONTRA
   _nReneg    := LEB->LEB_QTDREN
  
   Processa( {|| MarcaDelDb(_cContrato,LE8->LE8_PREFIX) } , 'Baixa Titulo Aberto por Aditivo' )  
   
   lInclui := .T.
Endif

// LEA - Solidarios
If lInclui
	For _i := 1 to Len(aSolid)
		If !Empty(aSolid[_i,4])
			RecLock("LEA",.T.)
			LEA->LEA_FILIAL := xFilial("LEA")
			LEA->LEA_PROPOS := cProposta
			LEA->LEA_CODSOL := aSolid[_i,4]
			LEA->LEA_LJSOLI := aSolid[_i,5]
			LEA->LEA_GRAU   := aSolid[_i,3]
			LEA->LEA_CONJU  := aSolid[_i,6]
			LEA->LEA_LJCONJ := aSolid[_i,7]
			LEA->LEA_CIVIL  := aSolid[_i,8]
			LEA->(Msunlock())
		Endif
	Next
Endif

// LEC - Proposta - Itens (imoveis)
If lInclui
	nPos  := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_IMOVEL"})
	
	LE8->(DbSetOrder(1))
	If LE8->(DbSeek(xFilial("LE8") + Left(aColsGeral[1,nPos],1)+(Space(Len(aColsGeral[1,nPos])-1))))
		_cPrefixo :=  Left(LE8->LE8_PREFIX,3)
	Else
		_cPrefixo := space(3)
	Endif
	
	For _i := 1 to Len(aColsGeral)
		If aColsGeral[_i,Len(aHeaderGeral)+1] == .F.
			Reclock("LEC",.T.)
			LEC->LEC_FILIAL  := xFilial("LEC")
			LEC->LEC_PROPOS := cProposta
			nPos  := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_IMOVEL"})
			LEC->LEC_IMOVEL  := aColsGeral[_i,nPos]
			nPos  := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_AREA"})
			LEC->LEC_AREA    := aColsGeral[_i,nPos]
			nPos  := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VLRM2"})
			LEC->LEC_VLRM2   := aColsGeral[_i,nPos]
			nPos  := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VALOR"})
			LEC->LEC_VALOR   := aColsGeral[_i,nPos]			
			_nPeso := Round((LEC->LEC_AREA*LEC->LEC_VLRM2),2)
			LEC->LEC_PESO    := Round(((_nPeso/_nTotal)*100),2)
			nPos  := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VLM2OR"})
			LEC->LEC_VLM2OR := aColsGeral[_i,nPos]	
			
			LEC->(MsUnlock())
			
			// Atualiza o status do lote - reserva em proposta
			nPos  := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_IMOVEL"})
			LE8->(DbSetOrder(1))
			If LE8->(DbSeek(xFilial("LE8") + aColsGeral[_i,nPos]))
				RecLock("LE8",.F.)
				LE8->LE8_STATUS := "RE"
				LE8->(MsunLock())
			Endif
		Endif
	Next
Endif

// LF7 - Parcelas
If lInclui               
	If aReneg[2] .and. _lReneg
	
		// busca a ultima parcela do contrato
		_cQry := "SELECT MAX(E1_PARCELA) NPARC"
		_cQry += " FROM "+RetSqlName("SE1")+" E1"
		_cQry += " WHERE E1.E1_PREFIXO = '"+_cPrefixo+"'"
		_cQry += " AND E1.E1_NUM = '"+_cContrato+"'"
		_cQry += " AND E1.E1_MSFIL = '"+xFilial("LEB")+"'"
	
		_cQry := ChangeQuery(_cQry)
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)
		TRB2->(DbGoTop())
		_nUltParc := Val(TRB2->NPARC)
		TRB2->(DbCloseArea())

    	For _i := 1 to Len(aParcelas)
		    If aReneg[2] .and. _lReneg                            
		       	aParcelas[_i,1] := 	Strzero(_nUltParc+_i,3)
		    Else
		    	aParcelas[_i,1] := 	Strzero(_i,3)
		    Endif	
		Next
	
	Endif

	For _i := 1 to Len(aParcelas)
		Reclock("LF7",.T.)
		LF7->LF7_FILIAL := xFilial("LF7")
		LF7->LF7_PROPOS := cProposta
		LF7->LF7_PARCEL := aParcelas[_i,1]
		LF7->LF7_VENCTO := aParcelas[_i,2]
		LF7->LF7_VALOR  := aParcelas[_i,5]
		LF7->LF7_CNDPAG := aParcelas[_i,6]
		LF7->LF7_STATUS := "A"
		LF7->LF7_TIPO   := aParcelas[_i,7]
		LF7->LF7_PREFIX := _cPrefixo
		LF7->LF7_PRICE  := aParcelas[_i,8]
		LF7->LF7_PRINCI := aParcelas[_i,9]
		LF7->LF7_ORIGEM := "N"              	
		LF7->(MsUnlock())
	Next
Endif

// LF8 - Cond. de pagto.
If lInclui
	For _i := 1 to Len(aColsParc)
		If aColsParc[_i,Len(aHeaderParc)+1] == .F.
			Reclock("LF8",.T.)
			LF8->LF8_FILIAL  := xFilial("LF8")
			LF8->LF8_PROPOS := cProposta
			nPos  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "DA1_ITEM"})
			LF8->LF8_SEQ     := Strzero(Val(aColsParc[_i, nPos]),Len(LF8->LF8_SEQ))
			nPos  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "DA1_CYTIPO"})
			LF8->LF8_TIPO    := aColsParc[_i, nPos]
			nPos  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "DA1_PRCVEN"})
			LF8->LF8_QTDPAR := aColsParc[_i, nPos]
			_nQuant += LF8->LF8_QTDPAR
			nPos  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "VALOR"})
			LF8->LF8_VALOR   := aColsParc[_i, nPos]
			nPos  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "DA1_QTDLOT"})
			LF8->LF8_PERCEN := aColsParc[_i, nPos]
			nPos  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "DA1_CYFORM"})
			LF8->LF8_FPAGTO  := aColsParc[_i, nPos]
			nPos  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "DA1_CYPRIC"})
			LF8->LF8_PRICE   := aColsParc[_i, nPos]
			nPos  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "DA1_CYIND"})
			LF8->LF8_INDICE  := aColsParc[_i, nPos]
			nPos  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "DA1_CYRESI"})
			LF8->LF8_RESIDU := aColsParc[_i, nPos]
			nPos  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "DT1VCTO"})
			LF8->LF8_PRIMVE := aColsParc[_i, nPos]
			nPos  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "DA1_CYDTPR"})
			LF8->LF8_MESVEN := Val(aColsParc[_i, nPos])
			nPos  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "DA1_CYINPR"})
			LF8->LF8_DTINPR := aColsParc[_i, nPos]
			nPos  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "DA1_CYPARC"})
			LF8->LF8_PARCRE := aColsParc[_i, nPos]
			nPos  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "DA1_CYTPRC"})
			LF8->LF8_TAXAPR := aColsParc[_i, nPos]
			nPos  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "DA1_CYFPRC"})
			LF8->LF8_FATORP := aColsParc[_i, nPos]
			nPos  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "DT1CORR"})
			LF8->LF8_DTCORR  := aColsParc[_i, nPos]
			nPos  := aScan(aHeaderParc,{|x| Upper(Alltrim(x[2])) == "DT1RESID"})
			LF8->LF8_DTRESI := aColsParc[_i, nPos]
			
			LF8->LF8_VLPRIC := _aValConj[_i]

			// BUSCA A ULTIMA DATA DE VENTCO DO CONJUNTO DAS PARCELAS	
			_cQry := "SELECT MAX(LF7_VENCTO) VENCTO"
			_cQry += " FROM "+RetSqlName("LF7")+" Z7"
			_cQry += " WHERE Z7.LF7_PROPOS = '"+cProposta+"'"
			_cQry += " AND SUBSTRING(Z7.LF7_CNDPAG,1,2) = '"+LF8->LF8_SEQ+"'"
			_cQry += " AND Z7.D_E_L_E_T_ <> '*' AND Z7.LF7_FILIAL = '"+xFilial("LF7")+"'"
			
			_cQry := ChangeQuery(_cQry)
			
		 	dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB5", .F., .T.)
			TRB5->(DbGoTop())
			_dUltVencto := STOD(VENCTO)
			TRB5->(DbCloseArea())
		
		    if _dUltVencto < LF8->LF8_DTRESI
				LF8->LF8_DTRESI := _dUltVencto
		    EndIf
			
			LF8->(MsUnlock())
		Endif
	Next
Endif

If lInclui
	Reclock("LEB",.T.)
	LEB->LEB_FILIAL := xFilial("LEB")
	LEB->LEB_PROPOS := cProposta
	LEB->LEB_TITULA := cCliente
	LEB->LEB_LOJA   := cLojaCli
	LEB->LEB_VEND   := cVend
	LEB->LEB_DTVEND := dVenda
	LEB->LEB_DTPREV := dEntrega
	LEB->LEB_STATUS := Iif(aReneg[2],"3","2")  // bloqueado
	LEB->LEB_TOTAL  := (_nTotal - _nValDesc)
	LEB->LEB_JUROS  := _nJuros
	LEB->LEB_MULTA  := _nmulta
	LEB->LEB_APROPR := dDtApropr
	LEB->LEB_CONJUN := cConjunto
	LEB->LEB_VALDES := _nValDesc
	LEB->LEB_DESC   := _nPerDesc
	LEB->LEB_VLRORI := _nTotal
	LEB->LEB_PRICE  := _NVLRPRICE
	LEB->LEB_PARCEL := _nQuant           
	If aReneg[2]                         
       LEB->LEB_CONTRA := _cContrato           
       LEB->LEB_DTRENE := dDataBase
       LEB->LEB_QTDREN := _nReneg + 1
	Endif
	LEB->(MsUnlock())
Endif

// Gravacao das novas parcelas quando ADITIVO
If aReneg[2] 
	Processa( {|| GeraFin(_nUltParc, _cGrpPart,cNatReneg) }, 'Gerando Informacoes Financeiras.' )
Endif

_nTotal   := 0
_cPrefixo := ""
_nValDesc := 0

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ZeraDesc  ºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Zera as variaveis de desconto                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function ZeraDesc()
	
cConjunto := "GN "
cConjAnt  := "GN "
_lConjAlt := .F.
                                                              
DA0->(DbSetOrder(1))
If DA0->(DbSeek(xFilial("DA0")+cConjunto))
	cNmConjunto	:= DA0->DA0_DESCRI
EndIf
oNmConjunto:Refresh()
                             
AtualizaDesc()

oTotal:Refresh()
oDesc:Refresh()
oValDesc:Refresh()

RecalcValores(.T.)
oGetConj:Refresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtualizaDescºAutor  ³Microsiga         º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza as variaveis de desconto                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function  AtualizaDesc()

If !_lConjAlt .and. !Empty(cConjunto)
	_nPerDesc := DA0->DA0_DESC
	_nValDesc := Round((_nTotal * (_nPerDesc/100)),2)
Endif
_nVlrLiq  := (_nTotal - _nValDesc)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MontaAlteracaoºAutor  ³Microsiga       º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para alimentacao das variaveis para alteracao de     º±±
±±º          ³contrato                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MontaAlteracao()
Local nX
Local aArea := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados da Proposta³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cProposta 		:= LEB->LEB_PROPOS
cContrato   	:= LEB->LEB_CONTRA
cCliente 		:= LEB->LEB_TITULA
cLojaCli 		:= LEB->LEB_LOJA
cVend 			:= LEB->LEB_VEND
dVenda 			:= LEB->LEB_DTVEND
dEntrega 		:= LEB->LEB_DTPREV
_nJuros 		:= LEB->LEB_JUROS
_nmulta 		:= LEB->LEB_MULTA
dDtApropr 		:= LEB->LEB_APROPR
cConjunto   	:= LEB->LEB_CONJUN
cConjAnt    	:= cConjunto
_nValDesc		:= LEB->LEB_VALDES
_nPerDesc		:= LEB->LEB_DESC
_nTotal			:= LEB->LEB_TOTAL + _nValDesc
           
LF7->(DbSetOrder(1))
LF7->(DbSeek(xFilial("LF7")+LEB->LEB_PROPOS))

If aReneg[2]  // ADITIVO - Carrega saldo do contrato
   _nValReneg := T_SaldoContr(LF7->LF7_PREFIX,LEB->LEB_CONTRA,LEB->LEB_PROPOS,.T.,.T.)   // cyinvfun
Endif

If LEB->LEB_VALDES > 0
	DbSelectArea("DA0")
	DbSetOrder(1)
	DbSeek(xFilial("DA0")+cConjunto)
Else
	_lConjAlt := .T.
Endif

cStatus := T_DescStatus(LEB->LEB_STATUS)

BuscaVend(cVend)
BuscaNome(cCliente+cLojaCli,1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados dos produtos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aColsGeral := {}
nCols := 0

LEC->(DbSetOrder(1))
LEC->(DbSeek(xFilial("LEC")+cProposta))
While LEC->(!EOF()) .AND. LEC->LEC_FILIAL+LEC->LEC_PROPOS == xFilial("LEC")+cProposta
	//Posiciona Informacoes do Imoves para montagem do acols
	LE8->(DbSetOrder(1))
	LE8->(DbSeek(xFilial("LE8")+LEC->LEC_IMOVEL))
	
	//Posiciona Informacoes do Status para montagem do acols
	SX5->(DbSetOrder(1))
	SX5->(DbSeek(xFilial("SX5")+"IT"+LE8->LE8_STATUS))
	
	aAdd(aColsGeral,Array(nUsaGeral+1))
	nCols ++
	
	For nX := 1 To nUsaGeral
		If ( aHeaderGeral[nX][10] != "V")
			aColsGeral[nCols][nX] := LEC->(FieldGet(FieldPos(aHeaderGeral[nX][2])))
		Else
			aColsGeral[nCols][nX] := CriaVar(aHeaderGeral[nX][2],.T.)
		Endif
		
		If Alltrim(aHeaderGeral[nX][2]) == "LEC_DESC"
			aColsGeral[nCols][nX] := LE8->LE8_DESC
		EndIf
		If Alltrim(aHeaderGeral[nX][2]) == "LEC_STATUS"
			aColsGeral[nCols][nX] := SX5->X5_DESCRI
		EndIf
		
	Next nX
	
	aColsGeral[nCols][nUsaGeral+1] := .F.
	LEC->(dbSkip())
	
EndDo()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados das Parcelas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aColsParc := {}
nCols := 0
LF8->(DbSetOrder(1))
LF8->(DbSeek(xFilial("LF8")+cProposta))
While LF8->(!EOF()) .AND. LF8->LF8_FILIAL+LF8->LF8_PROPOS == xFilial("LF8")+cProposta
	aAdd(aColsParc,Array(Len(aHeaderParc)+1))
	nCols ++
	
	For nX := 1 To Len(aHeaderParc)
		If ( aHeaderParc[nX][10] != "V")
			aColsParc[nCols][nX] := LF8->(FieldGet(FieldPos(aHeaderParc[nX][2])))
		Else
			aColsParc[nCols][nX] := CriaVar(aHeaderParc[nX][2],.T.)
		Endif
		
		Do Case
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_ITEM"
				aColsParc[nCols][nX] := LF8->LF8_SEQ
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYTIPO"
				aColsParc[nCols][nX] := LF8->LF8_TIPO
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_PRCVEN"
				aColsParc[nCols][nX] := LF8->LF8_QTDPAR
			Case Alltrim(aHeaderParc[nX][2]) == "VALOR"
				aColsParc[nCols][nX] := LF8->LF8_VALOR
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_QTDLOT"
				aColsParc[nCols][nX] := LF8->LF8_PERCEN
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYFORM"
				aColsParc[nCols][nX] := LF8->LF8_FPAGTO
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYPRIC"
				aColsParc[nCols][nX] := LF8->LF8_PRICE
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYIND"
				aColsParc[nCols][nX] := LF8->LF8_INDICE
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYRESI"
				aColsParc[nCols][nX] := LF8->LF8_RESIDU
			Case Alltrim(aHeaderParc[nX][2]) == "DT1VCTO"
				aColsParc[nCols][nX] := LF8->LF8_PRIMVE
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYDTPR"
				aColsParc[nCols][nX] := STR(LF8->LF8_MESVEN,1,0)
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYINPR"
				aColsParc[nCols][nX] := LF8->LF8_DTINPR
			Case Alltrim(aHeaderParc[nX][2]) == "DT1CORR"
				aColsParc[nCols][nX] := LF8->LF8_DTCORR
			Case Alltrim(aHeaderParc[nX][2]) == "DT1RESID"
				aColsParc[nCols][nX] := LF8->LF8_DTRESI
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYPARC"
				aColsParc[nCols][nX] := LF8->LF8_PARCRE
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYTPRC"
				aColsParc[nCols][nX] := LF8->LF8_TAXAPR
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_ATIVO"
				aColsParc[nCols][nX] := "1"
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYFPRC"
				aColsParc[nCols][nX] := LF8->LF8_FATORP
			Case Alltrim(aHeaderParc[nX][2]) == "DA1_CYDSTP"
				aColsParc[nCols][nX] := Posicione("LFD",1,xFilial("LFD")+LF8->LF8_TIPO,"LFD->LFD_DESC")
		EndCase
		
	Next nX
	
	aColsParc[nCols][Len(aHeaderParc)+1] := .F.
	LF8->(dbSkip())
EndDo

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ExclBanco ºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para excluir os registros diretamente do banco caso  º±±
±±º          ³seje uma operacao de alteracao.                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ExclBanco()

// LEA - Solidarios
LEA->(DbSetOrder(1))
Do While LEA->(DbSeek(xFilial("LEA")+cProposta))
	RecLock("LEA",.F.)
	LEA->(DbDelete())
	MsUnLock()
EndDo

// LEB - Proposta - Cabecalho
LEB->(DbSetOrder(1))
Do While LEB->(DbSeek(xFilial("LEB")+cProposta))
	RecLock("LEB",.F.)
	LEB->(DbDelete())
	MsUnLock()
EndDo

// LEC - Proposta - Itens (imoveis)
LEC->(DbSetOrder(1))
Do While LEC->(DbSeek(xFilial("LEC")+cProposta))
	RecLock("LEC",.F.)
	LEC->(DbDelete())
	MsUnLock()
EndDo

// LF7 - Parcelas
LF7->(DbSetOrder(1))
Do While LF7->(DbSeek(xFilial("LF7")+cProposta))
	RecLock("LF7",.F.)
	LF7->(DbDelete())
	MsUnLock()
EndDo

// LF8 - Cond. de pagto.
LF8->(DbSetOrder(1))
Do While LF8->(DbSeek(xFilial("LF8")+cProposta))
	RecLock("LF8",.F.)
	LF8->(DbDelete())
	MsUnLock()
EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldDtVendaºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se a data da venda e uma data valida.                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function VldDtVenda()
Local _lRet := .T.

If dVenda > dDataBase
	Alert("Data da venda maior que a data do sistema. Verifique.")
	_lRet := .F.
Elseif dVenda <= (dDataBase-8)
	Alert("Data da venda menor que 8 dias da data do sistema. Verifique.")
	_lRet := .F.
Endif

Return _lRet                                                                                      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MostraRes ºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Tela de residuo.                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function MostraRes(lTela)
Local aArea := GetArea(), oDlg, aVetor := {}, oListResid, nOpca  := 0
Local _nSaldo := 0, _nResiduo := 0, _cDescTipo := space(15)

DEFAULT lTela := .T.

If lTela
	LF7->(DbSetOrder(1))
	LF7->(DbSeek(xFilial("LF7")+LEB->LEB_PROPOS))
	
	SE1->(DbSetOrder(1))
	If SE1->(DbSeek(xFilial("SE1")+LF7->LF7_PREFIX+LEB->LEB_CONTRA))
		While !SE1->(Eof()) .and. SE1->E1_NUM == LEB->LEB_CONTRA .and. SE1->E1_PREFIXO == LF7->LF7_PREFIX
			_nSaldo += (SE1->E1_SALDO+(SE1->E1_CYCMP+SE1->E1_CYCMJ+SE1->E1_CYCMFP+SE1->E1_CYCMFJ))
			SE1->(DbSkip())
		End
	EndIf
		
	// Busca Residuo acumulado para compor o saldo do contrato
	LF8->(DbSetOrder(1))
	 	If LF8->(DbSeek(xFilial("LF8")+LEB->LEB_PROPOS))
	   	While LF8->LF8_FILIAL == xFilial("LF8") .and. LEB->LEB_PROPOS == LF8->LF8_PROPOS .and. !LF8->(Eof())
             _nResiduo += LF8->LF8_RESTOT
             LF8->(DbSkip())
	   	End
	Endif
	
	_nSaldo += _nResiduo
EndIf

LFG->(DbSetOrder(2))
If LFG->(DbSeek(xFilial("LFG")+LEB->LEB_CONTRA))

	While !LFG->(Eof()) .and. LFG->LFG_CONTRA == LEB->LEB_CONTRA
		LFD->(DbSeek(xFilial("LFD")+LFG->LFG_TIPO))

		if alltrim(LFG->LFG_INDICE) == "RESID"
			_cDescTipo := "RESIDUO"
		else 
			_cDescTipo := LFD->LFD_DESC
		endif		                      

		Aadd(aVetor,{	Alltrim(_cDescTipo),;
								LFG->LFG_BASECO,;          
								LFG->LFG_INDICE,;          
								LFG->LFG_VALIND,;
								LFG->LFG_CORRME,;
								LFG->LFG_CORRAC,;
								LFG->LFG_RESIAC,;
								LFG->LFG_PARCEL,;          
								LFG->LFG_DTCORR	,;
								LFG->LFG_SEQ,;
								LFG->LFG_TIPO,;            
								LFG->(RecNo()) })
		LFG->(DbSkip())
	EndDo
	
	ASORT(aVetor,,, { |x,y| x[11]+DTOS(x[2])+x[3]+x[8]+StrZero(x[12],8) < y[11]+DTOS(y[2])+y[3]+y[8]+StrZero(y[12],8) })
	
	If lTela
	
		DEFINE MSDIALOG oDlg TITLE "Residuo do Contrato: "+LEB->LEB_CONTRA From 10,10 To 37,102 OF oMainWnd
		@ 013,002 LISTBOX oListResid FIELDS HEADER "Parc",;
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
						Transform(	aVetor[oListResid:nAt,6],"@e 999,999.99"),;
									aVetor[oListResid:nAt,9]}}
										
		@182,005 to 200,105 of oDlg pixel
		@189,008 Say "Valor do Residuo:   "+Transform(_nResiduo,"@e 999,999,999,999.99") SIZE 90,20 OF oDlg PIXEL

		@182,125 to 200,225 of oDlg pixel
		@189,128 Say "Saldo do Contrato:   "+Transform(_nSaldo,"@e 999,999,999,999.99") SIZE 90,20 OF oDlg PIXEL
		
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(.T.,oDlg:End(),nOpca :=0)},{||oDlg:End()}) CENTER
	EndIf
Else
	Alert("Nao ha registro de residuo para esse contrato.")
Endif

RestArea(aArea)

If !lTela
	Return aVetor
EndIF

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MostraCorrºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Tela de Correcao                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MostraCorr()
Local aArea := GetArea(), oDlg, aVetor := {}, oListCorr, nOpca  := 0, _cStatus := space(15)

LF7->(DbSetOrder(1))
LF7->(DbSeek(xFilial("LF7")+LEB->LEB_PROPOS))

LF9->(DbSetOrder(1))
If LF9->(DbSeek(xFilial("LF9")+LF7->LF7_PREFIX+LEB->LEB_CONTRA))    // Prefixo+parcela
	While !LF9->(Eof()) .and. LF9->LF9_NUM == LEB->LEB_CONTRA .and. LF9->LF9_PREFIX == LF7->LF7_PREFIX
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
	
	DEFINE MSDIALOG oDlg TITLE "Historico de Correcao do Contrato No. "+LEB->LEB_CONTRA From 10,10 To 33,90 OF oMainWnd
	@ 013,005 LISTBOX oListCorr FIELDS HEADER 	"Parc",;
												"Cnj",;
												"Tipo",;
												"Dt Base",;
												"Vlr Base",;
												"CM",;
												"Indice",;
												"%",;
												"Dt CM" SIZE 308,160 OF oDlg PIXEL
	oListCorr:SetArray( aVetor )
	oListCorr:bLine := {|| {	aVetor[oListCorr:nAt,1],;
								aVetor[oListCorr:nAt,9],;
								aVetor[oListCorr:nAt,2],;
								aVetor[oListCorr:nAt,7],;
					Transform(	aVetor[oListCorr:nAt,3],"@e 999,999.99"),;
					Transform(	aVetor[oListCorr:nAt,4],"@e 99,999.99"),;
								aVetor[oListCorr:nAt,5],;
					Transform(	aVetor[oListCorr:nAt,6],"@e 999.999"),;
								aVetor[oListCorr:nAt,8]}}
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(.T.,oDlg:End(),nOpca :=0)},{||oDlg:End()}) CENTER
Else
	Alert("Valores historicos de correcao nao localizados para este contrato. Verifique.")
Endif

RestArea(aArea)
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MostraParcºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Tela de parcelas                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MostraParc()
Local aArea := GetArea(), oDlg, aVetor := {}, oListParc, nOpca  := 0, _cStatus := space(15), oGetTot, _nSaldo := 0, _nResiduo := 0

LF7->(DbSetOrder(1))
LF7->(DbSeek(xFilial("LF7")+LEB->LEB_PROPOS))

SE1->(DbSetOrder(1))
If SE1->(DbSeek(xFilial("SE1")+LF7->LF7_PREFIX+LEB->LEB_CONTRA))
	While !SE1->(Eof()) .and. AllTrim(SE1->E1_NUM) == AllTrim(LEB->LEB_CONTRA) .and. SE1->E1_PREFIXO == LF7->LF7_PREFIX
		LFD->(DbSeek(xFilial("LFD")+SE1->E1_CYTIPO))

      LF7->(DbSetOrder(2))
      LF7->(DbSeek(xFilial("LF7")+SE1->E1_PREFIXO+LEB->LEB_PROPOS+SE1->E1_PARCELA))
        
      LF8->(DbSetOrder(1))
      LF8->(DbSeek(xFilial("LF8")+LF7->LF7_PROPOS+Substr(LF7->LF7_CNDPAG,1,2))) 
		
		If SE1->E1_SALDO == 0
			_cStatus := "Baixada"
		Else
			If SE1->E1_SALDO == SE1->E1_VALOR
				_cStatus := "Em Aberto"
			Else
				_cStatus := "Parcial"
			Endif
		Endif
        
  		If alltrim(LF7->LF7_STATUS) == "R" .or. alltrim(LF7->LF7_STATUS) == "FR"
			_cStatus := _cStatus + "/Renegociada"
      ElseIf alltrim(LF7->LF7_STATUS) == "D" .or. alltrim(LF7->LF7_STATUS) == "FD"
			_cStatus := _cStatus + "/Distratada"
		EndIf

		Aadd(aVetor,{	SE1->E1_PARCELA,;
				         Alltrim(LFD->LFD_DESC),;
						   SE1->E1_VENCREA,;
						   _cStatus,;
						   SE1->E1_VALOR,;
					   	(SE1->E1_SALDO+(SE1->E1_CYCMP+SE1->E1_CYCMJ+SE1->E1_CYCMFP+SE1->E1_CYCMFJ)),;
							T_E5ValPag(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA)[1],;
							SE1->E1_BAIXA,;
						   (SE1->E1_CYCMP+SE1->E1_CYCMJ+SE1->E1_CYCMFP+SE1->E1_CYCMFJ),;
							SE1->E1_DESCONT,;
							SE1->E1_MULTA,;
							SE1->E1_JUROS,;
							SE1->E1_PREFIXO,;
							SE1->E1_NUM,;
							SE1->E1_CYCMATR,;
							SE1->E1_VENCTO})
		
		_nSaldo += (SE1->E1_SALDO+(SE1->E1_CYCMP+SE1->E1_CYCMJ+SE1->E1_CYCMFP+SE1->E1_CYCMFJ))
		
		SE1->(DbSkip())
	End
	
	// Busca Residuo acumulado para compor o saldo do contrato
	LF8->(DbSetOrder(1))
  	If LF8->(DbSeek(xFilial("LF8")+LEB->LEB_PROPOS))
    	While LF8->LF8_FILIAL == xFilial("LF8") .and. LEB->LEB_PROPOS == LF8->LF8_PROPOS .And. !LF8->(Eof())
      	_nResiduo += LF8->LF8_RESTOT
         LF8->(DbSkip())
    	EndDo
	Endif

    _nSaldo += _nResiduo
              
	DEFINE MSDIALOG oDlg TITLE "Parcelas/Financeiro do Contrato No. "+LEB->LEB_CONTRA From 05,10 To 32,95 OF oMainWnd

	@182,005 to 200,105 of oDlg pixel
	@189,008 Say "Valor do Residuo:   "+Transform(_nResiduo,"@e 999,999,999,999.99") SIZE 90,20 OF oDlg PIXEL

	@182,125 to 200,225 of oDlg pixel
	@189,128 Say "Saldo do Contrato:   "+Transform(_nSaldo,"@e 999,999,999,999.99") SIZE 90,20 OF oDlg PIXEL


	@014,005 LISTBOX oListParc FIELDS HEADER 	"Parc.",;
												"Tipo",;
												"Vencto",;
												"Venc.Real",;
												"Status",;
												"Vlr Base",;
												"Correcao",;
												"Vlr Parcela",;
												"Vlr Baixa",;
												"Data Baixa",;
												"Desconto",;
												"Multa",;
												"Mora",;
												"CM Atraso" SIZE 325,162 ON DBLCLICK (HistBaixa(aVetor[oListParc:nAt,13],aVetor[oListParc:nAt,14],aVetor[oListParc:nAt,1])) OF oDlg PIXEL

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

	@188,265 BUTTON "Historico de Baixas" SIZE 65,12 OF oDlg Pixel ACTION HistBaixa(aVetor[oListParc:nAt,13],aVetor[oListParc:nAt,14],aVetor[oListParc:nAt,1]) when lVisual

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(.T.,oDlg:End(),nOpca :=0)},{||oDlg:End()}) CENTER
Else
	Alert("Nao foram localizadas as parcelas do contrato no Financeiro. Verifique.")
Endif

RestArea(aArea)
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MostraCompSldºAutor  ³Microsiga        º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Tela de Correcao.                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MostraCompSld()
Local aArea := GetArea(), oDlg, aVetor := {}, oListCorr, nOpca  := 0, _cStatus := space(15)
Local _nResiduo := 0, _i := 0, _nSaldo := 0

If Len(aSLDADITIVO) > 0
	aVetor := aSLDADITIVO
	
	DEFINE MSDIALOG oDlg TITLE "Composicao do Saldo do Aditivo do Contrato No. "+LEB->LEB_CONTRA From 10,10 To 37,90 OF oMainWnd

	@ 013,005 LISTBOX oListCorr FIELDS HEADER 	"Parcela",;    
												"Vlr Parcela",;
												"CM Principal (+)",;
												"CM Fixo Principal (+)",;
												"Price (-)",;           
												"CM Price (-)",;
												"CM Fixo Price (-)",;
												"Juros Aprop. (+)",;
												"Mora (+)",;
												"Multa (+)",;
												"CM Atraso (+)",;
												"Vlr Pres Parc (=)",;
												"Sld p/Aditivo (=+)",;
												"" SIZE 308,160 OF oDlg PIXEL
	oListCorr:SetArray(aVetor)

	oListCorr:bLine := {|| {	Transform(	aVetor[oListCorr:nAt,01],"@!"),;
								Transform(	aVetor[oListCorr:nAt,02],"@e 9,999,999.99"),;
								Transform(	aVetor[oListCorr:nAt,03],"@e 9,999,999.99"),;
								Transform(	aVetor[oListCorr:nAt,04],"@e 9,999,999.99"),;
								Transform(	aVetor[oListCorr:nAt,05],"@e 9,999,999.99"),;
								Transform(	aVetor[oListCorr:nAt,06],"@e 9,999,999.99"),;
								Transform(	aVetor[oListCorr:nAt,07],"@e 9,999,999.99"),;
								Transform(	aVetor[oListCorr:nAt,08],"@e 9,999,999.99"),;
								Transform(	aVetor[oListCorr:nAt,09],"@e 9,999,999.99"),;								
								Transform(	aVetor[oListCorr:nAt,10],"@e 9,999,999.99"),;								
								Transform(	aVetor[oListCorr:nAt,11],"@e 9,999,999.99"),;																
								Transform(	aVetor[oListCorr:nAt,12],"@e 9,999,999.99"),;
								Transform(	aVetor[oListCorr:nAt,13],"@e 9,999,999.99"),;
								""}}
	
	For _i := 1 to Len(aVetor)
		 _nSaldo += aVetor[_i,12]
	Next


	// Busca Residuo para compor o saldo do contrato
	LF8->(DbSetOrder(1))
  	If LF8->(DbSeek(xFilial("LF8")+LEB->LEB_PROPOS))
    	While LF8->LF8_FILIAL == xFilial("LF8") .and. LEB->LEB_PROPOS == LF8->LF8_PROPOS .and. !LF8->(Eof())
			_nResiduo += LF8->LF8_RESTOT
			LF8->(DbSkip())
    	End
	Endif                                                                                                     

	_nSaldo += _nResiduo
	
	@182,005 to 200,105 of oDlg pixel
	@189,008 Say "Valor do Residuo:   "+Transform(_nResiduo,"@e 999,999,999,999.99") SIZE 90,20 OF oDlg PIXEL	

	@182,125 to 200,225 of oDlg pixel
	@189,128 Say "Saldo para Aditivo:  "+Transform(_nSaldo,"@e 999,999,999,999.99") SIZE 90,20 OF oDlg PIXEL

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(.T.,oDlg:End(),nOpca :=0)},{||oDlg:End()}) CENTER

Else
	Alert("Saldo igual a zero, nao ha parcelas par compor o saldo do contrato.")
EndIf
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Impressao ºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Chamada de impressão de quitacao.                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function Impressao()

If !Empty(LEB->LEB_CONTRA)
	T_CYINVR01(LEB->LEB_PROPOS)
Else
	Alert("Contrato ainda nao foi gerado, nao e possivel imprimi-lo.")
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CalcIdade ºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verificacao de maioridade.                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CalcIdade(_nDtNasc)
If !Empty(_nDtNasc)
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HistBaixa ºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Mostra o historico de baixas da parcela.                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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
		DEFINE MSDIALOG oDlg TITLE "Baixas da Parcela "+_cParc+" Contrato No. "+LEB->LEB_CONTRA From 15,15 To 28,85 OF oMainWnd
		@ 018,005 LISTBOX oListParc FIELDS HEADER 	"Data",;
													"Valor",;
													"Desconto",;
													"Multa",;
													"Mora" SIZE 267,077 OF oDlg PIXEL
		oListParc:SetArray( aVetor )
		oListParc:bLine := {||	{	aVetor[oListParc:nAt,1],;
						Transform(	aVetor[oListParc:nAt,2],"@e 9,999,999.99"),;
						Transform(	aVetor[oListParc:nAt,3],"@e 9,999,999.99"),;
						Transform(	aVetor[oListParc:nAt,4],"@e 9,999,999.99"),;
						Transform(	aVetor[oListParc:nAt,5],"@e 9,999,999.99")}}

		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(.T.,oDlg:End(),nOpca :=0)},{||oDlg:End()}) CENTER
	Endif
Else
	Alert("Baixas nao localizadas no arquivo de movimentacao")
Endif

RestArea(aArea)
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MarcaDelDbºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marca os registros do contrato como deletado. Marca tb os   º±±
±±º          ³titulos em aberto no SE1 e LF7.                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MarcaDelDb(_cContrato,_cPrefixo)
Local _cComando := "", aArea := GetArea(), _nContador := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavel que desbilita a validascao de exclusao do titulo.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lVldReneg := .F.

SE1->(DbSetOrder(1))
SE1->(DbSeek(xFilial("SE1")+_cPrefixo+_cContrato))
While !SE1->(Eof()) .And. SE1->E1_FILIAL == xFilial("SE1") .and. SE1->E1_PREFIXO == _cPrefixo .and.;
      SE1->E1_NUM == _cContrato
	_nContador := _nContador + 1
	SE1->(DbSkip())
End      
      
ProcRegua(_nContador+4)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³LF7/SE1 - Parcelas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SE1->(DbSetOrder(1))
SE1->(DbSeek(xFilial("SE1")+_cPrefixo+_cContrato))
While !SE1->(Eof()) .And. SE1->E1_FILIAL == xFilial("SE1") .and. SE1->E1_PREFIXO == _cPrefixo .and. SE1->E1_NUM == _cContrato

    IncProc("Prefixo: "+SE1->E1_PREFIXO+"    Numero: "+SE1->E1_NUM+"    Parcela "+SE1->E1_PARCELA)            
         
  	If SE1->E1_VALOR == SE1->E1_SALDO	// TITULO EM ABERTO
	   		
   		LF7->(DbSetOrder(2))      
   		If LF7->(DbSeek(xFilial("LF7")+_cPrefixo+cProposta+SE1->E1_PARCELA))    
	 	  	RecLock("LF7",.F.)
  	   		LF7->LF7_STATUS := "R"
  	   		LF7->LF7_VALOR  := 0
  	   		LF7->LF7_VLRENE := SE1->E1_SALDO
  	   		LF7->(MsUnlock())
   		Endif
	   	
		RecLock("SE1",.F.) 
		SE1->E1_CYROTQ	:=	"S"
		SE1->E1_ACRESC	+= (SE1->E1_CYCMP+SE1->E1_CYCMJ)
		SE1->E1_SDACRES	:= SE1->E1_ACRESC
		SE1->(MsunLock())
					
		lMsErroAuto = .F.
	   	
	   	aVetor := {		{"E1_PREFIXO"		,SE1->E1_PREFIXO   	,Nil},;
  						{"E1_NUM"		 	,SE1->E1_NUM       	,Nil},;
						{"E1_PARCELA"	 	,SE1->E1_PARCELA   ,Nil},;
						{"E1_TIPO"	    	,SE1->E1_TIPO      	,Nil},;
						{"AUTMOTBX"	    	,"DEV"             	,Nil},;
						{"AUTDTBAIXA"	 	,dDataBase         	,Nil},;
						{"AUTDTCREDITO" 	,dDataBase         	,Nil},;
						{"AUTHIST"	    	,'Baixa Total por Renegociacao-Aditivo',Nil},;
						{"AUTBANCO"			,""       			,Nil},;
						{"AUTAGENCIA"		,""       			,Nil},;
						{"AUTCONTA"			,""					,Nil},;
  						{"AUTVALREC"	 	,SE1->E1_SALDO + SE1->E1_SDACRES - SE1->E1_SDDECRE ,Nil}}

 	  	MSExecAuto({|x,y| Fina070(x,y)},aVetor,3)
 	  	
		If lMsErroAuto
			Alert("Erro ao Baixar parcela no Contas a Receber! (Pref/Num/Parc: " + SE1->E1_PREFIXO + "/" + SE1->E1_NUM + "/" + SE1->E1_PARCELA + ")")
			MostraErro()
	   	EndIf		
		
	ElseIf SE1->E1_SALDO <> 0			// TITULO COM BAIXA PARCIAL

   		LF7->(DbSetOrder(2))      
   		If LF7->(DbSeek(xFilial("LF7")+_cPrefixo+cProposta+SE1->E1_PARCELA))    
   	 	  	RecLock("LF7",.F.)
   	  	 	LF7->LF7_STATUS 	:= "FR"
  	   		LF7->LF7_VALOR 		:= LF7->LF7_VALOR - SE1->E1_SALDO
  	   		LF7->LF7_VLRENE    	:= SE1->E1_SALDO
   	   		LF7->(MsUnlock())
   		Endif
	   	                  
		RecLock("SE1",.F.)
		SE1->E1_CYROTQ	:=	"S"
		SE1->E1_ACRESC	+= (SE1->E1_CYCMP+SE1->E1_CYCMJ)
		SE1->E1_SDACRES	:= SE1->E1_ACRESC
		SE1->(MsunLock())
	
		lMsErroAuto = .F.	   	
	   	
	   	aVetor := {		{"E1_PREFIXO"		,SE1->E1_PREFIXO   	,Nil},;
  						{"E1_NUM"		 	,SE1->E1_NUM       	,Nil},;
						{"E1_PARCELA"	 	,SE1->E1_PARCELA   ,Nil},;
						{"E1_TIPO"	    	,SE1->E1_TIPO      	,Nil},;
						{"AUTMOTBX"	    	,"DEV"             	,Nil},;
						{"AUTDTBAIXA"	 	,dDataBase         	,Nil},;
						{"AUTDTCREDITO" 	,dDataBase         	,Nil},;
						{"AUTHIST"	    	,'Baixa Parcial por Renegociacao-Aditivo',Nil},;
						{"AUTBANCO"			,""       			,Nil},;
						{"AUTAGENCIA"		,""       			,Nil},;
						{"AUTCONTA"			,""					,Nil},;
  					  	{"AUTDESCONT"		,SE1->E1_SDACRES	,Nil},;
						{"AUTACRESC"		,SE1->E1_SDACRES	,Nil},;  						
  						{"AUTVALREC"	 	,SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE ,Nil}}

 	  	MSExecAuto({|x,y| fina070(x,y)},aVetor,3)

		If lMsErroAuto = .T.
			Alert("Erro ao Baixar parcela no Contas a Receber! (Pref/Num/Parc: " + SE1->E1_PREFIXO + "/" + SE1->E1_NUM + "/" + SE1->E1_PARCELA + ")")
			MostraErro()
	   	EndIf
	EndIf
   	SE1->(DbSkip())
End            

IncProc("Atualizando Solidarios...")        
// LEA - Solidarios
LEA->(DbSetOrder(1))
Do While LEA->(DbSeek(xFilial()+cProposta))
	RecLock("LEA",.F.)
	LEA->(DbDelete())
	MsUnLock()
EndDo

IncProc("Atualizando Contrato...")        
// LEB - Contrato
LEB->(DbSetOrder(1))
Do While LEB->(DbSeek(xFilial()+cProposta))
	RecLock("LEB",.F.)
	LEB->(DbDelete())
	MsUnLock()
EndDo

IncProc("Atualizando Imoveis...")        
// LEC - Itens de Contrato - Imovel
LEC->(DbSetOrder(1))
Do While LEC->(DbSeek(xFilial()+cProposta))
	RecLock("LEC",.F.)
	LEC->(DbDelete())
	MsUnLock()
EndDo
		
IncProc("Atualizando Cond.Pagto...")        
// LF8 - Contrato - Cond. de pagamento 
LF8->(DbSetOrder(1))
Do While LF8->(DbSeek(xFilial()+cProposta))
	RecLock("LF8",.F.)
	LF8->(DbDelete())
	MsUnLock()
EndDo

_lReneg := .T.
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GeraFin   ºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Geracao do financeiro.                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeraFin(_nUltParc, _cGrpPart,cNatReneg)
Local _nContador := 0                       

   	LF7->(DbSetOrder(1))
   	If LF7->(Dbseek(xFilial("LF7")+LEB->LEB_PROPOS))
      	While LF7->LF7_FILIAL == xFilial("LF7") .and. LEB->LEB_PROPOS == LF7->LF7_PROPOS .and. !LF7->(Eof())   
         	If Val(LF7->LF7_PARCEL) > _nUltParc
		 		_nContador := _nContador + 1         
         	Endif   
         	LF7->(DbSkip())
      	End
   	Endif             
   
	ProcRegua(_nContador)        

   	LF7->(DbSetOrder(1))
   	If LF7->(Dbseek(xFilial("LF7")+LEB->LEB_PROPOS))
     	 
    	While LF7->LF7_FILIAL == xFilial("LF7") .and. LEB->LEB_PROPOS == LF7->LF7_PROPOS .and. !LF7->(Eof())   
         	
     		If Val(LF7->LF7_PARCEL) > _nUltParc  
			
			    IncProc("Proposta: "+LEB->LEB_PROPOS+"    Contrato: "+LEB->LEB_CONTRA+"    Parcela "+LF7->LF7_PARCEL)        
         	
         		DbSelectArea("LF8")				
				LF8->(DbSetOrder(2))
				LF8->(DbSeek(xFilial("LF8")+LEB->LEB_PROPOS+SUBSTR(LF7->LF7_CNDPAG,3,2)))
         
            	GravaSE1(_cGrpPart,cNatReneg)
            
         	Endif   
         	
         	LF7->(DbSkip())
    	End
   	
   	Endif
   	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GravaSE1  ºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inclui os titulos no SE1.                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaSE1(_cGrpPart,cNatReneg)
Local aArea      := GetArea()
Local aTitulo    := {}
Local _cE1_TIPO  := Iif(Empty(LF7->LF7_TIPO),"CH",LF7->LF7_TIPO)

// VERIFICA SE EXISTE O TIPO DE TITULO
SX5->(DbSetOrder(1))	
if !SX5->(DbSeek(xfilial("SX5")+"05"+_cE1_TIPO))
	_cX5_DESCRI := "A DEFINIR"
	SX5->(DbSetOrder(1))	
	if SX5->(DbSeek(xfilial("SX5")+"24"+_cE1_TIPO))
          _cX5_DESCRI := SX5->X5_DESCRI
	EndIf
	
    Reclock("SX5",.T.)
    SX5->X5_FILIAL := xfilial("SX5")
	SX5->X5_TABELA := "05"
	SX5->X5_CHAVE  := _cE1_TIPO
	SX5->X5_DESCRI := _cX5_DESCRI
	SX5->(MsUnlock())
EndIf

lMsErroAuto := .F.

// CAMPOS FIXOS PARA TODOS OS TITULOS
Aadd(aTitulo,{"E1_FILIAL" 		,xFilial("SE1")			,Nil})
Aadd(aTitulo,{"E1_PREFIXO"		,LF7->LF7_PREFIX 		,Nil})
Aadd(aTitulo,{"E1_NUM"    		,LEB->LEB_CONTRA		,Nil})
Aadd(aTitulo,{"E1_PARCELA"		,LF7->LF7_PARCEL		,Nil})
Aadd(aTitulo,{"E1_TIPO"   		,_cE1_TIPO				,Nil})
Aadd(aTitulo,{"E1_NATUREZ"		,cNatReneg				,Nil})
Aadd(aTitulo,{"E1_CLIENTE"		,LEB->LEB_TITULA		,Nil})
Aadd(aTitulo,{"E1_LOJA"   		,LEB->LEB_LOJA			,Nil})
Aadd(aTitulo,{"E1_EMISSAO"		,LEB->LEB_DTVEND		,Nil})
Aadd(aTitulo,{"E1_VENCTO" 		,LF7->LF7_VENCTO		,Nil})
Aadd(aTitulo,{"E1_VALOR"  		,LF7->LF7_VALOR			,Nil})      
Aadd(aTitulo,{"E1_HIST"   		,"Renegociacao"			,Nil})      
Aadd(aTitulo,{"E1_VEND1"  		,LEB->LEB_VEND			,Nil})      
Aadd(aTitulo,{"E1_PORCJUR"		,(LEB->LEB_JUROS/30)	,Nil})      
Aadd(aTitulo,{"E1_CYPART" 		,_cGrpPart        		,Nil})      
Aadd(aTitulo,{"E1_CYTIPO"  		,SUBSTR(LF7->LF7_CNDPAG,3,2),Nil})      
Aadd(aTitulo,{"E1_CYCCRES" 		,LF8->LF8_RESIDU		,Nil})       
Aadd(aTitulo,{"E1_CYPRICE" 		,LF7->LF7_PRICE  		,Nil})       

// Inclusao dos titulos no SE1
MsExecAuto({|x,y|FINA040(x,y)},aTitulo,3)  
SE1->(MsUnlock())

If lMsErroAuto = .T.
	Alert("Problema ao gerar titulo no financeiro. Titulo: " + alltrim(LEB->LEB_CONTRA) + " Parcela: " + alltrim(LF7->LF7_PARCEL))
	MostraErro()
EndIf

RestArea(aArea)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Cessao    ºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza CESSAO.                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Cessao()

Local _i
Local aArea := GetArea()
Local aAreaSX3  := {}
Local _cPrefixo := space(3)
Local _cNome	:= space(20)
Local aStruLF7  := LF7->(dbStruct())
Local aStruSE1  := {}
Local aDadosLF7 := {}
Local cNewParc  := ""
Local nI        := 0
Local nX        := 0
Local aTitBX    := {}
Local aTitInc   := {}
Local aTitulo   := {}
Local aParcs    := {}
Local aRet      := {}
Local nDecMul  	:= TamSX3("E1_MULTA")[2]
Local nDecJur   := TamSX3("E1_JUROS")[2]
Local oProcess  

Private lVldReneg := .F.

// Atualiza LEB - Contrato
If LEB->(DbSeek(xFilial("LEB")+cProposta))
	Reclock("LEB",.F.)
	LEB->LEB_TITULA := cCliente
	LEB->LEB_LOJA    := cLojaCli
	LEB->(MsUnlock())
EndIf

// Remove LEA - Solidarios
Do While LEA->(DbSeek(xFilial("LEA")+cProposta))
	RecLock("LEA",.F.)
	LEA->(DbDelete())
	LEA->(MsUnlock())
EndDo

// Determina a qual o numero da ultima parcela
_cComando := "SELECT MAX(LF7_PARCEL) AS PARCELA "
_cComando += "FROM "+RetSQLName("LF7")+" LF7 "	   
_cComando += "WHERE LF7_FILIAL = '"+xFilial("LF7")+"' AND "
_cComando += "LF7_PROPOS = '"+cProposta+"' AND "	
_cComando += "D_E_L_E_T_ = ' '"	               		
_cComando := ChangeQuery(_cComando)

dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cComando), "LF7TMP", .F., .T.)	
cNewParc := LF7TMP->PARCELA 
dbCloseArea()                                                                               

// Seleciona todas as parcelas que nao foram "baixadas"
_cComando := "SELECT R_E_C_N_O_ AS NREC FROM "+RetSQLName("LF7")+" LF7 "	
_cComando += "WHERE LF7_FILIAL = '"+xFilial("LF7")+"' AND "
_cComando += "LF7_PROPOS = '"+cProposta+"' AND "	
_cComando += "LF7_STATUS = 'A' AND "
_cComando += "D_E_L_E_T_ = ' '"	               
_cComando += "ORDER BY "+SqlOrder(LF7->(IndexKey(1)))	
_cComando := ChangeQuery(_cComando)

dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cComando), "LF7TMP", .F., .T.)	
dbGoTop()
             
// Grava parcela antiga com status "R" - Totalmente Renegociado e armazena dados para 
// que sejam geradas as novas parcelas.
dbSelectArea("LF7")
While !LF7TMP->(Eof())
	dbGoTo(LF7TMP->NREC)
	_cPrefixo := Iif(Empty(_cPrefixo),LF7->LF7_PREFIX,_cPrefixo)		

	AAdd(aDadosLF7, Array(Len(aStruLF7)) )
	For nI := 1 To Len(aStruLF7)
		If AllTrim(aStruLF7[nI][1]) == "LF7_PARCEL"
			aDadosLF7[Len(aDadosLF7)][nI] := Soma1(cNewParc,TamSX3("LF7_PARCEL")[1])
			cNewParc := aDadosLF7[Len(aDadosLF7)][nI]
			AAdd(aParcs,{FieldGet(nI), aDadosLF7[Len(aDadosLF7)][nI]})
		Else
			aDadosLF7[Len(aDadosLF7)][nI] := FieldGet(nI)
		EndIf
	Next nI		

	RecLock("LF7",.F.)
	LF7_STATUS := "R"
	LF7_VLRENE := LF7_VALOR
	LF7_VALOR  := 0
	MsUnLock()		

	LF7TMP->(dbSkip())
End
dbSelectArea("LF7TMP")
dbCloseArea()

// Realiza a gravacao das novas parcelas
For nI := 1 To Len(aDadosLF7)
	RecLock("LF7",.T.)
	For nX := 1 To Len(aDadosLF7[nI])
		FieldPut(nX, aDadosLF7[nI][nX])
	Next nX
	MsUnLock()
Next nI

_cNome := AllTrim(Posicione("SA1",1,xFilial("SA1")+cCliente+cLojaCli,"A1_NREDUZ"))

cCpoSE1 := "E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_NATUREZ, E1_CLIENTE, E1_LOJA, "
cCpoSE1 += "E1_EMISSAO, E1_VENCTO, E1_VALOR, E1_VEND1, E1_PORCJUR, E1_CYPART, E1_CYTIPO, E1_ACRESC, "
cCpoSE1 += "E1_CYCCRES, E1_CYPRICE, E1_SDACRES, E1_SALDO, E1_CYDTCOR, E1_CYCMJ, E1_CYCMP, E1_VLCRUZ, "
cCpoSE1 += "E1_VENCREA, R_E_C_N_O_ AS NREC"
	
dbSelectArea("SX3")
aAreaSX3 := GetArea()
dbSetOrder(1)
dbSeek("SE1")
While !Eof() .And. X3_ARQUIVO == "SE1"
	If AllTrim(X3_CAMPO)$cCpoSE1
		AAdd(aStruSE1, {AllTrim(X3_CAMPO), X3_TIPO, X3_TAMANHO, X3_DECIMAL})
	EndIf
	dbSkip()
End
RestArea(aAreaSX3)

// Pesquisa todos os titulos em aberto no SE1
_cComando := "SELECT "+cCpoSE1
_cComando += " FROM "+RetSQLName("SE1")+" SE1 "	
_cComando += " WHERE E1_FILIAL = '"+xFilial("SE1")+"'"
_cComando += " AND E1_PREFIXO = '"+_cPrefixo+"'"
_cComando += " AND E1_NUM = '"+cContrato+"'"
_cComando += " AND E1_VALOR = E1_SALDO"
_cComando += " AND D_E_L_E_T_ = ' '"
_cComando := ChangeQuery(_cComando)

dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cComando), "SE1TMP", .F., .T.)	

For nI := 1 To Len(aStruSE1)
	If aStruSE1[nI][02] <> "C"
		TCSetField("SE1TMP", aStruSE1[nI][1], aStruSE1[nI][2], aStruSE1[nI][3], aStruSE1[nI][4])
 	EndIf
Next nI

dbGoTop()
While !Eof()                    
	// Posiciona no registro original no arquivo SE1...          
	SE1->(dbGoto(SE1TMP->NREC))                       
	
	// Prepara titulos antigos para baixa
	AAdd(aTitulo,{"E1_PREFIXO"	,SE1TMP->E1_PREFIXO   	,Nil})
  	AAdd(aTitulo,{"E1_NUM"	   	,SE1TMP->E1_NUM       	,Nil})
	AAdd(aTitulo,{"E1_PARCELA" 	,SE1TMP->E1_PARCELA   	,Nil})
	AAdd(aTitulo,{"E1_TIPO"	   	,SE1TMP->E1_TIPO      	,Nil})
	AAdd(aTitulo,{"AUTMOTBX"   	,"DEV"             		,Nil})   
	AAdd(aTitulo,{"AUTDTBAIXA"	,dDataBase     			,Nil})
	AAdd(aTitulo,{"AUTDTCREDITO",dDataBase     			,Nil})
	AAdd(aTitulo,{"AUTHIST"	    ,'Bx.Tot. por Reneg.-Cessao',Nil})
	AAdd(aTitulo,{"AUTBANCO"	,""       				,Nil})
	AAdd(aTitulo,{"AUTAGENCIA"	,""       				,Nil})
	AAdd(aTitulo,{"AUTCONTA"	,""						,Nil})                             
	AAdd(aTitulo,{"AUTACRESC"	,SE1TMP->E1_SDACRES		,Nil})                             	
  	AAdd(aTitulo,{"AUTVALREC"	,SE1TMP->E1_SALDO		,Nil})
 
  	AAdd(aTitBX,aClone(aTitulo))
  	aTitulo := {}
                                         
	// Prepara os titulos que serao gravados para o novo contratante
	Aadd(aTitulo,{"E1_FILIAL" 		,SE1TMP->E1_FILIAL		,Nil})
	Aadd(aTitulo,{"E1_PREFIXO"		,SE1TMP->E1_PREFIXO		,Nil})
	Aadd(aTitulo,{"E1_NUM"    		,SE1TMP->E1_NUM		    ,Nil})
	
	nI := aScan(aParcs,{|x| Trim(x[1]) == Trim(SE1TMP->E1_PARCELA)} )
	Aadd(aTitulo,{"E1_PARCELA"		,aParcs[nI][2]			,Nil})
	
	Aadd(aTitulo,{"E1_TIPO"   		,SE1TMP->E1_TIPO		,Nil})
	Aadd(aTitulo,{"E1_NATUREZ"		,SE1TMP->E1_NATUREZ		,Nil})
	Aadd(aTitulo,{"E1_CLIENTE"		,cCliente	  	        ,Nil})
	Aadd(aTitulo,{"E1_LOJA"   		,cLojaCli 			    ,Nil})
	Aadd(aTitulo,{"E1_NOMCLI"  		,_cNome 			    ,Nil})
	Aadd(aTitulo,{"E1_EMISSAO"		,SE1TMP->E1_EMISSAO		,Nil})
	Aadd(aTitulo,{"E1_VENCTO" 		,SE1TMP->E1_VENCTO		,Nil})
	Aadd(aTitulo,{"E1_VALOR"  		,SE1TMP->E1_VALOR		,Nil})      
	Aadd(aTitulo,{"E1_HIST"   		,"Renegociacao"			,Nil})      
	Aadd(aTitulo,{"E1_VEND1"  		,SE1TMP->E1_VEND1		,Nil})      
	Aadd(aTitulo,{"E1_SALDO"  		,SE1TMP->E1_SALDO		,Nil})      
	Aadd(aTitulo,{"E1_VLCRUZ"  		,SE1TMP->E1_VLCRUZ		,Nil})      
	Aadd(aTitulo,{"E1_PORCJUR"		,SE1TMP->E1_PORCJUR		,Nil})      
	Aadd(aTitulo,{"E1_ACRESC"		,SE1TMP->E1_ACRESC		,Nil})      
	Aadd(aTitulo,{"E1_SDACRES"		,SE1TMP->E1_SDACRES		,Nil})      
	Aadd(aTitulo,{"E1_CYPART" 		,SE1TMP->E1_CYPART    	,Nil})      
	Aadd(aTitulo,{"E1_CYTIPO"  		,SE1TMP->E1_CYTIPO		,Nil})      
	Aadd(aTitulo,{"E1_CYCCRES" 		,SE1TMP->E1_CYCCRES		,Nil})       
	Aadd(aTitulo,{"E1_CYPRICE" 		,SE1TMP->E1_CYPRICE  	,Nil})       
	Aadd(aTitulo,{"E1_CYDTCOR" 		,SE1TMP->E1_CYDTCOR 	,Nil})       
	Aadd(aTitulo,{"E1_CYCMJ" 		,SE1TMP->E1_CYCMJ	 	,Nil})       	
	Aadd(aTitulo,{"E1_CYCMP" 		,SE1TMP->E1_CYCMP	 	,Nil})       		
	AAdd(aTitInc,aClone(aTitulo))
  	aTitulo := {}
  		
  	dbSkip()
End 
dbCloseArea()

// Executa funcao que realiza a baixa do titulo antigo e gera novo titulo...
oProcess:=	MsNewProcess():New({|lEnd| GrvFinCessao(aTitBX, aTitInc, oProcess) })
oProcess:Activate()

// Insere LEA - Solidario
For _i := 1 to Len(aSolid)
	If !Empty(aSolid[_i,4])
		RecLock("LEA",.T.)
		LEA->LEA_FILIAL  := xFilial("LEA")
		LEA->LEA_PROPOS := cProposta
		LEA->LEA_CODSOL := aSolid[_i,4]
		LEA->LEA_LJSOLI  := aSolid[_i,5]
		LEA->LEA_GRAU    := aSolid[_i,3]
		LEA->LEA_CONJU   := aSolid[_i,6]
		LEA->LEA_LJCONJ := aSolid[_i,7]
		LEA->LEA_CIVIL   := aSolid[_i,8]
		LEA->(Msunlock())
	Endif
Next  

RestArea(aArea)
            
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MostraStatusºAutor  ³Microsiga         º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Tela de Status. (Legenda)                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MostraStatus()
Local aArea := GetArea(), oDlg
              
DEFINE MSDIALOG oDlg TITLE "Status das Parcelas" From 05,10 To 20,80 OF oMainWnd

@020,08 Say "[A  ] ABERTO 			- TITULO NAO PAGO."  						SIZE 280,20 OF oDlg PIXEL
@035,08 Say "[F  ] FECHADO			- TITULO COM PAGAMENTO TOTAL OU PARCIAL." 	SIZE 280,20 OF oDlg PIXEL
@050,08 Say "[FR] FECHADO/RENEGOCIADO	- TITULO ESTAVA PARCIALMENTE PAGO E O SALDO RENEGOCIADO." SIZE 280,20 OF oDlg PIXEL
@065,08 Say "[R  ] RENEGOCIADO		- TITULO TOTALMENTE RENEGOCIADO." 			SIZE 280,20 OF oDlg PIXEL
@080,08 Say "[FD] FECHADO/DISTRATADO 	- TITULO ESTAVA PARCIALMENTE PAGO E O SALDO DISTRATADO." SIZE 280,20 OF oDlg PIXEL
@095,08 Say "[D  ] DISTRATADO 		- TITULO TOTALMENTE DISTRATADO." 			SIZE 280,20 OF oDlg PIXEL
		
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(.T.,oDlg:End(),nOpca :=0)},{||oDlg:End()}) CENTER

RestArea(aArea)       

Return NIL                                                                             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³E5ValPag  ºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valor Pago.                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function E5ValPag(_cPref,_cNum,_cParc)
Local aArea     := GetArea()
Local _nValPag  := 0
Local nValPrinc := 0


SE5->(DbSetOrder(7))
If SE5->(DbSeek(xFilial("SE5")+_cPref+_cNum+_cParc))
	While SE5->E5_PREFIXO == _cPref .and.;
		SE5->E5_NUMERO == _cNum .and.;
		SE5->E5_PARCELA == _cParc .and. !SE5->(Eof())
		
		If SE5->E5_RECPAG == "R" .and. SE5->E5_TIPODOC == "VL"  .And. Empty(SE5->E5_CYESTOR)
			_nValPag  += SE5->E5_VALOR
			nValPrinc += SE5->E5_CYPRINC
		Endif
		
		SE5->(DbSkip())
	End
EndIf                                       

RestArea(aArea)                                   

Return {_nValPag,nValPrinc}
          
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A05LINOK  ºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³FUNCOES DO MSGETDADOS DOS ITENS DO CONTRATO.                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function A05LINOK()
Local _i, _lRet := .T.
 
nPosVlrM2   := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VLRM2"})
nPosVlM2Ori := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VLM2OR"})

if aCols[oGet:oBrowse:nrowpos,nPosVlM2Ori] > aCols[oGet:oBrowse:nrowpos,nPosVlrM2]
	Alert("Valor do M2 do Lote: " + aCols[oGet:oBrowse:nrowpos,1] + " inferior ao Permitido. Valor minimo de R$ " + alltrim(Transform(aCols[oGet:oBrowse:nrowpos,nPosVlM2Ori],"@e 9,999,999.99")))
	_lRet := .F.
EndIf
		
T_SomaTotal()

Return _lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A05TUDOOK ºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³FUNCOES DO MSGETDADOS DOS ITENS DO CONTRATO.                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function A05TUDOOK()
Local _i, _lRet := .T.
For _i := 1 to Len(aCols)
	If aCols[_i,Len(aHeader)+1] == .F.  // Linha ativa
		_lRet := T_VldImovel(aCols[_i,1])
	Endif
Next

For _i := 1 to Len(aCols)		
	If aCols[_i,Len(aHeader)+1] == .F.  // Linha ativa
		nPosVlrM2   := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VLRM2"})
		nPosVlM2Ori := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VLM2OR"})

   		if aCols[_i,nPosVlM2Ori] > aCols[_i,nPosVlrM2]
			Alert("Valor do M2 do Lote: " + aCols[_i,1] + " inferior ao Permitido. Valor minimo de R$ " + alltrim(Transform(aCols[_i,nPosVlM2Ori],"@e 9,999,999.99")))
			_lRet := .F.
		EndIf
	Endif
Next
		
T_SomaTotal()

Return _lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A05DELOK  ºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³FUNCOES DO MSGETDADOS DOS ITENS DO CONTRATO.                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function A05DELOK()
T_SomaTotal()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FIELDOK   ºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³FUNCOES DO MSGETDADOS DOS ITENS DO CONTRATO.                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function FIELDOK()
Local _i, _lRet := .T., nPosValor := 0, nPosVlrM2 := 0, nPosVlM2Ori := 0

nPosVlrM2   := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VLRM2"})
nPosValor   := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VALOR"})
nPosVlM2Ori := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VLM2OR"})

_aANTVALOR := {}

For _i := 1 to Len(aCols)
	If aCols[_i,Len(aHeader)+1] == .F.  // Linha ativa
		AAdd(_aANTVALOR,{aCols[_i,nPosVlrM2],aCols[_i,nPosValor]})
	Endif
Next

Return _lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SomaTotal ºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Soma a coluna total do Acols e atualiza a var. _nTotal      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function SomaTotal()
Local _i, _lRet := .T., nPosArea := 0, nPosValor := 0, nPosVlrM2 := 0, nPosVlM2Ori := 0

nPosArea  	:= aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_AREA"})
nPosVlrM2  	:= aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VLRM2"})
nPosValor  	:= aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VALOR"})
nPosVlM2Ori := aScan(aHeaderGeral,{|x| Upper(Alltrim(x[2])) == "LEC_VLM2OR"})
                                                        
For _i := 1 to Len(aCols)
	If Len(Alltrim(aCols[_i,1])) > 1
		If aCols[_i,Len(aHeader)+1] == .F.  // Linha ativa
			If _aANTVALOR[_i,1] > 0 .AND. _aANTVALOR[_i,1] <> aCols[_i,nPosVlrM2]
				aCols[_i,nPosValor] := aCols[_i,nPosArea] * aCols[_i,nPosVlrM2] 	
			ElseIf _aANTVALOR[_i,2] > 0 .AND. _aANTVALOR[_i,2] <> aCols[_i,nPosValor]
   				aCols[_i,nPosVlrM2] := aCols[_i,nPosValor] / aCols[_i,nPosArea]  	
			EndIf
		EndIf
	EndIf
Next

_nTotal := 0
For _i := 1 to Len(aCols)
	If Len(Alltrim(aCols[_i,1])) > 1
		If aCols[_i,Len(aHeader)+1] == .F.  // Linha ativa
			_nTotal += aCols[_i,5]
		Endif
	EndIf
Next
oTotal:Refresh()
oGet:Refresh()

Return _lRet

                 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldImovel ºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida Imoveis.                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function VldImovel(cChave)
Local _i, _lRet := .T.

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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SaldoContrºAutor  ³Microsiga           º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³SALDO DO CONTRATO                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function SaldoContr(_cPrefixo,_cContrato,_cProposta,_lTiraPrice,_lConsideraCM)
Local aArea := GetArea(), _nSaldo := 0, aRetorno 	:= {},	_nMora	:= 0
Local _nMulta := 0, _nCMAtraso	:= 0
Local _n05Saldo   := 0, _n05Principal := 0
Local _n05Price   := 0, _n05Mora      := 0, _n05Multa := 0, _n05CmAtraso := 0
Local _n05Parcela := space(3), _n05Total := 0 , _nJurApro := 0
Private nMulta, nJuros

aSLDADITIVO	:= {}
			
SE1->(DbSetOrder(1))
If SE1->(DbSeek(xFilial("SE1")+_cPrefixo+_cContrato))
	While !SE1->(Eof()) .and. SE1->E1_NUM == _cContrato .and. SE1->E1_PREFIXO == _cPrefixo
	    If SE1->E1_SALDO > 0                          
	
			_n05Saldo 		:= 0
			_n05Principal 	:= 0
			_n05CMP   		:= 0
			_n05CMFP     	:= 0
			_n05CMJ   		:= 0
			_n05CMFJ     	:= 0
			_n05Price 		:= 0
			_n05Mora      	:= 0
			_n05Multa 		:= 0
			_n05CmAtraso 	:= 0
			_n05Total 		:= 0
			_nJurApro       := 0
	        _n05Parcela 	:= SE1->E1_PARCELA	
	
			If _lConsideraCM	// Considera a CM que ainda nao foi para residuo e a CM ja incorporada na Parcela
	   			_nSaldo         += SE1->E1_SALDO + SE1->E1_CYCMP + SE1->E1_CYCMJ + SE1->E1_CYCMFP + SE1->E1_CYCMFJ + SE1->E1_CYJAA
				_n05Total 		+= SE1->E1_SALDO + SE1->E1_CYCMP + SE1->E1_CYCMJ + SE1->E1_CYCMFP + SE1->E1_CYCMFJ + SE1->E1_CYJAA
				_n05Principal 	:= SE1->E1_SALDO
				_nJurApro       := SE1->E1_CYJAA
				_n05CMP   		:= SE1->E1_CYCMP
				_n05CMFP     	:= SE1->E1_CYCMFP
				_n05CMJ   		:= SE1->E1_CYCMJ
				_n05CMFJ     	:= SE1->E1_CYCMFJ
			Else 
				_nSaldo 		+= SE1->E1_SALDO + SE1->E1_CYJAA
				_n05Total 		+= SE1->E1_SALDO + SE1->E1_CYJAA
				_nJurApro       := SE1->E1_CYJAA
				_n05Principal 	:= SE1->E1_SALDO				
			EndIf				// NAO Considera a CM que ainda nao foi para residuo e a CM ja incorporada na Parcela

			// retira o valor da Price do saldo			    
    		If _lTiraPrice  
				if SUBSTR(DTOS(SE1->E1_VENCTO),1,6) > SUBSTR(DTOS(dDataBase),1,6) .AND. SE1->E1_SALDO == SE1->E1_VALOR
		    	   	_nSaldo 	-= SE1->E1_CYPRICE + SE1->E1_CYCMJ + SE1->E1_CYCMFJ
					_n05Total	-= SE1->E1_CYPRICE + SE1->E1_CYCMJ + SE1->E1_CYCMFJ
					_n05Price	:= SE1->E1_CYPRICE
	 			EndIf
		    Endif
			
	        LF8->(DbSetOrder(1))
	        LF8->(DbSeek(xFilial("LF8")+LF7->LF7_PROPOS+Substr(LF7->LF7_CNDPAG,1,2))) 
       	
			// Calculo de Penalidades
			aRetorno := {}       
			nMulta   := 0
			nJuros   := 0       
			
			aRetorno 	:= T_FA070POS()
			
			_nMulta	  	:= aRetorno[1,1]
			_nMora		:= aRetorno[1,2]
			_nCMAtraso	:= aRetorno[1,3]				    	

			_n05Mora      	:= _nMora
			_n05Multa 		:= _nMulta
			_n05CmAtraso 	:= _nCMAtraso
						
			_nSaldo   += (_nMora + _nMulta + _nCMAtraso)
			_n05Total += (_nMora + _nMulta + _nCMAtraso)
			_n05Saldo := _nSaldo
			
			AAdd(aSLDADITIVO,{_n05Parcela,_n05Principal,_n05CMP,_n05CMFP,_n05Price,_n05CMJ,_n05CMFJ,_nJurApro,_n05Mora,_n05Multa,_n05CmAtraso,_n05Total,_n05Saldo})
		Endif
		
		SE1->(DbSkip())
	End	                
	
	// Busca Residuo para compor o saldo do contrato
	LF8->(DbSetOrder(1))
  	If LF8->(DbSeek(xFilial("LF8")+_cProposta))
    	While LF8->LF8_FILIAL == xFilial("LF8") .and. _cProposta == LF8->LF8_PROPOS .and. !LF8->(Eof())
			_nSaldo += LF8->LF8_RESTOT
			LF8->(DbSkip())
    	End
	Endif	
Endif                    

RestArea(aArea)
Return _nSaldo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVA05  ºAutor  ³Julio Cesar         º Data ³  09/21/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a Baixa dos titulos gerados originalmente e na	  º±±
±±º          ³sequencia gera os titulos para o novo proprietario          º±±
±±º          ³                                                            º±±
±±º          ³aTitBX 	=> Array com os titulos que serao 'baixados'      º±±
±±º          ³aTitInc  => Array com os titulos que serao gerados          º±±
±±º          ³oProcess	=> Objeto da barra de progresso da rotina         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrvFinCessao(aTitBX, aTitInc, oProcess)

Local nI      := 0                          
Local nPosNum := 0 
Local nPosPref:= 0
Local nPosParc:= 0
Local aTitulo := {}

oProcess:SetRegua1(Len(aTitBX)+Len(aTitInc))

// Executa a baixa dos titulos antigos
oProcess:SetRegua2(Len(aTitBX))
For nI := 1 To Len(aTitBX)
	lMsErroAuto := .F.
	aTitulo     := aClone(aTitBX[nI])
	
	If (nPosNum == 0) .And. (nPosPref == 0) .And. (nPosParc == 0)
		nPosNum  := aScan(aTitulo,{|x| Trim(x[1]) == "E1_NUM" })
		nPosPref := aScan(aTitulo,{|x| Trim(x[1]) == "E1_PREFIXO" })
		nPosParc := aScan(aTitulo,{|x| Trim(x[1]) == "E1_PARCELA" })
	EndIf
	
	oProcess:IncRegua1("Realizando Cancelamento de Titulo(s)...")
	oProcess:IncRegua2("Pref/Num/Parc: "+aTitulo[nPosPref][2]+"/"+aTitulo[nPosNum][2]+"/"+aTitulo[nPosParc][2])
	
	MSExecAuto({|x,y| FINA040(x,y)},aTitulo,5)
	If lMsErroAuto = .T.
		Alert("Erro ao Cancelar parcela no Contas a Receber! (Pref/Num/Parc: " + aTitulo[nPosPref][2] + "/" + aTitulo[nPosNum][2] + "/" + aTitulo[nPosParc][2] + ")")
		MostraErro()
	EndIf		
Next nI

nPosNum  := 0
nPosPref := 0
nPosParc := 0

// Executa a inclusao dos novos titulos
oProcess:SetRegua2(Len(aTitInc))
For nI := 1 To Len(aTitInc)
	lMsErroAuto := .F.
	aTitulo     := aClone(aTitInc[nI])
	
	If (nPosNum == 0) .And. (nPosPref == 0) .And. (nPosParc == 0)
		nPosNum  := aScan(aTitulo,{|x| Trim(x[1]) == "E1_NUM" })
		nPosPref := aScan(aTitulo,{|x| Trim(x[1]) == "E1_PREFIXO" })
		nPosParc := aScan(aTitulo,{|x| Trim(x[1]) == "E1_PARCELA" })
	EndIf

	MsExecAuto({|x,y| FINA040(x,y)},aTitulo,3)  

	oProcess:IncRegua1("Realizando Geraçao de Titulo(s)...")
	oProcess:IncRegua2("Pref/Num/Parc: "+aTitulo[nPosPref][2]+"/"+aTitulo[nPosNum][2]+"/"+aTitulo[nPosParc][2])
	
	If lMsErroAuto = .T.
		Alert("Problema ao gerar titulo no financeiro. Titulo: " + aTitulo[nPosPref][2] + " Parcela: " + aTitulo[nPosParc][2])
		MostraErro()
	EndIf
Next nI
	
Return Nil