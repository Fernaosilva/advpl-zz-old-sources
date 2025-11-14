#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCYINVA04  บ Autor ณ Mauricio Canalle   บ Data ณ  11/02/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro de consulta de credito. Arquivo LE9               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CIA CITY                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function CYINVA04

ChkTemplate("LOT")

Private cCadastro := "Cadastro de Consulta de Credito"
Private aRotina := { {"Pesquisar","AxPesqui",0,1} ,;
{"Visualizar","T_SCRCRED(1,.F.)",0,2} ,;
{"Incluir","T_SCRCRED(2,.F.)",0,3} ,;
{"Alterar","T_SCRCRED(3,.F.)",0,4} ,;
{"Excluir","T_SCRCRED(4,.F.)",0,5} }

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecTemplate
Private cString := "LE9", _nOpcao, _cCliente, _cLoja := "01", _dDtCons, nopca := 0
Private _cNome := "", _nList, _oCliente, _oNome, oCheque, cCheque, aCheque, oAtraso, cAtraso, aAtraso := {}
Private oGetNomeOrg, cNomeOrg, oUltCons, cUltCons, aUltCons := {}
Private oTitulo, cTitulo, aTitulo, cAcao, aAcao, oAcao := {}

dbSelectArea("LE9")
dbSetOrder(1)
mBrowse( 6,1,22,75,cString )

Return

// Tela de manutencao de credito
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSCRCRED   บAutor  ณMauricio Canalle    บ Data ณ  05/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณtela de manutencao de analise de credito                    บฑฑ
ฑฑบ          ณ _nOpcao - 1 Visual.,2 Inclusao,3 Alteracao,4 Exclusao      บฑฑ
ฑฑบ          ณ _lExterno - .t. chamada por rotina externa                 บฑฑ
ฑฑบ          ณ _cCliExt- Cod. do cliente da rotina externa                บฑฑ
ฑฑบ          ณ _dDtExt- data da rotina externa                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7 - Cia City                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function SCRCRED(_nOpcao,_lExterno,_cCliExt,_dDtExt)
Local oFnt
Private oDlg

If _lExterno // Chamado da tela de venda
	_cCliente := _cCliExt
	_dDtCons  := _dDtExt
Else
	If _nOpcao == 2  // Inclusao
		_cCliente := Space(6)
		_dDtCons  := dDataBase
	Else
		_cCliente := LE9->LE9_CLIENT
		_dDtCons  := LE9->LE9_DTCONS
	Endif
Endif

DEFINE FONT oFnt NAME "Ms Sans Serif"  SIZE 08,20 BOLD

// Definicao da Tela
DEFINE MSDIALOG oDlg TITLE "Anแlise de Cr้dito" From 02,03 To 39,97 OF oMainWnd

// Campos
@ 13,02 to 050,365 of oDlg pixel
@ 52,02 to 268,365 of oDlg pixel

@ 20,06 Say "Cliente" size 30,08 Pixel
@ 20,30 MSGET _oCliente VAR _cCliente SIZE 30,08 OF oDlg PIXEL F3 "SA1" Picture "@!"  ;
Valid ExistCpo("SA1",_cCliente+_cLoja,1) .and. NomeCli() When Iif(_nOpcao == 2,.T.,.F.)
@ 20,80 MSGET _oNome VAR _cNome SIZE 120,08 OF oDlg PIXEL when .f.

@ 35,06 Say "Data Consulta" size 30,08 pixel
@ 35,30 Get _dDtCons SIZE 40,08 pixel When Iif(_nOpcao == 2,.T.,.F.) Valid ExistChav("LE9",_cCliente+"01"+Dtos(_dDtCons),1)

// Incializa os browses
CargaBrowse(_nOpcao)

If _nOpcao == 2 // Inclusao
	@ 25,250 BUTTON "&Nada Consta"  SIZE 60,12 OF oDlg Pixel ACTION T_NadaConsta()
Else
	If Empty(aCheque[1][1]) .And. Empty(aTitulo[1][1]) .And. Empty(aAtraso[1][1]) .And. Empty(aAcao[1][1])
		@ 28,250 Say "NADA CONSTA" FONT oFnt COLOR CLR_HRED size 100,08 pixel
	EndIf
EndIf

@ 57,06 Say "Ultimas Consultas" size 100,08 pixel
@ 66,06 LISTBOX oUltCons VAR cUltCons Fields HEADER "Orgao","Data","Consultante";
SIZE 170,55 ON DBLCLICK (aUltCons:=ManutUltCons(),oUltCons:Refresh()) OF oDlg PIXEL
oUltCons:SetArray(aUltCons)
oUltCons:bLine := { || {aUltCons[oUltCons:nAt,4],aUltCons[oUltCons:nAt,2],aUltCons[oUltCons:nAt,3]} }

@ 57,190 Say "Cheques Devolvidos" size 100,08 pixel
@ 66,190 LISTBOX oCheque VAR cCheque Fields HEADER "Orgao","Ultimo","Quant.";
SIZE 170,55 ON DBLCLICK (aCheque:=ManutChq(),oCheque:Refresh()) OF oDlg PIXEL
oCheque:SetArray(aCheque)
oCheque:bLine := { || {aCheque[oCheque:nAt,4],aCheque[oCheque:nAt,2],aCheque[oCheque:nAt,3]} }

@ 129,06 Say "Tํtulos Protestados" size 100,08 pixel
@ 137,06 LISTBOX oTitulo VAR cTitulo Fields HEADER "Orgao","Qtd.","Valor";
SIZE 170,55 ON DBLCLICK (aTitulo:=ManuTitulo(),oTitulo:Refresh()) OF oDlg PIXEL
oTitulo:SetArray(aTitulo)
oTitulo:bLine := { || {aTitulo[oTitulo:nAt,4],aTitulo[oTitulo:nAt,2],Transform(aTitulo[oTitulo:nAt,3],"@E 999,999,999.99")} }

@ 129,190 Say "Atraso Diแrio" size 100,08 pixel
@ 137,190 LISTBOX oAtraso VAR cAtraso Fields HEADER "Orgao","Faixa","Valor";
SIZE 170,55 ON DBLCLICK (aAtraso:=Atraso(),oAtraso:Refresh()) OF oDlg PIXEL
oAtraso:SetArray(aAtraso)
oAtraso:bLine := { || {aAtraso[oAtraso:nAt,4],aAtraso[oAtraso:nAt,5],Transform(aAtraso[oAtraso:nAt,3],"@E 999,999,999.99")} }

@ 202,06 Say "A็ใo Judicial" size 100,08 pixel
@ 209,06 LISTBOX oAcao VAR cAcao Fields HEADER "Orgao","Descri็ใo";
SIZE 355,55 ON DBLCLICK (aAcao:=Acao(),oAcao:Refresh()) OF oDlg PIXEL
oAcao:SetArray(aAcao)
oAcao:bLine := { || {aAcao[oAcao:nAt,3],aAcao[oAcao:nAt,2]} }

ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||nopca:=1,If(T_VldTudoOK(_nOpcao),oDlg:End(),nOpca :=0)},{||nOpca :=0,oDlg:End()}))

If nOpca = 1
	T_AtuLE9(_nOpcao)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCargaBrowse บAutor  ณMicrosiga           บ Data ณ  07/28/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                              บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function CargaBrowse(_nOpcao)

aCheque	:=	{}
aUltCons :=	{}
aTitulo	:=	{}
aAtraso	:=	{}
aAcao		:=	{}

If _nOpcao == 2 // Inclusao
	
	_cNome	:=	""
	Aadd(aUltCons,{"  ",ctod("  /  /  "),Space(30),"  "})
	Aadd(aCheque, {"  ",ctod("  /  /  "),0," "})
	Aadd(aTitulo, {"  ",0,0,"  "})
	Aadd(aAtraso, {"  ","  ",0,"  ","  "})
	Aadd(aAcao,   {"  ","  ","  "})
	
Else  // Alteracao/visual./exclusao
	
	_cCodCli	:=	LE9->LE9_CLIENT
	_cLoja	:=	LE9->LE9_LOJA
	_dData	:=	LE9->LE9_DTCONS
	_cNome	:=	LE9->LE9_NOMECL
	
	dbSetOrder(1)
	dbGoTop()
	dbSeek(xFilial("LE9") + _cCodCli + _cLoja + Dtos(_dData) )
	
	Do While LE9->LE9_CLIENT == _cCodCli	.And. LE9->LE9_DTCONS == _dData
		dbSelectArea("SX5")
		dbSetOrder(1)
		dbSeek(xFilial("SX5") + "IU" + LE9->LE9_ENTIDA )
		_cDescricao	:= Alltrim(SX5->X5_DESCRI)
		
		If Alltrim(LE9->LE9_TIPO) == "CON"  // Ultimas Consultas
			Aadd(aUltCons,{LE9->LE9_ENTIDA,LE9->LE9_DTDOC,LE9->LE9_DESC,_cDescricao})
			
		ElseIf Alltrim(LE9->LE9_TIPO) == "CHQ"  // Cheques Protestados
			Aadd(aCheque, {LE9->LE9_ENTIDA,LE9->LE9_DTDOC,LE9->LE9_QTDE,_cDescricao})
			
		ElseIf Alltrim(LE9->LE9_TIPO) == "TIT"	 // Titulos Protestados
			Aadd(aTitulo, {LE9->LE9_ENTIDA,LE9->LE9_QTDE,LE9->LE9_VALOR,_cDescricao})
			
		ElseIf Alltrim(LE9->LE9_TIPO) == "ATR"	// Atrasos Diarios
			dbSeek(xFilial("SX5") + "IW" + LE9->LE9_FAIXA  )
			_cNomeFaixa	:=	Alltrim(SX5->X5_DESCRI)
			
			Aadd(aAtraso, {LE9->LE9_ENTIDA,LE9->LE9_FAIXA,LE9->LE9_VALOR,_cDescricao,_cNomeFaixa})
			
		ElseIf Alltrim(LE9->LE9_TIPO) == "ACA" 		//Acao Judicial
			Aadd(aAcao,   {LE9->LE9_ENTIDA,LE9->LE9_DESC,_cDescricao})
		EndIf
		
		dbSelectArea("LE9")
		dbSkip()
	EndDo
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se os arrays nao estao vazios.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If _nOpcao == 3 // Alteracao
		
		Aadd(aUltCons,{"  ",ctod("  /  /  "),Space(30),"  "})
		Aadd(aCheque, {"  ",ctod("  /  /  "),0,"  "})
		Aadd(aTitulo, {"  ",0,0,"  "})
		Aadd(aAtraso, {"  ","  ",0,"  ","  "})
		Aadd(aAcao,   {"  ","  ","  "})
		
	ElseIf _nOpcao == 1 .Or. _nOpcao == 4 // Visualizacao e Exclusao
		
		If Empty(aUltCons)
			Aadd(aUltCons,{"  ",ctod("  /  /  "),Space(30),"  "})
		EndIf
		
		If Empty(aCheque)
			Aadd(aCheque, {"  ",ctod("  /  /  "),0,"  "})
		EndIf
		
		If Empty(aTitulo)
			Aadd(aTitulo, {"  ",0,0,"  "})
		EndIf
		
		If Empty(aAtraso)
			Aadd(aAtraso, {"  ","  ",0,"  ","  "})
		EndIf
		
		If Empty(aAcao)
			Aadd(aAcao,   {"  ","  ","  "})
		EndIf
		
	Endif
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ NomeCli  บAutor  ณMicrosiga           บ Data ณ  07/28/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function NomeCli()
Local aArea := GetArea()

SA1->(DbSeek(xFilial("SA1")+_cCliente+_cLoja))
_cNome := SA1->A1_NOME
_oNome:Refresh()

RestArea(aArea)
Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ NomeOrg  บAutor  ณMicrosiga           บ Data ณ  07/28/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function NomeOrg(_cOrg)
Local _lRet := .T.

If SX5->(DbSeek(xFilial("SX5")+"IU"+_cOrg))
	cNomeOrg := SX5->X5_DESCRI
Else
	Alert("Orgao na existe na tabela IU")
	_lRet := .F.
Endif

Return _lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ NomeFaixaบAutor  ณMicrosiga           บ Data ณ  07/28/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function NomeFaixa(cFaixa)
Local _lRet := .T.

If SX5->(DbSeek(xFilial("SX5")+"IW"+cFaixa))
	cNomeFaixa := Alltrim(SX5->X5_DESCRI)
Else
	Alert("Faixa nใo existe na tabela IW")
	_lRet := .F.
Endif

Return _lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณManutUltConsบAutor  ณMicrosiga           บ Data ณ  07/28/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                              บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

// Rotina de manutencao de ultimas consultas
Static Function ManutUltCons()
Local aArea := GetArea(), oDlg, oGetData, oGetCons, oGetOrg,;
dData  := dDataBase,;
cOrg   := "  ",;
nLinha := oUltCons:nAt,;
lStatus := "A",;
_nElem  := oUltCons:nRowPos

Private cCons  := Space(30)

cNomeOrg := ""

If Empty(aUltCons[nLinha,1])
	lStatus := "I"
Else
	cOrg  	:= aUltCons[nLinha,1]
	dData 	:= aUltCons[nLinha,2]
	cCons 	:= aUltCons[nLinha,3]
	cNomeOrg := aUltCons[nLinha,4]
Endif

DEFINE MSDIALOG oDlg TITLE "Ultimas Consultas" From 12,03 To 21,57 OF oMainWnd

@ 18,05 Say "Orgao" size 30,08 of oDlg pixel
@ 18,35 MSGET oGetOrg  VAR cOrg SIZE 30,08 OF oDlg PIXEL F3 "IU" Picture "@!" valid NomeOrg(cOrg)
@ 18,65 MSGET oGetNomeOrg VAR cNomeOrg SIZE 80,08 OF oDlg PIXEL when .f.

@ 35,05 Say "Data" size 30,08 of oDlg pixel
@ 35,35 MSGET oGetData  VAR dData SIZE 40,08 OF oDlg PIXEL Valid !Empty(dData)

@ 50,05 Say "Consultante" size 30,08 of oDlg pixel
@ 50,35 MSGET oGetCons  VAR cCons SIZE 80,08 OF oDlg PIXEL Valid !Empty(cCons)

If lStatus == "A"
	DEFINE SBUTTON FROM 17, 165 TYPE 3 ACTION (T_ExclCons(nLinha),oDlg:End()) ENABLE OF oDlg
Else
	DEFINE SBUTTON FROM 17, 165 TYPE 3 ACTION (T_ExclCons(),oDlg:End()) DISABLE OF oDlg
Endif
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(T_VldCon(),oDlg:End(),nOpca :=0)},{||oDlg:End()})

If nOpca == 1  // Confirmacao
	aUltCons[nLinha,1] := cOrg
	aUltCons[nLinha,2] := dData
	aUltCons[nLinha,3] := Upper(cCons)
	aUltCons[nLinha,4] := cNomeOrg
	
	If lStatus == "I"
		AADD(aUltCons,{"  ",ctod("  /  /  "),Space(30),"  "})
	Endif
Endif

RestArea(aArea)
Return aUltCons

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณManutChq  บAutor  ณMicrosiga           บ Data ณ  07/28/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

// Rotina de manutencao de cheque devolvido
Static Function ManutChq()
Local aArea := GetArea(), oDlg, oGetQtd, oGetData, oGetOrg,;
dData  := dDataBase,;
cOrg   := "  ",;
nLinha := oCheque:nAt,;
lStatus := "A",;
_nElem  := oCheque:nRowPos

Private oGetNome, cNome  := space(40)
Private nQtd   := 0

cNomeOrg := ""

If Empty(aCheque[nLinha,1])
	lStatus := "I"
Else
	cOrg   	:= aCheque[nLinha,1]
	dData  	:= aCheque[nLinha,2]
	nQtd   	:= aCheque[nLinha,3]
	cNomeOrg := aCheque[nLinha,4]
	
Endif

DEFINE MSDIALOG oDlg TITLE "Cheques Devolvidos" From 12,03 To 21,57 OF oMainWnd

@ 18,05 Say "Orgao" size 30,08 of oDlg pixel
@ 18,30 MSGET oGetOrg  VAR cOrg SIZE 30,08 OF oDlg PIXEL F3 "IU" Picture "@!" valid NomeOrg(cOrg)
@ 18,60 MSGET oGetNomeOrg VAR cNomeOrg SIZE 80,08 OF oDlg PIXEL when .f.

@ 35,05 Say "Data" size 30,08 of oDlg pixel
@ 35,30 MSGET oGetData  VAR dData SIZE 40,08 OF oDlg PIXEL Valid !Empty(dData)

@ 50,05 Say "Quant." size 30,08 of oDlg pixel
@ 50,30 MSGET oGetQtd  VAR nQtd SIZE 12,08 OF oDlg PIXEL Picture "999" Valid nQtd > 0

If lStatus == "A"
	DEFINE SBUTTON FROM 17, 165 TYPE 3 ACTION (T_ExclCheque(nLinha),oDlg:End()) ENABLE OF oDlg
Else
	DEFINE SBUTTON FROM 17, 165 TYPE 3 ACTION (T_ExclCheque(),oDlg:End()) DISABLE OF oDlg
Endif
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(T_VldChq(),oDlg:End(),nOpca :=0)},{||oDlg:End()})

If nOpca == 1  // Confirmacao
	aCheque[nLinha,1] := cOrg
	aCheque[nLinha,2] := dData
	aCheque[nLinha,3] := nQtd
	aCheque[nLinha,4]	:= cNomeOrg
	
	If lStatus == "I"
		AADD(aCheque,{"  ",ctod("  /  /  "),0,"  "})
	Endif
Endif
RestArea(aArea)
Return aCheque


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณManuTituloบAutor  ณMicrosiga           บ Data ณ  07/28/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

// Rotina de Titulos Protestados
Static Function ManuTitulo()
Local aArea := GetArea(), oDlg, oGetQtd, oGetVal, oGetOrg,;
cOrg   := "  ",;
nLinha := oTitulo:nAt,;
lStatus := "A",;
_nElem  := oTitulo:nRowPos
Private nQtd   := 0,;
nVal   := 0

cNomeOrg := ""

If Empty(aTitulo[nLinha,1])
	lStatus := "I"
Else
	cOrg   	:= aTitulo[nLinha,1]
	nQtd   	:= aTitulo[nLinha,2]
	nVal   	:= aTitulo[nLinha,3]
	cNomeOrg := aTitulo[nLinha,4]
Endif

DEFINE MSDIALOG oDlg TITLE "Tํtulos Protestados" From 12,03 To 21,57 OF oMainWnd

@ 18,05 Say "Orgao" size 30,08 of oDlg pixel
@ 18,30 MSGET oGetOrg  VAR cOrg SIZE 30,08 OF oDlg PIXEL F3 "IU" Picture "@!" valid NomeOrg(cOrg)
@ 18,60 MSGET oGetNomeOrg VAR cNomeOrg SIZE 80,08 OF oDlg PIXEL when .f.

@ 35,05 Say "Quant." size 30,08 of oDlg pixel
@ 35,30 MSGET oGetQtd  VAR nQtd SIZE 12,08 OF oDlg PIXEL Picture "999"  Valid nQtd > 0

@ 50,05 Say "Valor" size 30,08 of oDlg pixel
@ 50,30 MSGET oGetVal  VAR nVal SIZE 50,08 OF oDlg PIXEL  Picture "@E 999,999,999.99" Valid nVal > 0

If lStatus == "A"
	DEFINE SBUTTON FROM 17, 165 TYPE 3 ACTION (T_ExclTitulo(nLinha),oDlg:End()) ENABLE OF oDlg
Else
	DEFINE SBUTTON FROM 17, 165 TYPE 3 ACTION (T_ExclTitulo(),oDlg:End()) DISABLE OF oDlg
Endif
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(T_VldTit(),oDlg:End(),nOpca :=0)},{||oDlg:End()})

If nOpca == 1  // Confirmacao
	aTitulo[nLinha,1] := cOrg
	aTitulo[nLinha,3] := nVal
	aTitulo[nLinha,2] := nQtd
	aTitulo[nLinha,4]	:=	cNomeOrg
	
	If lStatus == "I"
		AADD(aTitulo,{"  ",0,0,"  "})
	Endif
Endif

RestArea(aArea)
Return aTitulo



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ  Atraso  บAutor  ณMicrosiga           บ Data ณ  07/28/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

// Rotina de Atraso Medio

Static Function Atraso()
Local aArea := GetArea(), oDlg, oGetFaixa, oGetVal, oGetOrg, oGetNomeFaixa,;
cOrg	   	:= "  ",;
nLinha 		:= oAtraso:nAt,;
lStatus 		:= "A"
_nElem  		:= oAtraso:nRowPos
Private nVal := 0,;
cFaixa		:=	"   "

cNomeOrg 	:= " "
cNomeFaixa	:=	"  "

If Empty(aAtraso[nLinha,1])
	lStatus := "I"
Else
	cOrg  		:= aAtraso[nLinha,1]
	cFaixa 		:= aAtraso[nLinha,2]
	nVal 			:= aAtraso[nLinha,3]
	cNomeOrg 	:= aAtraso[nLinha,4]
	cNomeFaixa	:= aAtraso[nLinha,5]
Endif

DEFINE MSDIALOG oDlg TITLE "Atraso Diแrio" From 12,03 To 21,57 OF oMainWnd

@ 18,05 Say "Orgao" size 30,08 of oDlg pixel
@ 18,30 MSGET oGetOrg  VAR cOrg SIZE 30,08 OF oDlg PIXEL F3 "IU" Picture "@!" valid NomeOrg(cOrg)
@ 18,60 MSGET oGetNomeOrg VAR cNomeOrg SIZE 80,08 OF oDlg PIXEL when .F.

@ 35,05 Say "Faixa" size 30,08 of oDlg pixel
@ 35,30 MSGET oGetFaixa  VAR cFaixa SIZE 10,08 Of oDlg PIXEL F3 "IW"  Valid !Empty(cFaixa) .And. NomeFaixa(cFaixa)
@ 35,60 MSGET oGetNomeFaixa VAR cNomeFaixa SIZE 80,08 OF oDlg PIXEL when .F.

@ 50,05 Say "Valor" size 30,08 of oDlg pixel
@ 50,30 MSGET oGetVal  VAR nVal SIZE 50,08 OF oDlg PIXEL Picture "@E 999,999,999.99" Valid nVal > 0

If lStatus == "A"
	DEFINE SBUTTON FROM 17, 165 TYPE 3 ACTION (T_ExclAtraso(nLinha),oDlg:End()) ENABLE OF oDlg
Else
	DEFINE SBUTTON FROM 17, 165 TYPE 3 ACTION (T_ExclAtraso(),oDlg:End()) DISABLE OF oDlg
Endif
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(T_VldAtr(),oDlg:End(),nOpca :=0)},{||oDlg:End()})

If nOpca == 1  // Confirmacao
	aAtraso[nLinha,1]	:= cOrg
	aAtraso[nLinha,2]	:= cFaixa
	aAtraso[nLinha,3]	:= nVal
	aAtraso[nLinha,4]	:= cNomeOrg
	aAtraso[nLinha,5]	:= cNomeFaixa
	
	If lStatus == "I"
		AADD(aAtraso,{"  ","  ",0,"  ","  "})
	Endif
Endif

RestArea(aArea)
Return aAtraso


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ  Acao    บAutor  ณMicrosiga           บ Data ณ  07/28/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

// Rotina de Acoes Judiciais
Static Function Acao()
Local aArea := GetArea(), oDlg, oGetDesc,;
cOrg   := "  ",;
nLinha := oAcao:nAt,;
lStatus := "A",;
_nElem  := oAcao:nRowPos
Private cDesc		:=	Space(250)

cNomeOrg := ""

If Empty(aAcao[nLinha,1])
	lStatus := "I"
Else
	cOrg		:= aAcao[nLinha,1]
	cDesc		:= aAcao[nLinha,2]
	cNomeOrg := aAcao[nLinha,3]
Endif

DEFINE MSDIALOG oDlg TITLE "A็ใo Judicial" From 12,03 To 21,57 OF oMainWnd

@ 18,05 Say "Orgao" size 30,08 of oDlg pixel
@ 18,30 MSGET oGetOrg  VAR cOrg SIZE 30,08 OF oDlg PIXEL F3 "IU" Picture "@!" valid NomeOrg(cOrg)
@ 18,60 MSGET oGetNomeOrg VAR cNomeOrg SIZE 80,08 OF oDlg PIXEL when .F.

@ 35,05 Say "Descri็ใo" size 30,08 of oDlg pixel
@ 35,30 MSGET oGetDesc  VAR cDesc SIZE 150,08 OF oDlg PIXEL Valid !Empty(cDesc)

If lStatus == "A"
	DEFINE SBUTTON FROM 17, 165 TYPE 3 ACTION (T_ExclAcao(nLinha),oDlg:End()) ENABLE OF oDlg
Else
	DEFINE SBUTTON FROM 17, 165 TYPE 3 ACTION (T_ExclAcao(),oDlg:End()) DISABLE OF oDlg
Endif
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(T_VldAca(),oDlg:End(),nOpca :=0)},{||oDlg:End()})

If nOpca == 1  // Confirmacao
	aAcao[nLinha,1] := cOrg
	aAcao[nLinha,2] := Upper(cDesc)
	aAcao[nLinha,3] := cNomeOrg
	
	If lStatus == "I"
		AADD(aAcao,{"  ","  ","  "})
	Endif
Endif

RestArea(aArea)
Return aAcao

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AtuLE9   บAutor  ณMicrosiga           บ Data ณ  07/30/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Template Function AtuLE9(_nOpcao)

Local _aArea	:=	GetArea()
Local u := 0
Local c := 0
Local t := 0
Local d := 0
Local a := 0

dbSelectArea("LE9")
dbSetOrder(1)

If _nOpcao == 3 .Or. _nOpcao == 4   // Alteracao e Exclusao
	T_ExclLE9()
EndIf


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Gravacao das Ultimas Consultas ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If _nOpcao == 2 .Or. _nOpcao == 3  // Inclusao ou Alteracao
	If !Empty(aUltCons)
		For u:=1 to Len(aUltCons)
			If !Empty(aUltCons[u][1])
				RecLock("LE9",.T.)
				LE9->LE9_FILIAL		:=	xFilial("LE9")
				LE9->LE9_CLIENT	:=	_cCliente
				LE9->LE9_LOJA		:=	"01"
				LE9->LE9_NOMECL	:=	_cNome
				LE9->LE9_DTCONS		:=	_dDtCons
				LE9->LE9_ENTIDA	:=	aUltCons[u][1]
				LE9->LE9_TIPO      :=	"CON" 	//Ultimas Consultas
				LE9->LE9_DTDOC		:=	aUltCons[u][2]
				LE9->LE9_DESC		:=	aUltCons[u][3]
				LE9->(MsUnLock())
			EndIf
		Next u
	Endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ   Gravacao dos Cheques       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If !Empty(aCheque)
		For c:=1 to Len(aCheque)
			If !Empty(aCheque[c][1])
				RecLock("LE9",.T.)
				LE9->LE9_FILIAL		:=	xFilial("LE9")
				LE9->LE9_CLIENT	:=	_cCliente
				LE9->LE9_LOJA		:=	"01"
				LE9->LE9_NOMECL	:=	_cNome
				LE9->LE9_DTCONS		:=	_dDtCons
				LE9->LE9_ENTIDA	:=	aCheque[c][1]
				LE9->LE9_TIPO      :=	"CHQ" 	// Cheques Protestados
				LE9->LE9_QTDE		:=	aCheque[c][3]
				LE9->LE9_DTDOC		:=	aCheque[c][2]
				LE9->(MsUnLock())
			EndIf
		Next c
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ   Gravacao dos Titulos       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If !Empty(aTitulo)
		For t:=1 to Len(aTitulo)
			If !Empty(aTitulo[t][1])
				RecLock("LE9",.T.)
				LE9->LE9_FILIAL		:=	xFilial("LE9")
				LE9->LE9_CLIENT	:=	_cCliente
				LE9->LE9_LOJA		:=	"01"
				LE9->LE9_NOMECL	:=	_cNome
				LE9->LE9_DTCONS		:=	_dDtCons
				LE9->LE9_ENTIDA	:=	aTitulo[t][1]
				LE9->LE9_TIPO      :=	"TIT" 	// Titulos Protestados
				LE9->LE9_QTDE		:=	aTitulo[t][2]
				LE9->LE9_VALOR		:=	aTitulo[t][3]
				LE9->(MsUnLock())
			EndIf
		Next t
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ  Gravacao dos Atraso Diario  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If !Empty(aAtraso)
		For d:=1 to Len(aAtraso)
			If !Empty(aAtraso[d][1])
				RecLock("LE9",.T.)
				LE9->LE9_FILIAL		:=	xFilial("LE9")
				LE9->LE9_CLIENT	:=	_cCliente
				LE9->LE9_LOJA		:=	"01"
				LE9->LE9_NOMECL	:=	_cNome
				LE9->LE9_DTCONS		:=	_dDtCons
				LE9->LE9_ENTIDA	:=	aAtraso[d][1]
				LE9->LE9_TIPO      :=	"ATR" 	// Atraso Diario
				LE9->LE9_FAIXA		:=	aAtraso[d][2]
				LE9->LE9_VALOR		:=	aAtraso[d][3]
				LE9->(MsUnLock())
			EndIf
		Next d
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Gravacao das Acoes Judiciais ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If !Empty(aAcao)
		For a:=1 to Len(aAcao)
			If !Empty(aAcao[a][1])
				RecLock("LE9",.T.)
				LE9->LE9_FILIAL		:=	xFilial("LE9")
				LE9->LE9_CLIENT	:=	_cCliente
				LE9->LE9_LOJA		:=	"01"
				LE9->LE9_NOMECL	:=	_cNome
				LE9->LE9_DTCONS		:=	_dDtCons
				LE9->LE9_ENTIDA	:=	aAcao[a][1]
				LE9->LE9_TIPO      :=	"ACA" 	// Acoes Judiciais
				LE9->LE9_DESC		:=	aAcao[a][2]
				LE9->(MsUnLock())
			EndIf
		Next a
	Endif
ElseIf _nOpcao == 9 // Nada Consta
	
	RecLock("LE9",.T.)
	LE9->LE9_FILIAL		:=	xFilial("LE9")
	LE9->LE9_CLIENT	:=	_cCliente
	LE9->LE9_LOJA		:=	"01"
	LE9->LE9_NOMECL	:=	_cNome
	LE9->LE9_DTCONS		:=	_dDtCons
	LE9->LE9_DESC		:=	"NADA CONSTA"
	LE9->(MsUnLock())
	
	If !Empty(aUltCons)
		For u:=1 to Len(aUltCons)
			If !Empty(aUltCons[u][1])
				RecLock("LE9",.T.)
				LE9->LE9_FILIAL		:=	xFilial("LE9")
				LE9->LE9_CLIENT	:=	_cCliente
				LE9->LE9_LOJA		:=	"01"
				LE9->LE9_NOMECL	:=	_cNome
				LE9->LE9_DTCONS		:=	_dDtCons
				LE9->LE9_ENTIDA	:=	aUltCons[u][1]
				LE9->LE9_TIPO      :=	"CON" 	//Ultimas Consultas
				LE9->LE9_DTDOC		:=	aUltCons[u][2]
				LE9->LE9_DESC		:=	aUltCons[u][3]
				MsUnLock()
			EndIf
		Next u
	Endif
	
	nOpca :=0
	oDlg:End()
	Return
EndIf

RestArea(_aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ExclLE9  บAutor  ณMicrosiga           บ Data ณ  07/31/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Excluir os registros do LE9                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Loteamento.                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function ExclLE9
Local _aArea		:=	GetArea()
//Local _cComando 	:= ""

Do While LE9->(DbSeek(xFilial()+_cCliente+_cLoja+Dtos(_dDtCons)))
	Reclock("LE9",.F.)
	LE9->(DbDelete())
	MsUnLock()
EndDo

/*
_cComando := "DELETE FROM " + RetSQLName("LE9") + ""
_cComando := _cComando + " WHERE D_E_L_E_T_ <> '*' "
_cComando := _cComando + "  AND  LE9_FILIAL  = '" + xFilial("LE9") + "'"
_cComando := _cComando + "  AND  LE9_CLIENT = '" + _cCliente	  + "'"
_cComando := _cComando + "  AND  LE9_LOJA  = '" + _cLoja	  + "'"
_cComando := _cComando + "  AND  LE9_DTCONS = '" + Dtos(_dDtCons)	  + "'"
T C S Q L E X E C(_cComando)
T C S Q L E X E C("commit")
LE9->(MsUnLock())
/*/

RestArea(_aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNadaConstaบAutor  ณMicrosiga           บ Data ณ  07/31/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function NadaConsta

//Local _aArea	:= GetArea()
Local _nOpcao	:=	9
If MsgYesNo("As informa็๕es abaixo serใo perdidas","Nada Consta")
	
	If Empty(_cCliente)
		MsgInfo("Cliente nใo preenchido")
	Else
		
		If dbSeek(xFilial("LE9") + _cCliente + "01" + Dtos(_dDtCons) )
			MsgInfo("Jแ existe registro para esse cliente nesta data")
		Else
			T_AtuLE9(_nOpcao)
		EndIf
	EndIf
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ   VLD    บAutor  ณMicrosiga           บ Data ณ  08/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacoes dos ListBox                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValidacao de Consultasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Template Function VldCon()
Local _lRet	:= .T.
If Empty(cCons)
	MsgInfo("Informe o consultante")
	_lRet	:=	.F.
EndIf
Return _lRet


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValidacao de Chequesณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Template Function VldChq()
Local _lRet	:= .T.
If nQtd = 0
	MsgInfo("Informe a quantidade de cheques devolvidos nesta data")
	_lRet	:=	.F.
EndIf
Return _lRet

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValidacao de Titulosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Template Function VldTit()
Local _lRet	:= .T.
If nQtd = 0
	Alert("Informe a quantidade de tํtulos")
	_lRet	:= .F.
EndIf
If nVal = 0
	Alert("Informe o valor dos tํtulos")
	_lRet	:=	.F.
EndIf
Return _lRet

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValidacao de Atrasosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Template Function VldAtr()
Local _lRet	:= .T.
If Empty(cFaixa)
	Alert("Informe a faixa de atrasos")
	_lRet	:= .F.
EndIf
If nVal = 0
	Alert("Informe o valor de atrasos")
	_lRet	:= .F.
EndIf
Return _lRet

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValidacao de Acoes  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Template Function VldAca()
Local _lRet	:= .T.
If Empty(cDesc)
	Alert("Informe a descri็ใo da a็ใo")
	_lRet	:= .F.
EndIf
Return _lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ   Excl   บAutor  ณMicrosiga           บ Data ณ  08/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exclusao das linhas dos ListBoxs                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExclusao das Ultimas Consultas |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Template Function ExclCons(nLinha)
Local _i,_j, aCopia := {}, aArea := GetArea()

aCopia 	:= aClone(aUltCons)
aUltCons := {}

For _j := 1 to Len(aCopia)
	If _j = nLinha
		Aadd(aUltCons,{"  ",ctod("  /  /  "),Space(30),"  "})
	Else
		AADD(aUltCons,{aCopia[_j,1],aCopia[_j,2],aCopia[_j,3],aCopia[_j,4]})
	EndIf
Next

Aadd(aUltCons,{"  ",ctod("  /  /  "),Space(30),"  "})
If oUltCons <> NIL
	oUltCons:SetArray(aUltCons)
	oUltCons:bLine := { || {aUltCons[oUltCons:nAt,4],aUltCons[oUltCons:nAt,2],aUltCons[oUltCons:nAt,3]} }
	oUltCons:Refresh()
Endif

RestArea(aArea)
Return .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExclusao dos Cheques Devolvidos |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Template Function ExclCheque(nLinha)
Local _i,_j, aCopia := {}, aArea := GetArea()

aCopia	:= aClone(aCheque)
aCheque 	:= {}

For _j := 1 to Len(aCopia)
	If _j = nLinha
		Aadd(aCheque, {"  ",ctod("  /  /  "),0," "})
	Else
		AADD(aCheque,{aCopia[_j,1],aCopia[_j,2],aCopia[_j,3],aCopia[_j,4]})
	EndIf
Next


Aadd(aCheque, {"  ",ctod("  /  /  "),0," "})
If oCheque <> NIL
	oCheque:SetArray(aCheque)
	oCheque:bLine := { || {aCheque[oCheque:nAt,4],aCheque[oCheque:nAt,2],aCheque[oCheque:nAt,3]} }
	oCheque:Refresh()
Endif

RestArea(aArea)
Return .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExclusao dos Titulos Protestados  |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Template Function ExclTitulo(nLinha)
Local _i,_j, aCopia := {}, aArea := GetArea()

aCopia 	:= aClone(aTitulo)
aTitulo 	:= {}

For _j := 1 to Len(aCopia)
	If _j = nLinha
		Aadd(aTitulo, {"  ",0,0,"  "})
	Else
		AADD(aTitulo,{aCopia[_j,1],aCopia[_j,2],aCopia[_j,3],aCopia[_j,4]})
	Endif
Next

Aadd(aTitulo, {"  ",0,0,"  "})
If oTitulo <> NIL
	oTitulo:SetArray(aTitulo)
	oTitulo:bLine := { || {aTitulo[oTitulo:nAt,4],aTitulo[oTitulo:nAt,2],Transform(aTitulo[oTitulo:nAt,3],"@E 999,999,999.99")} }
	oTitulo:Refresh()
Endif

RestArea(aArea)
Return .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExclusao dos Atrasos Diariosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Template Function ExclAtraso(nLinha)
Local _i,_j, aCopia := {}, aArea := GetArea()

aCopia 	:= aClone(aAtraso)
aAtraso 	:= {}

For _j := 1 to Len(aCopia)
	If _j = nLinha
		Aadd(aAtraso, {"  ","  ",0,"  ","  "})
	Else
		AADD(aAtraso,{aCopia[_j,1],aCopia[_j,2],aCopia[_j,3],aCopia[_j,4],aCopia[_j,5]})
	Endif
Next

Aadd(aAtraso, {"  ","  ",0,"  ","  "})
If oAtraso <> NIL
	oAtraso:SetArray(aAtraso)
	oAtraso:bLine := { || {aAtraso[oAtraso:nAt,4],aAtraso[oAtraso:nAt,5],Transform(aAtraso[oAtraso:nAt,3],"@E 999,999,999.99")} }
	oAtraso:Refresh()
Endif

RestArea(aArea)
Return .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExclusao dos Acao Judicial  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Template Function ExclAcao(nLinha)
Local _i,_j, aCopia := {}, aArea := GetArea()

aCopia 	:= aClone(aAcao)
aAcao 	:= {}

For _j := 1 to Len(aCopia)
	If _j = nLinha
		Aadd(aAcao,   {"  ","  ","  "})
	Else
		AADD(aAcao,{aCopia[_j,1],aCopia[_j,2],aCopia[_j,3]})
	Endif
Next

Aadd(aAcao,   {"  ","  ","  "})
If oAcao <> NIL
	oAcao:SetArray(aAcao)
	oAcao:bLine := { || {aAcao[oAcao:nAt,3],aAcao[oAcao:nAt,2]} }
	oAcao:Refresh()
Endif

RestArea(aArea)
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVldTudoOK บAutor  ณMicrosiga           บ Data ณ  08/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida se os ListBox estao preenchidos na inclusao         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function VldTudoOK(_nOpcao)
//Local _aArea	:= GetArea()
Local _lRet		:=	.T.

If _nOpcao == 2 // Inclusao
	If Empty(aUltCons[1][1]) .And. Empty(aCheque[1][1]) .And. Empty(aTitulo[1][1]) .And. Empty(aAtraso[1][1]) ;
		.And. Empty(aAcao[1][1])
		MsgInfo("O registro nใo serแ gravado por falta de informa็๕es")
		_lRet	:=	.F.
	EndIf
EndIf

Return _lRet

