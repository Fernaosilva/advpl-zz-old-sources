#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOCXNF.CH"

//ÚÄÄÄÄÄÄÄ¿
//³Dfine's³
//ÀÄÄÄÄÄÄÄÙ
#DEFINE MAX_GETD   400
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Constante com a descricao do remito³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#Define DESCREM	 GetDescRem()
#Define _RMCONS 	"A"
//#Define CRLF     CHR(13)+CHR(10) //ja definido em protheus.ch
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tipos de validacao de parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#Define SpEmpty		1
#Define SpValor		2
#Define SpLenArray	3
#Define Sp2String		4
#Define Sp4String		5
#Define SpValType		6

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Numero maximo de pontos de entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#Define SnMaxPE  	  45

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametro aAtualiza³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#Define SlCtbilOL  1
#Define SlAtuEstq  2
#Define SlAtuFina  3
#Define SlAtuImp   4
#Define SlAtuLF    5
#Define SlConsist  6

#Define SnMaxAtua  6

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametro aFin³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#Define SnMoedaFin 1
#Define ScNatureza 2

#Define SnMaxFin   2
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametro aPergs³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

#Define SlAmarraca 1    //  Incluir Amarraçäo  ? (Cli.xProd.) ou (For.xProd.)
#Define SlGerCtbil 2    //  Lancamentos On-Line?
#Define SlVerCtbil 3    //  Mostra Lanç.Contab ?
#Define SlAglutina 4    //  Aglut Lançamentos  ?
#Define SlCtbEmiss 5    //  Contabiliza por    ? Emissao         /  Data Base

#Define SnMaxPergs 6

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Array aPosicionou³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#Define lSF4 		1
#Define lSB1 		2
#Define lSAx 		3 
#Define lSC5 		4
#Define lSC6 		5
#Define lSC9		6
#Define lSC7		7
#Define lSD2		8
#Define lSD1		9
#Define nRecSD2	10
#Define nRecSD1	11
#Define nRecSF1	12
#Define lSF1		13
#Define lDAK		14

#Define nMaxPos 	14


//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Array aCfgNf³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
#Define SnTipo      1
#Define ScCliFor    2
#Define SlFormProp  3
#Define SAliasHead  4
#Define SAliasCols  5
#Define ScOpEstoq   6
#Define ScAliasFin  7
#Define ScEspecie   8
#Define ScOpFin     9
#Define ScTipoDoc  10
#Define SaAtualiza 11
#Define SaLancPadC 12
#Define SaLancPadI 13
#Define SaBotoes   14
#Define SaTeclas   15
#Define SaPergs    16     
#Define SaPE	    17    
#Define SlRemito   18
#Define ScDescri   19
#Define ScDescGer  20
#Define SlPedido   21
#Define SbF12	    22
#Define SaCposGD   23
#Define SlConFrDp  24
#Define ScFilRot   25
#Define SaCposBr  26

#Define SnMaxCfg   26

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Controle de Notas Fiscais em outras estacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static cMayUse
Static aSX7_Total 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Mata467n    ³ Autor ³Leandro C.G.         ³ Data ³14.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chamada da Nota de Saida Manual e de Benefiamento a Cliente ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
xAutoCab	- Array do Cabecalho
xAutoItens	- Array dos Itens 
nOpcAuto	- Opcao da Rotina: 3-Inclusao | 5-Exclusao
*/
Function Mata467n(xAutoCab,xAutoItens,nOpcAuto)

Local nTipo		:= 0
Local nPosTipo	:= 0
Local lNfAuto 	:= ( ValType(xAutoCab) == "A"  .And. ValType(xAutoItens) == "A" )
Local cFunName	:= IIf(Type("cFunName")=="U",Upper(Alltrim(ProcName())),cFunName)	//Funcao Origem

nOpcAuto := If(nOpcAuto==NIL,3,nOpcAuto)

If SX1->(MsSeek("MT467N01"))
	RecLock("SX1",.F.)
	X1_PRESEL := 1
	MsUnlock()
EndIf

If lNfAuto 
	nPosTipo:= Ascan(xAutoCab,{|aCab| aCab[1] == "F1_TIPODOC" .Or. aCab[1] == "F2_TIPODOC"})
	nTipo	:= Val(xAutoCab[nPosTipo,2])
	If nTipo == 0
		If Pergunte("MT467N",.T.)
			If MV_PAR01 == 1
				nTipo := 1		// Normal
			Else
				nTipo := 11		// Beneficiamento
			EndIf
		EndIf
	EndIf
Else
	If nTipo == 0
		If Pergunte("MT467N",.T.)
			If MV_PAR01 == 1
				nTipo := 1		// Normal
			Else
				nTipo := 11		// Beneficiamento
			EndIf
		EndIf
	EndIf
EndIf			

If nTipo > 0
	LocxNf(nTipo,xAutoCab,xAutoItens,nOpcAuto,cFunName)	
Endif

SetKey(VK_F4	,{|| Nil })
SetKey(VK_F5	,{|| Nil })
SetKey(VK_F6	,{|| Nil })
SetKey(VK_F7	,{|| Nil })
SetKey(VK_F8	,{|| Nil })
SetKey(VK_F9	,{|| Nil })
SetKey(VK_F10	,{|| Nil })
SetKey(VK_F11	,{|| Nil })
SetKey(VK_F12	,{|| Nil })

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Mata462n    ³ Autor ³Bruno Sobieski       ³ Data ³27.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chamada da Remito  Saida Manual e de Benefiamento a Cliente ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Mata462n()
                     
If SX1->(MsSeek("MT467N01"))
	RecLock("SX1",.F.)
	X1_PRESEL := 1
	MsUnlock()
EndIf

If Pergunte("MT467N",.T.)
	If MV_PAR01 == 1
		LocxNf(50)	
	Else
		LocxNf(52)	
	EndIf
EndIf
SetKey(VK_F4	,{|| Nil })
SetKey(VK_F5	,{|| Nil })
SetKey(VK_F6	,{|| Nil })
SetKey(VK_F7	,{|| Nil })
SetKey(VK_F8	,{|| Nil })
SetKey(VK_F9	,{|| Nil })
SetKey(VK_F10	,{|| Nil })
SetKey(VK_F11	,{|| Nil })
SetKey(VK_F12	,{|| Nil })
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Mata462dn   ³ Autor ³Bruno Sobieski       ³ Data ³27.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chamada da Remito de devolucao   (Faturamento)              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Mata462dn()

If Pergunte('MT462D',.T.)
	If mv_par01 == 1
		LocxNf(51)	
	Else
		LocxNf(53)	
	Endif
Endif	
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Mata462R    ³ Autor ³Bruno Sobieski       ³ Data ³27.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chamada da Remito de retorno simbolico (Faturamento)        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Mata462R()
LocxNf(63)	
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Mata462TN   ³ Autor ³Guilherme C. Leal    ³ Data ³ 20020918 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de remitos de Transferencia.                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Mata462TN()
If Pergunte('REMT10',.T.)
	If mv_par01 == 1
		LocxNf(64)	// Entrada
	Else
		LocxNf(54)	// Saida
	Endif
Endif	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Mata102dn   ³ Autor ³Bruno Sobieski       ³ Data ³27.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chamada da Remito de devolucao  (Compras)                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Mata102dn()
LocxNf(61)	
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Mata101n    ³ Autor ³Leandro C.G.         ³ Data ³14.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chamada da Nota de Entrada Manual                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Mata101n(xAutoCab,xAutoItens,nOpcAuto)                                     
Local nTipo		:= 0
Local nPosTipo	:= 0
Local lNfAuto 	:= ( ValType(xAutoCab) == "A"  .And. ValType(xAutoItens) == "A" )
Local cFunName	:= IIf(Type("cFunName")=="U",Upper(Alltrim(ProcName())),cFunName)	//Funcao Origem

nOpcAuto := If(nOpcAuto==NIL,3,nOpcAuto)

If SX1->(MsSeek("MT101N01"))
	RecLock("SX1",.F.)
	X1_PRESEL := 1
	MsUnlock()
EndIf

If lNfAuto 
	nPosTipo:= Ascan(xAutoCab,{|aCab| aCab[1] == "F1_TIPODOC" .Or. aCab[1] == "F2_TIPODOC"})
	nTipo	:= Val(xAutoCab[nPosTipo,2])
	If nTipo == 0
		If Pergunte("MT101N",.T.) 
			If MV_PAR01 == 1
				nTipo := 10
			ElseIf MV_PAR01 == 2
				nTipo := 12
			ElseIf MV_PAR01 == 3
				nTipo := 13
			ElseIf MV_PAR01 == 4
				nTipo := 14
			EndIf
		EndIf
	EndIf
Else
	If Pergunte("MT101N",.T.) 
		If MV_PAR01 == 1
			nTipo := 10
		ElseIf MV_PAR01 == 2
			nTipo := 12
		ElseIf MV_PAR01 == 3
			nTipo := 13
		ElseIf MV_PAR01 == 4
			nTipo := 14
		EndIf
	EndIf
EndIf

If nTipo > 0
	LocxNf(nTipo,xAutoCab,xAutoItens,nOpcAuto,cFunName)	
Endif
SetKey(VK_F4	,{|| Nil })
SetKey(VK_F5	,{|| Nil })
SetKey(VK_F6	,{|| Nil })
SetKey(VK_F7	,{|| Nil })
SetKey(VK_F8	,{|| Nil })
SetKey(VK_F9	,{|| Nil })
SetKey(VK_F10	,{|| Nil })
SetKey(VK_F11	,{|| Nil })
SetKey(VK_F12	,{|| Nil })
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Mata102n    ³ Autor ³Bruno Sobieski       ³ Data ³27.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chamada da Remito entrada Manual e de Benefiamento a Cliente³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Mata102n()
                   
If SX1->(MsSeek("MT102N01"))
	RecLock("SX1",.F.)
	X1_PRESEL := 1
	MsUnlock()
EndIf

If Pergunte("MT102N",.T.)
	If MV_PAR01 == 1
		LocxNf(60)	
	Else
		LocxNf(62)	
	EndIf
EndIf
SetKey(VK_F4	,{|| Nil })
SetKey(VK_F5	,{|| Nil })
SetKey(VK_F6	,{|| Nil })
SetKey(VK_F7	,{|| Nil })
SetKey(VK_F8	,{|| Nil })
SetKey(VK_F9	,{|| Nil })
SetKey(VK_F10	,{|| Nil })
SetKey(VK_F11	,{|| Nil })
SetKey(VK_F12	,{|| Nil })
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Mata465n    ³ Autor ³Leandro C.G.         ³ Data ³14.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chamada da Nota de Debito e Credito ao Cliente              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.          	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador³ Data   ³ BOPS   ³  Motivo da Alteracao                	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³C. Denardi ³12/09/03³66.652  ³Tratamento na validacao de valores qdo   ³±±
±±³           ³        ³        ³F4_QTDZERO = "1" (SIM)                   ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
xAutoCab	- Array do Cabecalho
xAutoItens	- Array dos Itens 
nOpcAuto	- Opcao da Rotina: 3-Inclusao | 5-Exclusao
*/
Function Mata465n(xAutoCab,xAutoItens,nOpcAuto)

Local nTipo 	:= 0 			//Tipo da Nota Fiscal
Local nPosTipo	:= 0
Local lNfAuto 	:= ( ValType(xAutoCab) == "A"  .And. ValType(xAutoItens) == "A" )
Local cFunName	:= IIf(Type("cFunName")=="U",Upper(Alltrim(ProcName())),cFunName)	//Funcao Origem

nOpcAuto := If(nOpcAuto==NIL,3,nOpcAuto)
If lNfAuto 
	nPosTipo:= Ascan(xAutoCab,{|aCab| aCab[1] == "F1_TIPODOC" .Or. aCab[1] == "F2_TIPODOC"})
	nTipo	:= Val(xAutoCab[nPosTipo,2])
	If nTipo == 0
		If Pergunte("MT465N",.T.)
			Do Case 
				Case MV_PAR01 == 1 .And. MV_PAR02 == 1//NDC|
					nTipo := 2	
				Case MV_PAR01 == 2 .And. MV_PAR02 == 2//NCE³
					nTipo := 3
				Case MV_PAR01 == 1 .And. MV_PAR02 == 2//NCC³
					nTipo := 4
				Case MV_PAR01 == 2 .And. MV_PAR02 == 1//NDE³
					nTipo := 5
			EndCase         
		EndIf
	EndIf
Else
	If Pergunte("MT465N",.T.)
		Do Case 
			Case MV_PAR01 == 1 .And. MV_PAR02 == 1//NDC|
				nTipo := 2	
			Case MV_PAR01 == 2 .And. MV_PAR02 == 2//NCE³
				nTipo := 3
			Case MV_PAR01 == 1 .And. MV_PAR02 == 2//NCC³
				nTipo := 4
			Case MV_PAR01 == 2 .And. MV_PAR02 == 1//NDE³
				nTipo := 5
		EndCase         
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamando programas de Notas Fiscais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipo <> 0
	LocxNf(nTipo,xAutoCab,xAutoItens,nOpcAuto,cFunName)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Mata466n    ³ Autor ³Leandro C.G.         ³ Data ³14.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chamada da Nota de Debito e Credito ao Fornecedor           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
xAutoCab	- Array do Cabecalho
xAutoItens	- Array dos Itens 
nOpcAuto	- Opcao da Rotina: 3-Inclusao | 5-Exclusao
*/
Function Mata466n(xAutoCab,xAutoItens,nOpcAuto)

Local nTipo 	:= 0 			//Tipo da Nota Fiscal
Local nPosTipo	:= 0
Local lNfAuto 	:= ( ValType(xAutoCab) == "A"  .And. ValType(xAutoItens) == "A" )
Local cFunName	:= IIf(Type("cFunName")=="U",Upper(Alltrim(ProcName())),cFunName)	//Funcao Origem

nOpcAuto := If(nOpcAuto==NIL,3,nOpcAuto)

If lNfAuto 
	nPosTipo:= Ascan(xAutoCab,{|aCab| aCab[1] == "F1_TIPODOC" .Or. aCab[1] == "F2_TIPODOC"})
	nTipo	:= Val(xAutoCab[nPosTipo,2])
	If nTipo == 0
		If  Pergunte("MT466N",.T.)
			Do Case 
				Case MV_PAR01 == 1 .And. MV_PAR02 == 1//NDI
					nTipo := 6	
				Case MV_PAR01 == 2 .And. MV_PAR02 == 2//³NCP
					nTipo := 7
				Case MV_PAR01 == 1 .And. MV_PAR02 == 2//³NCI
					nTipo := 8
				Case MV_PAR01 == 2 .And. MV_PAR02 == 1//³NDP
					nTipo := 9
			EndCase         
		EndIf
	EndIf
Else
	If  Pergunte("MT466N",.T.)
		Do Case 
			Case MV_PAR01 == 1 .And. MV_PAR02 == 1//NCI³
				nTipo := 6	
			Case MV_PAR01 == 2 .And. MV_PAR02 == 2//³NCP³
				nTipo := 7
			Case MV_PAR01 == 1 .And. MV_PAR02 == 2//³NDI³
				nTipo := 8
			Case MV_PAR01 == 2 .And. MV_PAR02 == 1//³NDP³
				nTipo := 9
		EndCase         
	EndIf
Endif

If PCount() >= 2 .and. cModulo == "EIC"
	LocxNCPEic(xAutoCab,xAutoItens,nOpcAuto)
	Return
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamando programas de Notas Fiscais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipo <> 0
	LocxNf(nTipo,xAutoCab,xAutoItens,nOpcAuto,cFunName)
EndIf

Return nTipo  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LOCXNF   ³ Autor ³ Guilherme/Leandro C. G.³ Data ³ 24.01.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Notas Fiscais                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
  
Parametros
nTipo  		- Tipo da Nota Fiscal Numerica
*/
Function LOCXNF(nTipo,xAutoCab,xAutoItens,nOpcAuto,cFuncName)

Local nX	:=	0					//Variavel de controle de LOOP
Local aIndices			:=	{} //Array necessario para a funcao FilBrowse
Local aPergs			:=	{}	//Array contendo o conteudo das perguntas feitas na tela de Nota Fiscal
/*							[SlAmarraca 1]	-   Incluir Amarracao  ? (Cli.xProd.) ou (For.xProd.)
							[SlGerCtbil 2]	-   Lancamentos On-Line?
							[SlVerCtbil 3]	- 	Mostra Lanç.Contab ?
							[SlAglutina 4]	-	Aglut Lançamentos  ?
							[SlQbraAliq 5]	-	Quebra do Rodapé   ? Por Alíquota    /  Por Imposto
							[SlCtbEmiss 6]	-	Contabiliza por    ? Emissao         /  Data Base
*/ 

Private aCfgNF	:=	{}				//Array com todas as configuracoes da Nota Fiscal
/*										[SnTipo]		- codigo do tipo de Nota Fiscal
    									[ScEspecie]		- codigo da especie da Nota Fiscal
    									[ScCliFor]		- indica se e cliente("C") ou fornecedor("F")
										[SlFormProp]	- indica se e formulario proprio(0) ou nao(1)
										[SAliasHead]	- arquivo de cabecalho da nota
										[SAliasCols]	- arquivo de itens da nota
										[ScOpEstoq]		- indica se soma ou subtrai o estoque
										[ScAliasFin]	- arquivo financeiro a atualizar
				 						[ScOpFin]		- indica sinal para movimentacao finaceira
										[ScTipoDoc]		- tipo de documento {N- ;C- ;D-	;B)
										[SaAtualiza]	- array com as permissoes para efetuar movimentacoes
										[SaLancPadC]	- Array contendo o numero dos lancamentos padrao referentes a Cabecalho
										[SaLancPadI]	- Array contendo o numero dos lancamentos padrao referentes a Itens
        			                [SaBotoes]		- Array com os botoes da tela, quando for tela
                    			    [SaTeclas]		- Array com as funcoes chamadas por tecla te atalho e todas as respectivas teclas
	                            [SaPergs]		- Array com as perguntas efetuadas na entrada da Nota Fiscal (aPergs)
        			                [SaPE]			- Array com todos os pontos de entrada em suas devidas posicoes, de acordo com o tipo de Nota
        			                [SlRemito]		- Define se se trata de um remito
        			                [ScDescri]		- Descricao do documentro 
        			                [SaCposBr]		- Campos que serao exibidos no Browse
*/
Private aPE	     	:= Array(SnMaxPE,2)	//Array com os pontos de entrada
/*										[1]		- No inicio da rotina da tela que cria a EnchoiceBar
										[2] 	- Antes de comecar a montagem da tela, aCols e aHeader
										[3]		- Apos o Ponto de entrada anterior
										[4]		- No inicio da Rotina de Gravacao
										[5] 	- Apos gravacao do Livro Fiscal
										[6]		- Permite alterar o valor da duplicata
										[7]		- Integracao com o Celerina, depois de gravar a Nota fiscal
										[8]		- Apos gravacao do arquivo de cabecalho da Nota e todas as atualizacoes referentes a este arquivo
										[9]		- Apos gravacao do arquivo de cabecalho da Nota e antes das atualizacoes referentes a este arquivo
										[10]	- Apos atualizacoes do arquivo SB2
										[11]	- Apos a gravacao da Nota Fiscal fora da transacao
										[12]	- Na atualizacao do arquivo SC9
										[13]	- Retorna a quantidade da segunda unidade de medida
										[14]	- Apos a gravacao do SD1 e todas as atualizacoes referentes a este arquivo
										[15]	- Apos a gravacao do SD1 
										[16]	- Apos as validacoes da rotina TudOk
										[17]	- Apos as validacoes de cada item (LinOk)
										[18]	- Apos a gravacao do arquivo financeiro
										[19]	- Tecla F4 - Pedidos de Compra em Aberto
										[20]	- Permite alterar a condicao de pagamento
										[21]	- Altera os vencimentos da duplicata
										[22]	- Deixa alterar a data inicial da condicao de pagamento
										[23]	- Alteracao do numero e prefixos do aqruivo financeiro
										[24]	- Apos confirmar o numero da Nota Fiscal
										[25]	- Apos a geracao das comissoes
										.:sempre que for incluido um ponto de entrada sera preciso altera o "Define" no inicio do fonte de nome "SnMaxPE"
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizadas para serem utilizadas como referencia nos pontos de entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cEspecie := ""			//Especie da Nota Fiscal
Private nNFTipo  := 0			//Tipo da Nota Fiscal Numerica  (1,2,3,4,5,6,7,8,9,....)
Private cNFTipo	 := ""			//Tipo da Nota Fiscal caractere ("N|D|C|B..."
Private cCadastro:= FunDesc()
Private lCliente:=.T.
Private nMoedaNf
Private cNatFin
Private aRotina	:=	{}
Private aCores		:=	{}
Private bFilBrw	:=	{|| }
Private aDupl:={}					

Private bDoRefresh	:= {|| NIL}
Private lIntegracao	:= IF(GetMV("MV_EASY")=="S",.T.,.F.)    //Integracao SIGAEIC
Private lEICFinanc	:= IF(GetMV("MV_EASYFIN")=="S",.T.,.F.) //Integracao SIGAEIC - Financeiro
Private lFacImport	:= .F.
Private l103Class	:= .F.   
Private lAnulaSF3   := .F.  //Determina se anula ou exclui o registro no Livro Fiscal(MaFisAtuSF3)
Private lNewLine    := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis da Rotina Automatica     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aAutoCab	:= IIf(xAutoCab==NIL,{},xAutoCab)  			//Array do Cabecalho
Private aAutoItens	:= IIf(xAutoItens==NIL,{},xAutoItens)		//Array dos Itens
Private cFunName	:= IIf(cFuncName==NIL,Upper(Alltrim(FunName())),cFuncName)	//Funcao Origem
Private lLocxAuto	:= ( ValType(xAutoCab) == "A" .And. ValType(xAutoItens) == "A" )
Private l103Auto	:= lLocxAuto	// Compatibilidade com as rotinas do MATA103()

nOpcAuto := IIf(nOpcAuto == NIL,3,nOpcAuto)						//3-Inclusao | 5-Exclusao

Default nTipo 	 	:= 1

If lIntegracao .And. nTipo==10
	IF !ChkFile("SWN",.F.)
		HELP(" ",1,"SWNEmUso")
		Return(.F.)
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajustar a validação da pergunta 4a. pergunta do grupo de pergunta MT119N.                              
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipo == 13
	LocxMT119A()
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama o grupo de Perguntas e acerta o array de perguntas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Pergunte("MATXNF",.T.)
	Return .F.
Endif
AEval(aPergunta,{|x,y| AAdd(aPergs,&("MV_PAR"+StrZero(y,2))==1)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta array de configuracao da Nota Fiscal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCfgNF := MontaCfgNf(nTipo,aPergs,.T.)
If Empty(aCfgNF)
	Return .F. 
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao e' permitido utilizar Lancamento On-Line com TTS ativado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( aCfgNf[SaPergs][SlGerCtbil] .And. __TTSInUse )
	HELP(" ",1,"460TTSLANC")
	Return .F.
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Incilializa variaveis privates   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NFSetPrv(aCfgNF)
cCadastro:= aCfgNF[ScDescGer]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acertando o F12.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetKey(VK_F12,aCfgNF[SbF12])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acertando arrauy dos pontos de Entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aPE	      := aClone(aCfgNF[SaPE])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta aRotina, Browse e configracoes da tela³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aRotina,{ OemToAnsi(STR0022	) 	,"LocxPesq(bFilBrw,1)"  , 0 , 1} ) //"Pesquisar"
AAdd(aRotina,{ OemToAnsi(STR0023	) 	,"LocxDlgNF(aCfgNF,2)", 0 , 2}) //"Visualizar"
AAdd(aRotina,{ OemToAnsi(STR0024	) 	,"LocxDlgNF(aCfgNF,3,bFilBrw)", 0 , 3}) //"Incluir"
nX	:=	4
If lIntegracao .And. '10' $ aCfgNf[ScFilRot]
	AAdd(aRotina,{ OemToAnsi(STR0161),"LocxDlgNF(aCfgNF,4,bFilBrw)", 0 , 4}) //"Classificar"
	nX++
 	If cPaisLoc=="CHI"
		AAdd(aRotina,{ OemToAnsi(STR0162+DESCREM)	,"LocXGerRem", 0 , 4}) //"Geracao de remisiones"
		nX++
	Endif
Endif
AAdd(aRotina,{ OemToAnsi(STR0025	) 	,"LocxDlgNF(aCfgNF,"+STR(nX,1)+",bFilBrw)", 0 , 5}) //"Excluir"
nX++
If aCfgNf[SlFormProp] .And.  !aCfgNf[ScEspecie] $ "RFN|RFD|RFB|RET|RCB|RCD" .And. ;
   IIf(Trim(aCfgNf[ScEspecie])=="NF" .And. aCfgNf[SnTipo]==11,.F.,.T.)
   AAdd(aRotina,{ OemToAnsi(STR0189	) 	,"LocxAnula(aCfgNF,"+STR(nX,1)+",bFilBrw)" , 0 , 5}) //"Cancelar"
	nX++
EndIf   


If !GetMv('MV_FLTD1D2').Or. Alltrim(Str(nTipo))$"1|10|50|60|11|12|13|14"
	AAdd(aRotina,{ OemToAnsi(STR0017)   ,"LocxLegenda()",0 , 2} )
	If aCfgNF[SAliasHead] == "SF2"
		AAdd(aCores,{ 	'F2_TIPO	==	"N" 	.And. F2_TIPODOC	==	"01"', 'DISABLE'})		// NF Normal
		AAdd(aCores,{  'F2_TIPO	==	"C"	.And. F2_TIPODOC	$	"02/03"'	, 'BR_PINK'})		// NF de Compl. Preco/Frete
		AAdd(aCores,{  'F2_TIPO	==	"B"	'										, 'BR_CINZA'})		// NF de Beneficiamento
		AAdd(aCores,{  'F2_TIPO	==	"D"	.And. F2_TIPODOC	$	"06/07"' , 'BR_AMARELO'}) 	// NF de Devolucao
		AAdd(aCores,{  'F2_TIPO	==	"D"	.And. F2_TIPODOC	==	"61"' 	, 'BR_AZUL'})		// Remito de devolucao
		AAdd(aCores,{  'F2_TIPO	==	"N"	.And. F2_TIPODOC	==	"50"' 	, 'BR_MARRON'})	// Remito 
		AAdd(aCores,{  'F2_TIPO	==	"B"	.And. F2_TIPODOC	==	"54"'    , 'BR_PRETO'}) 	// Remito transferencia
	ElseIf aCfgNF[SAliasHead] == "SF1"
		If lIntegracao
			AAdd(aCores,{'Empty(F1_STATUS) .and. !Empty(F1_TIPO_NF)','BR_VERDE'})	// NF Importacao (nao classificada)
			AAdd(aCores,{'F1_STATUS=="A" .and. !Empty(F1_TIPO_NF)','BR_PRETO'})	    // NF Importacao (classificada)
		Endif
		AAdd(aCores,{  'F1_TIPO	==	"N"	.And. F1_TIPODOC	==	"10"   '	, 'DISABLE'})		// NF Normal
		AAdd(aCores,{  'F1_TIPO	==	"C"	.And. F1_TIPODOC	$	"08/09"'	, 'BR_PINK'})		// NF de Compl. Preco
		AAdd(aCores,{  'F1_TIPO	==	"B"	.And. F1_TIPODOC	<>	"63"   '	, 'BR_CINZA'})		// NF de Beneficiamento
		AAdd(aCores,{  'F1_TIPO	==	"D"	.And. F1_TIPODOC	$	"04/05"'    , 'BR_AMARELO'})	// NF de Devolucao
		AAdd(aCores,{  'F1_TIPO	==	"D"	.And. F1_TIPODOC	$	"51/53"'	, 'BR_AZUL'})		// Remito de devolucao
		AAdd(aCores,{  'F1_TIPO	==	"N"	.And. F1_TIPODOC	==	"60"   '	, 'BR_MARRON'})	// Remito 
		AAdd(aCores,{  'F1_TIPO	==	"C"	.And. F1_TIPODOC	$	"13/14"'	, 'BR_LARANJA'})	// Despesa de importacao
		AAdd(aCores,{  'F1_TIPO	==	"B"	.And. F1_TIPODOC	==	"63"   '	, 'BRANCO'})	// NF de Retorno simbolico
		AAdd(aCores,{  'F1_TIPO	==	"N"	.And. F1_TIPODOC	==	"64"   '	, 'BR_PRETO'})	// remito de transferencia
	EndIf
EndIf
If GetMv('MV_FLTD1D2')
	bFilBrw	:=	{|| FilBrowse(aCfgNF[SAliasHead],@aIndices,PrefixoCpo(aCfgNF[SAliasHead]) + "_TIPODOC $ '" + aCfgNF[ScFilRot] + "'")}
	Eval( bFilBrw )
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento da Rotina Automatica           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( Type("lLocxAuto") <> "U" .And. lLocxAuto )
	MBrowseAuto(nOpcAuto,Aclone(aAutoCab),aCfgNF[SAliasHead])
Else
	mBrowse(6,1,22,75,aCfgNF[SAliasHead],,,,,,aCores)    
Endif

If GetMv('MV_FLTD1D2')
	EndFilBrw(aCfgNF[SAliasHead],@aIndices)
Endif
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LocxDlgNF ³ Autor ³ Guilherme C. Leal      ³ Data ³ 24.01.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta a Dialog para as Notas Fiscais                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Parametros
a__CfgNf	- Array com todas as configuracoes da Nota Fiscal
			[SnTipo]		- codigo do tipo de Nota Fiscal
			[ScEpecie]		- codigo da especie da Nota fiscal
	 		[ScCliFor]		- indica se e cliente("C") ou fornecedor("F")
	 		[SlFormProp]	- indica se e formulario proprio(0) ou nao(1)
	 		[SAliasHead]	- arquivo de cabecalho da nota
	 		[SAliasCols]	- arquivo de itens da nota
	 		[ScOpEstoq]		- indica se soma ou subtrai o estoque
		 	[ScAliasFin]	- arquivo financeiro a atualizar
	 		[ScOpFin]		- indica sinal para movimentacao finaceira
	 		[ScTipoDoc]		- tipo de documento {N- ;C- ;D-	;B)
	 		[SaAtualiza]	- array com as permissoes para efetuar movimentacoes
	 		[SaLancPadC]	- Array contendo o numero dos lancamentos padrao referentes a Cabecalho
	 		[SaLancPadI]	- Array contendo o numero dos lancamentos padrao referentes a Itens
         [SaBotoes]		- Array com os botoes da tela, quando for tela
         [SaTeclas]		- Array com as funcoes chamadas por tecla te atalho e todas as respectivas teclas
         [SaPergs]		- Array com as perguntas efetuadas na entrada da Nota Fiscal (aPergs)
         [SaPE]			- Array com todos os pontos de entrada em suas devidas posicoes, de acordo com o tipo de Nota
         [SlRemito]		- Define se se trata de um remito
         [ScDescri]		- Descrica do tipo de docuemnto
    	                
    __nOpcx		- Opcao do arotina
			(2) - Visualizar
			(3) - Incluir
			(4) - Excluir
*/

Function LocxDlgNF(a__CfgNf,__nOpcx,bFilBrowse)
                                                
Local nX 			:= 0											//Flag para Loop's
Local aArea			:= { Alias() , IndexOrd() , RecNo() }		//Area da entrada da rotina
Local aCposNF		:=	{}											//Campos do cabecalho da Nota fiscal, que serao utilizados
Local aObjsNF		:=	{}											//Array contendo os objetos que devem ser criados na tela com seus devidos comando de criacao
/*																	[1] - nome do objeto
																	[2] - comando para respectiva criacao
*/
Local cFunOk        := NIL
Local cLinOk        := NIL

Local nOpca			:=	aRotina[__nOpcx][4]

Local aCposRodape	:=	{}											//Array com dados e configuracoes do Rodape
Local aMoedas 		:= 	{}										//Array com as moedas em uso
Local cVld 			:= ""											//String coma validacao de campos do SX3 mais as validacoes manuais
Local cValBrut   	:= ""
Local cCont      	:= "" 
Local cAliasGrid 	:= "" 
Local cWhileGrid 	:= ""
Local cSeekGrid  	:= ""
Local nIndGrid   	:= 1
Local cCondIf    	:= NIL
Local aParCols   	:= {}
Local aOpcTeclas  	:= {}
Local aUsButtons 	:= {}
Local cOnInit     	:= ""
Local nItens     	:= GetMV("MV_NUMITEN")
Local nAuxItens  	:= 0                            
Local aTiposNF    	:= NIL
Local cFieldOk    	:= "NFFldOk()"
Local bSavF12		:=	SetKey(VK_F12)
Local cFunCanc		
Local aBotoes		:= {}
Local aTeclas		:= {}
Local aCposExt  	:= NIL
Local cWhen     	:= NIL
Local nPos			:=	0
Local cAgente   	:= GetMV("MV_AGENTE")
Local aEspecies		:= {{'SF2 /SF2N/SF2B','MATA467N/MATA462N'},;
							 {'SF2C/SF1D','MATA465N'},;
							 {'SF1C'	 ,'MATA466N/MATA101N'},;
							 {'SF2D'	 ,'MATA466N'},;
							 {'SF1 /SF1N/SF1B','MATA101N/MATA102N'}}
Local aSizeAut    := MsAdvSize(,.F.,200)
Local aObjects := {}
Local aInfo 	:= { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
Local aPosObj  :=	{}
Local aCoordGD   	:= {060,002,130,317}						//Array com as coordenadas da GetDados
Local aCordW    	:= Nil
Local	aPosFold	:=	{132,002,315,074}
Local lChange		:= GetNewPar("MV_GETNREM",.T.)
Local aOrdItem		:= {}
Private lInclui   	:= (nOpca==3)
Private lDeleta   	:= (nOpca==5)
Private lVisualiza  := (nOpca==2)


If Type("lIntegracao")!= "L"
	lIntegracao	:= IF(GetMV("MV_EASY")=="S",.T.,.F.) 
Endif
If Type("lEICFinanc")!= "L"
	lEICFinanc	:= IF(GetMV("MV_EASYFIN")=="S",.T.,.F.)
Endif
If Type("lFacImport")!= "L"
	lFacImport	:=	.F.
Endif
Private l103Class 	:= (lIntegracao .and. nOpca==4 )

If !lInclui
	aCfgNF := MontaCfgNf(Val(&(aCfgNf[SAliasHead]+"->"+PrefixoCpo(aCfgNf[SAliasHead]) + "_TIPODOC")) ,aCfgNF[SaPergs],.T.)
	NFSetPrv(aCfgNF)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Redimensionar objetos quando a definicao eh maior o igual a 800x600³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oMainWnd:nClientWidth >= 800
	AAdd( aObjects, { 0,    41, .T., .F. } )
	AAdd( aObjects, { 100, 100, .T., .T. } )
	AAdd( aObjects, { 0,    75, .T., .F. } )

	aPosObj 	:= MsObjSize( aInfo, aObjects )

	aCordW    	:= {aSizeAut[7],0,aSizeAut[6],aSizeAut[5]}
	aCoordGD	:= {aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4]+3}						//Array com as coordenadas da GetDados
//	aPosFold	:=	{aPosObj[3,1],aPosObj[3,2],aPosObj[3,4]-aPosObj[3,2],aPosObj[3,3]-aPosObj[3,1]}
	aPosFold	:=	{aPosObj[3,1],aPosObj[3,2],315,074}
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametro que analisa condicao para alteracao da serie da nota.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cPaisLoc == "ARG"
	Private lAltSerie 	:= GetNewPar("MV_ALTSER",.T.)
	Private lFuncAtual	:= AllTrim(FunName())$"MATA101N|MATA465N|MATA466N|MATA467N"
EndIf	

SetKey(VK_F12,{|| Nil })

lLocxAuto  := IIf(Type("lLocxAuto") != "U",lLocxAuto,.F.)

cP1:=PrefixoCpo(aCfgNf[ScCliFor])   + "_"
cP2:=PrefixoCpo(aCfgNf[ScAliasFin]) + "_"
cP3:=PrefixoCpo(aCfgNf[SAliasHead]) + "_"
cP4:=PrefixoCpo(aCfgNf[SAliasCols]) + "_"

Private aCposNo		:= {}
Private aCpos		:= {}
Private aRecSE2      := {}
Private aRecSE1      := {}
Private aRecsSF1     := {}


Private aCols     	:= {}
Private aHeader   	:= {}
Private aRatCC    	:= {}
Private cCadastro 	:= FunDesc()
					
Private lReajuste	:= .T.
Private lConsLoja	:= .T.
Private lCarteira	:= .T.

Private nMoedaCor	:= 1
Private cA100For 	:= ""
Private cLoja    	:= ""
Private dDEmissao	:= dDatabase
Private aCposTela 	:= Array(3) // 1- Campos  2- Conteudo 3-Flag que indica se deve ser totalizado. Neste caso, entende-se que na posicao 2, existe o campo (ou formula) a serem totalizados.

Private aRatAFN 	:=	{} //Variavel private utilizada na itegracao com o PMS

Private nTaxa		:= 1
Private aLivro		:= {}
Private aDescontos	:= {}
Private aImpVarSD2	:= {0,0,0,0,0,{},""}
Private aImpVarDup	:= {}
Private aGetBook	:= {}
Private cA467Cli  	:= ""
Private cNitCC		:= ""
Private lRatValor 	:= .F.
Private nTotPeso  	:= 0
Private nBsFrete1 	:= 0
Private nValNeg   	:= 0
Private nTotMerc  	:= 0
Private nTotServ  	:= 0
Private nValDesp  	:= 0
Private nSeguro   	:= 0
Private nValFrete 	:= 0
Private nValDesc  	:= 0
Private aImpS     	:= {}
Private cVenda    	:= "NORMAL"
Private cNFiscal  	:= ""
Private cSerie    	:= ""
Private lInclui   	:= (nOpca==3)
Private lDeleta   	:= (nOpca==5)
Private l103Visual	:= !lInclui .And. !l103Class
Private aRecSF3	  	:= {}
Private cTipo       := ""
Private aRecnos		:=	{}
Private cTipoRet    := AllTrim(Str(GetMv('MV_TIPORET')))
Private lLibImp     := GetNewPar("MV_LIBIMP","S") == "S"	// Utiliza liberacao de NF Importacao
Private lBloqImp    := .F.
Private lUsaCor		:= .F. 
Private lCFiscal    := .F.
If ( Type("cFunName") == "C" ) .And. ( cFunName == "MATA467N" )
	Static cMTabPrc := "" // Variavel necessaria para uso de uma das funcoes de validacao da tabela de preco
Endif
If GetMv("MV_REMMAN")=="N" .And. aCfgNF[SnTipo] == 50
	Aviso( STR0018,OemToAnsi( STR0118 ) + DESCREM + OemToAnsi( STR0119) + Chr(10) + Chr(13) + OemToAnsi(STR0120  ) ,{STR0021}) //"ATENCAO"###"Para incluir "###" manualmente inicialize o parametro MV_REMMAN com 'S' "###" ou Use Geracao Automatica" ###"OK"
	Return .F. 
Endif
If nOpca <> 3 
	If	!(&(aCfgNF[SAliasHead] +'->'+ cP3+"TIPODOC") $ aCfgNF[ScFilRot])
		If nOpca == 5
			Help(" ",1,"LOCXNF0001",,&(aCfgNF[SAliasHead]+'->'+cP3+"ESPECIE")+"--->"+aEspecies[Ascan(aEspecies,{|x| aCfgNF[SAliasHead]+&(aCfgNF[SAliasHead]+'->'+cP3+"TIPO")$x[1]})][2],3,1)
		Else
			Help(" ",1,"LOCXNF0002",,&(aCfgNF[SAliasHead]+'->'+cP3+"ESPECIE")+"--->"+aEspecies[Ascan(aEspecies,{|x| aCfgNF[SAliasHead]+&(aCfgNF[SAliasHead]+'->'+cP3+"TIPO")$x[1]})][2],3,1)
		Endif
		Return .F.
	Endif	
	lFacImport:= (aCfgNf[SAliasHead]=="SF1") .and. AllTrim(SF1->F1_TIPO_NF) $ "123456789AB"
	If lIntegracao .And. !lFacImport .And. l103Class
		Aviso(STR0018,OemToAnsi(STR0158),{STR0021}) //"A classificacao e permitida somente para notas de importacao."
		Return .F.
	EndIf				
	If lIntegracao .And. (aCfgNF[SnTipo]==10 .Or. aCfgNF[SnTipo]==13 .Or. aCfgNF[SnTipo]==60) .And. lFacImport
		nOpca := If(Altera,nOpca,5)
		SD1->(MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
		If !Empty(SD1->D1_TES) .and. nOpca == 4
			Help("",1,"NFCLAS")
			Return .F.
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se Processo de Importação ja estiver encerrado não permitir movtos. //³ 
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SW6")
		DbSetOrder(1)
		If DbSeek(xFilial("SW6")+SF1->F1_HAWB)
			If !Empty(SW6->W6_DT_ENCE)
				Aviso(STR0018,STR0192,{STR0021})	// "Proceso encerrado!"
				Return .F.
			EndIf	
		EndIf
	EndIf	
Else
	If GetMV("MV_ULMES") >= dDataBase
     	Help( " ", 1, "FECHTO" )
      Return
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ha outras faturas de importacao para este processo a classificar ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc <> "BRA|CHI" .And. lLibImp .And. lFacImport .And. l103Class
	If SF1->F1_TIPO_NF == "5"
		lBloqImp	:=	.T.
	Endif
Endif

Private aBKPCfgNF		:=	AClone(a__CfgNf)
If Type("aPE") <> "A"
	Private aPE	    := Array(SnMaxPE,2)
Endif

If Type("nMoedaNf")!= "N"
	nMoedaNf := 1
EndIf

aCfgNf 		:= AClone(a__CfgNf)

cCadastro	:=	aCfgNf[ScDescri]                    
If Type("bFunAuto")!="B"   
	bFunAuto := {|| NIL }
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando array das moedas em uso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX	:=	1 To MoedFin()
	If (!Empty(GetMV("MV_MOEDA"+Alltrim(STR(nX)))))
		AAdd(aMoedas,Alltrim(STR(nX))+"="+GetMV("MV_MOEDA"+Alltrim(STR(nX))))
	Else
		Exit
	Endif
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada de Template para adicionar botoes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPeT :=	LocxPET(1)
If !Empty(cPET)
	If ValType(aUsButtons := ExecTemplate(cPeT, .F., .F.) ) == "A"
		AEval( aUsButtons, { |x| AAdd( aCfgNf[SaBotoes], x ) } )
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada para adicionar botoes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPe	:=	LocxPE(1)
If !Empty(cPE)
	If ValType(aUsButtons := ExecBlock(cPe, .F., .F.) ) == "A"
		AEval( aUsButtons, { |x| AAdd( aCfgNf[SaBotoes], x ) } )
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada antes da montagem da tela³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPeT := LocxPET(2)
If !Empty(cPeT)
	ExecTemplate(cPET,.F.,.F.,nOpca)
EndIf
cPe	:=	LocxPE(2)
If !Empty(cPe)
	Execblock(cPE,.F.,.F.,nOpca)
EndIf

cPeT := LocxPET(3)
If !Empty(cPET)
   __cExpF4 := ExecTemplate(cPET,.F.,.F.)
EndIf
cPe	:=	LocxPE(3)
If !Empty(cPE)
   __cExpF4 := ExecBlock(cPE,.F.,.F.)
EndIf


bDoRefresh  := {|| NIL }
bRefresh    := {|| Eval(bDoRefresh)} 
bListRefresh:= {|| (MaFisToCols(aHeader,aCols,,"MT100")),Iif(!lLocxAuto,(oLstSF3:Refresh(),oLstImp:Refresh()),Nil)}
bGDRefresh  := {|| NIL}
                           
cTipo := aCfgNF[ScTipoDoc]

//Utilizacao do numero correlativo de compras 
lUsaCor:=.F.
lUsaCor:=CORR_USO()
lUsaCor:=lUsaCor .And. Strzero(aCfgNF[SnTipo],2)$"07|09|10|12|13|14"  //ncp|ndp|nf

DbSelectArea("SX3")
DbSetOrder(2)
Do Case
	Case aCfgNf[SAliasHead]=="SF1"
		If cPaisLoc == "ARG" .And. SF1->(FieldPos("F1_ECF")) > 0 .And.;
           !aCfgNf[SlRemito] .And. IIf(Type("lFiscal")#"U",lFiscal,.F.)
			SX3->(MsSeek("F1_ECF"))
			cVld := "LocXVal('F1_ECF')"
			cVld += Iif(!Empty(X3_VALID)," .And. "+X3_VALID,"")+Iif(!Empty(X3_VLDUSER),Iif(!Empty(X3_VALID)," .And. ","")+X3_VLDUSER,"")
			AAdd(aCposNF,{X3Titulo(),"F1_ECF", X3_PICTURE, X3_TAMANHO, X3_DECIMAL, cVld, X3_USADO, X3_TIPO, "SF1", X3_CONTEXT,,,,,"lCFiscal := Iif(M->F1_ECF<>'1',.F.,.T.)", X3_F3})           			
		EndIF 
		
		If aCfgNf[ScCliFor]=="SA1"
			cVld:=LocX3Valid("F2_CLIENTE")
			cVld+=IIf(!Empty(cVld)," .And. ","") + "Posicione('" + aCfgNF[ScCliFor] + "',1,xFilial('" + aCfgNF[ScCliFor] + "')+&(__ReadVar),'" + cP1 + "COD') == &(__ReadVar)"
			cVld+=IIf(!Empty(cVld)," .And. ","") + "SetVar('F1_FORNECE')"+" .and. LxA103VFold('NF_CODCLIFOR',M->F1_FORNECE)"
			cVld+=IIf(!Empty(cVld)," .And. ","")  +"ExistCpo('"+ aCfgNf[ScCliFor]+"',M->F1_FORNECE)" 
			bVld	:=	{}
			AAdd(aCposNF,{X3Titulo(),"F1_FORNECE",	X3_PICTURE,	X3_TAMANHO,	X3_DECIMAL, cVld, X3_USADO,X3_TIPO, "SF1", X3_CONTEXT,,,,,,X3_F3})
		Else
			//Inclui os campos que sao exclusivos do remito de Transferencia.
			If aCfgNf[SlRemito] .And. lInclui .And. aCfgNf[SnTipo] == 64 
				AAdd(aCposNF,{STR0177,'F1_FILORIG',"@!",LEN(SM0->M0_CODFIL),,"NfTrfOri(M->F1_FILORIG)",,'C',,,,,,,,'SM0'})
    	      	cWhen := ".F."
 	        EndIf
			cVld:=LocX3Valid("F1_FORNECE")
			cVld+=IIf(!Empty(cVld)," .And. ","") + "Posicione('" + aCfgNF[ScCliFor] + "',1,xFilial('" + aCfgNF[ScCliFor] + "')+&(__ReadVar),'" + cP1 + "COD') == &(__ReadVar)"
			cVld+=IIf(!Empty(cVld)," .And. ","") + "SetVar('F1_FORNECE')"+" .and. LxA103VFold('NF_CODCLIFOR',M->F1_FORNECE)"
			cVld+=IIf(!Empty(cVld)," .And. ","") + "ExistCpo('"+ aCfgNf[ScCliFor]+"',M->F1_FORNECE)" + ".And. AtuCliFor()"
			AAdd(aCposNF,{,"F1_FORNECE",,,,cVld,,,,,,,,,,,"!(l103Visual .Or. l103Class .Or. " + IIF(aCfgNf[SnTipo] == 64,'.T.','.F.')+")"})
		EndIf
		cVld := LocX3Valid("F1_LOJA")
		cVld += IIf(!Empty(cVld)," .And. ","") + "SetVar('F1_LOJA')"+" .and. LxA103VFold('NF_LOJA',M->F1_LOJA)"
		cVld += IIf(!Empty(cVld)," .And. ","") + "LocXVal('F1_LOJA')"+".and. ExistCpo('"+ aCfgNf[ScCliFor]+"',M->F1_FORNECE+M->F1_LOJA)" + ".And. AtuCliFor()"
		AAdd(aCposNF,{,"F1_LOJA",,,,cVld,,,,,,,,,,,"!(l103Visual .Or. l103Class .Or. " + IIF(aCfgNf[SnTipo] == 64,'.T.','.F.')+")"})
		
		SX3->(MsSeek(cP1+"NOME"))
		AAdd(aCposNF,{X3Titulo(),"cNome",	X3_PICTURE,	X3_TAMANHO,	X3_DECIMAL, cVld, X3_USADO,X3_TIPO, X3_ARQUIVO, X3_CONTEXT,"Posicione('"+ aCfgNf[ScCliFor]+"',1,xFilial('"+ aCfgNf[ScCliFor]+"')+M->F1_FORNECE+M->F1_LOJA,cP1+ 'NOME')",,,,,,".F."})
		
		cVld:=LocX3Valid("F1_SERIE")
		cVld+=IIf(!Empty(cVld)," .And. ","") +"AtuNumIt()"
		cVld+=IIf(!Empty(cVld)," .And. ","") +"LocXVal('F1_SERIE')"
		cVld+=IIf(!Empty(cVld)," .And. ","") +  "LocxValNum()"

        If cPaisLoc == "ARG"
			If aCfgNf[SlFormProp] .And. SF1->(FieldPos("F1_ECF")) > 0 .And. !aCfgNf[SlRemito] .And.;
			   IIf(Type("lFiscal")#"U",lFiscal,.F.)
				cWhen := "M->F1_ECF <> '1'"
			Else
				cWhen := "!(l103Visual .Or. l103Class .Or. " + IIF(aCfgNf[SnTipo] == 64,'.T.','.F.')+")"+ " .and. Iif(lFuncAtual,Iif(lAltSerie,.T.,Iif(!Empty(M->F1_SERIE),.F.,.T.)),.T.)"
			EndIf
			AAdd(aCposNF,{,"F1_SERIE",,,,cVld,,,,,,,,,,IIf(aCfgNf[SlFormProp],"01",),cWhen}) 
		Else
			AAdd(aCposNF,{,"F1_SERIE",,,,cVld,,,,,,,,,,IIf(aCfgNf[SlFormProp],"01",),"!(l103Visual .Or. l103Class .Or. " + IIF(aCfgNf[SnTipo] == 64,'.T.','.F.')+")"}) 	
		EndIf	
		
		cVld:=LocX3Valid("F1_DOC")
		cVld+=IIf(!Empty(cVld)," .And. ","") + "AtuNumIt()"    
		If ( Type("lLocxAuto") == "U" .Or. !lLocxAuto )
			cVld+=IIf(!Empty(cVld)," .And. ","") + "EnablePanel()"
		Endif
		cVld+=IIf(!Empty(cVld)," .And. ","") +  "LocXVal('F1_DOC')"
	    cVld+=IIf(!Empty(cVld)," .And. ","") +  "LocxValNum()"
	    If cPaisLoc == "ARG" .And. SF1->(FieldPos("F1_ECF")) > 0 .And. !aCfgNf[SlRemito] .And.;
  	       IIf(Type("lFiscal")#"U",lFiscal,.F.)
	    	cWhen := If(lInclui.And.aCfgNf[SlFormProp],"Substr(cAcesso,50,1)=='S' .And. M->F1_ECF <> '1'","!(l103Visual .Or. l103Class .Or. " + IIF(aCfgNf[SnTipo] == 64,'.T.','.F.')+")")+" .And. "+ IIf(aCfgNF[SnTipo]== 60 .Or. aCfgNF[SnTipo]== 62,IIf(lChange,".T.",".F."),".T.")
	    Else
 			cWhen := If(lInclui.And.aCfgNf[SlFormProp],"Substr(cAcesso,50,1)=='S'","!(l103Visual .Or. l103Class .Or. " + IIF(aCfgNf[SnTipo] == 64,'.T.','.F.')+")")+" .And. "+ IIf(aCfgNF[SnTipo]== 60 .Or. aCfgNF[SnTipo]== 62,IIf(lChange,".T.",".F."),".T.")
	    EndIf
		AAdd(aCposNF,{,"F1_DOC",,,,cVld,,,,,,,,,,,cWhen})
		
		cVld:=LocX3Valid("F1_NATUREZ")
		cVld+=IIf(!Empty(cVld)," .And. "," ") +"LocXVal('F1_NATUREZ')"
		AAdd(aCposNF,{,"F1_NATUREZ",,,,cVld,,,,,,,,,,"SED","!(l103Visual .Or. l103Class)"})
		AAdd(aCposNF,{,"F1_ESPECIE",,,,,,,,,IIF(lInclui,"aCfgNf[" + AllTrim(Str(ScEspecie)) + "]",),,,,,,".F."})
		
		AAdd(aCposNF,{,"F1_EMISSAO",,,,"SetVar('F1_EMISSAO')"+" .and. !aCfgNf["+AllTrim(Str(SlFormProp)+ "] .Or. M->F1_EMISSAO == dDataBase"),,,,,,,,,,,"!(l103Visual .Or. l103Class .Or. " + IIF(aCfgNf[SnTipo] == 64,'.T.','.F.')+") .And. "+ IIf(aCfgNf[SlFormProp]== .T.,'.F.','.T.')})
		
		If ! aCfgNf[SlFormProp] 
			AAdd(aCposNF,{,"F1_DTDIGIT",,,,,,,,,,,,,,"",".F."})
		EndIf			
		AAdd(aCposNF,{,"F1_MOEDA"  ,,,,"LocXVal('F1_MOEDA')",,,,,,,,,"LocXVal('F1_MOEDA')",,"!(l103Visual .Or. l103Class .Or. " + IIF(aCfgNf[SnTipo] == 64,'.T.','.F.')+")",,,.T.,aMoedas,{|x| x:nAt}})
		cVld:=LocX3Valid("F1_TXMOEDA")
		cVld+=IIf(!Empty(cVld)," .And. "," ") + "LocXVal('F1_TXMOEDA')"
		AAdd(aCposNF,{,"F1_TXMOEDA",,,,cVld,,,,,,,,,,,"!(l103Visual .Or. l103Class)"})

		//Inclui os campo define se a devolucao devera gerar pedido de venda                           
		If aCfgNf[ScTipoDoc] == "D" .And. aCfgNf[SnTipo] <> 63
			If !ExistBlock("MT46205")
				AAdd(aCposNF,{,"F1_GERAPED"  ,,,,,,,,,,,,,"Pertence('12')",,"(!l103Class)",,,.T.,{STR0135,STR0136},,{|| M->F1_GERAPED := '2' } } ) //'1=Sim'###'2=Nao'
			Endif
		Endif	                          
		//Inclui os campos que sao exclusivos do remito.                                                 
		If aCfgNf[SlRemito]
			If aCfgNf[ScTipoDoc] == "D"
				nAprovar	:=	GETMV("MV_APRVDEV",.F.,1) 
				AAdd(aCposNF,{STR0137,"F1_APRVDEV",,1,,"Pertence('12')",,"C",,,,,,,,,If(nAprovar == 2,'.T.','.F.'),,,.T.,{STR0135,STR0136},,{|| M->F1_APRVDEV := If(nAprovar==3,'1','2')} } ) //'Aprov. Dev. ?'###'1=Sim'###'2=Nao'
			Endif	                          
		Endif		                          
		
		If lUsaCor  //numero correlativo
			AAdd(aCposNF,{,"F1_NUMCOR",,,,"CORR_VERIF(M->F1_DTDIGIT,M->F1_NUMCOR,.T.)",,,,,})
		EndIf
                  
		//Exibe o campo para que seja informado o valor da retencao de SUSS...
		If cPaisLoc == "ARG" .And. SubStr(cAgente,6,1) == "S" .And.;
		   SF1->(FieldPos("F1_VALSUSS")) > 0 .And. aCfgNF[SnTipo] == 10
			SX3->(MsSeek("F1_VALSUSS"))
			AAdd(aCposNF,{X3Titulo(),"F1_VALSUSS",	X3_PICTURE,	X3_TAMANHO,	X3_DECIMAL, cVld, X3_USADO,X3_TIPO, "SF1", X3_CONTEXT,,,,,,X3_F3})
		EndIf   
		
		If cPaisLoc == "ARG" .And. SF1->(FieldPos("F1_CAI")) > 0 .And.;
           SF1->(FieldPos("F1_VENCAI")) > 0 .And. SF1->(FieldPos("F1_QTDEFOL")) > 0 .And.;
           !aCfgNf[SlRemito] .And. !aCfgNF[SlFormProp] 

			SX3->(MsSeek("F1_CAI"))
			cVld := Iif(!Empty(X3_VALID),X3_VALID,"")+Iif(!Empty(X3_VLDUSER),Iif(!Empty(X3_VALID)," .And. ","")+X3_VLDUSER,"")
			AAdd(aCposNF,{X3Titulo(),"F1_CAI",	X3_PICTURE,	X3_TAMANHO,	X3_DECIMAL, cVld, X3_USADO, X3_TIPO, "SF1", X3_CONTEXT,,,,,, X3_F3})           

			SX3->(MsSeek("F1_VENCAI"))                                      
			cVld := Iif(!Empty(X3_VALID),X3_VALID,"")+Iif(!Empty(X3_VLDUSER),Iif(!Empty(X3_VALID)," .And. ","")+X3_VLDUSER,"")
			AAdd(aCposNF,{X3Titulo(),"F1_VENCAI", X3_PICTURE, X3_TAMANHO, X3_DECIMAL, cVld, X3_USADO, X3_TIPO, "SF1", X3_CONTEXT,,,,,, X3_F3})           
	
			SX3->(MsSeek("F1_QTDEFOL"))                                      
			cVld := Iif(!Empty(X3_VALID),X3_VALID,"")+Iif(!Empty(X3_VLDUSER),Iif(!Empty(X3_VALID)," .And. ","")+X3_VLDUSER,"")
			AAdd(aCposNF,{X3Titulo(),"F1_QTDEFOL", X3_PICTURE, X3_TAMANHO, X3_DECIMAL, cVld, X3_USADO, X3_TIPO, "SF1", X3_CONTEXT,,,,,, X3_F3})           
  		EndIf
		//Exibe o campo para que seja informada Provincia de entrega ou prest. do servico...
		If cPaisLoc == "ARG" .And. SF1->(FieldPos("F1_PROVENT")) > 0 .And.;
		   aCfgNF[SnTipo] <= 10 .And. aCfgNF[SnTipo] >= 6

			SX3->(MsSeek("F1_PROVENT"))
			cVld := Iif(!Empty(X3_VALID),X3_VALID,"")+Iif(!Empty(X3_VLDUSER),Iif(!Empty(X3_VALID)," .And. "+X3_VLDUSER,X3_VLDUSER),"")
			AAdd(aCposNF,{X3Titulo(),"F1_PROVENT",	X3_PICTURE,	X3_TAMANHO,	X3_DECIMAL, cVld, X3_USADO,X3_TIPO, "SF1", X3_CONTEXT,,,,,,X3_F3})
  		EndIf
		
		If !(lInclui)
			cNFiscal	:=	SF1->F1_DOC
			cSerie		:=	SF1->F1_SERIE
			nTaxa		:=	SF1->F1_TXMOEDA
			nMoedaNF	:=	SF1->F1_MOEDA
		Endif
	Case aCfgNf[SAliasHead]=="SF2"
		If cPaisLoc == "ARG" .And. SF2->(FieldPos("F2_ECF")) > 0 .And.;
           !aCfgNf[SlRemito] .And. IIf(Type("lFiscal")#"U",lFiscal,.F.)
			SX3->(MsSeek("F2_ECF"))
			cVld := "LocXVal('F2_ECF')"
			cVld += Iif(!Empty(X3_VALID)," .And. "+X3_VALID,"")+Iif(!Empty(X3_VLDUSER),Iif(!Empty(X3_VALID)," .And. ","")+X3_VLDUSER,"")
			AAdd(aCposNF,{X3Titulo(),"F2_ECF", X3_PICTURE, X3_TAMANHO, X3_DECIMAL, cVld, X3_USADO, X3_TIPO, "SF2", X3_CONTEXT,,,,, "lCFiscal := Iif(M->F2_ECF<>'S',.F.,.T.)", X3_F3})           			
		EndIF 

		If aCfgNf[ScCliFor]=="SA1"
			cVld:=LocX3Valid("F2_CLIENTE")
			cVld+=IIf(!Empty(cVld)," .And. ","") + "Posicione('" + aCfgNF[ScCliFor] + "',1,xFilial('" + aCfgNF[ScCliFor] + "')+&(__ReadVar),'" + cP1 + "COD') == &(__ReadVar)"
			cVld+=If(!Empty(cVld)," .And. "," ")+"LxA103VFold('NF_CODCLIFOR',M->F2_CLIENTE)"
			cVld+=IIf(!Empty(cVld)," .And. ","")  + "ExistCpo('"+ aCfgNf[ScCliFor]+"',M->F2_CLIENTE)" + ".And. AtuCliFor()"
			AAdd(aCposNF,{,"F2_CLIENTE",,,,cVld})
		Else
			//Inclui os campos que sao exclusivos do remito de Transferencia.
			If aCfgNf[SlRemito].And. lInclui .And. aCfgNf[SnTipo] == 54 
				AAdd(aCposNF,{STR0174,'F2_FILDEST',"@!",LEN(SM0->M0_CODFIL),,"NfFilDest(M->F2_FILDEST) .And. NFGrpDep(M->F2_CLIENTE,M->F2_LOJA) .And. LocXVal('F2_LOJA')",,'C',,,,,,,,'SM0'})
    	      	cWhen := ".F."
	         EndIf
			cVld:=LocX3Valid("F1_FORNECE")
			cVld+=IIf(!Empty(cVld)," .And. ","") + "Posicione('" + aCfgNF[ScCliFor] + "',1,xFilial('" + aCfgNF[ScCliFor] + "')+&(__ReadVar),'" + cP1 + "COD') == &(__ReadVar)"
			cVld+=If(!Empty(cVld)," .and. "," ")+"LxA103VFold('NF_CODCLIFOR',M->F2_CLIENTE)"
			cVld+=IIf(!Empty(cVld)," .And. ","") + "ExistCpo('"+ aCfgNf[ScCliFor]+"',M->F2_CLIENTE)" + ".And. AtuCliFor()"
			SX3->(MsSeek("F1_FORNECE"))
			AAdd(aCposNF,{X3Titulo(),"F2_CLIENTE",X3_PICTURE,X3_TAMANHO,X3_DECIMAL,cVld,X3_USADO,X3_TIPO,"SF2",X3_CONTEXT,,,,,,X3_F3,cWhen})
		EndIf
		cVld:=LocX3Valid("F2_LOJA")
		cVld+=If(!Empty(cVld)," .and. "," ")+"LxA103VFold('NF_LOJA',M->F2_LOJA)"
		cVld+=IIf(!Empty(cVld)," .And. ","") + "LocXVal('F2_LOJA') .And. AtuCliFor()" 
		If aCfgNf[SlRemito] .And. aCfgNf[SnTipo] == 54
			cVld+=IIf(!Empty(cVld)," .And. ","") + "NFGrpDep(M->F2_CLIENTE,M->F2_LOJA)"
		EndIf
		AAdd(aCposNF,{,"F2_LOJA",,,,cVld,,,,,,,,,,,cWhen})
		SX3->(MsSeek(cP1+"NOME"))
		AAdd(aCposNF,{X3Titulo(),"cNome",	X3_PICTURE,	X3_TAMANHO,	X3_DECIMAL, LocX3VALID(), X3_USADO,X3_TIPO, X3_ARQUIVO, X3_CONTEXT,"Posicione('"+ aCfgNf[ScCliFor]+"',1,xFilial('"+ aCfgNf[ScCliFor]+"')+M->F2_CLIENTE+M->F2_LOJA,cP1+'NOME')",,,,,,".F."})
		
		cVld:=LocX3Valid("F2_SERIE")
		cVld+=IIf(!Empty(cVld)," .And. "," ") +"LocXVal('F2_SERIE')"
        cVld+=IIf(!Empty(cVld)," .And. ","") +  "LocxValNum()"
        If cPaisLoc == "ARG"
			If aCfgNf[SlFormProp] .And. SF2->(FieldPos("F2_ECF")) > 0 .And. !aCfgNf[SlRemito] .And.;
			   IIf(Type("lFiscal")#"U",lFiscal,.F.)
				cWhen := "M->F2_ECF <> 'S'"
			Else
				cWhen := "!l103Visual .and. Iif(lFuncAtual,Iif(lAltSerie,.T.,Iif(!Empty(M->F2_SERIE),.F.,.T.)),.T.)"
			EndIf			
			AAdd(aCposNF,{,"F2_SERIE",,,,cVld,,,,,,,,,,IIf(aCfgNf[SlFormProp],"01",),cWhen})
		Else
			AAdd(aCposNF,{,"F2_SERIE",,,,cVld,,,,,,,,,,IIf(aCfgNf[SlFormProp],"01",)})
		EndIf	
		
		cVld	:=	LocX3Valid("F2_DOC")
		cVld	+=	IIf(!Empty(cVld)," .And. ","") + "AtuNumIt()"
		If ( Type("lLocxAuto") == "U" .Or. !lLocxAuto )
			cVld+=IIf(!Empty(cVld)," .And. ","") + "EnablePanel()"
		Endif

		cVld	+=	IIf(!Empty(cVld)," .And. ","")+ " LocXVal('F2_DOC')"
		cVld	+=	IIf(!Empty(cVld)," .And. ","") +  "LocxValNum()"
	    If cPaisLoc == "ARG" .And. SF1->(FieldPos("F1_ECF")) > 0 .And. !aCfgNf[SlRemito] .And.;
	       IIf(Type("lFiscal")#"U",lFiscal,.F.)
	    	cWhen := If(lInclui.And.aCfgNf[SlFormProp],"Substr(cAcesso,50,1)=='S' .And. M->F2_ECF <> 'S'",)
	    Else
 			cWhen := If(lInclui.And.aCfgNf[SlFormProp],"Substr(cAcesso,50,1)=='S'",)
	    EndIf
		AAdd(aCposNF,{,"F2_DOC",,,,cVld,,,,,,,,,,,cWhen})

		AAdd(aCposNF,{,"F2_NATUREZ",,,,,,,,,,,,,,"SED"})

		//Inclui os campos que sao exclusivos do remito de Transferencia.
		If aCfgNf[SlRemito].And. lInclui .And. aCfgNf[SnTipo] == 54 
			aCposExt := CposToHead({'D2_LOCDEST','D2_TESENT'})
			aSize(aCposExt[1],12)
			aSize(aCposExt[2],12)
			aCposExt[1][12] := 16  // Define a prdem do campo
			aCposExt[2][12] := 10  // Define a prdem do campo
			
			cVld := LocX3VALID('D2_TESENT')
			If !Empty(cVld)
				cVld := "(" + cVld + ") .And. "
			EndIf
			cVld += "NFVldTES()"
			aCposExt[2][06] := cVld

			cVld := LocX3VALID('F2_GRPDEP')
			If !Empty(cVld)
				cVld := "(" + cVld + ") .And. "
			EndIf
			cVld += "NFVldDep()"
			AAdd(aCposNF,{,"F2_GRPDEP",,,,cVld})
			
			If SF2->(FieldPos("F2_TIPORET")) == 0
				AAdd(aCposNF,{STR0172,"F2_TIPORET",,1,,"Pertence('1|2| ')",,"C",,,,,.T.,,,,"cTipoRet=='3'",,,.T.,{' ',STR0170,STR0171},,{|| IIf(cTipoRet=='3',' ',cTipoRet) } } ) //
			Else
				cVld := LocX3VALID("F2_TIPORET")
				If !Empty(cVld)
					cVld := "Pertence('1|2| ')"
				EndIf			                            
				AAdd(aCposNF,{,"F2_TIPORET",,,,cVld,,,,,,,,,,,})
			EndIf
		Endif	                          

		AAdd(aCposNF,{,"F2_ESPECIE",,,,,,,,,IIf(lInclui,"aCfgNf[" + AllTrim(Str(ScEspecie)) + "]",),,,,,"",".F."})
		AAdd(aCposNF,{,"F2_EMISSAO",,,,"(!aCfgNf["+AllTrim(Str(SlFormProp)+ "].Or. M->F2_EMISSAO == dDataBase) .And. SetVar('F2_EMISSAO')"),,,,,,,,,,,IIf(aCfgNf[SlFormProp]== .T.,'.F.','.T.')})
		
		If  ( SF2->(FieldPos("F2_TABELA")) > 0 ) .And. ( Type("cFunName") == "C" ) .And. ( cFunName == "MATA467N" )
			AAdd(aCposNF,{,"F2_TABELA",,,,,,,,,,,,,,"DA0",".T."})
		EndIf					
		If  SF2->(FieldPos("F2_DTDIGIT")) > 0 .And.  ! aCfgNf[SlFormProp]
			AAdd(aCposNF,{,"F2_DTDIGIT",,,,,,,,,,,,,,"",".F."})
		EndIf			
		
		//Vendedores soh em faturamento
		If aCfgNf[ScCliFor]=="SA1"
			For nX := 1 to Fa440CntVen()
				cVld := LocX3VALID("F2_VEND"+AllTrim(Str(nX)))
				If !Empty(cVld)
					cVld := "(" + cVld + ") .And. "
				EndIf
				cVld += "NFComisTot(" + AllTrim(Str(nX)) + ")"
				AAdd(aCposNF,{,"F2_VEND"+AllTrim(Str(nX)),,,,cVld})
			Next nX
		Endif
		AAdd(aCposNF,{,"F2_MOEDA"  ,,,,"LocXVal('F2_MOEDA')",,,,,,,,,"LocXVal('F2_MOEDA')",,,,,.T.,aMoedas,{|x| x:nAt}})
		cVld	:=	LocX3Valid("F2_TXMOEDA")
		cVld	+=	IIf(!Empty(cVld)," .And. "," ") + "LocXVal('F2_TXMOEDA')"
		AAdd(aCposNF,{,"F2_TXMOEDA",,,,cVld})
		
		If lUsaCor  //numero correlativo
			AAdd(aCposNF,{,"F2_NUMCOR",,,,"CORR_VERIF(If(FieldPos('F2_DTDIGIT')>0,M->F2_DTDIGIT,M->F2_EMISSAO),M->F2_NUMCOR,.T.)",,,,,})
		EndIf

		//Inclui os campos que sao exclusivos do remito.                                                 
		If aCfgNf[SlRemito] .And. aCfgNf[ScTipoDoc] == "N"
			AAdd(aCposNF,{,"F2_TIPOREM"} )
		Endif	                          
		
		If cPaisLoc == "ARG" .And. SF2->(FieldPos("F2_CAI")) > 0 .And.;
           SF2->(FieldPos("F2_VENCAI")) > 0 .And. SF2->(FieldPos("F2_QTDEFOL")) > 0 .And.;
		   !aCfgNf[SlRemito] .And. !aCfgNF[SlFormProp] 

			SX3->(MsSeek("F2_CAI"))
			cVld := Iif(!Empty(X3_VALID),X3_VALID,"")+Iif(!Empty(X3_VLDUSER),Iif(!Empty(X3_VALID)," .And. "+X3_VLDUSER,X3_VLDUSER),"")
			AAdd(aCposNF,{X3Titulo(),"F2_CAI",	X3_PICTURE,	X3_TAMANHO,	X3_DECIMAL, cVld, X3_USADO, X3_TIPO, "SF2", X3_CONTEXT,,,,,, X3_F3})           

			SX3->(MsSeek("F2_VENCAI"))                                      
			cVld := Iif(!Empty(X3_VALID),X3_VALID,"")+Iif(!Empty(X3_VLDUSER),Iif(!Empty(X3_VALID)," .And. "+X3_VLDUSER,X3_VLDUSER),"")
			AAdd(aCposNF,{X3Titulo(),"F2_VENCAI", X3_PICTURE, X3_TAMANHO, X3_DECIMAL, cVld, X3_USADO, X3_TIPO, "SF2", X3_CONTEXT,,,,,, X3_F3})           

			SX3->(MsSeek("F2_QTDEFOL"))                                      
			cVld := Iif(!Empty(X3_VALID),X3_VALID,"")+Iif(!Empty(X3_VLDUSER),Iif(!Empty(X3_VALID)," .And. "+X3_VLDUSER,X3_VLDUSER),"")
			AAdd(aCposNF,{X3Titulo(),"F2_QTDEFOL", X3_PICTURE, X3_TAMANHO, X3_DECIMAL, cVld, X3_USADO, X3_TIPO, "SF2", X3_CONTEXT,,,,,, X3_F3})           
  		EndIf
  		
		//Exibe o campo para que seja informada Provincia de entrega ou prest. do servico...
		If cPaisLoc == "ARG" .And. SF2->(FieldPos("F2_PROVENT")) > 0 .And.;
		   aCfgNF[SnTipo] <= 10 .And. aCfgNF[SnTipo] >= 6

			SX3->(MsSeek("F2_PROVENT"))
			cVld := Iif(!Empty(X3_VALID),X3_VALID,"")+Iif(!Empty(X3_VLDUSER),Iif(!Empty(X3_VALID)," .And. "+X3_VLDUSER,X3_VLDUSER),"")
			AAdd(aCposNF,{X3Titulo(),"F2_PROVENT",	X3_PICTURE,	X3_TAMANHO,	X3_DECIMAL, cVld, X3_USADO,X3_TIPO, "SF2", X3_CONTEXT,,,,,,X3_F3})
		EndIf   
		If !(lInclui)
			cNFiscal	:=	SF2->F2_DOC
			cSerie	:=	SF2->F2_SERIE
			nTaxa		:=	SF2->F2_TXMOEDA
			nMoedaNF	:=	SF2->F2_MOEDA
		Endif
	OtherWise
		aCfgNF	:=	aClone(aBKPCfgNF)
		NFSetPrv(aCfgNF)
		SetKey(VK_F12,bSavF12)
		Return .F.
EndCase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando array dos objetos utilizados na tela da Nota Fiscal³
// ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
AAdd(aObjsNF,{"oFldRodape","TFolder():New("+Str(aPosFold[1])+","+Str(aPosFold[2])+",{'" + STR0026 + "','" + STR0027 + "','" + STR0028 + "','" + STR0029 + "','" + STR0030 + "','" + STR0031 + "'" + IIf(aCfgNF[SnTipo] == 10, ",'" + STR0130 + "'","") + "},{'HEADER'},,,,,.T.,.F.,"+Str(aPosFold[3])+","+Str(aPosFold[4])+",)",1}) //'Totais'###'Inf. Fornecedor/Cliente'###'Despesas'###'Duplicatas'###'Livros Fiscais'###'Impostos'###'Caixinha'
//AAdd(aObjsNF,{"oFldRodape","TFolder():New(132,002,{'" + STR0026 + "','" + STR0027 + "','" + STR0028 + "','" + STR0029 + "','" + STR0030 + "','" + STR0031 + "'" + IIf(aCfgNF[SnTipo] == 10, ",'" + STR0130 + "'","") + "},{'HEADER'},,,,,.T.,.F.,315,074,)",1}) //'Totais'###'Inf. Fornecedor/Cliente'###'Despesas'###'Duplicatas'###'Livros Fiscais'###'Impostos'###'Caixinha'

AAdd(aObjsNF,{"aoSbx"     ,"Array(7)",1})
AAdd(aObjsNF,{"aoSbx[1]"  ,"TScrollBox():New(oFldRodape:aDialogs[1], 000,000,61,313,.T.,.T.,.F.)",1})
AAdd(aObjsNF,{"Aux"       ,"aoSbx[1]:Disable()",1})
AAdd(aObjsNF,{"oBSomaItens","TotalQtd(aoSbx[1],{04,203,107,37})" ,1})//Browse de totalizacao
AAdd(aObjsNF,{"aoSbx[2]"  ,"TScrollBox():New(oFldRodape:aDialogs[2], 000,000,61,313,.T.,.T.,.F.)",1})
AAdd(aObjsNF,{"aoSbx[3]"  ,"TScrollBox():New(oFldRodape:aDialogs[3], 000,000,61,313,.T.,.T.,.F.)",1})
AAdd(aObjsNF,{"aoSbx[4]"  ,"TScrollBox():New(oFldRodape:aDialogs[4], 000,000,61,313,.T.,.T.,.F.)",1})
AAdd(aObjsNF,{"aoSbx[5]"  ,"TScrollBox():New(oFldRodape:aDialogs[5], 000,000,61,313,.T.,.T.,.F.)",1})
AAdd(aObjsNF,{"aoSbx[6]"  ,"TScrollBox():New(oFldRodape:aDialogs[6], 000,000,61,313,.T.,.T.,.F.)",1})
If aCfgNF[SnTipo] == 10 
	AAdd(aObjsNF,{"aoSbx[7]"  ,"TScrollBox():New(oFldRodape:aDialogs[7], 000,000,61,313,.T.,.T.,.F.)",1})
EndIf
AAdd(aObjsNF,{"oLine1"	   ,"TGroup():New(43,4,44,307,'',aoSbx[1],,,.T.)",1})
AAdd(aObjsNF,{"oLine2"	   ,"TGroup():New(43,4,44,307,'',aoSbx[3],,,.T.)",1})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando array de configuracoes do Rodape³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aCposRodape,{,cP3+"DESPESA",,12,,,,,,,IIf(lInclui,"MaFisRet(,'NF_DESPESA')" ,),,,"aoSbx[1]",,,".F.",005,040})
AAdd(aCposRodape,{,cP3+"DESCONT",,12,,,,,,,IIf(lInclui,"MaFisRet(,'NF_DESCONTO')",),,,"aoSbx[1]",,,".F.",005,140})
AAdd(aCposRodape,{,cP3+"FRETE"  ,,12,,,,,,,IIf(lInclui,"MaFisRet(,'NF_FRETE')"   ,),,,"aoSbx[1]",,,".F.",018,040})
AAdd(aCposRodape,{,cP3+"SEGURO" ,,12,,,,,,,IIf(lInclui,"MaFisRet(,'NF_SEGURO')"  ,),,,"aoSbx[1]",,,".F.",018,140})
AAdd(aCposRodape,{,cP3+"VALMERC",,12,,,,,,,IIf(lInclui .Or. l103Class .Or.(aCfgNF[SAliasHead]=="SF1" .And.Empty(&(aCfgNF[SAliasHead] +"->"+cP3+"STATUS"))),"MaFisRet(,'NF_VALMERC')" ,),,,"aoSbx[1]",,,".F.",031,140})
AAdd(aCposRodape,{,cP3+"VALBRUT",,12,,,,,,,IIf(lInclui .Or. l103Class .Or.(aCfgNF[SAliasHead]=="SF1" .And.Empty(&(aCfgNF[SAliasHead] +"->"+cP3+"STATUS"))),"MaFisRet(,'NF_TOTAL')"   ,),,,"aoSbx[1]",,,".F.",047,140})
SX3->(dbSetOrder(2))
SX3->(DBSeek(Right(aCfgNF[SAliasCols],2)+"_QUANT"))
AAdd(aCposRodape,{RetTitle("B1_QTDACUM"),"nTotQtIte",PesqPict("SD1","D1_QUANT"),X3_TAMANHO,X3_DECIMAL,,,X3_TIPO,X3_ARQUIVO,,,,,"aoSbx[1]",,,".F.",047,253,,,,{||0}}) //Get do total de itens
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Informacoes do Fornecedor/Cliente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCont := "Posicione('" + aCfgNf[ScCliFor] + "',1,xFilial('" + aCfgNf[ScCliFor] + "') + M->" + IIf(aCfgNf[SAliasHead]=="SF2","F2_CLIENTE","F1_FORNECE") + " + M->" + cP3 + "LOJA,'"
AAdd(aCposRodape,{,cP1+"NOME"   ,,31,,,,,,,cCont + cP1 + "NOME')"  ,,,"aoSbx[2]",,,".F.",005,040})
AAdd(aCposRodape,{,cP1+"TEL"    ,,14,,,,,,,cCont + cP1 + "TEL')"   ,,,"aoSbx[2]",,,".F.",005,235})
AAdd(aCposRodape,{,cP1+"PRICOM" ,,07,,,,,,,cCont + cP1 + "PRICOM')",,,"aoSbx[2]",,,".F.",018,040})
AAdd(aCposRodape,{,cP1+"ULTCOM" ,,07,,,,,,,cCont + cP1 + "ULTCOM')",,,"aoSbx[2]",,,".F.",018,136})
AAdd(aCposRodape,{,cP1+"CGC"    ,,14,,,,,,,cCont + cP1 + "CGC')"   ,,,"aoSbx[2]",,,".F.",018,235})
AAdd(aCposRodape,{,cP1+"END"    ,,31,,,,,,,cCont + cP1 + "END')"   ,,,"aoSbx[2]",,,".F.",031,040})
AAdd(aCposRodape,{,cP1+"EST"    ,,10,,,,,,,cCont + cP1 + "EST')"   ,,,"aoSbx[2]",,,".F.",031,235})
If aCfgNf[ScCliFor] ==	'SA1'
	AAdd(aObjsNF	 ,{"oBtnFin"	   ,"TButton():New(43,36,'"+STR0144+"',aoSbx[2],{|| Iif(Pergunte('FIC010',.T.),FC010Con('"+aCfgNf[ScCliFor] +"',"+aCfgNf[ScCliFor] +"->(Recno()),3),Nil) },48,12,,,,.T.,,,,{|| !Empty("+cP1+"NOME)})",1})
Else
	AAdd(aObjsNF	 ,{"oBtnFin"	   ,"TButton():New(43,36,'"+STR0144+"',aoSbx[2],{|| A103TOFC030(IIf('"+cTipo+"'$'DB','S','E')) },48,12,,,,.T.,,,,{|| !Empty("+cP1+"NOME)})",1})
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Folder de Despesas acessorias³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//So permite que os campos de despesas acessorias sejam preenchidos caso nao seja
//uma factura de frete ou despesa...
AAdd(aCposRodape,{,cP3+"DESPESA",,12,,"LxA103VFold('NF_DESPESA' ,M->"+cP3+"DESPESA)",,,,,,,,"aoSbx[3]",,,Iif(aCfgNF[SlConFrDp][1].Or.aCfgNF[SlConFrDp][2],".F.",".T."),005,045})
AAdd(aCposRodape,{,cP3+"DESCONT",,12,,"LxA103VFold('NF_DESCONTO',M->"+cP3+"DESCONT)",,,,,IIf(lInclui,"MaFisRet(,'NF_DESCONTO')",),,,"aoSbx[3]",,,,005,200})
AAdd(aCposRodape,{,cP3+"FRETE"  ,,12,,"LxA103VFold('NF_FRETE'   ,M->"+cP3+"FRETE)"  ,,,,,,,,"aoSbx[3]",,,Iif(aCfgNF[SlConFrDp][1].Or.aCfgNF[SlConFrDp][2],".F.",".T."),018,045})
AAdd(aCposRodape,{,cP3+"SEGURO" ,,12,,"LxA103VFold('NF_SEGURO'  ,M->"+cP3+"SEGURO)" ,,,,,,,,"aoSbx[3]",,,Iif(aCfgNF[SlConFrDp][1].Or.aCfgNF[SlConFrDp][2],".F.",".T."),018,200})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ`¿
//³Para montar o campo de total de despesas, pego principais caracteristicas do VALBRUT³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ`Ù
SX3->(MsSeek(cP3+"VALBRUT"))
cTotFolder3:="M->"+cP3+"FRETE"+"+"+"M->"+cP3+"SEGURO"+"+"+"M->"+cP3+"DESPESA"
AAdd(aCposRodape,{STR0032,"nTOTDesp",	X3_PICTURE,	12,	X3_DECIMAL, LocX3VALID(), X3_USADO,X3_TIPO, X3_ARQUIVO, X3_CONTEXT,cTotFolder3,,,"aoSbx[3]",,,".F.",047,200}) //"Total"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados Financeiros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCondicao := CriaVar(cP3+"COND")
cNatureza := CriaVar(cP3+"NATUREZ")
If !Empty(aCfgNf[ScOpFin])
	AAdd(aObjsNF,{"xAux"	,"IIF(l103Visual,AtuDadosFin('" + aCfgNf[ScAliasFin] + "','" + aCfgNf[SAliasHead] + "'),)",3 })
Endif
If l103Class
	AAdd(aObjsNF,{"oLstFin"	,"LxA103Financ(@cCondicao,aoSbx[4],lEICFinanc,aRecSE2,215,!lEICFinanc,aRecSE1,"+If(lInclui,".T.",".F.")+")" ,1})
Else
	AAdd(aObjsNF,{"oLstFin"	,"LxA103Financ(@cCondicao,aoSbx[4],l103Visual,aRecSE2,215,!l103Visual,aRecSE1,"+If(lInclui,".T.",".F.")+")" ,1})
Endif

If lLocxAuto
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Estes dois campos são os unicos montados em outra função, e com nome de        ³
	//³variável ao invés de nopme de CAMPO, por isto que a aAutoCab deve ser adaptada ³
	//³para guardar os valores nas variáveis cCondicao e cNaturez.                    ³
	//³                                                                               ³
	//³Se mudar esta validação, também deve mudar a a chamada a ela na LxA103Financ() ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cNatureza	:=	""
	Aadd(aCposRodape,{'',"cCondicao",,,,"Vazio().Or.(LxA103Cond(cCondicao) .And.CheckSX3('F1_COND') .And. Eval({|| LxA103Dupl(MaFisRet(,'NF_BASEDUP'),nMoedaCor,dDEmissao,cCondicao,,,,,,,@M->cNatureza),.T.}))"})
	Aadd(aCposRodape,{'',"cNatureza",,,,"Vazio().Or.(ExistCpo('SED') .And. LxA103VFold('NF_NATUREZA',&(ReadVar())))"})
	nPos	:=	Ascan(aAutoCab,{|x| x[1] == cP3+"COND" } )
	If nPos > 0
		aAutoCab[nPos][1]	:=	"cCondicao"
	Endif
	nPos	:=	Ascan(aAutoCab,{|x| x[1] == cP3+"NATUREZ" } )
	If nPos > 0
		aAutoCab[nPos][1]	:=	"cNatureza"
	Endif
Endif

// Folder de Livros Fiscais 
AAdd(aObjsNF,{"oLstSF3"	,"MaFisBrwLivro(aoSbx[5],{003,005,305,55},.T.,Nil)",1})
AAdd(aObjsNF,{"Aux"    ,"MaFisIni('      ','  ',IIf('"+aCfgNf[ScCliFor]+"'=='SA1','C','F'),cTipo,Nil,MaFisRelImp('MT100',{'"+aCfgNf[SAliasHead]+"','"+aCfgNf[SAliasCols]+"'}),,.F.,,,'"+StrZero(aCfgNF[SnTipo],2)+"')",3})

// Folder de Impostos
AAdd(aObjsNF,{"oLstImp"	,"MaFisRodape(2,aoSbx[6],,{003,005,305,55},{|| (MaFisToCols(aHeader,aCols,,'"+iif(aCfgNf[SAliasHead]=="SF2","MT460","MT100")+"')),Eval(bRefresh),Eval(bGdRefresh)},"+If(lInclui,".F.",".T.")+")",1})

cAliasGrid:= aCfgNf[SAliasCols]
cWhileGrid:= "!" + aCfgNf[SAliasCols] + "->(EOF()) .And. " + aCfgNf[SAliasCols] + "->" + cP4 + "FILIAL==XFilial('" + aCfgNf[SAliasCols] + "') .And. !Empty(M->" + cP3 + "DOC) .And. " + aCfgNf[SAliasCols] + "->" + cP4 + "DOC==M->" + cP3 + "DOC .And. " + aCfgNf[SAliasCols] + "->" + cP4 + "SERIE==M->" + cP3 + "SERIE .And. " + aCfgNf[SAliasCols] + "->" + IIF(cP4=="D1_","D1_FORNECE","D2_CLIENTE")+"==M->" + IIF(cP3=="F1_","F1_FORNECE","F2_CLIENTE")+" .And. " + aCfgNf[SAliasCols] + "->" + cP4 + "LOJA==M->" + cP3 + "LOJA"
cSeekGrid := "xFilial('" + aCfgNf[SAliasCols] + "')+M->" + cP3 + "DOC+M->" + cP3 + "SERIE+M->" + IIF(cP3=="F1_","F1_FORNECE","F2_CLIENTE")+"+M->" + cP3 + "LOJA"
nIndGrid  := If(aCfgNf[SAliasHead]=="SF2",3,1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do Caixinha³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aCfgNF[SnTipo] == 10 
	SX3->(DbSetOrder(2))
	SEU->(DbSeek("|||",.F.))  // Posiciona no EOF

	SX3->(DbSeek("EU_VALOR"))
	cVld := "Vazio().Or.Positivo() .And. Fa560Valor(nCxValor,cCxCaixa,.F.)"
	AAdd(aCposRodape,{X3Titulo(),"nCxValor",SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,cVld,,SX3->X3_TIPO,,,,,,"aoSbx[7]",,SX3->X3_F3,,,,,,,{|| CriaVar("EU_VALOR") }  })

	SX3->(DbSeek("EU_CAIXA"))
	AAdd(aCposRodape,{X3Titulo(),"cCxCaixa",SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,LocX3Valid(),,SX3->X3_TIPO,,,,,,"aoSbx[7]",,SX3->X3_F3,,,,,,,{|| CriaVar("EU_CAIXA") }  })

	SX3->(DbSeek("EU_BENEF"))
	AAdd(aCposRodape,{X3Titulo(),"cCxBenef",SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,LocX3Valid(),,SX3->X3_TIPO,,,,,,"aoSbx[7]",,SX3->X3_F3,,,,,,,{|| CriaVar("EU_BENEF") }  })

	SX3->(DbSeek("EU_HISTOR"))
	AAdd(aCposRodape,{X3Titulo(),"cCxHistor",SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,LocX3Valid(),,SX3->X3_TIPO,,,,,,"aoSbx[7]",,SX3->X3_F3,,,,,,,{|| CriaVar("EU_HISTOR") }  })

	SX3->(DbSeek("EU_NROADIA"))     
	AAdd(aCposRodape,{X3Titulo(),"cCxAdian",SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,LocX3Valid(),,SX3->X3_TIPO,,,,,,"aoSbx[7]",,SX3->X3_F3,,,,,,,{|| CriaVar("EU_NROADIA") }  })

EndIf
//Tira os campos de amarracao com o pedido se o tipo de nota nao pode ser amarrado com o pedido
If !aCfgNf[SlPedido]
	aCposNo	:=	{'D1_ITEMPC','D1_PEDIDO','D2_ITEMPV','D2_PEDIDO' }
Endif	

//Inclui os campos que sao exclusivos do remito.                                                 
If aCfgNf[SlRemito]
	aCpos  	:=	{'D2_GERANF','D2_LOCDEST','D2_AGREG'}
	Aadd(aCposNo,"D2_REMITO")
	Aadd(aCposNo,"D2_ITEMREM")
	Aadd(aCposNo,"D2_SERIREM")
	Aadd(aCposNo,"D1_REMITO")
	Aadd(aCposNo,"D1_ITEMREM")
	Aadd(aCposNo,"D1_SERIREM")
Endif	

//Inclui os campos de integracao com o PMS     .                                                 
If IntePMS()
	AAdd(aCpos,'D2_PROJPMS')
	AAdd(aCpos,'D2_EDTPMS')
	AAdd(aCpos,'D2_TASKPMS')
Endif	

If aCfgNf[SAliasCols] $ "SD1|SD2" 
	If aCfgNf[SAliasCols] == "SD1"
		cCondIf := (aCfgNf[SAliasCols]+"->"+cP4+"FORMUL")+" == SF1->F1_FORMUL .And. "         
		cCondIf := cCondIf+(aCfgNf[SAliasCols]+"->"+cP4+"ESPECIE")+" == SF1->F1_ESPECIE"
	Else
		cCondIf := (aCfgNf[SAliasCols]+"->"+cP4+"FORMUL")+" == SF2->F2_FORMUL .And. "
		cCondIf := cCondIf+(aCfgNf[SAliasCols]+"->"+cP4+"ESPECIE")+" == SF2->F2_ESPECIE"
	Endif	
Endif

aParCols  := {cAliasGrid,cWhileGrid,cCondIf,,,cSeekGrid,nIndGrid,,aCposNo,aCposExt,{,"MT103PN"}}

//Pto de Entrada para adicionar campo
cPet := LocxPEt(33)
If !Empty(cPEt)
	aCposNF	:=	ExecTemplate(cPet,.F.,.F.,{aCposNF,aCfgNF[SnTipo]})
Endif	
cPe	:=	LocxPE(33)
If !Empty(cPE)
	aCposNF	:=	ExecBlock(cPe,.F.,.F.,{aCposNF,aCfgNF[SnTipo]})
Endif	

If lInclui
	If !lLocxAuto
		cOnInit := "SetValItem({{'"+Right(aCfgNF[SAliasCols],2)+"_COD','AtuContQt()'},{'"+ Right(aCfgNF[SAliasCols],2)+ "_QUANT','AtuContQt()'}},1)"
		If lUsaCor
			If aCfgNF[SAliasHead] == "SF1"
				cOnInit += ",M->F1_NUMCOR:=CORR_PROX(M->F1_DTDIGIT)"
			ElseIf aCfgNF[SAliasHead] == "SF2"
				cOnInit += ",M->F2_NUMCOR:=CORR_PROX("+If(FieldPos('F2_DTDIGIT')>0,"M->F2_DTDIGIT","M->F2_EMISSAO")+")"
			Endif
	    Endif
		cLinok  := "PrepLinOk()"
		cFunOk  := "PrepGravaNf(aCfgNf["+AllTrim(Str(SnTipo))+"],__aCpTela)"
		cTudoOk := "PrepTudoOk(" + Alltrim(Str(aCfgNf[SnTipo])) + ",__aCpTela)"
		cFunCanc:= 'DbUnLockAll()'
	Else
		cFunOk  := "PrepGravaNf(aCfgNf["+AllTrim(Str(SnTipo))+"],__aCpTela)"
		cFunCanc:= 'DbUnLockAll()'
		cLinOk  := NIL
		cTudoOk := NIL                                 
	EndIf	
ElseIf lDeleta
	cOnInit 	:= "(InicializaFis(aHeader,aCols,'" + aCfgNf[SAliasHead] + "','" + aCfgNf[SAliasCols] + "','" + aCfgNf[ScCliFor] + "','" + aCfgNf[ScTipoDoc] + "',,.T.))"
	cOnInit     +=	",NFSetImps('"+aCfgNf[SAliasCols]+"')"
	cOnInit     +=	",AtuLoadQt()"
	cOnInit 	:= IIf((Type("lLocxAuto") <> "U" .And. lLocxAuto),cOnInit,"MsAguarde({|| " + cOnInit + "})")
	
	lMostraCtb 	:= aCfgNf[SaPergs][SlVerCtbil]
	lAglCtb    	:= aCfgNf[SaPergs][SlAglutina]
	lContab    	:= aCfgNf[SaPergs][SlGerCtbil]
	lCarteira  	:= .T.

	cFunCanc	:=	'DbUnLockAll()'
	cFunOk	    :=	Iif(StrZero(aCfgNf[SnTipo],2)$'01/11/50/52',"lCarteira:=LocxChePed('"+aCfgNf[SAliasHead]+"'," + aCfgNf[SAliasHead] + "->(Recno())),","")
	If !lLocxAuto
		cFunOk 	+= "LocxDelNf('" + aCfgNf[SAliasHead] + "'," + aCfgNf[SAliasHead] + "->(Recno()),lMostraCtb,lAglCtb,lContab,lCarteira,.T.)"
	Else		
		cFunOk 	+= "LocxDelNf('" + aCfgNf[SAliasHead] + "'," + aCfgNf[SAliasHead] + "->(Recno()),.F.,lAglCtb,lContab,lCarteira,.F.,.F.)"
	Endif
	cTudoOk 	:= NIL
ElseIf l103Class
	cOnInit := "(InicializaFis(aHeader,aCols,'" + aCfgNf[SAliasHead] + "','" + aCfgNf[SAliasCols] + "','" + aCfgNf[ScCliFor] + "','" + aCfgNf[ScTipoDoc] + "',.T.))"
	cOnInit := "MsAguarde({|| " + cOnInit + "})"
	cOnInit +=	",AtuLoadQt()"
	If lUsaCor
		If aCfgNF[SAliasHead] == "SF1"
			cOnInit += ",M->F1_NUMCOR:=CORR_PROX(M->F1_DTDIGIT)"
		ElseIf aCfgNF[SAliasHead] == "SF2"
			cOnInit += ",M->F2_NUMCOR:=CORR_PROX("+If(FieldPos('F2_DTDIGIT')>0,"M->F2_DTDIGIT","M->F2_EMISSAO")+")"
		Endif
    Endif
	cFunOk  := "PrepGravaNf(aCfgNf["+AllTrim(Str(SnTipo))+"],__aCpTela)"
	cTudoOk := "PrepTudoOk(" + Alltrim(Str(aCfgNf[SnTipo])) + ",__aCpTela)"   // validacao
	cLinOk	:= "PrepLinOk()" 
Else
	If lFacImport
		cOnInit := "(InicializaFis(aHeader,aCols,'" + aCfgNf[SAliasHead] + "','" + aCfgNf[SAliasCols] + "','" + aCfgNf[ScCliFor] + "','" + aCfgNf[ScTipoDoc] + "',.T.))"
	Else
		cOnInit := "(InicializaFis(aHeader,aCols,'" + aCfgNf[SAliasHead] + "','" + aCfgNf[SAliasCols] + "','" + aCfgNf[ScCliFor] + "','" + aCfgNf[ScTipoDoc] + "',,.T.))"
		cOnInit +=	",NFSetImps('"+aCfgNf[SAliasCols]+"')"
	Endif
	cOnInit     +=	",AtuLoadQt()"
	cOnInit 	:= "MsAguarde({|| " + cOnInit + "})"
	cFunOk  	:= NIL
	cTudoOk 	:= NIL                                 
EndIf
AAdd(aObjsNF,{"oFldRodape:bChange","{|| ModxAtuObj(.F.) }",1})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quando for remito nao mostrar os folders de Duplicatas, impostos e livros fiscais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFacImport .And. !lInclui
	If aCfgNf[SlRemito]
		AAdd(aObjsNF,{"oFldRodape:bSetOption","{|nNewOption| Iif(nNewOption >3,MsgAlert('"+STR0106+" '),Nil),nNewOption <4}",1})
	Else
		AAdd(aObjsNF,{"oFldRodape:bSetOption","{|nNewOption| If(nNewOption==3 .Or. nNewOption==7,MsgAlert('"+STR0106+" '),Nil),(nNewOption<>7 .and. nNewOption <> 3)}",1})
	Endif
Else
	If aCfgNf[SlRemito]
		AAdd(aObjsNF,{"oFldRodape:bSetOption","{|nNewOption| Iif(nNewOption >3,MsgAlert('"+STR0106+" '),Nil),nNewOption <4}",1})
	ElseIf Empty(aCfgNf[ScOpFin])
		AAdd(aObjsNF,{"oFldRodape:bSetOption","{|nNewOption| Iif(nNewOption ==4 ,MsgAlert('"+STR0106+" '),Nil),nNewOption <> 4 }",1})
	Endif
Endif
cOnInit 	:= "EVAL(bFunAuto)" + If(Empty(cOnInit),"",",") + cOnInit
aOpcTeclas 	:= ChkTeclas(aCfgNf[SaTeclas],nOpca)   // Retorna somente Teclas utilizados pata a opcao do nopca
aBotoes 	:= ChkButtons(aCfgNf[SaBotoes],nOpca)   // Retorna somente Botoes utilizados pata a opcao do nopca
AAdd(aOrditem,PrefixoCpo(aCfgNf[5]) + "_ITEM") 
LocxMod(,aCposNF,,aCposRodape,aParCols,,cCadastro,aCordW,.T.,aCoordGD,,nOpca,cFieldOk,cLinOk,cTudoOk,cFunOk,cFunCanc,If(lInclui,"+" + cP4 + "ITEM",),aCfgNF[SaCposGD],IIf(aCfgNf[SlFormProp],nItens,MAX_GETD),,aBotoes,aOpcTeclas,aObjsNF,"LxA103Del().And. AtuContQt()",cOnInit,,,aOrditem)
If MaFisFound()
	MaFisEnd()
EndIf

dbSelectArea(aArea[1])
dbSetOrder(aArea[2])
dbGoto(aArea[3])

If bFilBrowse <> Nil
	Eval(bFilBrowse)
Endif
aCfgNF	:=	aClone(aBKPCfgNF)
NFSetPrv(aCfgNF)
SetKey(VK_F12,bSavF12)

//RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ EnablePanel   ³ Autor ³ Guilherme C. Leal      ³ Data ³ 24.01.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Habilita os paineis do rodape.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LocXNF                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function EnablePanel()
aoSbx[1]:Enable()
aoSbx[1]:Refresh()
oLstFin:Enable()
oLstFin:Refresh()
oLstImp:Enable()
oLstImp:Refresh()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NFCalcImp     ³ Autor ³ Guilherme C. Leal      ³ Data ³ 24.01.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializa variaveis necessárias para calculo dos impostos.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LocXNF                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function NFCalcImp()
Local nPosDesc:=0
nPosDesc:=AScan(aHeader,{|x| Upper(Alltrim(x[2]))$"D1_VALDESC|D2_DESCON"})
If nPosDesc>0
	AEval(aCols,{|x| AAdd(aDescontos,x[nPosDesc])})
Endif

If aCfgNf[SAliasHead]=="SF2"
	cA467Cli  :=M->&("M->F2_CLIENTE")
Else
	cA467Cli  :=M->&("M->F1_FORNECE")
EndIf
cNitCC:=""
lRatValor :=.F.
nTotMerc  :=M->&(cP3+"VALMERC")
nValDesp  :=M->&(cP3+"DESPESA")
nSeguro   :=M->&(cP3+"SEGURO")
nValFrete :=M->&(cP3+"FRETE")
nValDesc  :=M->&(cP3+"DESCONT")
aImpS     := {}
cEspecie  :=M->&(cP3+"ESPECIE")
cVenda    := "NORMAL"
cNFiscal  :=M->&(cP3+"DOC")
cSerie    :=M->&(cP3+"SERIE")
nTaxa		:=	M->&(cP3+"TXMOEDA")
nMoedaNF	:=	M->&(cP3+"MOEDA")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PrepTudoOk    ³ Autor ³ Guilherme C. Leal      ³ Data ³ 24.01.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Prepara todas as informações necessárias para a chamada da TudoOk. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LocXNF                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
  
Parametros
nTipoNf    - tipo de nota fiscal
*/

Function PrepTudoOk(nTipoNf,aGetsTela)

Local aCposTela:=Array(3) //Dados do cabecalho de uma Nota Fiscal
/*						    [1] - campos do cabecalho
							[2] - conteudo dos campos do cabecalho * pode ser uma formula, inclusive qdo for um totalizador
		   					[3] - indica se o campo e totalizador (Default .F.)
							Obs.: se o campo for um totalizador, a formula para se totalizar deve ser colocada no lugar do conteudo [2]
       						e deve ser levado em consideracao que ira totalizar sempre o conteudo atual mais o conteudo da formula a cada item gravado
*/

aCposTela[1]:={};	aCposTela[2]:={};	aCposTela[3]:={}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega campos e conteudos dos objetos da tela para o array aCposTela    ³
//³desconsiderando os campos que nao fazem parte do cabecalho da nota fiscal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AEVal(aGetsTela,{|x| IIf(cP3==Left(x[1],At("_",x[1])),AAdd(aCposTela[1],x[1]),),IIf(cP3==Left(x[1],At("_",x[1])),AAdd(aCposTela[2],x[2]),) })
				                        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca os campos que possuem um conteudo padrao/automatico na gravacao da nota fiscal, de acordo com a nota, ³
//³e inclui os campos e seus respectivos conteudos no array aCposTela										            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAux 			:= CposAutoNf(aCfgNf[SAliasHead],aCfgNf[ScCliFor],aCfgNf[SlFormProp],aCposTela[1],{aCposTela[2]},aCfgNf[ScTipoDoc])
aCposTela[1] 	:= aClone(aAux[1])
aCposTela[2] 	:= aClone(aAux[2][1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da funcao de consistencia TUDOK³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return NfTudOk(aCfgNf[SAliasHead],aCfgNf[SAliasCols],aCfgNf[ScCliFor],aCposTela,HeaderCpos(),aCols,Len(aCols),aCfgNf[ScTipoDoc],aCfgNf[SlFormProp])

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PrepGravaNf   ³ Autor ³ Guilherme C. Leal      ³ Data ³ 24.01.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Prepara informacoes e chama a gravacao da nf.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LocXNF                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PrepGravaNf(nTipoNf,aGetsTela,bExecute)

Local aFin		:= Array(SnMaxFin)		    //Dados especificos para gravacao do financeiro
/*											[SnMoedaFin]	- Moeda a ser gravada no financeiro
											[ScNatureza]	- Naturaza da operacao financeira
*/
Local aCfgOri 	:={}
Local aCposTela := Array(3)	//Dados do cabecalho da Nota
/*								[1] - campos do cabecalho
								[2] - conteudo dos campos do cabecalho * pode ser uma formula, inclusive qdo for um totalizador
								[3] - indica se o campo e totalizador (.T./.F.)
								Obs.: se o campo for um totalizador, a formula para se totalizar deve ser colocada no lugar do conteudo [2]
								e deve ser levado em consideracao que ira totalizar sempre o conteudo atual mais o conteudo da formula a cada item gravado,
								pois a formula de um campo totalizador e rodada sempre ao gravar os itens
*/


DEFAULT	bExecute	:=	{|| Nil	}                

aCposTela[1]	:= {}	;	aCposTela[2]	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preparando o parametro dos dados financeiros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFin[SnMoedaFin] := nMoedaCor
aFin[ScNatureza] := cNatureza //MaFisRet(,"NF_NATUREZA")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca campos e conteudos para compor o array aCposTela, dos objetos da Tela, retirando os campos que nao ³
//³fazem parte do arquivo de cabecalho da Nota Fiscal que sera gravada										³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AEVal(aGetsTela,{|x| IIf(cP3==Left(x[1],At("_",x[1])),AAdd(aCposTela[1],x[1]),),IIf(cP3==Left(x[1],At("_",x[1])),AAdd(aCposTela[2],x[2]),) })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quanfo for uma Nota sobre o arquivo SF2, acerta o valor unitario com a aplicacao do desconto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
If aCfgNf[SAliasHead] == "SF2"
	nPosVal  := Ascan(aHeader, { |x| Upper(AllTrim(x[2]))=="D2_PRCVEN" })
	nPosDesc := Ascan(aHeader, { |x| Upper(AllTrim(x[2]))=="D2_DESCON" })
	nPosQtd	:= Ascan(aHeader, { |x| Upper(AllTrim(x[2]))=="D2_QUANT"  })
	nPosTot 	:= Ascan(aHeader, { |x| Upper(AllTrim(x[2]))=="D2_TOTAL"  })
  	If nPosVal > 0 .And. nPosDesc > 0 .And. nPosQtd > 0
		Aeval(aCols, { |x,y| IIf(x[nPosDesc]>0,x[nPosVal]-=x[nPosDesc]/x[nPosQtd],) })
		Aeval(aCols, { |x,y| IIf(x[nPosDesc]>0,x[nPosTot]-=x[nPosDesc],) })
	EndIf
EndIf
*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da funcao de gravacao da Nota Fiscal que retorna .T. ou .F.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRetGravacao:=.F.
If (Type("lLocxAuto") <> "U" .And. lLocxAuto)
	lRetGravacao := GravaNfGeral(aCposTela,aCols,HeaderCpos(),nTipoNf,aCfgNf[SaPergs],aRatCC,.f.,aClone(aFin),aRecsSF1,aDupl)
Else
	MsAguarde( {|| lRetGravacao := GravaNfGeral(aCposTela,aCols,HeaderCpos(),nTipoNf,aCfgNf[SaPergs],aRatCC,.T.,aClone(aFin),aRecsSF1,aDupl)},,STR0033,) //"Gravando Registros..."
Endif
If lRetGravacao
/*
	If lFacImport .And. l103Class   //Geracao de remisiones para notas de importacao
	    DbSelectArea("SF1")
	    LocXGerRem(aCposTela)
	Endif
*/	
	If aCfgNf[SlRemito] .And. aCfgNf[SnTipo] == 54 .And. Type("M->F2_TIPORET")=='C' .And. M->F2_TIPORET == '1'
		aCfgOri := AClone(aCfgNF)
		If !GerTrfRet(SF2->(Recno()),M->F2_FILDEST)
			Aviso(STR0018,STR0183,{STR0021}) // "Nao foi possivel gerar documento de retorno, a entrada devera ser feita manualmente."
		EndIf
		aCfgNf := AClone(aCfgOri)
		NFSetPrv(aCfgNF)
	EndIf
EndIf

Return lRetGravacao

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SetVar        ³ Autor ³ Guilherme C. Leal      ³ Data ³ 24.01.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Seta valor de algumas variaveis que sao utilizadas posteriormente. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LocXNF                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Function SetVar(cVar) 

Do Case
	Case cVar == "F1_FORNECE"
		cA100For := M->F1_FORNECE
	Case cVar == "F1_EMISSAO"
		dDEmissao:=M->F1_EMISSAO
	Case cVar == "F2_EMISSAO"
		dDEmissao:=M->F2_EMISSAO
	Case cVar == "F1_LOJA"
		cLoja    := M->F1_LOJA
EndCase

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PrepLinOk     ³ Autor ³ Guilherme C. Leal      ³ Data ³ 24.01.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Habilita os paineis do rodape.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LocXNF                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PrepLinOk()

Local aAux := {} 	//Carrega os campos referentes aos itens da Nota que possuem conteudos padrao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carregando os campos que possuem conteudos padrao com os campos que ja estavam declarados no aHeader³
//³e armazenados no aCols																			   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAux := CposAutoNf(aCfgNf[SAliasCols],aCfgNf[ScCliFor],aCfgNf[SlFormProp],HeaderCpos(),aCols,aCfgNf[ScTipoDoc],n)             

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da funcao de consistencias LINOK³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return NfLinOk(aCfgNf[SAliasCols],aAux[1],aCfgNf[ScCliFor],aAux[2],aCfgNf[ScTipoDoc],n,aCfgNf[SlFormProp])

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GRAVANFGERAL ºLenadro C.G. ³Microsiga  º Data ³  09/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua a atuaizacao de todos os arquivos que devem ser     ¹±± 
±±º          ³atualizados na gravacao de todos os tipos de notas fiscais. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Parametros
aCabNotaOri - dados do cabecalho da Nota
		   [1] - campos do cabecalho
		   [2] - conteudo dos campos do cabecalho * pode ser uma formula, inclusive qdo for um totalizador
		   [3] - indica se o campo e totalizador (Default .F.)
		   Obs.: se o campo for um totalizador, a formula para se totalizar deve ser colocada no lugar do conteudo [2]
           e deve ser levado em consideracao que ira totalizar sempre o conteudo atual mais o conteudo da formula a cada item gravado
aCpItensOri - campos dos itens (posicoes [2] do aHeader - usar funcao HeaderCpos) 
aCitensOri  - conteudo dos itens da nota fiscal (aCols) * o conteudo de cada campo pode ser uma formula
nTipo    - tipo de nota fiscal
aPergs		- Array contendo o conteudo das perguntas feitas na tela de Nota Fiscal
			[SlAmarraca 1]	-   Incluir Amarraçäo  ? (Cli.xProd.) ou (For.xProd.)
			[SlGerCtbil 2]	-   Lancamentos On-Line?
			[SlVerCtbil 3]	- 	Mostra Lanç.Contab ?
			[SlAglutina 4]	-	Aglut Lançamentos  ?
			[SlQbraAliq 5]	-	Quebra do Rodapé   ? Por Alíquota    /  Por Imposto
			[SlCtbEmiss 6]	-	Contabiliza por    ? Emissao         /  Data Base
aRatCC			- array contendo os itens de rateios por centro de custo de todos os itens da Nota Fiscal
			[1] - Numero do Item da Nota Fiscal (D1/D2_ITEM)
			[2] - Itens de Rateios por centro de custo para este item (dados que serao gravados no arquivo SDE)
lTela			- Indica se a funcao foi chamada da tela ou nao
aFin			- Parametro com os dados especificos de gravacao do financeiro
			[SnMoedaFin]	-	Numero da moeda de gravacao do financeiro
			[ScNatureza]    -   Natureza da operacao financeira
aRecsSF1	- Parametro com os registros das notas de entrada originais (usado nas notas de conhecimento de frete e 
				despesas de importacao.
aDupl  	- Detalhe dos dados que devem ser gerados no financeiro
*/


Function GravaNfGeral(aCabNotaOri,aCitensOri,aCpItensOri,nTipo,aPergs,aRatCC,lTela,aFin,aRecsSF1,aDupl,cNota)

Local nI,nX         		            //flag's para loop's
Local cProd   		:= ""				//armazena codigo de produto
Local cLocal  		:= ""				//armazena almoxarifado
Local nQuant  		:= 0 				//armazena quantidade do item da nota
Local nQuant2 		:= 0				//armazena quantidade do item da nota na segunda unidade de medida
Local nValorUni	:= 0				//armazena valor unitario do item da nota
Local aRecnoI 		:= {}				//array que guarda o numero dos registros de itens gravados
Local nRecnoC 		:= 0				//Guarda o numero do registro de cabecalho gravado
Local aCusto  		:= NIL			//se necessario armazena valor de custos especiais para passar para rotina de saldos e custos
Local aAux			:= {}				//Array auxiliar
Local nPos			:= 0				//Posicao de um dado na posicao de um array
Local cPrefC	   := ""    		//Prefixo do Arquivo de Cabecalho
Local aLdel			:= {}				//Numero das linhas do aCols que estao excluidas
Local aSavaCols	:= {}				//Guarda o aCols original antes de retirar os itens deletados
Local aGeraPv		:= {}				//Array indicando se cada item deve ou nao gerar pedido de venda quando for uma devolucao de venda
Local nValor      := 0				//Valor referente ao valor base das duplicatas
Local aCitens     := aClone(aCitensOri) 	//Conteudo dos itens da nota fiscal (aCols) * o conteudo de cada campo pode ser uma formula
Local aPars	   	:= {}					//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())
Local lGeraPed		:=	.F.
Local aCpItens		:= aClone(aCpItensOri)	//Campos dos itens (posicoes [2] do aHeader - usar funcao HeaderCpos)
Local aCabNota   	:= aClone(aCabNotaOri)	//Cabecalho da Nota
/*										   [1] - campos do cabecalho
										   [2] - conteudo dos campos do cabecalho * pode ser uma formula, inclusive qdo for um totalizador
										   [3] - indica se o campo e totalizador (Default .F.)
										   Obs.: se o campo for um totalizador, a formula para se totalizar deve ser colocada no lugar do conteudo [2]
								           e deve ser levado em consideracao que ira totalizar sempre o conteudo atual mais o conteudo da formula a cada item gravado
*/
Local aPosicionou 	:= Array(nMaxPos)	//Array contendo a indicacao dos arquivos que estao posicionados posicionados
/*										[lSF4]-Indica se foi posicionado SF4 (TES)
										[lSB1]-Indica se foi posicionado SB1 (PRODUTO)
										[lSAx]-Indica se foi posicionado SA1 OU SA2 (CLIENTE OU FORNECEDOR)                                     
										[lSC5]-Indica se foi posicionado SC5 (PEDIDOS DE VENDA)										
										[lSC6]-Indica se foi posicionado SC6 (ITENS DE PEDIDOS DE VENDA)										
										[lSC9]-Indica se foi posicionado SC9 (PEDIDOS DE VENDA LIBERADOS)
										[lSC7]-Indica se foi posicionado SC7 (PEDIDOS DE COMPRA)										
*/	  
Local aConsiste		:= array(3)		//Array contendo campos e conteudos de cabecalho e itens apos consistencia de dados
Local aCpTotal      := {}				//Array que acumula o nome dos campo de cabecalho que devem ser totalizados na gravacao dos itens
Local lRet 			:= .T.				//Retorno da funcao. Indica incosistencia da funcao
Local aFormTot      := {}				//Array contendo a formula do conteudo para os campos totalizadores
/*										[1] - aCabNota
										[2] - aCitens
										[3]	- aCpItens
										Obedece a devolucao da rotina ConsisNf
*/
Local cFilOri := cFilAnt
Local nNF:= 0
Local cCompNc	:= GetNewPar("MV_COMPNC","3")//Indica qdo comp. a NCC-NDE 1-Sempre compensa,2-Nunca3-Pergunta
Local aRecCols := {}
Local xRet                              //Retorno do PE LocxPE24
Local cChSF3:="",cCorrelat:="",aSF3:={},aAreaAnt:={}
aCfgNf 				:= {}   			//Array com todas as configuracoes da Nota Fiscal
/*										[SnTipo]		- codigo do tipo de Nota Fiscal
    							 		[ScEspecie]		- codigo da especie da Nota Fiscal
    							 		[ScCliFor]		- indica se e cliente("C") ou fornecedor("F")
								 		[SlFormProp]	- indica se e formulario proprio(0) ou nao(1)
								 		[SAliasHead]	- arquivo de cabecalho da nota
								 		[SAliasCols]	- arquivo de itens da nota
								 		[ScOpEstoq]		- indica se soma ou subtrai o estoque
									 	[ScAliasFin]	- arquivo financeiro a atualizar
				 				 		[ScOpFin]		- indica sinal para movimentacao finaceira
								 		[ScTipoDoc]		- tipo de documento {N- ;C- ;D-	;B)
								 		[SaAtualiza]	- array com as permissoes para efetuar movimentacoes
								 		[SaLancPadC]	- Array contendo o numero dos lancamentos padrao referentes a Cabecalho
								 		[SaLancPadI]	- Array contendo o numero dos lancamentos padrao referentes a Itens
                              [SaBotoes]		- Array com os botoes da tela, quando for tela
                              [SaTeclas]		- Array com as funcoes chamadas por tecla te atalho e todas as respectivas teclas
                              [SaPergs]		- Array com as perguntas efetuadas na entrada da Nota Fiscal (aPergs)
                              [SaPE]			- Array com todos os pontos de entrada em suas devidas posicoes, de acordo com o tipo de Nota
      			               [SlRemito]		- Define se se trata de um remito					 		
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizadas para serem utilizadas como referencia nos pontos de entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cEspecie := ""			//Especie da Nota Fiscal
Private nNFTipo  := 0			//Tipo da Nota Fiscal Numerica  (1,2,3,4,5,6,7,8,9,....)
Private cNFTipo	 := ""			//Tipo da Nota Fiscal caractere ("N|D|C|B..."
Private aRecIMP	:=	{}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizadas em outras funcoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTotDup		:= 0
Private a100CliFor  := ""         

Private aPE			:= Array(SnMaxPE,2)

lLocxAuto 			:=	Iif(Type("lLocxAuto") <> "U", lLocxAuto, .F. )
Default aPergs      := {}
Default aRatCC		:= {}
Default aFin 		:= {}
Default lTela		:= .F.
Default aRecsSF1 	:= {}
Default aDupl    	:= {}
DEFAULT cNota		:=	cNFiscal


If ValType('nTaxa') == 'U'
	Private 	nTaxa	
Endif
If ValType('nMoedaNF') == 'U'
	Private 	nMoedaNF
Endif
If ValType('cNFiscal') == 'U'
	Private 	cNFiscal
Endif
If ValType('cSerie') == 'U'
	Private 	cSerie	
Endif
If ValType('cEspecie') == 'U'
	Private	cEspecie                
Endif	
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Verificacao/definicao das variaveis utilizadas ³
³para distinguir nota fiscal de importacaoa das ³
³das demais.                                    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 */
lFacImport	:=	If(Type("lFacImport")	<>"L",.F.	,lFacImport)
l103Class	:=	If(Type("l103Class")	<>"L",.F.	,l103Class)
l103Visual	:=	If(Type("l103Visual")	<>"L",.F.	,l103Visual)
aRatAFN 	:=	If(Type("aRatAFN")		<>"A",{}	,aRatAFN)	 //Variavel private utilizada na itegracao com o PMS
lUsaCor		:=	If(Type("lUsaCor")		<>"L",.F.	,lUsaCor)	 //Utilizacao do correlativo de compras

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando array com todas as configuracoes da Nota Fiscal que sera gravada, utilizadas durante toda a ³
//³gravacao. Cada posicao desse array servira como flag para atualizacao de arquivos e processos        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCfgNf  := MontaCfgNf(nTipo,aPergs,lTela)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando array de pontos de entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aPE	   := aClone(aCfgNf[SaPE])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada para numeracao da Nota Fiscal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPet	:=	LocxPEt(24)

If !Empty(cPEt)
	xRet  := ExecTemplate(cPEt,.F.,.F.,{"1",Nil})
	If ValType(xRet) == "L"
	   If !xRet
	      Return .F.
	   EndIf
	EndIf
EndIf

cPe	:=	LocxPE(24)

If !Empty(cPE)
	xRet  := ExecBlock(cPE,.F.,.F.,{"1",Nil})
	If ValType(xRet) == "L"
	   If !xRet
	      Return .F.
	   EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Iniciando Trasacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BeginTran()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"nTipo"		,nTipo		,SpValor	,1	,64	} )
Aadd(aPars, {"aCitens"	,aCitens		,SpEmpty				} )
Aadd(aPars, {"aCpItens"	,aCitens		,SpEmpty				} )
Aadd(aPars, {"aCabNota",aCabNota		,SpLenArray	,2	,3	} )
Aadd(aPars, {"aCabNota",aCabNota[1]	,SpEmpty				} )
Aadd(aPars, {"aCabNota",aCabNota[2]	,SpEmpty				} )
lRet := LocxParam("GRAVANFGERAL",aPars)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada antes de iniciar a gravacao da Nota Fiscal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPet	:=	LocxPEt(4)
If lRet .And. !Empty(cPEt)
	ExecTemplate(cPEt,.F.,.F.)		
Endif	

cPe	:=	LocxPE(4)
If lRet .And. !Empty(cPE)
	ExecBlock(cPE,.F.,.F.)		
Endif	

If lRet
 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Acertando parametro aCitens e aFin³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aeval(aCitens, { |x,y| Asize(aCitens[y],Len(aCpItens)+1), If(Empty(x[Len(x)]),x[Len(x)]:=.F.,) })
	Asize(aFin, SnMaxFin)
	
	lRet    := !Empty(aCfgNf)
	nNF		:= Ascan(aCabNotaOri[1],PrefixoCpo(aCfgNf[SAliasHead])+ "_DOC")
	cNFiscal := cNota
	If aCabNota[2][nNF] <> cNFiscal
		aCabNota[2][nNF]   	:= cNFiscal
		aCabNotaOri[2][nNF]	:= cNFiscal
	EndIf
Endif

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Iniciando Fiscal, se necessario                      ³
	//³Se for sem tela, os dados das linhas e do cabecalho  ³
	//³teme que vir com os dados fiscais necesarios para o  ³
	//³calculo de impostos preenchidos.                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !MaFisFound()
		InicializaFis(MontaHeader(aCpItens),aCItens,aCfgNf[SAliasHead],aCfgNf[SAliasCols],aCfgNf[ScCliFor],aCfgNf[ScTipoDoc],.T.)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa as variaveis do CABECALHO DA NF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AEVAL(aCabNota[1],{|x,y| &("M->"+x) :=	Nil})

	nNFTipo  := aCfgNf[SnTipo]
	cNFTipo	:= aCfgNf[ScTipoDoc]
	cEspecie := aCfgNf[ScEspecie]
	cPrefC	:= aCfgNf[SAliasHead]+"->"+PrefixoCpo(aCfgNf[SAliasHead])
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se nao houver aCols declarado ou estiver em branco, preenche um novo aCols³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If 	(	Type("aCols") == "U" 			.Or.;
		Empty(aCols) 					.Or.;
		Len(aCols) != Len(aCitens)				)
		aCols   := aCitensOri
		aHeader := MontaHeader(aCpItensOri)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retira os itens deletados do aCols e trabalha apenas com os itens validos.          ³
	//³E necessaria esta alteracao dentro desta rotina pois as atualizacoes referentes     ³
	//³aos itens da Nota Fiscal sao feitas depois da gravacao dos itens e a partir de entao³
	//³a rotina se baseia no proprio arquivo gravado sendo preciso que o aCols contenha    ³
	//³apenas as informacoes garvadas para que nao exista nenhum problema com futuras      ³
	//³gravacoes                                                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSavaCols 	:= aClone(aCols)
	Aeval(aCitens	, { |x,y| IIf( x[Len(x)], Aadd(aLdel,y), ) })
	For nX	:= Len(aLdel) TO 1 STEP -1
		Adel(aCitens,aLdel[nX])
	Next
	ASize(aCItens,Len(aCItens)-Len(aLdel))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Acerta preenchimento de campos de valore automaticos/padrao de cabecalho³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAux 		:= CposAutoNf(aCfgNf[SAliasHead],aCfgNf[ScCliFor],aCfgNf[SlFormProp],aCabNotaOri[1],{aCabNotaOri[2]},aCfgNf[ScTipoDoc])
	aCabNota[1]	:= aAux[1]
	aCabNota[2]	:= aAux[2][1]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa variaveis privates necesarias em outras rotinas padrao do    ³
	//³sistema.                                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	nTaxa		:=	M->&(PrefixoCpo(aCfgNf[SAliasHead])+"_TXMOEDA")
	nMoedaNF	:=	M->&(PrefixoCpo(aCfgNf[SAliasHead])+"_MOEDA")
	cNFiscal  :=M->&(PrefixoCpo(aCfgNf[SAliasHead])+"_DOC")
	cSerie    :=M->&(PrefixoCpo(aCfgNf[SAliasHead])+"_SERIE")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Acerta preenchimento de campos de valore automaticos/padrao de itens    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAux 		:= CposAutoNf(aCfgNf[SAliasCols],aCfgNf[ScCliFor],aCfgNf[SlFormProp],aCpItensOri,aCitensOri,aCfgNf[ScTipoDoc])
	aCpItens	:= aAux[1]
	aCitens	:= aAux[2]

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Acertando parametro aCabNota³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Asize(aCabNota, 3)
	aCabNota[3] := IIf(Empty(aCabNota[3]) .Or. ValType(aCabNota[3]) != "A", {}, aCabNota[3])
	Asize(aCabNota[3], Len(aCabNota[1]))
	Aeval(aCabNota[3], {|x,y| If(x==NIL,aCabNota[3][y]:=.F.,)})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua a consistencia de todos os campos que devem ser gravados tanto no cabecalho como nos itens da Nota Fiscal³
	//³A rotina de consistencia adiciona formulas para campos que devem ser gravados, nao foram passados mas possuem   ³
	//³um conteudo padrao. Isso faz com as posicoes incluidas com uma formula nos array's de conteudos sejam um array  ³
	//³de duas posicoes. A primeira e a formula e a segunda e o indicador de que e uma formula						       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aCfgNf[SaAtualiza][SlConsist]
		If !ConsisteNf(aCfgNf,aCabNota,aCitens,aCpItens)
			Alert(STR0034) //"Erro na Consistencia de Dados!"
			lRet := .F.
		EndIf
	EndIf
	
	If lRet
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica todos os campos que devem ser totalizados³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AEval(aCabNota[3], { |x,y| If(aCabNota[3][y],AADD(aCpTotal, aCabNota[1][y]),),If(aCabNota[3][y],AADD(aFormTot, aCabNota[2][y]),) })
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava os itens da nota fiscal a partir dos parametros aCitens e aCpItens e armazena o numero   ³
		//³de cada registro gravado no array aRecnoI como tambem efetua o calculo dos campos totalizadores³												 	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAux    := GravaItensNF(aCitens,aCpItens,aCfgNf[SAliasCols],{aCpTotal,aFormTot},aCfgNf[ScCliFor],aCfgNf[ScTipoDoc])
		aRecnoI := aAux[1]
		aRecCols:= aAux[4]
		If aRecnoI == NIL
			lRet := .F.
		EndIf
		
		If ( ( aCfgNf[SnTipo] == 54 .And. M->F2_TIPORET == '2' ) .Or. aCfgNf[SnTipo] == 64 )
			For nI := 1 To Len(aRecnoI)
				If  aCfgNf[SnTipo] == 64
					cFilAnt := M->F1_FILORIG
				EndIf
				lRet := GerSD3Trf(aCfgNf[SAliasCols],aRecnoI[nI],IIf(aCfgNf[SnTipo] == 54,1,2),cFilOri)
				If  aCfgNf[SnTipo] == 64
					cFilAnt := cFilOri
				EndIf
			Next nI
		EndIf
		If lRet

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica os campos totalizadores e inclui os mesmo no array de cabecalho³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nI := 0
			For nI := 1 to len(aAux[2])
				nPos := Ascan(aCabNota[1], aAux[2][nI])
				If nPos > 0
					aCabNota[2][nPos] := aAux[3][nI]
				Else
					AADD(aCabNota[1], aAux[2][nI])
					AADD(aCabNota[2], aAux[3][nI])
				EndIf
			Next nI
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava cabecalho da nota fiscal a partir do parametro aCabNota e armazena numero do registro gravado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nRecnoC := GravaCabNF(aCabNota,aCfgNf[SAliasHead]) 
			If nRecnoC <= 0
				lRet := .F.
			EndIf
			      
			If lRet

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Posicionando todos os arquivos que devem ser utilizados na atualizacao de processos a paritr ³
				//³do cabecalho da Nota fiscal. Nao devem ser efetuados "Seek's" em nenhum arquivo a nao ser 	³
				//³dentro desta rotina ou na rotina PosicionaI, nao sendo estritamente necessario	 			³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				PosicionaC(aCfgNf[SAliasHead],nRecnoC,aCfgNf[ScCliFor])
				           
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se e necessario inicializar as variaveis referentes ao tratamento de impostos³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !MaFisFound()
					If !InicializaFis(MontaHeader(aCpItens),aCItens,aCfgNf[SAliasHead],aCfgNf[SAliasCols],aCfgNf[ScCliFor],aCfgNf[ScTipoDoc])
						lRet := .F.
					EndIf
				EndIf
				                                 
				If lRet

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se algum item deve gerar pedido de venda, de acordo com o campo virtual D1_GERAPV³
					//³somente quando for devolucao de venda. Isto se faz necessario pelo fato de que este campo ³
					//³nao existe no arquivo e o aCitens ou aCols nao e utilizado dentro da funcao VarreItNf	 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If aCfgNf[SAliasCols] == "SD1" .And. aCfgNf[ScTipoDoc] == "D"
						nPos := aScan(aCpItens, "D1_GERAPV")
						If nPos > 0
							Aeval(aCitens, { |x,y| Aadd( aGeraPv, IIf(x[nPos]=="S",.T.,.F.) ) })
						EndIf
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Efetua todas as atualizacoes referentes aos itens da nota fiscal. Varre todos os itens e efetua³
					//³todas as atualizacoes necessarias para cada um												  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !l103Class
						If !VarreItNf(aClone(aCfgNf),aClone(aRecnoI),nRecnoC,aClone(aRatCC),aClone(aGeraPv),aRecsSF1)
							lRet := .F.
						EndIf
					Else
						If aCfgNf[SAliasCols] == "SD1" .and. ( Empty(SF1->F1_TIPO_NF) .or. SF1->F1_TIPO_NF == "5" )
							If !VarreItNf(aClone(aCfgNf),aClone(aRecnoI),nRecnoC,aClone(aRatCC),aClone(aGeraPv),aRecsSF1)
								lRet := .F.
							EndIf
						EndIf
					EndIf	
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Libera Faturas de Importacao                                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lRet .and. aCfgNf[SAliasCols] == "SD1"
						If cPaisLoc == "ARG" .and. !Empty(SF1->F1_HAWB)
							If lBloqImp							
							   BloqFatImp()
							EndIf    
						EndIf
            		EndIf
										
					If lRet
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Grava Impostos³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If aCfgNf[SaAtualiza][SlAtuImp]
							If !GravaImposto(aCfgNf[SAliasHead],aCfgNf[SAliasCols],aCfgNf[ScCliFor],aClone(aCpItens),aClone(aCitens),aCfgNf[ScTipoDoc],nRecnoC,aRecCols,.F.)
								lRet := .F.
							EndIf
						EndIf
							
						If lRet

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Acerta livro Fiscal³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If aCfgNf[SaAtualiza][SlAtuLF]
								MaFisAtuSF3(1,IIf(aCfgNf[SAliasHead]=="SF1","E","S"),nRecnoC,aCfgNf[SAliasHead])
								If lUsaCor     //atualiza o numero correlativo
									aAreaAnt:=GetArea()
									DbSelectArea("SF3")
									aSF3:=GetArea()
									DbSetOrder(1)
									cChSF3:=xFilial("SF3")
									If aCfgNf[SAliasHead]=="SF1"
										cCorrelat:="SF1->F1_DTDIGIT"
									Else
										If SF2->(FieldPos("F2_DTDIGIT"))>0
											cCorrelat:="SF2->F2_DTDIGIT"
										Else
											cCorrelat:="SF2->F2_EMISSAO"
										Endif
									Endif
									cChSF3+=DTOS(&cCorrelat)
									cCorrelat:=aCfgNf[SAliasHead]+"->"+PrefixoCpo(aCfgNf[SAliasHead])+"_DOC"
									cChSF3+=&cCorrelat
									cCorrelat:=aCfgNf[SAliasHead]+"->"+PrefixoCpo(aCfgNf[SAliasHead])+"_SERIE"
									cChSF3+=&cCorrelat
									cCorrelat:=IF(aCfgNf[SAliasHead]=="SF1","F1_FORNECE","F2_CLIENTE")
									cChSF3+=&cCorrelat
									cCorrelat:=aCfgNf[SAliasHead]+"->"+PrefixoCpo(aCfgNf[SAliasHead])+"_LOJA"
									cChSF3+=&cCorrelat
									cCorrelat:=aCfgNf[SAliasHead]+"->"+PrefixoCpo(aCfgNf[SAliasHead])+"_NUMCOR"
									cCorrelat:=&cCorrelat
									DbSeek(cChSF3)
									While F3_FILIAL+DTOS(F3_ENTRADA)+F3_NFISCAL+F3_SERIE+F3_CLIEFOR+F3_LOJA==cChSF3
										RecLock("SF3",.F.)
										Replace F3_NUMCOR With cCorrelat
										MsUnlock()
										DbSkip()
									Enddo
									RestArea(aSF3)
									RestArea(aAreaAnt)
								Endif
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Ponto de Entrada apos gravacao do livro fiscal³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								cPet := LocxPEt(5)
								If !Empty(cPE)
									ExecTemplate(cPEt,.F.,.F.)
								EndIf
								cPe	:=	LocxPE(5)
								If !Empty(cPE)
									ExecBlock(cPE,.F.,.F.)
								EndIf
							EndIf
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Verifica se e necessario inicializar as variaveis referentes a gravacao de impostos³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If !MaFisFound()
								If !InicializaFis(MontaHeader(aCpItens),aCItens,aCfgNf[SAliasHead],aCfgNf[SAliasCols],aCfgNf[ScCliFor],aCfgNf[ScTipoDoc])
									lRet := .F.
								EndIf
							EndIf
							
							If lRet
								If If(lFacImport,!lEICFinanc,.T.)
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Atualiza Financeiro - Comissoes³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									If !Empty(aCfgNf[ScEspecie]) .And. !Empty(aCfgNf[ScOpFin]) .And. aCfgNf[SaAtualiza][SlAtuFina]
										a100CliFor := &(cPrefC+IIf(aCfgNf[SAliasHead]=="SF1","_FORNECE","_CLIENTE"))
										nValor 	   := MaFisRet(,"NF_BASEDUP")
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Ponto de Entrada que permite alterar o valor total da Nota para base de calculos das duplicatas³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										cPet := LocxPEt(6)
										If !Empty(cPEt)
											nValor := ExecTemplate(cPet,.F.,.F.)
											If nValor <> MaFisRet(,"NF_BASEDUP")
												MaFisAlt(cPet,nValor)
											EndIf
										EndIf
										cPe	:=	LocxPE(6)
										If !Empty(cPE)
											nValor := ExecBlock(cPe,.F.,.F.)
											If nValor <> MaFisRet(,"NF_BASEDUP")
												MaFisAlt(cPe,nValor)
											EndIf
										EndIf
										If nValor>0
											GravaFina(aCfgNf[SAliasHead],aCfgNf[ScAliasFin],aDupl,aCfgNf[ScEspecie],aCfgNf[ScOpFin],aCfgNf[ScTipoDoc],aFin,aRecnoI)
										Endif
									EndIf
								Endif
							EndIf //lRet
						EndIf //lRet
					EndIf
				EndIf //lRet
			EndIf //lRet
		EndIf //lRet
	EndIf //lRet
EndIf //lRet

If cPaisLoc == "ARG" .and. GetMV("MV_EASY")=="S" .and. Alltrim(cEspecie) == "NCP" //.and. !Empty(SF2->F2_HAWB)
	lQtdZero  := .T.
	aCusto    := {}
	aCM       := {}
	cTesEIC   := ""
	nTxCusEIC := 0.00
	aImposto  := {}
	nPosSWN   := 0
	
	DbSelectArea("SWN")
	DbSetOrder(2)
	If DbSeek(xFilial("SWN")+SF2->F2_DOC+SF2->F2_SERIE)
	   While !Eof() .and.;
			WN_FILIAL == xFilial("SWN") .and.;
		   	WN_DOC == SF2->F2_DOC .and.;
		   	WN_SERIE == SF2->F2_SERIE
		   			   			   	
		   	SD2->(DbSetOrder(3))
			SD2->(DbSeek(xFilial("SD2")+SWN->WN_DOC+SWN->WN_SERIE+SWN->WN_FORNECE+SWN->WN_LOJA))
 		   	
		   	If WN_TIPO_NF == "N"	
		   	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gravar no SD3 a 'DE8' para o Produto                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock('SD3',.T.)
				Replace D3_FILIAL  With xFilial('SD3')
				Replace D3_COD	   With SWN->WN_PRODUTO
				Replace D3_GRUPO   With SB1->B1_GRUPO
				Replace D3_TIPO    With SB1->B1_TIPO
				Replace D3_LOCAL   With SWN->WN_LOCAL
				Replace D3_UM	   With SB1->B1_UM
				Replace D3_CONTA   With SB1->B1_CONTA
				Replace D3_DOC	   With SWN->WN_DOC
				Replace D3_QUANT   With 0.00
				Replace D3_CF	   With 'RE8' 	//-- Identifica Movimentacao com Origem no SIGAEIC
				Replace D3_TM	   With '999'
				Replace D3_USUARIO With SubStr(cUsuario,7,15)
				Replace D3_NUMSEQ  With SD2->D2_NUMSEQ
				Replace D3_EMISSAO With dDataBase
				Replace D3_CHAVE   With 'E9' 	//-- N„o Alterar !!!
				Replace D3_QTSEGUM With SWN->WN_QTSEGUM
				Replace D3_SEGUM   With SB1->B1_SEGUM
				Replace D3_IDENT   With ""		//cNumSeqD1  //-- Diferencia as Movimentacoes
				If SD3->(FieldPos("D3_DOCSWN")) > 0
					Replace D3_DOCSWN  With SWN->WN_PO_NUM
				EndIf
				If SD3->(FieldPos("D3_ITEMSWN")) > 0	
					Replace D3_ITEMSWN With SWN->WN_ITEM
				EndIf	
				MsUnLock()
						   		   		
                aCusto := {SWN->WN_VALOR,0,0,0,0}
                
				SWW->(DbSetOrder(1))
				If SWW->(MsSeek(xFilial("SWW")+SF2->F2_DOC+SF2->F2_SERIE))
					While ! SWW->(EOF()).AND.SWW->WW_FILIAL==xFilial("SWW") .AND.;
       					SWW->WW_NF_COMP == SF2->F2_DOC     .AND.;
		       			SWW->WW_SE_NFC  == SF2->F2_SERIE
						SWD->(DbSetOrder(3))
	       				If SWD->(DbSeek(xFilial("SWD")+Left(SWW->WW_DESPESA,3)+SWW->WW_NF_COMP+SWW->WW_HAWB))
	       				   cTesEIC   := SWD->WD_TES
						   nTxCusEIC := SWD->WD_TX_MOE	
	       				   Exit
	       				EndIf
	       				SWW->(DbSkip())
					End
				EndIf    
												
				aImpostos := TesImpInf(cTesEIC) //O tes é o mesmo para todos os itens do SWN

				For nY:=1 to Len(aImpostos)
					nPosSWN :=SWN->(FieldPos("WN_"+Substr(aImpostos[nY][2],4)))
					If nPosSWN > 0
						If ( aImpostos[nY][3]+aImpostos[nY][5] == "SN" )
							aCusto[1][1]+= SWN->(FieldGet(nPosSWN))
						ElseIf ( aImpostos[nY][3]+aImpostos[nY][5] == "NS" )
							aCusto[1][1]-= SWN->(FieldGet(nPosSWN))
						EndIf
					Endif
				Next nY
				
				aCM := AClone(aCusto)
				
				For nI := 1 To Len(aCusto)
					cMoeda := Str(nI,1)
					If nI > 1 .and. !Empty(GetMV("MV_MOEDA"+cMoeda))
					    If Empty(nTxCusEic)
					    	nTxCusEic := RecMoeda(dDataBase,nI)	
					    EndIf					
					    aCM[nI] := aCM[1]/nTxCusEic
					EndIf
				Next nI		 

				aCusto := GravaCusD3(aCM,,,,lQtdZero)
				
				B2AtuComD3(aCusto,NIL,NIL,NIL,NIL,.T.)
				
			EndIf
		   	DbSelectArea("SWN")
			DbSkip()
		End
	EndIf
EndIf
	
If lFacImport .And. l103Class   //Geracao de remisiones para notas de importacao
    DbSelectArea("SF1")
    LocXGerRem(,@aRecIMP)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada para integracao com Celerina³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPet := LocxPEt(7)
If lRet .And. !Empty(cPEt)
	ExecTemplate(cPEt,.F.,.F.)
EndIf
cPe	:=	LocxPE(7)
If lRet .And. !Empty(cPE)
	ExecBlock(cPE,.F.,.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada apos a gravacao de cabecalho da nota a apos as atualizacoes gerais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPet :=	LocxPEt(8)
If lRet .And. !Empty(cPEt)
	ExecTemplate(cPEt,.F.,.F.)
EndIf
cPe	:=	LocxPE(8)
If lRet .And. !Empty(cPE)
	ExecBlock(cPE,.F.,.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acerta a numeracao da Nota Fiscal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	If aCfgNf[SlFormProp]
		lRet := AtuNumNF(&(cPrefC+"_DOC"),&(cPrefC+"_SERIE"),aCfgNf[ScTipoDoc],aCfgNf[ScCliFor])
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finalizando Transacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If !lLocxAuto
	If lRet
		EndTran()
	Else
		DisarmTransaction()
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Destrava todos os registros que possam estar eventualmente travados.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsUnlockAll()
//EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Contabilizacao																											³
//³A contabilizacao pode ser desabilitada atraves do parametro aAtualiza, caso nao seja, obedece³
//³a configuracao das perguntas no parametro aPergs 															³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
If lRet .And. aCfgNf[SaAtualiza][SlCtbilOL] .And. aPergs[SlGerCtbil]
	CtbilNF(aCfgNf[SAliasHead],aCfgNf[SAliasCols],nRecnoC,aRecnoI,aCfgNf[SaLancPadC],aCfgNf[SaLancPadI],aPergs[SlVerCtbil],aPergs[SlAglutina])
EndIf
								
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da funcao de compensacao financeira quando for NCC e NDE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. (aCfgNf[SnTipo] == 4 .Or. aCfgNf[SnTipo] == 5) .And. aCfgNf[ScEspecie] $ MV_CRNEG .And. lTela 
	If cCompNc	== "1"
		CompensaNCC(aCfgNf[SAliasCols],aCfgNf[ScEspecie],aCfgNf[SaPergs])
	ElseIf cCompNc	== "3" .And. 	MsgYesNo(STR0035,STR0036) //"Deseja fazer agora a compensacao do titulo gerado?"###"Compensacao de titulos"
		CompensaNCC(aCfgNf[SAliasCols],aCfgNf[ScEspecie],aCfgNf[SaPergs])
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se for utilizado o GetSXENum() confirma o numero.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If __lSX8
	ConfirmSX8()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se deve finalizar as variaveis de gravacao de impostos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lTela .And. MaFisFound()
	MaFisEnd()
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada apos todas as gravacoes e apos fechamento da transacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPet	:=	LocxPEt(11)
If lRet .And. !Empty(cPEt)
	ExecTemplate(cPEt,.F.,.F.)		
EndIf	
cPe	:=	LocxPE(11)
If lRet .And. !Empty(cPE)
	ExecBlock(cPE,.F.,.F.)		
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se deve chamar a rotina de geracao de pedidos.                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If	lRet	.And. lTela 	.And.	aCfgNf[ScTipoDoc] $ 'BD'	.And.	aCfgNf[SAliasHead] == 'SF1' 
	nPos := AScan(aCabNota[1],{|x| x=='F1_GERAPED' })    
	If nPos > 0 
		If ValType(aCabNota[2][nPos]) == "A"					
			lGeraPed := (&(aCabNota[2][nPos][1]) == "1")
		Else
			lGeraPed := (aCabNota[2][nPos] == "1")
		EndIf
	EndIf             	
	If lGeraPed
		Processa({|| LocxGrvPed()},STR0121) //'Gerando informacao de pedidos...'
	Endif	
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura aCols original³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCols := aClone(aSavaCols)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GRAVAITENSNF ºLenadro C.G. ³Microsiga  º Data ³  09/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua gravacao de todos os itens de Notas Fiscais         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
           
/*Parametros
aCitensOri  - conteudo dos itens
aCpItensOri - campos dos itens
cAlias		- nome do arquivo(Alias) de itens da nota
cAliasCF	- Alias do cliente ou fornecedor (SA1/SA2)
aTotaliz 	- informacoes sobre os campos que devem ser totalizados
			[1] - array com o nome dos campo de cabecalho que devem ser totalizados 
			[2] - array com a formula para totalizar cada um dos campos
cTipDoc 	- 	Tipo de documento da Nota Fiscal
			  	N - Normal ; C - Complemento ; D - Devolucao ; B - Beneficiamento
Obs.: Pode ser passado tanto o conteudo propriamente dito quanto uma formula para o conteudo no array aCittens, mas
quando for uma formula, mudar a posicao de conteudo para que seja um array de duas posicoes onde a formula esta na
primeira e na seguna alguma expressao booleana para execucao da formula

Retorno
aRet	 	- retorno da funcao
		   [1] - aRecnoI
		   [2] - aCpTotal
		   [3] - aTotal
*/

Function GravaItensNF(aCitensOri,aCpItensOri,cAlias,aTotaliz,cAliasCF,cTipDoc)

Local nI,nX,cI	:=StrZero(0,TamSX3(If(cAlias=="SD2",'D2_','D1_')+'ITEM')[1])									//flag's para loop's
Local aArea    := {}						//guarda configuracoes de arquivo
Local aRecnoI  := {}						//acumula o numero dos registros que foram gravados sequencialmente
Local lForm	   := .F.						//Indica se a linha atual do array aCitens possui algum conteudo que seja formula
Local aRet 	   := array(4)					//Array com o conteudo do retorno da funcao
Local lRet 	   := .T.						//Retorno da funcao. Indica incosistencia da funcao
Local aPars	   := {}						//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())
Local aCitens  := aClone(aCitensOri)
Local aCpItens := aClone(aCpItensOri)
/*										   [1] - aRecnoI
										   [2] - aCpTotal
										   [3] - aTotal
*/
Local cAux     := ""
Local aRecTmp  := {}
Local	nDeleted := 0

Asize(aTotaliz, 3)    
aTotaliz[3] := IIf(Empty(aTotaliz[3]) .Or. ValType(aTotaliz[3]) != "A", {}, aTotaliz[3])
Asize(aTotaliz[3], Len(aTotaliz[1]))
Asize(aTotaliz[2], Len(aTotaliz[1]))
Aeval(aTotaliz[2], { |x,y| If(x==NIL,aTotaliz[2][y]:="0",) }) 
Afill(aTotaliz[3], 0)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consiste passagem de parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"aCitens"	, aCitens	, SpEmpty					} )
Aadd(aPars, {"aCpItens"	, aCpItens	, SpEmpty					} )
Aadd(aPars, {"cAlias"	, cAlias	, Sp2String	, "SD1"	, "SD2"	} )
Aadd(aPars, {"cAliasCF"	, cAliasCF	, Sp2String	, "SA1"	, "SA2"	} )
Aadd(aPars, {"cTipDoc"	, cTipDoc	, SpEmpty					} )
lRet := LocxParam("GRAVAITENSNF", aPars)

If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Guarda configuracoes de arquivo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aArea  := GetArea()
	               
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Iniciando Fiscal, se necessario                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !MaFisFound()
		InicializaFis(MontaHeader(aCpItens),aCitens,IIf(cAlias=="SD1","SF1","SF2"),cAlias,cAliasCF,cTipDoc)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava Itens e acumula totais³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DBSelectArea(cAlias)                
	nI := 0
	If l103Class 
		cAux:=xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
		SD1->(MsSeek(cAux))
	    While (SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA)==cAux
	    	Aadd(aRecnoI,SD1->(Recno()))
	    	SD1->(DbSkip())
	    Enddo
	Endif
	For nI := 1 to Len(aCitens)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a linha nao esta deletada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aCitens[nI][Len(aCitens[nI])] 
			If !l103Class
				AADD(aRecnoI,0)
			Endif
			Loop
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Consiste quantidade de campos e conteudos passados³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aCitens[nI]) != Len(aCpItens)+1
			Alert(cAlias+" ; FUNCTION:'GRAVAITENSNF'")
			RestArea(aArea)
			lRet := .F.
		EndIf
		
		If lRet //(2)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se posuir algum campo que seja formula, carrega o conteudo dos campos em variaveis de memoria³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lForm := .F.                                                         
			Aeval(aCitens[nI], { |x| If(ValType(x)=="A",lForm:=.T.,) })
	    	IIf(lForm, 	Aeval(aCpItens, { |x,y| If(x!=NIL,{ || &("M->"+x):=CriaVar(x),&("M->"+x):=If(ValType(aCitens[nI][y])!="A",aCitens[nI][y],NIL)},) }), )
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Trava Registro³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If l103Class
				(cAlias)->(DbGoto(aRecnoI[nI]))
				RecLock(cAlias,.F.)
			Else
				RecLock(cAlias,.T.)
			Endif
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Varrendo todos os campos para cada item³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nX := 0
			For nX := 1 to Len(aCpItens)           
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³Verifica a existencia do campo no arquivo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				If &(cAlias+"->"+"(FieldPos('"+aCpItens[nX]+"')) <> 0") 
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se deve executar formula ou ja e o conteudo. O que define isso e o caracteristica da posicao do array ³
					//³de dados. Se for um array, o mesmo deve conter duas posicoes e a segunda posicao indica se e formula ou nao.   ³
					//³Se a segunda posicao deste array for .T., executa-se entao a formula que deve estar contida na primeira posicao³
					//³do array 																									  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ValType(aCitens[nI][nX]) == "A" 
						If Len(aCitens[nI][nX]) >= 2 .And. !Empty(aCitens[nI][nX][2]) .And. aCitens[nI][nX][2]
							Replace &(aCpItens[nX]) With ExecFormula(aCitens[nI][nX][1],,)
						EndIf
					Else
						Replace &(aCpItens[nX]) With aCitens[nI][nX]
					EndIf
				EndIf
			Next nX     
  			cI	:=	Soma1(cI,Len(cI))
  			Replace &(PrefixoCpo(aCfgNF[SAliasCols])+"_ITEM") With cI
	    
			If cAlias=="SD2" .And. GetNewPar('MV_DESCSAI','1') =='2'
	     		SD2->D2_TOTAL 		:= SD2->D2_TOTAL - SD2->D2_DESCON
				SD2->D2_PRCVEN		:= NoRound(SD2->D2_TOTAL/SD2->D2_QUANT,TamSX3("D2_PRCVEN")[2]) 
			EndIf	

			If cAlias=="SD1" .And. l103Class
				SD1->D1_DTDIGIT	:= dDataBase
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Destrava Registro³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			MsUnlock()
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Acumula o numero dos registros gravados³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !l103Class
				AADD(aRecnoI, Recno())
			Endif
		    
		//lRet (2)
		Else
			Loop
		EndIf 
		
	Next nI 
		
	If lRet //(3)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calculando campos que devem ser totalizados³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(aTotaliz)
			Aeval(aTotaliz[2], { |x,y| aTotaliz[3][y]:=IIf(!Empty(x),ExecTotal(x,aCpItensOri,aCitens),0) })
		EndIf
		  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Acertando conteudo de retorno³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   aRecTmp := aClone(aRecnoI)
		aRet[4] := aRecnoI
		aRet[2] := aTotaliz[1]
		aRet[3] := aTotaliz[3]
		For nX:=1 to Len(aRecTmp)
			If aRecTmp[nX]==0
				ADel(aRecTmp,nX)
				nX--
				nDeleted++
			Endif		
		Next nX
		aSize(aRecTmp,Len(aRecTmp)-nDeleted)
		aRet[1] := aRecTmp
		//Devolve a pos. do array com o conteudo original, sem 0. Foi adicionada 0 qdo o item for apagado.
		//Essa alteracao refletira na funcao grava imposto. (Eval que chama a MaFisWrite)
	EndIf //lRet (3)
EndIf //lRet (1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Devolvendo configuracoes de arquivo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)
	  
Return(aRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GRAVACABNF   ºLenadro C.G. ³Microsiga  º Data ³  09/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua gravacao do cabecalho de Notas Fiscais              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
           
/*Parametros
aCabNotaOri - cabecalho da Nota
		   [1] - campos do cabecalho
		   [2] - conteudo dos campos do cabecalho * pode ser uma formula inclusive quando for um totalizador
		   [3] - indica se o campo e totalizador (Default .F.)
cAlias   - nome do arquivo(Alias) de itens da nota

Obs.: Pode ser passado tanto o conteudo propriamente dito quanto uma formula para o conteudo no array aCabNota[2], mas
quando for uma formula, mudar a posicao de conteudo para que seja um array de duas posicoes onde a formula esta na
primeira e na seguna alguma expressao booleana para execucao da formula

*/

Function GravaCabNF(aCabNotaOri,cAlias)

Local nI,nX					//flag's para loop's
Local aArea    := {}		//guarda configuracoes de arquivo
Local nRecnoC  := 0			//armazena o numero do registro gravado
Local aPars	   := {}		//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())
Local lForm    := .F.		//Flag que indica se algum conteudo de cabecalho e uma formula
Local lRet 	   := .T.		//Retorno da funcao. Indica incosistencia da funcao
Local aCabNota := aClone(aCabNotaOri)
Local nPosCor  := 0
Local cCpoCor  := ""
Local nPosCorDat:=0,cPosCorDoc:=0,nPosCorSer:=0,nPosCorEsp:=0,nPosCorFor:=0,nPosCorLoj:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"aCabNota"	,aCabNota		,SpLenArray		,2		,3		} )
Aadd(aPars, {"aCabNota",aCabNota[1]	,SpEmpty						} )
Aadd(aPars, {"aCabNota",aCabNota[2]	,SpEmpty						} )
Aadd(aPars, {"aCabNota",cAlias			,Sp2String		,"SF1"	,"SF2"	} )
lRet := LocxParam("GRAVACABNF",aPars)

Aeval(aCabNota[1], { |x,y| IIf(Empty(aCabNota[3][y]),aCabNota[3][y]:=.F.,) })
                    
If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Salvando configuracoes do arquivo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aArea  := GetArea()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se posuir algum campo que seja formula, carrega o conteudo dos campos em variaveis de memoria³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lForm := .F.                                                         
	Aeval(aCabNota[2], { |x| If(ValType(x)=="A",lForm:=.T.,) })
	IIf(lForm, 	Aeval(aCabNota[1], { |x,y| If(x!=NIL,{ || &("M->"+x):=CriaVar(x),&("M->"+x):=If(ValType(aCabNota[2][y])!="A",aCabNota[2][y],NIL)},) }), )
	
	If lUsaCor  //grava o numero correlativo
		cCpoCor:=PrefixoCpo(cAlias)
		nPosCor:=Ascan(aCabNota[1],cCpoCor+"_NUMCOR")
		If nPosCor>0
			nPosCorDat:=Ascan(aCabNota[1],cCpoCor+"_DTDIGIT")
			If nPosCorDat==0
				nPosCorDat:=Ascan(aCabNota[1],cCpoCor+"_EMISSAO")
			Endif
			nPosCorDoc:=Ascan(aCabNota[1],cCpoCor+"_DOC")
			nPosCorSer:=Ascan(aCabNota[1],cCpoCor+"_SERIE")
			nPosCorEsp:=Ascan(aCabNota[1],cCpoCor+"_ESPECIE")
			nPosCorFor:=Ascan(aCabNota[1],cCpoCor+If(cCpoCor="F1","_FORNECE","_CLIENTE"))
			nPosCorLoj:=Ascan(aCabNota[1],cCpoCor+"_LOJA")
			aCabNota[2][nPosCor]:=CORR_GRAVA(If(nPosCorDat>0,aCabNota[2][nPosCorDat],dDataBase),;
												aCabNota[2][nPosCor],;
												If(nPosCorDoc>0,aCabNota[2][nPosCorDoc],""),;
												If(nPosCorSer>0,aCabNota[2][nPosCorSer],""),;
												If(nPosCorEsp>0,aCabNota[2][nPosCorEsp],""),;
												If(nPosCorFor>0,aCabNota[2][nPosCorFor],""),;
												If(nPosCorLoj>0,aCabNota[2][nPosCorLoj],""))
		Endif
	Endif    
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
	//³Grava cabecalho³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	DBSelectArea(cAlias)
	RecLock(cAlias,!l103Class)
	nI := 0
	For nI := 1 to Len(aCabNota[1])
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica existencia do campo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If &(cAlias+"->"+"(FieldPos('"+aCabNota[1][nI]+"')) <> 0") 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se e formula ou conteudo propriamente dito. O que define isso e a caracteristica da posicao do	³
			//³array de conetudo. Se for um array, a segunda posicao do mesmo deve indicar se e uma formula ou nao.		³
			//³Se for .T. executa formula do conteudo da posicao [1]													³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ValType(aCabNota[2][nI]) == "A" 
				If Len(aCabNota[2][nI]) >= 2 .And. !Empty(aCabNota[2][nI][1]) .And. aCabNota[2][nI][2]
					Replace &(aCabNota[1][nI]) With ExecFormula(aCabNota[2][nI][1],,)
				EndIf
			Else	 		
				Replace &(aCabNota[1][nI]) With aCabNota[2][nI]	
			EndIf
		EndIf

	Next nI           
	If cAlias=="SF1" .And. l103Class
		SF1->F1_RECBMTO := SF1->F1_DTDIGIT
		SF1->F1_DTDIGIT := dDataBase
		SF1->F1_FORMUL  := IIF(aCfgNF[SlFormProp],"S",IIF(SF1->F1_FORMUL=="N","N"," "))
   Endif
	If cAlias=="SF2" .And. GetNewPar('MV_DESCSAI','1') =='2'
		SF2->F2_VALMERC -= SF2->F2_DESCONT
	Endif
	MsUnlock()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Guarda numero do registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nRecnoC := Recno()
	
EndIf //lRet (1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada apos gravacao dos campos de cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPet := LocxPEt(9)
If lRet .And. !Empty(cPEt)
	ExecTemplate(cPEt,.F.,.F.)
EndIf
cPe	:=	LocxPE(9)
If lRet .And. !Empty(cPE)
	ExecBlock(cPE,.F.,.F.)
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Devolvendo configuracoes do arquivo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)

Return(nRecnoC)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CONSISTECAMPOS ºLeandro C.G. ³Microsiga º Data ³  09/10/01  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica existencia de campos em um arquivo retornando os  º±±
±±º			 ³ campos que nao existem                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Parametros
aCpos    - campos que devem ser consistidos
cAlias   - arquivo(Alias) em que os campos devem existir
lDevolve - Indica se deve retornar os campos nao existente ou nao (padrao .F.)
Obs.: se nao retornar os campos devolve .T. quando existirem todos os campos e .F. se algum campo nao existir
*/

Function ConsisteCampos(aCpos,cAlias,lDevolve)

Local nI,nX		   				//flag's para loop's
Local aArea      := GetArea() 
Local aAreaSX3   := GetArea("SX3")
Local lRet       := .F.		//Devolucao da funcao
Local cAux       := ""			//Auxiliar para qualquer caractere
Local cCpo       := ""			//Nome de cada campo quando encontrado no SX3
Local cPrefixo   := ""			//Prefixo do Alias (cAlias) desejado
Local aNExist    := {} 		//Array que armazena todos os campos nao existentes. Pode ser devolvida como parametro se "lDevolve == .T."
Local lExiste    := .F.    	//Indica se o campo existe 
Local lExisteFin := .F.    	//Indica se existe titulo no financeiro  	
Local aAux       := {}
Default lDevolve := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica existencia do Alias passado por parametro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cAlias == NIL 
	lRet := .F.
EndIf
If cAlias == NIL .Or. !ExisteAlias(cAlias)
	lRet := .F.
EndIf

If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica existencia de cada campo passado como parametro para o Alias³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DBSelectArea("SX3")
	DBSetOrder(2)
	Default aCpos := {}
	nI   := 0
	For nI := 1 to Len(aCpos)         
		aAux := ExisteCampo(aCpos[nI],.T.) //Devolve duas posicoes [1]-indica existencia do campo [2]-indica status do campo(vide "ExisteCampo")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando aAux[1] == .F. significa que o campo nao e valido                   ³
		//³Quando aAux[2] == 1, significa que o campo e virtual. Neste caso e feita a ³
		//³consistencia da existencia do campo no arquivo, atraves do FieldPos		  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If 	!aAux[1]
			If !lDevolve 
				RestArea(aAreaSX3)
				RestArea(aArea)
				lRet := .F.
				Loop
			EndIf
			AADD(aNExist,aCpos[nI])
		EndIf  
	Next nI
	   
EndIf //lRet (1)

RestArea(aAreaSX3)
RestArea(aArea)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Devolve campos que nao existem se houverem ou simplesmente indica ³
//³inconsistencia dos campos passados								 			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(IIf(lDevolve, IIf(lRet,aNExist,{}), lRet))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GravaCusNF     ºLeandro C.G. ³Microsiga º Data ³  15/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava o valor de custo total de um item de uma nota fiscal  º±±
±±º          ³nas cinco moedas, atualizando SD1 ou SD2					   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                                                           
/*Parametros
cAlias   - Alias que deve ser gravado (SD1/SD2) (obrigt)
aCusto   - Custo a ser atualizado nas cinco moedas
*/

Function GravaCusNF(cAlias, aCusto)

Local cPrefixo := ""		//Prefixo do Alias (cAlias) 
Local lRet 	   := .T.		//Retorno da funcao. Indica incosistencia da funcao
Local aArea    := {}		//Guarda configuracoes atuais de arquivos 
Local aPars	   := {}		//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())
           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"cAlias"	, cAlias		, Sp2String	, "SD1"	, "SD2"	} )
Aadd(aPars, {"aCusto"	, aCusto		, SpEmpty					} )
Aadd(aPars, {"aCusto"	, aCusto[1]	, SpEmpty					} )
lRet := LocxParam("GRAVACUSNF",aPars)

ASIZE(aCusto, 5)                          

aArea  := GetArea()
                                                                     
If lRet //(1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizando valor de custo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPrefixo := PrefixoCpo(cAlias)
	Reclock('SD1')
	Replace &( cPrefixo + "_CUSTO" )	With &( AllTrim(Str(aCusto[1])) )
	nI := 0 
	For nI := 2 to Len(aCusto)
		Replace &( cPrefixo + "_CUSTO" + AllTrim(Str(nI)) )		With &( AllTrim(Str(aCusto[nI])) )
	Next nI
	Replace &( cPrefixo + "_CUSORI" )	With &( AllTrim(Str(aCusto[1])) )
	MsUnlock()
EndIf //lRet (1)

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ESTQNOTA       ºLeandro C.G. ³Microsiga º Data ³  19/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍ³ÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua o controle de todas as atualizacoes referentes ao    º±±
±±º          ³estoque que sao necessarias na gravacao de uma Nota fiscal   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍ³ÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Parametros
cAliasC		-	Alias de cabecalho de Nota Fiscal
cAliasI		- 	Alias de Itens de Nota Fiscal
cAliasCF	- 	Indica se e cliente ou fornecedor (SA1-Cliente ; SA2-Fornecedor)     
cSinal 		- 	Indica se a movimentacao deve somar ou subtrair o estoque (+/-)
cTipDoc 	- 	Tipo de documento da Nota Fiscal
			  	N - Normal ; C - Complemento ; D - Devolucao ; B - Beneficiamento
nRecnoC		- 	Numero do registro referente ao cabecalho da Nota Fiscal
aCusto		- 	Custo referente ao item da atualizacao de estoque em todas as moedas utilizadas
aPosicionou	- 	Array contendo a indicacao dos arquivos que estao posicionados posicionados
				[lSF4]-Indica se foi posicionado SF4 (TES)
				[lSB1]-Indica se foi posicionado SB1 (PRODUTO)
				[lSAx]-Indica se foi posicionado SA1 OU SA2 (CLIENTE OU FORNECEDOR)             
				[lSC5]-Indica se foi posicionado SC5 (PEDIDOS DE VENDA)				
				[lSC6]-Indica se foi posicionado SC6 (ITENS DE PEDIDOS DE VENDA)				
				[lSC9]-Indica se foi posicionado SC9 (PEDIDOS DE VENDA LIBERADOS)
				[lSC7]-Indica se foi posicionado SC7 (PEDIDOS DE COMPRA)				
lGeraPv		-	Indica se deve gerar pedido de venda sobre a Nota Fiscal, valido apenas para notas de devolucao (Default .F.)
								
Obs.: Esta rotina parte do principio que o registro de cabecalho e itens da Nota Fiscal ja estao posicionados
no registro correto
*/

Function EstqNota(cAliasC,cAliasI,cSinal,cTipDoc,cAliasCF,nRecnoC,aCusto,aPosicionou,lGeraPv,aRecsSF1)
             
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis Locais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nI,nX																//Flag's para Loop's
Local cPrefC      := cAliasC + "->" + PrefixoCpo(cAliasC)				//Prefixo do Alias de cabcalho (F1;F2)
Local cPrefI      := cAliasI + "->" + PrefixoCpo(cAliasI)  			//Prefixo do Alias de Itens (D1;D2)
Local cCliFor     := IIf(cAliasI=="SD1", "_FORNECE", "_CLIENTE")  	//Indica se e cliente ou fornecedor
Local cPreco      := IIf(cAliasI=="SD1", "_VUNIT", "_PRCVEN")   		//Indica se e cliente ou fornecedor
Local nQtdMoeda   := 5												  	//Quantidade utilizada de moedas
Local aCusTot     := array(nQtdMoeda)									//Custo total em todas as moedas
Local lRet		  := .T.												//Retorno da funcao. Indica incosistencia da funcao
Local lEnviaCQ	  := .F.												//Indica se o item foi ou nao enviado ao controle de qualidade
Local aPars	   	  := {}												//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())
Local cChave		:=	""
Local nRecBD		:=	0
Local nQtdDist		:=	0
Local lRastro		:= .F.
Local cLoteSDA		:=	""
Local aNfOrig     := array(7)		//array com o conteudo dos campos utilizados para chave de busca da nota de origem
/*				    			  	[1]- _FILIAL
  					    		  	[2]- _DOC
								  	[3]- _SERIE
								  	[4]- _FORNECE;_CLIENTE
							  		[5]- _LOJA
							  		[6]- _COD
							  		[7]- _ITEM
*/
Local aDados     := array(15)		//Conteudo dos campos que serao gravados no SB6
/*				    				[1]		- Sequencia Identificadora (NUMSEQ quando for "Poder3 == R" e IDENTB6 quando for "Poder3 == D"
					 				[2]		- Codigo do Produto
									[3]		- Local - Almoxarifado		  
									[4]		- Preco unitario do produto
							  		[5]		- Quantidade da Movimentacao na unidade de medida 1
							  		[6]		- Unidade de medida 1
							  		[7]		- Quantidade da Movimentacao na unidade de medida 2
							  		[8]		- Unidade de medida 2
							  		[9]		- Codigo do Cliente ou Fornecedor
							  		[10]	- Codigo da loja do cliente ou Fornecedor
							  		[11]	- Numero da Nota Fiscal    
							  		[12]	- Serie da Nota fiscal
							  		[13]	- Data de Emissao da Nota Fiscal
							  		[14]	- Data de Lancamento da Nota Fiscal
							  		[15] 	- Codigo do TES
*/

Local cFilOri

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis Private³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cTipo 	 := cTipDoc			//Utiizada na funcao LxA103SB2 e precisava ser declarada
Private aPedPV	 := array(1)		//aray com conteudo para geracao de pedidos de venda a partir de uma nota de devolucao
/*									[x][1] - serie da nota de origem (D1_SERIORI)
									[x][2] - numero da nota de origem (D1_NFORI)
									[x][3] - item da Nota de Origem (D1_ITEMORI)
									[x][4] - fornecedor (D1_FORNECE)
									[x][5] - loja (D1_LOJA)
									[x][6] - quantidade atual (D1_QUANT)
									[x][7] - Registro atual (Recno)
*/
Default lGeraPv  := .F.
Default aRecsSF1 := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"cAliasC"	, cAliasC	, Sp2String	, "SF1"	, "SF2"	} )
Aadd(aPars, {"cAliasI"	, cAliasI	, Sp2String	, "SD1"	, "SD2"	} )
Aadd(aPars, {"cSinal"	, cSinal		, Sp2String	, "+"	, "-"	} )
Aadd(aPars, {"cTipDoc"	, cTipDoc	, SpEmpty					} )
Aadd(aPars, {"cAliasCF"	, cAliasCF	, Sp2String	,"SA1"	, "SA2"	} )
Aadd(aPars, {"nRecnoC"	, nRecnoC	, SpEmpty					} )
Aadd(aPars, {"aCusto"	, aCusto		, SpEmpty					} )
If aCfgNf[SlConFrDp][1].Or.aCfgNf[SlConFrDp][2]
	Aadd(aPars, {"aRecsSF1"	, aRecsSF1	, SpEmpty	} )
Endif
lRet := LocxParam("ESTQNOTA", aPars)

If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Definindo valores padrao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Asize(aPosicionou, nMaxPos)
	nI := 0
	For nI := 1 to nMaxPos
		aPosicionou[nI] := IIf(aPosicionou[nI]==NIL, .F., aPosicionou[nI])
	Next nI
	
	      
	If lRet //(2)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Montando array com dados para localizar uma possivel Nota fiscal de Origem³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aNfOrig := { &(cPrefI+"_FILIAL")	, &(cPrefI+"_NFORI")	, &(cPrefI+"_SERIORI")	, &(cPrefI+cClifor)	,;
		&(cPrefI+"_LOJA")		, &(cPrefI+"_COD")		, &(cPrefI+"_ITEMORI") 	}
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando for uma Nota de despesas de Importacao monta um array com o numero dos registros de todas   ³
		//³as Notas Originais e cria os registros de amarracao da Notas Atuais com as de origem no arquivo SF8³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cAliasI == "SD1" .And. SD1->D1_ORIGLAN =='DP'
			A119Grava(.F.,nRecnoC,aRecsSF1,,.F.)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando for uma Nota de conhecimento de frete monta um array com o numero dos registros de todas    ³
		//³as Notas Originais e cria os registros de amarracao da Notas Atuais com as de origem no arquivo SF8³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cAliasI == "SD1" .And. SD1->D1_ORIGLAN =='FR'
			A116Grava(.F.,nRecnoC,aRecsSF1,,.F.)
		EndIf
		
		If lRet //(3)
				                      
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza SB6 - Poder de Terceiros ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF4->F4_PODER3 $ "R|D" //Alexandre Silva
				MaAtuSB6(cAliasI,IIf(cAliasI=="SD1",1,3))
			EndIf
			                    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ponto de Entrada apos atualizacoes do SB2³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cPet := LocxPEt(10)
			If !Empty(cPEt)
				ExecTemplate(cPEt,.F.,.F.)
			EndIf
			cPe	:=	LocxPE(10)
			If !Empty(cPE)
				ExecBlock(cPE,.F.,.F.)
			EndIf
			
			If lRet
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento do Controle de Qualidade³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lEnviaCQ := TrataCQ(cAliasI,SF4->F4_CODIGO,SF4->F4_PODER3,cTipDoc,aRecsSF1)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza SB2 - Saldos Fisico e financeiro  e Rastreabilidade³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cAliasI == "SD1"  //Chama rotina do padrao
					B2AtuComD1(&(cSinal + "1"))
				Else              
					B2AtuComD2({SD2->D2_CUSTO1,SD2->D2_CUSTO2,SD2->D2_CUSTO3,SD2->D2_CUSTO4,SD2->D2_CUSTO5},;
						&(cSinal + "1"),If(aPosicionou[lSC9],{ {SD2->D2_PEDIDO,SD2->D2_ITEMPV,SD2->D2_SEQUEN,SD2->D2_QUANT,SD2->D2_QTSEGUM} },),aPosicionou[lSC9])
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Gera o Servico no DCF - INTEGRACAO COM O WMS				   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If  GetMV('MV_INTDL') == 'S' .And. !Empty(SD2->D2_SERVIC) .And. cAliasI == "SD2"
						CriaDCF('SD2')
					EndIf
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Envia o Produto em questao para o CQ (Materiais ou Celerina)³ // Verificar
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lEnviaCQ
					LxA103AtuQuali(SD1->D1_COD, SD1->D1_DOC, SD1->D1_SERIE, SD1->D1_FORNECE, SD1->D1_LOJA, SD1->D1_ITEM, cTipDoc, .T., 1, aRecsSF1)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera Req. RE5 vinculada a NF Entrada ( Apr. OP )         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cAliasI == "SD1"
					LxA103GerRE5(lEnviaCQ)
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento exclusivo para Notas de Devolucao³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cTipDoc == "D" 
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza Nota Fiscal de Origem³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					AtuNfOri(cAliasI,aNfOrig)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se deve gerar pedido de venda ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cAliasI == "SD1"  .And. lGeraPv
						aPedPv[1] := { SD1->D1_SERIORI,SD1->D1_NFORI,SD1->D1_ITEMORI,SD1->D1_FORNECE+SD1->D1_LOJA,SD1->D1_QUANT,SD1->(Recno()) }
						a103GrvPV(1,aPedPv)
					EndIf
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento exclusivo para Notas de Retorno  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aCfgNf[SnTipo] == 63
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza Nota Fiscal de Origem³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					AtuNfOri(cAliasI,aNfOrig)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Faz a distribuicao automatica ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Localiza(SD1->D1_COD).And. Alltrim(M->F1_PEDVEND) == "AUTO"
						nQtdDist	:=	SD1->D1_QUANT
						SD2->(DBSetOrder(3))
						If SD2->(MSSeek(aNfOrig[1]+aNfOrig[2]+aNfOrig[3]+aNfOrig[4]+aNfOrig[5]+aNfOrig[6]+aNfOrig[7]))
							cChave	:=	SD2->(D2_COD+D2_LOCAL+D2_NUMSEQ+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA)
							SDA->(DbSetOrder(1))
							SDA->(MsSeek(xFilial()+cChave))
							cLoteSDA	:=	SDA->DA_LOTECTL
							lRastro	:=	Rastro(SDA->DA_PRODUTO)
							SDB->(DbSetOrder(1))
							SDB->(MsSeek(xFilial()+cChave))
							While nQtdDist > 0 .And. !SDB->(EOF()) .And. xFilial('SDB') == SDB->DB_FILIAL .And. cChave == ;
								SDB->(DB_PRODUTO+DB_LOCAL+DB_NUMSEQ+DB_DOC+DB_SERIE+DB_CLIFOR+DB_LOJA)
								If lRastro .And. !(cLoteSDA==SDB->DB_LOTECTL)
									SDB->(dbSkip())
									Loop
								EndIf
								nRecDb	:=	SDB->(Recno())
								A100Distri(SD1->D1_COD, SD1->D1_LOCAL, SD1->D1_NUMSEQ, SD1->D1_DOC, SD1->D1_SERIE, SD1->D1_FORNECE, SD1->D1_LOJA, SDB->DB_LOCALIZ, SDB->DB_NUMSERI, Min(SDB->DB_QUANT,nQtdDist), SDB->DB_LOTECTL, SDB->DB_NUMLOTE )
								nQtdDist	-=	Min(SDB->DB_QUANT,nQtdDist)
								SDB->(MsGoTo(nRecDb))
								SDB->(DbSkip())
							Enddo
						Endif
					Endif
				Endif
			EndIf //lRet (4)
		EndIf //lRet (3)
	EndIf //lRet (2)
EndIf //lRet (1)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PosicionaC     ºLeandro C.G. ³Microsiga º Data ³  22/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Posiciona arquivos utilizados na atualizacao da Nota fiscal º±±
±±º			 ³a partir do cabcalho da Nota fiscal						   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GravaNfGeral                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Parametros
cAliasC		- Alias de cabecalho da nota fiscal (SF1;SF2)              
nRecnoC		- Numero do Registro de cabecalho da Nota Fiscal
cAliasCF	- Indica se deve posicionar Cliente ou Fornecedor (SA1;SA2)
*/
        
Function PosicionaC(cAliasC,nRecnoC,cAliasCF)

Local cPrefC  := cAliasC + "->" + PrefixoCpo(cAliasC)				//Prefixo do Alias do cabecalho de Nota Fiscal
Local cCliFor := IIf(cAliasC=="SF2", "_CLIENTE", "_FORNECE")		//Campo de cliente ou fornecedor de acordo com o arquivo de Nota
Local lRet 	  := .T.												//Retorno da funcao. Indica incosistencia da funcao
Local aPars   := {}												//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo Parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"cAliasC"	, cAliasC	, Sp2String	, "SF1"	, "SF2"	} )
Aadd(aPars, {"cAliasCF"	, cAliasCF	, Sp2String	, "SA1"	, "SA2"	} )
Aadd(aPars, {"nRecnoC"	, nRecnoC	, SpEmpty					} )
lRet := LocxParam("POSICIONAC",aPars)

If lRet //(1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posicionando arquivos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	&( cAliasC  + "->(MSGoto(" + AllTrim(Str(nRecnoC)) + "))" )			//Cabecalho da Nota
	&( cAliasCF + "->(DBSetOrder(1))" )									//Cliente ou fornecedor
	&( cAliasCF + "->(MSSeek('" + xFilial(cAliasCF) + &(cPrefc+cCliFor) + &(cPrefC+"_LOJA") + "', .F.))" ) 
EndIf //lRet (1)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PosicionaI     ºLeandro C.G. ³Microsiga º Data ³  22/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Posiciona arquivos utilizados na atualizacao da Nota fiscal º±±
±±º			 ³a partir dos itens da Nota fiscal						   	   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ EstqNota                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Parametros
cAliasI	- Indica o Alias de Itens da Nota Fiscal
cAliasCF	- Indica se e cliente ou fornecedor (SA1-CLIENTE / SA2-FORNECEDOR)
*/
        
Function PosicionaI(cAliasI,cAliasCF)

Local cPrefI  := ""							//Prefixo do Alias de Itens de Notas Fiscais
Local cPrefCF := ""    						//Prefixo do Alias de Cliente ou Fornecedor
Local cCliFor := ""						    //Guarda nome do campo de cliente (_CLIENTE) ou (_FORNECEDOR) conforme o necessario
Local lRet 	  := .T.						//Retorno da funcao. Indica incosistencia da funcao
Local cAliasR := ""							//Indica o Alias de Remito (SCN/SCM) utilizado de acordo com o tipo de Nota Fiscal
Local aPars   := {}						//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())
Local aSeek   := Array(nMaxPos)			//Array contendo indicacao dos arquivos que foram posicionados
Local aArea	  := GetArea()
Local aAreaI  := (cAliasI)->(GetArea())
Local aAreaSF1
/*											[lSF4]-Indica se foi posicionado SF4 (TES)
											[lSB1]-Indica se foi posicionado SB1 (PRODUTO)
											[lSAx]-Indica se foi poscionado SA1 OU SA2 (CLIENTE OU FORNECEDOR)
											[lSC5]-Indica se foi posicionado SC5 (PEDIDOS DE VENDA)
											[lSC6]-Indica se foi posicionado SC6 (ITENS DE PEDIDOS DE VENDA)
											[lSC9]-Indica se foi posicionado SC9 (PEDIDOS DE VENDA LIBERADOS)
											[lSC7]-Indica se foi posicionado SC7 (PEDIDOS DE COMPRA)																			
											[lSD1]-Indica se foi posicionado SD1 (REMITO DE COMPRA)																			
											[lSD2]-Indica se foi posicionado SD2 (REMITO DE VENDA)																		
											[nRecSD1]-Indica o recno do SD1 se posicionado                														
											[nRecSD2]-Indica o recno do SD2 se posicionado                														
*/				

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo Parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"cAliasI"	, cAliasI	, Sp2String	, "SD1"	, "SD2"	} )
Aadd(aPars, {"cAliasCF"	, cAliasCF	, Sp2String	, "SA1"	, "SA2"	} )
lRet := LocxParam("POSICIONAI",aPars)

If lRet //(1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Definindo valores padrao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPrefI  := cAliasI  + "->" + PrefixoCpo(cAliasI)		
	cPrefCF := cAliasCF + "->" + PrefixoCpo(cAliasCF)    
	cCliFor := IIf(cAliasI=="SD1","_FORNECE","_CLIENTE")
	Afill(aSeek, .T.)
	
	//ÚÄÄÄÄÄÄÄÄÄ¿
	//³TES (SF4)³
	//ÀÄÄÄÄÄÄÄÄÄÙ
	If SF4->(EOF().Or.BOF()) .Or. SF4->F4_FILIAL+SF4->F4_CODIGO != xFilial("SF4")+&(cPrefI+"_TES")	
		SF4->( DBSetOrder(1) )
		aSeek[lSF4] := SF4->(MSSeek(xFilial("SF4")+&(cPrefI+"_TES"), .F.))
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³PRODUTO (SB1)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SB1->(EOF().Or.BOF()) .Or. SB1->B1_FILIAL+SB1->B1_COD != xFilial("SB1")+&(cPrefI+"_COD")		
		SB1->( DBSetOrder(1) )
		aSeek[lSB1] := SB1->(MSSeek(xFilial("SB1")+&(cPrefi+"_COD"), .F.))
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³CLIENTE OU FORNECEDOR (SA1 OU SA2)³ 
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cAliasCF)->(EOF().Or.BOF()) .Or. &(cPrefCF+"_FILIAL")+&(cPrefCF+"_COD")+&(cPrefCF+"_LOJA") != xFilial(cAliasCF)+&(cPrefI+cClifor)+&(cPrefI+"_LOJA")	
		&( cAliasCF + "->( DBSetOrder(1) )" )
		aSeek[lSAx] := &( cAliasCF + "->( MSSeek('" + xFilial(cAliasCF) + &(cPrefI+cClifor) + &(cPrefI+"_LOJA") + "', .F.) )" ) 
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Arquivos so utilizados quando o arquivo de Notas for SD2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cAliasI == "SD2"
	         
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³PEDIDOS DE VENDA (SC5)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(SD2->D2_PEDIDO)
			aSeek[lSC5] := .F.
		ElseIf SC5->(EOF().Or.BOF()) .Or. SC5->C5_FILIAL+SC5->C5_NUM != xFilial("SC5")+SD2->D2_PEDIDO 
			SC5->(DBSetOrder(1))
			aSeek[lSC5] := SC5->(MSSeek(xFilial("SC5")+SD2->D2_PEDIDO, .F.))
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ITENS DE PEDIDOS DE VENDA (SC6)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(SD2->D2_PEDIDO)
			aSeek[lSC6] := .F.
		ElseIf SC6->(EOF().Or.BOF()) .Or. SC6->C6_FILIAL+SC6->C6_NUM+SC6->C6_ITEM+SC6->C6_PRODUTO != xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV+SD2->D2_COD
	    	SC6->(DBSetOrder(1))
	    	aSeek[lSC6] := SC6->(MSSeek(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV+SD2->D2_COD, .F.))
	 	EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³PEDIDOS LIBERADOS (SC9)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(SD2->D2_PEDIDO)
			aSeek[lSC9] := .F.
		ElseIf SC9->(EOF().Or.BOF()) .Or. SC9->C9_FILIAL+SC9->C9_CLIENTE+SC9->C9_LOJA+SC9->C9_PEDIDO+SC9->C9_ITEM+SC9->C9_SEQUEN != xFilial("SC9")+SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_PEDIDO+SD2->D2_ITEMPV+SD2->D2_SEQUEN
			SC9->(DBSetOrder(1))
			aSeek[lSC9] := SC9->(MSSeek(xFilial("SC9")+SD2->D2_PEDIDO+SD2->D2_ITEMPV+SD2->D2_SEQUEN+SD2->D2_COD, .F.))
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³CARGAS (DAK)           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(SF2->F2_CARGA) 
			aSeek[lDAK] := .F.
		ElseIf (DAK->(EOF().Or.BOF()) .Or. DAK->(DAK_FILIAL+DAK_COD+DAK_SEQCAR) != xFilial("DAK")+SF2->(F2_CARGA+F2_SEQCAR))
			DAK->(DBSetOrder(1))
			aSeek[lDAK] := DAK->(MSSeek(xFilial("DAK")+SF2->(F2_CARGA+F2_SEQCAR), .F.))
		EndIf
		//ÚÄÄÄÄÄÄÄ¿
		//³REMITOS³
		//ÀÄÄÄÄÄÄÄÙ
		SD2->(DbSetOrder(3))
		aSeek[lSD2] 	:= SD2->(MSSeek(xFilial("SD2")+SD2->D2_REMITO+SD2->D2_SERIREM+SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_COD+SD2->D2_ITEMREM))
		aSeek[nRecSD2]	:=	If(aSeek[lSD2],SD2->(Recno()),0)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Acerta indicador de posicionamento de arquivos que nao foram posicionados³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSeek[lSC7] 	:= .F.	 
		aSeek[lSD1] 	:= .F.
		aSeek[nRecSD1]	:=	0
		aSeek[lSF1] 	:= .F.
		aSeek[nRecSF1]	:=	0
		 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Arquivos so utilizados quando o arquivo de Notas for SD2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cAliasI == "SD1"
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	
		//³PEDIDOS DE COMPRA (SC7)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SC7->(EOF().Or.BOF()) .Or. SC7->C7_FILENT+SC7->C7_NUM+SC7->C7_ITEM != xFilEnt(xFilial("SC7"))+SD1->D1_PEDIDO+SD1->D1_ITEMPC
	    	SC7->(DBSetOrder(14))
	    	aSeek[lSC7] := SC7->(MSSeek(xFilEnt(xFilial("SC7"))+SD1->D1_PEDIDO+SD1->D1_ITEMPC, .F.))
		EndIf
		//ÚÄÄÄÄÄÄÄ¿
		//³REMITOS³
		//ÀÄÄÄÄÄÄÄÙ
		SD1->(DbSetOrder(1))
		aSeek[lSD1] 	:= SD1->(MSSeek(xFilial("SD1")+SD1->D1_REMITO+SD1->D1_SERIREM+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_COD+SD1->D1_ITEMREM))
		aSeek[nRecSD1]	:=	If(aSeek[lSD1],SD1->(Recno()),0)

 		aAreaSF1  := SF1->(GetArea())
		SF1->(DbSetOrder(3))
		aSeek[lSF1] 	:= SF1->(MSSeek(xFilial("SF1")+SD1->D1_REMITO+SD1->D1_SERIREM+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_TIPO))
		aSeek[nRecSF1]	:=	If(aSeek[lSF1],SF1->(Recno()),0)
		RestArea(aAreaSF1)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Acerta indicador de posicionamento de arquivos que nao foram posicionados³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSeek[lSC5] 	:= .F.	 
		aSeek[lSC6] 	:= .F.	
		aSeek[lSC9] 	:= .F.
		aSeek[lSD2] 	:= .F.
		aSeek[nRecSD2]	:=	0
		
	EndIf
	RestArea(aAreaI)
	RestArea(aArea)
EndIf //lRet (1)

Return(IIf(lRet,aSeek,NIL))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuNfOri       ºLeandro C.G. ³Microsiga º Data ³  19/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza dados de um item de uma Nota Fiscal de Origem no   º±±
±±º			 ³momento da devolucao										   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                                                                  
/*Parametros
cAlias		- Alias do item da Nota de Devolucao
aNfOrig 	- array com o conteudo dos campos utilizados para chave de busca da nota de origem
          	As posicoes deste array se referem aos seguintes campos :
		  	[1]-D1_FILIAL
		  	[2]-D1_DOC
		  	[3]-D1_SERIE
		  	[4]-D1_FORNECE
		  	[5]-D1_LOJA
		  	[6]-D1_COD
		  	[7]-D1_ITEM

Obs.: Considera que a Nota de Devolucao esta posicionada no registro correto

*/

Static Function AtuNfOri(cAlias,aNfOrig)

Local cAOri    := ""							//Alias da Nota Original
Local cPref    := ""							//Prefixo do Alias atual
Local cPrefOri := ""							//Prefixo do Alias da Nota Original
Local aArea    := GetArea()					//Guarda area atual
Local lRet 	   := .T.							//Retorno da funcao. Indica incosistencia da funcao
Local aPars	   := {}							//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())

ASIZE(aNfOrig, 7)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo Parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"cAlias"	, cAlias, Sp2String		,"SD1"	,"SD2"	} )
lRet := LocxParam("ATUNFORI",aPars)

If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atribuindo valores padrao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                              
	cAOri    := IIf(cAlias=="SD1", "SD2", "SD1") 		//Inverte o Alias
	cPref    := cAlias + "->" + PrefixoCpo(cAlias)
	cPrefOri := cAOri  + "->" + PrefixoCpo(cAOri)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona Nota Original³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	&( cAOri + "->(DBSetOrder(" + IIf(cAOri=="SD1","1","3") + "))" )
	If &( cAOri + "->(MSSeek('" + aNfOrig[1]+aNfOrig[2]+aNfOrig[3]+aNfOrig[4]+aNfOrig[5]+aNfOrig[6]+aNfOrig[7] + "',	.F.))" )
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizando dados³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock(cAOri, .F.)
		Replace &( cPrefOri + "_QTDEDEV" ) With &( cPrefOri + "_QTDEDEV + " + cPref + "_QUANT" )
		Replace &( cPrefOri + "_VALDEV" )  With &( cPrefOri + "_VALDEV + "  + cPref + "_TOTAL" )
		MsUnlock()
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Sao atualizados tambem os campos QTDEDEV e VALDEV das notas ou remitos associados³
		//³a nota ou remito original aqui posicionado.                                      ³
		//³Isso garante que futuras notas de credito ou remitos de devolucao considerem o   ³
		//³saldo a devolver corretamente.                                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If "MATA102" $ Funname() .or. "MATA462" $ Funname()
			// Pesquisa pela nota gerada pelo remito original 
			DBSelectArea(cAOri)
			DBSetOrder(If(cAOri=="SD1",10,9))
			If MsSeek(aNfOrig[1]+aNfOrig[4]+aNfOrig[5]+aNfOrig[3]+aNfOrig[2]+aNfOrig[7], .F.)
				RecLock(cAOri, .F.)
				Replace &( cPrefOri + "_QTDEDEV" ) With &( cPrefOri + "_QTDEDEV + " + cPref + "_QUANT" )
				Replace &( cPrefOri + "_VALDEV" )  With &( cPrefOri + "_VALDEV + "  + cPref + "_TOTAL" )
				MsUnlock()
			EndIf              
		Elseif "MATA465" $ Funname() .or. "MATA466" $ Funname()
			// Pesquisa, se houver, o remito vinculado aa nota original 
			If !Empty( &( cPrefOri + "_REMITO" )+&( cPrefOri + "_SERIREM" ) )
				DBSelectArea(cAOri)
				DBSetOrder(If(cAOri=="SD1",1,3))
				If MsSeek(aNfOrig[1]+&( cPrefOri + "_REMITO" )+&( cPrefOri + "_SERIREM" )+aNfOrig[4]+aNfOrig[5]+aNfOrig[6]+&( cPrefOri + "_ITEMREM" ), .F.)
					RecLock(cAOri, .F.)
					Replace &( cPrefOri + "_QTDEDEV" ) With &( cPrefOri + "_QTDEDEV + " + cPref + "_QUANT" )
					Replace &( cPrefOri + "_VALDEV" )  With &( cPrefOri + "_VALDEV + "  + cPref + "_TOTAL" )
					MsUnlock()
				EndIf              
			EndIf
		EndIf
	
	EndIf
	             
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Reposiciona area atual³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RestArea(aArea)
	            
EndIf //lRet (1)

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TrataCQ        ºLeandro C.G. ³Microsiga º Data ³  19/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza dados de um item de uma Nota Fiscal de Origem no   º±±
±±º			 ³momento da devolucao										   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Parametros
cAlias		- Alias da Nota Fiscal
cTes		- Tes utilizado na Nota Fiscal
cPoder3		- Indica qual a movimentacao de poder de terceiros (R-Remessa / D-Devolucao)
cTipDoc 	- 	Tipo de documento da Nota Fiscal
			  	N - Normal ; C - Complemento ; D - Devolucao ; B - Beneficiamento
aRecSF1Ori  - Registros referentes as Notas Originais quando for uma Nota de Complemento ou de Frete

.:Devolve como resultado a variavel lEnviaCQ que diz se o produto foi enviado ao controle de qualidade.
Isto so ira ocorrer quando se tratar de uma de Entrada não de uma Devolucao

*/

Function TrataCQ(cAlias,cTes,cPoder3,cTipDoc,aRecSF1Ori)
        
Local cLocal 	:= ""
Local lEnviaCQ 	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica que tipo de arquivo de nota esta sendo gravado para saber se e uma entrada ou uma saida³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Produto em questao sera enviado ao CQ      ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o almoxarifado dos aqruivos do Items da Nota Fiscal e de Poder de 3os, gravando no ³
//³campo D1_LOCAL E B6_LOCAL o almoxarifado referente ao Controle de Qualidade                  ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cAlias == "SD1" .And.;
	LxA103ChkQuali(SD1->D1_COD, SD1->D1_DOC, SD1->D1_SERIE, SD1->D1_FORNECE, SD1->D1_LOJA, SD1->D1_ITEM, cTipDoc, NIL) .And.;
 	LxA103PreQuali(SD1->D1_COD, SD1->D1_DOC, SD1->D1_SERIE, SD1->D1_FORNECE, SD1->D1_LOJA, SD1->D1_ITEM, SD1->D1_TES, .T.,@cLocal)	

	lEnviaCQ := .T.
	
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
//³Nota de Saida  ³Esta parte da rotina foi retirada do fonte MATA461
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf SF2->F2_TIPO == "D" .and. cAlias == "SD2"
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona Nota de origem se houver³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SD1->(dbSetOrder(1))
	If SD1->(MSSeek(xFilial("SD1")+SD2->D2_NFORI+SD2->D2_SERIORI+SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_COD+SD2->D2_ITEM, .F.))
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Baixa do CQ                                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(SD1->D1_NUMCQ)
			MaCQ2SD2()
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza lotes                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Rastro(SD2->D2_COD) .And. SF4->F4_ESTOQUE == "S" .AND. !(SF2->F2_TIPO) $ "CIP"
			RecLock("SD1",.F.)
			SD1->D1_NUMLOTE := SD2->D2_NUMLOTE
			SD1->D1_LOTECTL := SD2->D2_LOTECTL
			SD1->D1_DTVALID := SD2->D2_DTVALID
			MsUnLock()
		EndIf
		
	EndIf

EndIf


Return(lEnviaCQ)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Amarracao ³ Autor ³ Leandro C. G.         ³ Data ³26/10/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza amarracao de Cliente    X Produto ; (SA7)          ³±±
±±³			 ³						Fornecedor X Produto ; (SA5)          ³±±
±±³			 ³ 						Fornecedor X Grupo     (SAD)		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Parametros

cPreco		- Preco unitario de amarracao 	 (obrigt qdo lInd1 ou lInd2 igual a .T.)
dEmissao 	- Data de emissao para amarracao (obrigt qdo lInd1 ou lInd2 igual a .T.)
lInd1		- Indica se deve ser feita amarracao de CLIENTEXPRODUTO    (Default .F.)
lInd2		- Indica se deve ser feita amarracao de FORNECEDORXPRODUTO (Default .F.)
lInd3		- Indica se deve ser feita amarracao de FORNECEDORXGRUPO   (Default .F.)

Obs.:Considera que os registros de Produto e Cliente ou Fornecedor ja estao posicionados no registro correto

*/

Function Amarracao(cPreco,dEmissao,lInd1,lInd2,lInd3)

Local lAtuaSa7 := .F.										//Indica inclusao de registro no arquivo SA7 (CLIENTEXPRODUTO)
Local cAux,cAux1											//Auxiliares para carecteres
Local nAux,nAux1											//Auxiliares para numericos						
Local lRet 	   := .T.										//Retorno da funcao. Indica incosistencia da funcao
Local aPars	   := {}										//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())
Local nI,nX													//Flag's para Loop's

Default lInd1 := .F.
Default lInd2 := .F.
Default lInd3 := .F.
             
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lInd1 .Or. lInd2
	Aadd(aPars, {"cPreco"	, cPreco	, SpEmpty	} )
	Aadd(aPars, {"dEmissao"	, dEmissao	, SpEmpty	} )
	lRet := LocxParam("AMARRACAO",aPars)
EndIf  
	
If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza amarracao de CLIENTE X PRODUTO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lInd1
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se já existe amarracao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !SA7->(MSSeek(xFilial("SA7")+SA1->A1_COD+SA1->A1_LOJA+SB1->B1_COD))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cria novo registro de amarracao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lAtuaSa7 := .T.
			Reclock("SA7",.T.)
			Replace A7_FILIAL  With xFilial("SA7")
			Replace A7_PRODUTO With SB1->B1_COD
			Replace A7_CLIENTE With SA1->A1_COD
			Replace A7_LOJA    With SA1->A1_LOJA
			Replace A7_PRECO01 With cPreco
			Replace A7_DTREF01 With dEmissao
			MsUnlock()
	     
		Else
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza registro ja existente³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nI := 0
			Reclock("SA7",.F.)
			For nI := 1 TO 12
				cAux := StrZero(nI,2)
				If Empty(A7_DTREF&cAux)
					lAtuaSa7 := .T.
					Replace A7_PRECO&cAux With cPreco
					Replace A7_DTREF&cAux With dEmissao
					MsUnlock()
					Exit
				EndIf   
			Next nI
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se necessario acerta valores dos ultimos 12 precos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !(lAtuaSa7) 
				nI := 0
				Reclock("SA7")
				For nI := 1 To 11
					nAux1 := nI + 1 
					cAux  := StrZero(nI,2)
					cAux1 := StrZero(nAux1,2)
					Replace A7_PRECO&cAux With A7_PRECO&cAux1
					Replace A7_DTREF&cAux With A7_DTREF&cAux1
				Next nI
				Replace A7_PRECO12  With cPreco
				Replace A7_DTREF12  With dEmissao
				MsUnlock()
			EndIf
	
		EndIf
	  
	EndIf
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza amarracao FORNECEDOR X PRODUTO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lInd2
	
		SA5->(dbSetOrder(1))
		If !SA5->(MSSeek(xFilial("SA5")+SA2->A2_COD+SA2->A2_LOJA+SB1->B1_COD))
			RecLock("SA5",.T.)
			Replace A5_FILIAL  With xFilial("SA5")	,;
					A5_FORNECE With SA2->A2_COD		,;
					A5_LOJA    With SA2->A2_LOJA	,;
					A5_NOMEFOR With SA2->A2_NOME	,;
					A5_PRODUTO With SB1->B1_COD		,;
					A5_NOMPROD With SB1->B1_DESC
		EndIf
	
	EndIf
	                                           
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza amarracao FORNECEDOR X GRUPO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lInd3
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona arquivo de tabelas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SX5->(DBSetOrder(1))
		SX5->(MSSeek(xFilial("SX5")+"03"+SB1->B1_GRUPO))
		                               
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe o grupo e se ainda nao existe registro de amarracao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(SB1->B1_GRUPO)
			SAD->(DBSetOrder(1))
			If !SAD->(MSSeek(xFilial("SAD")+SA2->A2_COD+SA2->A2_LOJA+SB1->B1_GRUPO))
				RecLock("SAD",.T.)
				Replace     AD_FILIAL   With xFilial("SAD")	,;
							AD_FORNECE  With SA2->A2_COD	,;
							AD_LOJA     With SA2->A2_LOJA	,;
							AD_NOMEFOR  With SA2->A2_NOME	,;
							AD_GRUPO    With SB1->B1_GRUPO	,;
							AD_NOMGRUP  With X5Descri()
			EndIf
		EndIf
	
	EndIf
	  
EndIf //lRet (1)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ExisteCampo ³ Autor ³ Leandro C. G.         ³ Data ³29/10/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica existencia de um campo qualquer                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico  												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                            
/*Parametros
cCampo		- Campo que sera procurado
lVirtual    - Considera(.T.) ou nao considera(.F.) campo virtual como campo existente (default .T.)
lForaUso	- Considera(.T.) ou nao considera(.F.) campo fora de uso como campo existente (default .T.)
lSemNivel	- Considera(.T.) ou nao considera(.F.) campo sem nivel como campo existente (default .T.)

Retorno
aRet		- array de duas posicoes contendo a validacao e o status do campo em relacao ao SX3
			(1) - lRet	
			(2) - nRet
*/

Function ExisteCampo(cCampo,lVirtual,lForaUso,lSemNivel)

Local   aArea     := GetArea()
Local   aSX3	  := GetArea("SX3")
Local   lRet      := .T.				//Indica validacao do campo (.T./.F.)
Local   nRet      := 0       			/*De acordo com o numero, indica caracteristica do campo do SX3
										(0) - EXISTENTE
										(1) - NAO ENCONTRADO DO SX3
										(2) - CAMPO VIRTUAL
										(3) - CAMPO FORA DE USO
										(4) - NIVEL INSUFICIENTE             
										*/
Local   aRet      := Array(2)			//(1)-lRet / (2)-nRet

Default cCampo    := ""
Default lVirtual  := .T.
Default lForaUso  := .T.
Default lSemNivel := .T.

aRet[1] := lRet
aRet[2] := nRet

                
DBSelectArea("SX3")                                           
DBSetOrder(2)
If MSSeek(cCampo, .F.)
	lRet := IIf(!lVirtual.And.X3_CONTEXT=="V",.F.,.T.)
	nRet := IIf(X3_CONTEXT=="V",2,0)
	lRet := IIf(lRet.And.!lForaUso,IIf(!X3uso(X3_USADO),.F.,.T.),lRet)   
	nRet := IIf(!X3uso(X3_USADO),3,nRet)
	lRet := IIf(lRet.And.!lSemNivel,IIf(cNivel<X3_NIVEL,.F.,.T.),lRet)   	
	nRet := IIf(cNivel<X3_NIVEL,4,nRet)
Else
	nRet := 1
	lRet := .F.
EndIf
           
aRet[1] := lRet 
aRet[2] := nRet

RestArea(aArea)
RestArea(aSX3)
                     
Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ExisteAlias ³ Autor ³ Leandro C. G.         ³ Data ³29/10/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica existencia de um Alias qualquer                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico  												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                            
/*Parametros
cAlias		- Alias que sera procurado
*/

Function ExisteAlias(cAlias)

Local   aArea	:= GetArea("SX2")
Local   nRecno  := SX2->(Recno())
Local   lRet    := .T.
Default cAlias  := ""
    
SX2->(DBSetOrder(1))
lRet := IIf(!SX2->(MSSeek(cAlias, .F.)), .F., .T.)
RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PrecoMarkup ³ Autor ³ Leandro C. G.         ³ Data ³30/10/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua a atualizacao do Preco de Venda de um produto com base ³±±
±±³          ³no Markup 								                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico  												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Parametros
cProd		- Produto que deve ser atualizado
nQuant		- Quantidade da movimentacao do produto
nCusto		- Custo total da movimentacao na moeda1
cGrupo		- Codigo do Grupo do Produto
*/

Function PrecoMarkup(cProd,nQuant,nCusto,cGrupo)

Local lRet 	 := .T.			//Retorno da funcao. Indica incosistencia da funcao
Local aPars  := {}				//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"cProd"	, cProd		, SpEmpty		} )
Aadd(aPars, {"nQuant"	, nQuant	, SpEmpty		} )
Aadd(aPars, {"nCusto"	, nCusto	, SpEmpty		} )
lRet := LocxParam("PRECOMARKUP",aPars)
                    
If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizacao do Preco de Venda com base no Markup                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DBSelectArea("SBM")
	DBSetOrder(1)
	If MSSeek(xFilial("SBM")+cGrupo, .F.)
		If SBM->BM_MARKUP > 0 .And. !Empty(SBM->BM_PRECO)
			If SBM->BM_PRECO > "1"
				DBSelectArea("SB5")
				DBSetOrder(1)
				If FieldPos("B5_PRV"+SBM->BM_PRECO)<>0 .And. MSSeek(xFilial("SB5")+cProd, .F.)
					RecLock("SB5")
					FieldPut(FieldPos("B5_PRV"+SBM->BM_PRECO),nCusto*SBM->BM_MARKUP/nQuant)
					MsUnlock()
				EndIf
			Else
				RecLock("SB1")
				SB1->B1_PRV1 := nCusto*SBM->BM_MARKUP/nQuant
				MsUnLock()
			EndIf
		EndIf
	EndIf
	  
EndIf //(1)
           
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSA2Nf    ³ Autor ³ Leandro C. G.         ³ Data ³31/10/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua todas as atualizacoes necessarias no arquivo de 		 ³±±
±±³          ³fornecedor (SA2)															 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ESTQNOTA  												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                                  
/*Parametros             
cAliasC		- Alias de cabecalho de Nota Fiscal
cAliasI		- Alias de Itens de Nota Fiscal
cTipDoc 	- 	Tipo de documento da Nota Fiscal
			  	N - Normal ; C - Complemento ; D - Devolucao ; B - Beneficiamento
cTipAtu     - Indica se e uma atualizacao pelo cabecalho da nota ou pelos itens
			  "C" - Cabecalho ; "I" - Itens
		  

Obs.: Considera que os arquivos de Nota Fiscal e Fornecedor estao posicionados no registro correto

*/

Function AtuSA2Nf(cAliasC,cAliasI,cTipDoc,cTipAtu)

Local nMCompra := 0							//Valor da maior compra
Local lRet 	   := .T.						//Retorno da funcao. Indica incosistencia da funcao
Local aPars	   := {}						//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo paramteros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"cAliasC"	, cAliasC	, Sp2String		,"SF1"	,"SF2"	} )
Aadd(aPars, {"cAliasI"	, cAliasI	, Sp2String		,"SD1"	,"SD2"	} )
Aadd(aPars, {"cTipAtu"	, cTipAtu	, Sp2String		,"C"	,"I"	} )
lRet := LocxParam("ATUSA2NF",aPars)

If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizacoes de cabecalho³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTipAtu == "C"
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica valor da maior compra do fornecedor³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cAliasC == "SF1" .And. cTipDoc == "N"
			nMCompra := xMoeda(SF1->F1_VALBRUT,SF1->F1_MOEDA,Val(GetMv("MV_MCUSTO")),SF1->F1_DTDIGIT)
			If SA2->A2_MCOMPRA < nMCompra
				RecLock("SA2",.F.)
				Replace A2_MCOMPRA With nMCompra
				MsUnlock()
			EndIf
		EndIf
		
	EndIf

EndIf //lRet (1)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSA1Nf    ³ Autor ³ Leandro C. G.         ³ Data ³31/10/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua todas as atualizacoes necessarias no arquivo de 		³±±
±±³          ³Clientes (SA1)												³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ESTQNOTA  												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                                  
/*Parametros             
cAliasC		- Alias de cabecalho de Nota Fiscal
cAliasI		- Alias de Itens de Nota Fiscal
cTipDoc 	- Tipo de documento, utilizado para identificar se e uma devolucao 
			  N - Normal ; C - Complemento ; D - Devolucao ; B - Beneficiamento
cTipAtu     - Indica se e uma atualizacao pelo cabecalho da nota ou pelos itens
			  "C" - Cabecalho ; "I" - Itens
lPosicSC5	- Indica que foi posicionado o arquivo SC5 (pedidos de venda)
lPosicSC9	- Indica que foi posicionado o arquivo SC9 (itens de pedidos liberados)

Obs.: Considera que os arquivos de Nota Fiscal, TES e Clientes estao posicionados no registro correto 

*/

Function AtuSA1Nf(cAliasC,cAliasI,cTipDoc,cTipAtu,lPosicSC5,lPosicSC9,nSinal)

Local nI,nX							//Flag's para Loop's                
Local lRet 	      := .T.			//Retorno da funcao. Indica incosistencia da funcao
Local aPars	   	  := {}			//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())

Default lPosicSC5 := .F.
Default lPosicSC9 := .F.
Default nSinal		:=	1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo paramteros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"cAliasC"	, cAliasC	, Sp2String		,"SF1"	,"SF2"	} )
Aadd(aPars, {"cAliasI"	, cAliasI	, Sp2String		,"SD1"	,"SD2"	} )
Aadd(aPars, {"cTipAtu"	, cTipAtu	, Sp2String		,"C"	,"I"	} )
Aadd(aPars, {"cTipDoc"	, cTipDoc	, SpEmpty						} )
Aadd(aPars, {"nSinal"	, nSinal		, SpEmpty						} )
lRet := LocxParam("ATUSA1NF",aPars)

If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizacoes de cabecalho da Nota cTipAtu == "C"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTipAtu == "C"
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizando saldo de pedidos liberados³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !cTipDoc $ "DB" .And. lPosicSC5 .And. lPosicSC9 .And. SF4->F4_DUPLIC == "S"
			Reclock("SA1",.F.)
			Replace A1_SALPEDL With A1_SALPEDL - (xMoeda(SC9->C9_PRCVEN*SC9->C9_QTDLIB, SC5->C5_MOEDA, Val(GetMv("MV_MCUSTO")), SC9->C9_DATALIB) * nSinal)
			MsUnlock("SA1")
		EndIf
	
	EndIf
	
EndIf //lRet (1)
	
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSB1Nf    ³ Autor ³ Leandro C. G.         ³ Data ³31/10/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua todas as atualizacoes necessarias no arquivo de 		³±±
±±³          ³Produtos (SB1)												³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ESTQNOTA  												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                                  
/*Parametros             
cAliasC		- Alias de cabecalho de Nota Fiscal
cAliasI		- Alias de Itens de Nota Fiscal
cTipDoc 	- Tipo de documento, utilizado para identificar se e uma devolucao 
			  N - Normal ; C - Complemento ; D - Devolucao ; B - Beneficiamento
cTipAtu     - Indica se e uma atualizacao pelo cabecalho da nota ou pelos itens
			  "C" - Cabecalho ; "I" - Itens          

Obs.: Considera que os arquivos de Nota Fiscal, TES e Produtos estao posicionados no registro correto 

*/

Function AtuSB1Nf(cAliasC,cAliasI,cTipDoc,cTipAtu)

Local 	nI,nX									//Flag's para Loop's                
Local 	nVunit		:=	0
Local   lRet 	    := .T.						//Retorno da funcao. Indica incosistencia da funcao
Local 	aPars	    := {}						//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo paramteros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"cAliasC"	, cAliasC	, Sp2String		,"SF1"	,"SF2"	} )
Aadd(aPars, {"cAliasI"	, cAliasI	, Sp2String		,"SD1"	,"SD2"	} )
Aadd(aPars, {"cTipDoc"	, cTipDoc	, SpEmpty						} )
Aadd(aPars, {"cTipAtu"	, cTipAtu	, Sp2String		,"C"	,"I"	} )
lRet := LocxParam("ATUSB1NF",aPars)

If lRet //(1) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizacoes de Itens da Nota cTipAtu == "I"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTipAtu == "I"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza ultimo preco de compra³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If 	cAliasC=="SF1" .And. cTipDoc=="N" .And. SF4->F4_UPRC=="S" .And. SF1->F1_EMISSAO >= SB1->B1_UCOM                           
			RecLock("SB1",.F.)
			Replace B1_UCOM With SF1->F1_EMISSAO
			Replace B1_UPRC With xMoeda(SD1->D1_VUNIT,SF1->F1_MOEDA,1,dDataBase,SF1->F1_TXMOEDA)
			If SB1->(FieldPos("B1_UMOEC")) > 0 .And. SB1->(FieldPos("B1_UVLRC")) > 0
				Replace B1_UMOEC With SF1->F1_MOEDA
				Replace B1_UVLRC With SD1->D1_VUNIT
			EndIf
			MsUnlock()
		EndIf	
	
	EndIf

EndIf //lRet (1)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuarqNf    ³ Autor ³ Leandro C. G.         ³ Data ³05/11/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua atualizacoes necessarias em todos os arquivos que devem³±±
±±³          ³ser gravados em uma gravacao de Notas Fiscais					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ESTQNOTA  												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                                  
/*Parametros             
cAliasC		- Alias de cabecalho de Nota Fiscal
cAliasI		- Alias de Itens de Nota Fiscal
cTipDoc 	- Tipo de documento, utilizado para identificar se e uma devolucao 
			  N - Normal ; C - Complemento ; D - Devolucao ; B - Beneficiamento
cTipAtu     - Indica se a funcao foi chamada na gravacao do cabecalho da nota ou do item
			  "C" - Cabecalho ; "I" - Item
aPosicionou	- 	Array contendo a indicacao dos arquivos que estao posicionados posicionados
				[lSF4]-Indica se foi posicionado SF4 (TES) ... obrigatoria
				[lSB1]-Indica se foi posicionado SB1 (PRODUTO)
				[lSAx]-Indica se foi posicionado SA1 OU SA2 (CLIENTE OU FORNECEDOR)             
				[lSC5]-Indica se foi posicionado SC5 (PEDIDOS DE VENDA)				
				[lSC6]-Indica se foi posicionado SC6 (ITENS DE PEDIDOS DE VENDA)				
				[lSC9]-Indica se foi posicionado SC9 (PEDIDOS DE VENDA LIBERADOS) 
				[lSC7]-Indica se foi posicionado SC7 (PEDIDOS DE COMPRA) 				
aCusto		- valor do custo referente ao item em todas as moedas utilizadas
aRateio		- array contendo os itens de rateio por centro de custo referente ao item atual (dados a atualizar no arquivo SDE)
			[x][1] - numero do item (XX_ITEM)
			[x][2] - dados a serem atualizados
aPergs		- Array contendo o conteudo das perguntas feitas na tela de Nota Fiscal
			[SlAmarraca 1]	-   Incluir Amarraçäo  ? (Cli.xProd.) ou (For.xProd.)
			[SlGerCtbil 2]	-   Lancamentos On-Line?
			[SlVerCtbil 3]	- 	Mostra Lanç.Contab ?
			[SlAglutina 4]	-	Aglut Lançamentos  ?
			[SlQbraAliq 5]	-	Quebra do Rodapé   ? Por Alíquota    /  Por Imposto
			[SlCtbEmiss 6]	-	Contabiliza por    ? Emissao         /  Data Base
aAtualiza 	- Define atualizacoes a serem feitas .T./.F. (quando .F. prevalece sobre o TES) - Default .T.
			   [SlCtbilOL]  - contabilzar On-line
			   [SlAtuEstq]  - atualizar estoque
			   [SlAtuFina]  - atualizar financeiro
			   [SlAtuImp]   - gravar impostos
			   [SlAtuLF]    - atualizar livros fiscais 
			   [SlConsist]  - efetuar as rotinas de consistencia
			   [SlCusto]	- efetuar atualizacao do custo
nItem		- Numero do Item que esta sendo atualizado, quando a atualizacao for a partir da gravacao do item da Nota
				
Obs.: Considera que todos os arquivos de envolvidos com as atualizacoes estao posicionados em seus registros corretos

*/

Function AtuArqNf(cAliasC,cAliasI,cAliasCF,cTipDoc,cTipAtu,aPosicionou,nItem,aCusto,aRateio,aPergs,aAtualiza)

Local nI,nX															//Flag's para Loop's                
Local aArea    := GetArea()										//Salva area de trabalho
Local cPrefI   := ""												//Prefixo do Alias de itens da nota fiscal
Local cPreco   := IIf(cAliasI=="SD1", "_VUNIT", "_PRCVEN")   		//Indica se e cliente ou fornecedor
Local lRet 	   := .T.												//Retorno da funcao. Indica incosistencia da funcao
Local aPars	   := {}												//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo paramteros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars		, {"cAliasC"	, cAliasC	, Sp2String	, "SF1"	, "SF2"	} )
Aadd(aPars		, {"cAliasI"	, cAliasI	, Sp2String	, "SD1"	, "SD2"	} )
Aadd(aPars		, {"cAliasCF"	, cAliasCF	, Sp2String	, "SA1"	, "SA2"	} )
Aadd(aPars		, {"cTipAtu"	, cTipAtu	, Sp2String	, "C"	, "I"	} )
Aadd(aPars		, {"cTipDoc"	, cTipDoc	, SpEmpty					} )
If cTipAtu == "I" 
	Aadd(aPars	, {"nItem"	, nItem	, SpEmpty							} )
EndIf                                      
lRet := LocxParam("ATUARQNF",aPars)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valores padrao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPrefI 			  := cAliasI + "->" + PrefixoCpo(cAliasI)
Default aCusto	  := {}
Default aRateio	  := {}
Default aPergs    := {}
Default aAtualiza := {}

If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizacoes efetuadas quando a rotina for chamada pela gravacao de um item da Nota Fiscal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTipAtu == "I"
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizacoes relacionadas exclusivamente ao arquivo SD1/SF1³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cAliasI == "SD1" 
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualizacao do preco de venda com base no Markup³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aPosicionou[lSF4] .And. SF4->F4_UPRC == "S" .And. aPosicionou[lSB1]
				If !PrecoMarkup(SD1->D1_COD,SD1->D1_QUANT,SD1->D1_CUSTO,SB1->B1_GRUPO)
					lRet := .F.
				EndIf
			EndIf
	
			If lRet //(2)
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualizacoes referentes ao Arquivo de Pedidos de Compra³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If  aPosicionou[lSC7]
					LxA103SC7(1)
				EndIf
		        
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza Rateios por Centro de Custo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(aRateio) .And. aScan(aRateio, { |x| x[1] == &(cPrefI+"_ITEM") } ) > 0
					NfRateioCC(aRateio,1,aCusto,nItem)
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava os dados referentes ao CIAP SF9                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				LxA103SF9(1)
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³EXECUTAR CHAMADA DE FUNCAO p/ integracao com sistema de Distribuicao - NAO REMOVER ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If GetMV("MV_FATDIST") == "S" // Apenas quando utilizado pelo modulo de Distribuicao
					DS100SD1I()
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Efetua a atualizacao do Ativo Imobilizado - (SN1-SN2-SN3)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SF4->F4_ATUATF == "S"
					If Type("inclui") == "U"
						inclui := .T.	//Private utilizada na funcao abaixo que e do padrao
					EndIf
					If Type("altera") == "U"
						altera := .F.  //Private utilizada na funcao abaixo que e do padrao
					EndIf
					If cPaisLoc == "BRA"
						a103GrvAtf(1,,StrZero(nItem,Len(SN1->N1_ITEM)),SD1->D1_CODCIAP,IIf(SF4->F4_CIAP=="S".And.SD1->D1_VALICM>0.And.SF4->F4_CREDICM=="S",SF9->F9_VALICMS,0))
					Else  // demais paises
						a103GrvAtf(1,,StrZero(nItem,Len(SN1->N1_ITEM)),"",0)
					EndIf
				EndIf 

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿			
				//³Integracao TMS                                                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			                                           
				If IntTMS() .And. ( (Type("aRatVei") == "A" .And. Len(aRatVei) > 0) .Or. (Type("aRatFro") == "A" .And. Len(aRatFro) > 0) )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿			
					//³Verifica se o Item da NF foi rateado por Veiculo/Viagem ou por Frota    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			                                           		    
				    If Type("aRatVei") == "A" .And. aScan(aRatVei,{|x| x[1] == SD1->D1_ITEM}) > 0 
					    A103GrvSDG(aRatVei,"V")
					ElseIf Type("aRatFro") == "A" .And. aScan(aRatFro,{|x| x[1] == SD1->D1_ITEM}) > 0 
						A103GrvSDG(aRatFro,"F")
					EndIf	
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Integracao com o modulo de Projetos                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If IntePms().And. !IsRemito(1,'SD1->D1_TIPODOC')
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza os arquivos de Gerenciamento de Projetos - SIGAPMS - 1:Inclusao³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					PmsWriteNF(1,"SD1")
				EndIf
			EndIf //lRet (2)
		    		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizacoes relacionadas exclusivamente ao arquivo SD2/SF2³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   ElseIf cAliasI == "SD2" .And. lRet
	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualizacao do Pedido de Vendas (SC5)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !aCfgNF[SlRemito] .And. aPosicionou[lSC5] .And. SC5->C5_NOTA != SD2->D2_DOC
				MaAvalSC5("SC5",5,,,,,,,,SD2->D2_PEDIDO)
			EndIf
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualizacao dos Itens de Pedido de Vendas (SC6)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aPosicionou[lSC6]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualizando Itens de PEDIDOS de venda (SC6)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("SC6",.F.)
				MaAvalSC6("SC6",5,,,,,,,,,"SD2",aCfgNF[SlRemito])
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Ponto de Entrada na atualizacao do SC6³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cPet	:=	LocxPEt(12)
				If !Empty(cPEt) 
					ExecTemplate(cPEt,.F.,.F.)
				EndIf
				cPe	:=	LocxPE(12)
				If !Empty(cPE) 
					Execblock(cPE,.F.,.F.)
				EndIf
		
				MsUnlock()
			EndIf
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualizacao dos Itens de Pedido de Vendas Liberados (SC9)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aPosicionou[lSC9]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualizando Itens de PEDIDOS de venda Liberados (SC9)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("SC9",.F.)
				MaAvalSC9("SC9",11,,,,,,,,aCfgNF[SlRemito])
				MsUnlock("SC9")
			EndIf         
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualizacao do Arquivo de demandas (SB3)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTipDoc <> "B"
				AtuSB3Nf()
			EndIf         
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Integracao com o modulo de Projetos                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If IntePms().And. !IsRemito(1,'SD2->D2_TIPODOC')
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza os arquivos de gerenciamento de Projetos                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SF4->(PmsWriteD2(1,"SD2"))
			Endif    
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizacoes Gerais³ --------------------------------------------------------------------------------------------------------
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    
		If lRet //(3)
			If &(cAliasI+"->(FieldPos('"+PrefixoCpo(cAliasI)+"_REMITO'))<>0") .And. !Empty(&(cPrefI+"_REMITO")) 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualizacao de Remitos (SD1/SD2)      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !aCfgNF[SlRemito].And. (aPosicionou[lSD1] .Or. aPosicionou[lSD2])
					AtuREMNF(aPosicionou)
				EndIf
			EndIf
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Amarracao de CLIENTEXPRODUTO / FORNECEDORXPRODUTO / FORNECEDORXGRUPO³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Amarracao( &(cPrefI+cPreco), &(cPrefI+"_EMISSAO"), (cAliasCF=="SA1" .And. aPergs[SlAmarraca]), (cAliasCF=="SA2" .And. aPergs[SlAmarraca]), (cAliasCF=="SA2" .And. aPergs[SlAmarraca]) ) 
				lRet := .F.
			EndIf
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualizacao de Cargas e Transportes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aPosicionou[lDAK] .And. aPosicionou[lSC9] .And. !Empty(SC9->C9_CARGA)
				OsAvalDAK("SC9",7)
			EndIf
		
		EndIf //lRet (3)
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizacoes que podem ocorrer tanto na gravacao dos itens quanto na gravacao de cabecalho³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If lRet //(4)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cadastro de Produtos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                     
		If aPosicionou[lSB1]
			AtuSB1Nf(cAliasC,cAliasI,cTipDoc,cTipAtu)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Arquivo de Cliente ou Fornecedor³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cAliasCF == "SA1"
			AtuSA1Nf(cAliasC,cAliasI,cTipDoc,cTipAtu)		//CLIENTE
		Else
			AtuSA2Nf(cAliasC,cAliasI,cTipDoc,cTipAtu)		//FORNECEDOR
		EndIf
		
	EndIf //(4)
		 
EndIf //lRet (1)

RestArea(aArea)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSB3Nf    ³ Autor ³ Leandro C. G.         ³ Data ³07/11/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza arquivo de Demandas a partir da Nota Fiscal 	   	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUARQNF  												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
               
/*
Obs.: Considera que o arquivo de Nota Fiscal esta posicionado no registro correto
*/               
                                  
Function AtuSB3Nf()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizando Arquivo de demandas (SB3)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SB3->(DBSetOrder(1))
RecLock("SB3", !SB3->(MSSeek(xFilial("SB3")+SD2->D2_COD, .F.)))
SB3->B3_FILIAL := xFilial("SB3")
SB3->B3_COD    := SD2->D2_COD
SB3->B3_MES    := SD2->D2_EMISSAO
&( "SB3->B3_Q" + StrZero(Month(SD2->D2_EMISSAO), 2) + " " + IIf(SD2->D2_TES<="500","-","+") + "= SD2->D2_QUANT" ) 
MsUnlock("SB3")

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuRemNf    ³ Autor ³ Bruno Sobieski        ³ Data ³10/07/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza arquivo de Remito de Venda ou compra a partir da     ³±±
±±³          ³nota fiscal.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUARQNF  																    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                                  
Function AtuREMNf(aPosicionou)
Local nQuant		:= 0 					
Local aArea			:=	GetArea()
Local aAreaI		
Local aCusto		:=	{}
If aPosicionou[lSD2] 	
	aAreaI	:=	SD2->(GetArea())	
	nQuant	:=	SD2->D2_QUANT
	SD2->(DbGoTo(aPosicionou[nRecSD2]))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizando SD2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("SD2", .F.)
	SD2->D2_QTDEFAT += nQuant
	SD2->D2_QTDAFAT := SD2->D2_QUANT - SD2->D2_QTDEFAT
	MsUnLock()        

	RestArea(aAreaI)
ElseIf aPosicionou[lSD1] 	
	aCusto	:=	{SD1->D1_CUSTO/SD1->D1_QUANT,SD1->D1_CUSTO2/SD1->D1_QUANT,SD1->D1_CUSTO3/SD1->D1_QUANT,SD1->D1_CUSTO4/SD1->D1_QUANT,SD1->D1_CUSTO5/SD1->D1_QUANT}
	aAreaI	:=	SD1->(GetArea())	
	nQuant	:=	SD1->D1_QUANT
	SD1->(DbGoTo(aPosicionou[nRecSD1]))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizando SD1 - Remito³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	NfAtuSCM(nQuant,1,aCusto)
	RestArea(aAreaI)
Endif				 


RestArea(aArea)
	
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VarreItNf   ³ Autor ³ Leandro C. G.         ³ Data ³07/11/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Varre os itens da Nota Fiscal que esta sendo gravada e efetua ³±±
±±³			 ³todas as atualizacoes necessarias								       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO  												                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Parametros
aCfgNf 		-	Array com todas as configuracoes da Nota Fiscal
				[SnTipo]		- codigo do tipo de Nota Fiscal
				[ScEspecie]		- codigo da especie da Nota Fiscal
    			[ScCliFor]		- indica se e cliente("C") ou fornecedor("F")
				[SlFormProp]	- indica se e formulario proprio(0) ou nao(1)
				[SAliasHead]	- arquivo de cabecalho da nota
				[SAliasCols]	- arquivo de itens da nota
				[ScOpEstoq]		- indica se soma ou subtrai o estoque
				[ScAliasFin]	- arquivo financeiro a atualizar
				[ScOpFin]		- indica sinal para movimentacao finaceira
				[ScTipoDoc]		- tipo de documento {N- ;C- ;D-	;B)
				[SaAtualiza]	- array com as permissoes para efetuar movimentacoes
		 		[SaLancPadC]	- Array contendo o numero dos lancamentos padrao referentes a Cabecalho
		 		[SaLancPadI]	- Array contendo o numero dos lancamentos padrao referentes a Itens
            [SaBotoes]		- Array com os botoes da tela, quando for tela
            [SaTeclas]		- Array com as funcoes chamadas por tecla te atalho e todas as respectivas teclas
            [SaPergs]		- Array com as perguntas efetuadas na entrada da Nota Fiscal (aPergs)
            [SaPE]			- Array com todos os pontos de entrada em suas devidas posicoes, de acordo com o tipo de Nota
   	      [SlRemito]		- Define se se trata de um remito				
aRecnoI 	-	Array que guarda o numero dos registros de itens gravados
nRecnoC 	-	Guarda o numero do registro de cabecalho gravado
aRatCC		- array contendo os itens de rateios por centro de custo de todos os itens da Nota Fiscal
			[x][1] - Numero do Item da Nota Fiscal (D1/D2_ITEM)
			[x][2] - Itens de Rateios por centro de custo para este item (dados que serao gravados no ar
aGeraPv		- array indicando se cada item deve ou nao gerar pedido de venda quando for uma devolucao de venda

*/

Function VarreItNf(aCfgNf,aRecnoI,nRecnoC,aRatCC,aGeraPv,aRecsSF1)

Local aArea			:= GetArea()
Local nI,nX								//Flag's para loop's
Local aCusto 		:= {}				//Array contendo os custos do item
Local nPos			:= 0				//Posição qualquer de um array
Local lRet			:= .T.				//Indica inconsistencia da Rotina
Local cPrefI		:= ""				//Prefixo do Alias de Itens da Nota Fiscal
Local aPars	   		:= {}				//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())
Local aPosicionou 	:= array(nMaxPos)	//Array contendo a indicacao dos arquivos que estao posicionados posicionados
/*										[lSF4]-Indica se foi posicionado SF4 (TES)
										[lSB1]-Indica se foi posicionado SB1 (PRODUTO)
										[lSAx]-Indica se foi posicionado SA1 OU SA2 (CLIENTE OU FORNECEDOR)                                     
										[lSC5]-Indica se foi posicionado SC5 (PEDIDOS DE VENDA)										
										[lSC6]-Indica se foi posicionado SC6 (ITENS DE PEDIDOS DE VENDA)										
										[lSC9]-Indica se foi posicionado SC9 (PEDIDOS DE VENDA LIBERADOS)
										[lSC7]-Indica se foi posicionado SC7 (PEDIDOS DE COMPRA)										
*/	  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo Parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"aCfgNf"	, aCfgNf	, SpEmpty				} )
Aadd(aPars, {"aRecnoI"	, aRecnoI	, SpEmpty				} )
Aadd(aPars, {"nRecnoC"	, nRecnoC	, SpEmpty				} )
lRet := LocxParam("VARREITNF",aPars)

If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valores Padrao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPref := aCfgNf[SAliasCols] + "->" + PrefixoCpo(aCfgNf[SAliasCols])
	Asize(aGeraPv, Len(aRecnoI))
	Aeval(aGeraPv, {|x,y| IIf(Empty(x),aGeraPv[y]:=.F.,)} )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Varrendo todos os itens ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nI := 0
	For nI := 1 to Len(aRecnoI)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica validade do numero do registro atual e posicaiona o arquivo de itens³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aRecnoI[nI] == NIL .Or. aRecnoI[nI] <= 0
			Loop
		Else
			DBSelectArea(aCfgNf[SAliasCols])
			MSGoto(aRecnoI[nI])
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posicionando todos os arquivos que devem ser utilizados na atualizacao de processos a paritr ³
		//³de um item da Nota fiscal. Nao devem ser efetuados "Seek's" em nenhum arquivo a nao ser 	    ³
		//³dentro desta rotina ou na rotina PosicionaC, nao sendo estritamente necessario	 			³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aPosicionou := PosicionaI(aCfgNf[SAliasCols],aCfgNf[ScCliFor])
		If aPosicionou == NIL
			lRet := .F.
		EndIf
	
		If lRet //(2)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ponto de entrada para alterar quantidade na segunda unidade de medida³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cPet := LocxPEt(13)
			If !Empty(cPEt) .And. aCfgNf[SAliasCols] == 'SD2'
				nQtd2UM := ExecTemplate(cPEt,.F.,.F.,SC9->(Recno()))
				If cAliasI == "SD2" .And. !Empty(nQtd2UM) .And. nQtd2UM > 0
					RecLock("SD2",.F.)
					SD2->D2_QTSEGUM := nQtd2UM
					MsUnlock()			
				EndIf
			EndIf
			cPe	:=	LocxPE(13)
			If !Empty(cPE) .And. aCfgNf[SAliasCols] == 'SD2'
				nQtd2UM := Execblock(cPE,.F.,.F.,SC9->(Recno()))
				If cAliasI == "SD2" .And. !Empty(nQtd2UM) .And. nQtd2UM > 0
					RecLock("SD2",.F.)
					SD2->D2_QTSEGUM := nQtd2UM
					MsUnlock()			
				EndIf
			EndIf
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava o custo do Item da Nota Fiscal e devolve os valores gravados em todas as moedas³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aCusto := NfGravaCusto(aCfgNf[SAliasCols],aCfgNf[ScTipoDoc],nI)
	  		If Empty(&(aCfgNf[SAliasCols]+"->"+PrefixoCpo(aCfgNf[SAliasCols])+"_REMITO"))
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Efetua todas as atualizacoes referentes ao Estoque³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aPosicionou[lSF4] .And. SF4->F4_ESTOQUE == "S" .And. aCfgNf[SaAtualiza][SlAtuEstq] 
					If !EstqNota(aCfgNf[SAliasHead],aCfgNf[SAliasCols],aCfgNf[ScOpEstoq],aCfgNf[ScTipoDoc],aCfgNf[ScCliFor],nRecnoC,aCusto,aPosicionou,aGeraPv[nI],aRecsSF1)
						lRet := .F.
					EndIf
				EndIf
			Endif	
			If lRet //(3)
                
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Efetua atualizacao de todos os arquivos necessarios, na gravacao de um item de uma Nota Fiscal³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !AtuArqNf(aCfgNf[SAliasHead],aCfgNf[SAliasCols],aCfgNf[ScCliFor],aCfgNf[ScTipoDoc],"I",aPosicionou,nI,aCusto,aRatCC,aCfgNf[SaPergs],aCfgNf[SaAtualiza])
					lRet := .F.
				EndIf           
                                       
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Ponto de Entrada apos as atualizacoes de cada item³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DBSelectArea(aCfgNf[SAliasCols])
				cPet := LocxPEt(14)
				If lRet .And. !Empty(cPEt)
					ExecTemplate(cPEt,.F.,.F.,{nI})		
				Endif	
				cPe	:=	LocxPE(14)
				If lRet .And. !Empty(cPE)
					ExecBlock(cPE,.F.,.F.,{nI})		
				Endif	

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Disparar Rdmakes para Tratamento especifico.                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cPet := LocxPEt(15)
				If !Empty(cPEt)
					ExecTemplate(cPEt,.F.,.F., { SD1->D1_REMITO, SD1->D1_ITEMREM, SD1->D1_DOC, SD1->D1_SERIE, nI },.T. )
				EndIf
				cPe	:=	LocxPE(15)
				If !Empty(cPE)
					ExecBlock(cPE,.F.,.F., { SD1->D1_REMITO, SD1->D1_ITEMREM, SD1->D1_DOC, SD1->D1_SERIE, nI },.T. )
				EndIf
			
			EndIf //lRet (3)
			
		EndIf //lRet (2)
		 
	Next nI
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Fim da varredura dos itens da Nota fiscal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
EndIf //lRet (1)

RestArea(aArea)
	
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MontaCfgNf  ³ Autor ³ Leandro C. G.         ³ Data ³09/11/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta array com todas as configuracoes da Nota fiscal de      ³±±
±±³			 ³acordo com o tipo                								³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO  												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Parametros
nTipo    - tipo de nota fiscal

aPergs		- Array contendo o conteudo das perguntas feitas na tela de Nota Fiscal
			[SlAmarraca 1]	-   Incluir Amarraçäo  ? (Cli.xProd.) ou (For.xProd.)
			[SlGerCtbil 2]	-   Lancamentos On-Line?
			[SlVerCtbil 3]	- 	Mostra Lanç.Contab ?
			[SlAglutina 4]	-	Aglut Lançamentos  ?
			[SlQbraAliq 5]	-	Quebra do Rodapé   ? Por Alíquota    /  Por Imposto
			[SlCtbEmiss 6]	-	Contabiliza por    ? Emissao         /  Data Base
*/

Function MontaCfgNf(nTipo,aPergs,lTela)

Local nI,nX								//Flag's para loop's
Local lRet		:= .T.					//Indica consistencia da funcao
Local cTipDoc	:= ""					//Indica se a Nota e de Devolucao ou Complemento quando for Debito ou Credito
Local aCfg 		:= {}   				//Array com todas as configuracoes da Nota Fiscal
/*										[SnTipo]		- codigo do tipo de Nota Fiscal
    							 		[ScCliFor]		- indica se e cliente("C") ou fornecedor("F")
								 		[SlFormProp]	- indica se e formulario proprio(0) ou nao(1)
								 		[SAliasHead]	- arquivo de cabecalho da nota
								 		[SAliasCols]	- arquivo de itens da nota
								 		[ScOpEstoq]		- indica se soma ou subtrai o estoque
									 	[ScAliasFin]	- arquivo financeiro a atualizar
								 		[ScOpFin]		- indica sinal para movimentacao finaceira
								 		[ScTipoDoc]		- tipo de documento {N- ;C- ;D-	;B)
								 		[SaAtualiza]	- array com as permissoes para efetuar movimentacoes
								 		[SaLancPadC]	- Array contendo o numero dos lancamentos padrao referentes a Cabecalho
								 		[SaLancPadI]	- Array contendo o numero dos lancamentos padrao referentes a Itens
										[SaBotoes]		- Array com os botoes da tela, quando for tela
                              			[SaTeclas]		- Array com as funcoes chamadas por tecla te atalho e todas as respectivas teclas
                              			[SaPergs]		- Array com as perguntas efetuadas na entrada da Nota Fiscal (aPergs)
                              			[SaPE]			- Array com todos os pontos de entrada em suas devidas posicoes, de acordo com o tipo de Nota
                              			[SlRemito]		- Define se se trata de um remito
										[SlPedido]  	- Define se o tipo de nota tem amarração com com pedido de compras/vendas

*/
Local aLpC		:= {}					//Array contendo o numero dos lancamentos padrao referentes a Cabecalho
Local aLpI		:= {}					//Array contendo o numero dos lancamentos padrao referentes a Itens
Local aPE       := Array(SnMaxPE,2)		//Array com os pontos de entrada de acordo com o tipo da Nota
/*										[n]		- Ver documentacao no DEM
*/
Local aPars	   := {}					//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())
Local aBotoes   := AClone(CarregaBotoes(nTipo))
Local aTeclas   := AClone(CarregaTeclas(nTipo))
Local aAtualiza := AClone(CarregaAtualiza(nTipo,lTela))
Local bF12	 :=	{|| Nil }
Local aCposGD:=Nil	

If Type("l103Class")!= "L"
	Private l103Class	:=	.F.
EndIf	
If Type("lIntegracao")!= "L"
	lIntegracao	:= IF(GetMV("MV_EASY")=="S",.T.,.F.) 
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"nTipo"	, nTipo	, SpValor	,1	,64	} )
lRet := LocxParam("MONTACFGNF",aPars)
                           
If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carregando lancamentos padrao de acordo com o tipo da Nota Fiscal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAux := CarregaLanc(nTipo)
	aLpC := aAux[1]
	aLpI := aAux[2]

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carregando todos os pontos de entrada de acordo com o tipo de Nota³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aPE := MontaPE(nTipo)
	
	Do Case 
		Case nTipo==1
			//mata467
			bF12	:=	{|| Pergunte("MT467N",.T.),aCfgNF := MontaCfgNf(Iif(MV_PAR01 == 1,1,11),aCfgNF[SaPergs],.T.),NFSetPrv(aCfgNF) }
 			aCfg := {1,"SA1",.T.,"SF2","SD2","-","SE1",GetSESNew(MVNOTAFIS),"+","N",aAtualiza,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE)	,.F.,STR0112+STR0142,STR0112,.F.,bF12,aCposGD,{.F.,.F.},"01/11"}
		Case nTipo==2
			//mata465
			aCfg := {2,"SA1",.T.,"SF2","SD2","-","SE1",GetSESNew("NDC")	 	,"+","C",aAtualiza	,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.F.,STR0124,STR0124,.F.,bF12,aCposGD,{.F.,.F.},"02"}
		Case nTipo==3
			//mata465
			aCfg := {3,"SA1",.F.,"SF2","SD2","-","SE1",GetSESNew("NCE")	 	,"+","C",aAtualiza	,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.F.,STR0113+STR0115,STR0113+STR0115,.F.,bF12,aCposGD,{.F.,.F.},"03"}
		Case nTipo==4
			//mata465
			aCfg := {4,"SA1",.T.,"SF1","SD1","+","SE1",GetSESNew("NCC")	 	,"-","D",aAtualiza	,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.F.,STR0113,STR0113,.F.,bF12,aCposGD,{.F.,.F.},"04"}
		Case nTipo==5
			//mata465
			aCfg := {5,"SA1",.F.,"SF1","SD1","+","SE1",GetSESNew("NDE")	 	,"-","D",aAtualiza	,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.F.,STR0117,STR0117,.F.,bF12,aCposGD,{.F.,.F.},"05"}
		Case nTipo==6
			//mata466
			aCfg := {6,"SA2",.T.,"SF2","SD2","-","SE2",GetSESNew("NDI")	 	,"-","D",aAtualiza	,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.F.,STR0116,STR0116,.F.,bF12,aCposGD,{.F.,.F.},"06"}
		Case nTipo==7
			//mata466
			aCfg := {7,"SA2",.F.,"SF2","SD2","-","SE2",GetSESNew("NCP")	 	,"-","D",aAtualiza	,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.F.,STR0113,STR0113,.F.,bF12,aCposGD,{.F.,.F.},"07"}
		Case nTipo==8
			//mata466
			aCfg := {8,"SA2",.T.,"SF1","SD1","+","SE2",GetSESNew("NCI")	 	,"+","C",aAtualiza	,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.F.,STR0113+STR0114,STR0113+STR0114,.F.,bF12,aCposGD,{.F.,.F.},"08"}
		Case nTipo==9
			//mata466
			aCfg := {9,"SA2",.F.,"SF1","SD1","+","SE2",GetSESNew("NDP")  	,"+","C",aAtualiza	,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.F.,STR0124,STR0124,.F.,bF12,aCposGD,{.F.,.F.},"09"}
		Case nTipo==10
			//mata101
			bF12	:=	{|| Pergunte("MT101N",.T.),aCfgNF := MontaCfgNf(Iif(MV_PAR01 == 1,10,IIf(MV_PAR01 == 2,12,Iif(mv_par01==3,13,14))),aCfgNF[SaPergs],.T.),NFSetPrv(aCfgNF) }
			aCfg 	:= {10,"SA2",.F.,"SF1","SD1","+","SE2",MVNOTAFIS				,"+","N",aAtualiza,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.F.,STR0141+STR0142,STR0141,.T.,bF12,If(lIntegracao .And. l103Class,{"D1_TES"},aCposGD),{.F.,.F.},"10/12/13/14"}

		//Beneficiamento
		Case nTipo == 11
			//Mata467
			bF12	:=	{|| Pergunte("MT467N",.T.),aCfgNF := MontaCfgNf(Iif(MV_PAR01 == 1,1,11),aCfgNF[SaPergs],.T.),NFSetPrv(aCfgNF) }
			aCfg := {11,"SA2",.T.,"SF2","SD2"	,"-",""	,MVNOTAFIS				,"","B",aAtualiza,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)		,aClone(aPE),.F.,STR0112+STR0111,STR0112,.F.,bF12,aCposGD,{.F.,.F.},"01/11"}
		Case nTipo == 12
			//Mata101
			bF12	:=	{|| Pergunte("MT101N",.T.),aCfgNF := MontaCfgNf(Iif(MV_PAR01 == 1,10,IIf(MV_PAR01 == 2,12,Iif(mv_par01==3,13,14))),aCfgNF[SaPergs],.T.),NFSetPrv(aCfgNF) }
			aCfg := {12,"SA1",.F.,"SF1","SD1"	,"+",""	,MVNOTAFIS				,"","B",aAtualiza,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)		,aClone(aPE),.F.,STR0141+STR0111,STR0141,.T.,bF12,aCposGD,{.F.,.F.},"10/12/13/14"}


		Case nTipo	==	13
			//MATA119
			bF12	:=	{|| Pergunte("MT101N",.T.),aCfgNF := MontaCfgNf(Iif(MV_PAR01 == 1,10,IIf(MV_PAR01 == 2,12,Iif(mv_par01==3,13,14))),aCfgNF[SaPergs],.T.),NFSetPrv(aCfgNF) }
			aCposGD	:=	{"D1_VUNIT","D1_TOTAL","D1_CONTA","D1_CC","D1_CF","D1_TES","D1_ITEMCTA","D1_CLVL"}
			aCfg 		:= {13,"SA2",.F.,"SF1","SD1","+","SE2",MVNOTAFIS				,"+","C",aAtualiza,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.F.,STR0141+STR0140,STR0141,.T.,bF12,aCposGD,{.F.,.T.},"10/12/13/14"}
		Case nTipo	==	14
			//MATA116
			bF12	:=	{|| Pergunte("MT101N",.T.),aCfgNF := MontaCfgNf(Iif(MV_PAR01 == 1,10,IIf(MV_PAR01 == 2,12,Iif(mv_par01==3,13,14))),aCfgNF[SaPergs],.T.),NFSetPrv(aCfgNF) }
			aCposGD	:=	{"D1_VUNIT","D1_TOTAL","D1_CONTA","D1_CC","D1_CF","D1_TES","D1_ITEMCTA","D1_CLVL"}
			aCfg 		:= {14,"SA2",.F.,"SF1","SD1","+","SE2",MVNOTAFIS				,"+","C",aAtualiza,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.F.,STR0141+STR0164,STR0141,.T.,bF12,aCposGD,{.T.,.F.},"10/12/13/14"}


	     //Remitos (facturacion)
		Case nTipo == 50
			//Mata462
			bF12	:=	{|| Pergunte("MT467N",.T.),aCfgNF := MontaCfgNf(Iif(MV_PAR01 == 1,50,52),aCfgNF[SaPergs],.T.),NFSetPrv(aCfgNF) }
 			aCfg := {50,"SA1",.T.,"SF2","SD2","-",""	,GetSESNew('RFN')		,"","N",aAtualiza,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.T.,DESCREM+STR0142,DESCREM,.F.,bF12,aCposGD,{.F.,.F.},"50/52"}
		Case nTipo == 51
			//Mata462D Proprio
			bF12	:=	{|| Pergunte("MT462D",.T.),aCfgNF := MontaCfgNf(Iif(MV_PAR01 == 1,51,53),aCfgNF[SaPergs],.T.),NFSetPrv(aCfgNF) }
			aCfg := {51,"SA1",.T.,"SF1","SD1","+",""	,GetSESNew("RFD")		,"","D",aAtualiza	,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.T.,DESCREM+STR0105,DESCREM+STR0105,.F.,bF12,aCposGD,{.F.,.F.},"51/53"}
		Case nTipo == 52
			//Mata462
			bF12	:=	{|| Pergunte("MT467N",.T.),aCfgNF := MontaCfgNf(Iif(MV_PAR01 == 1,50,52),aCfgNF[SaPergs],.T.),NFSetPrv(aCfgNF) }
 			aCfg := {52,"SA2",.T.,"SF2","SD2","-",""	,GetSESNew('RFB')		,"","B",aAtualiza,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.T.,DESCREM+STR0111,DESCREM,.F.,bF12,aCposGD,{.F.,.F.},"50/52"}

		Case nTipo == 53
			//Mata462 Doc nao proprio
			bF12	:=	{|| Pergunte("MT462D",.T.),aCfgNF := MontaCfgNf(Iif(MV_PAR01 == 1,51,53),aCfgNF[SaPergs],.T.),NFSetPrv(aCfgNF) }
			aCfg := {53,"SA1",.F.,"SF1","SD1","+",""	,GetSESNew("RFD")		,"","D",aAtualiza	,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.T.,DESCREM+STR0105+STR0115,DESCREM+STR0105,.F.,bF12,aCposGD,{.F.,.F.},"51/53"}
		Case nTipo == 54 // Remito de Transferencia Saida
			//Mata462
 			aCfg := {54,"SA2",.T.,"SF2","SD2","-",""	,GetSESNew('RTS')		,"","B",aAtualiza,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.T.,DESCREM+STR0166,DESCREM,.F.,,aCposGD,{.F.,.F.},"54"}

      //Remitos (Compras)
		Case nTipo == 60
			//Mata102
			bF12	:=	{|| Pergunte("MT101N",.T.),aCfgNF := MontaCfgNf(Iif(MV_PAR01 == 1,60,62),aCfgNF[SaPergs],.T.),NFSetPrv(aCfgNF) }
			aCfg 	:= {60,"SA2",.F.,"SF1","SD1","+",""	,GetSESNew('RCN')		,"","N",aAtualiza,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.T.,DESCREM+STR0142,DESCREM,.T.,bF12,aCposGD,{.F.,.F.}	,"60/62"}
		Case nTipo == 61
			//Mata102
			aCfg := {61,"SA2",.T.,"SF2","SD2","-",""	,GetSESNew('RCD')		,"","D",aAtualiza	,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.T.,DESCREM+STR0105,DESCREM+STR0105,.F.,bF12,aCposGD,{.F.,.F.},"61"}
		Case nTipo == 62
			//Mata102
			bF12	:=	{|| Pergunte("MT101N",.T.),aCfgNF := MontaCfgNf(Iif(MV_PAR01 == 1,60,62),aCfgNF[SaPergs],.T.),NFSetPrv(aCfgNF) }
			aCfg := {62,"SA1",.F.,"SF1","SD1","+",""	,GetSESNew("RCB")		,"","B",aAtualiza	,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.T.,DESCREM+STR0111,DESCREM,.F.,bF12,aCposGD,{.F.,.F.},"60/62"}
		Case nTipo == 63
			//Retorno SIMBOLICO
			aCfg := {63,"SA1",.T.,"SF1","SD1","+",""	,GetSESNew("RET")		,"","B",aAtualiza	,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.T.,DESCREM+STR0145,DESCREM+STR0145,.F.,bF12,aCposGD,{.F.,.F.},"63"}
		Case nTipo == 64
			aCposGD	:=	{"D1_LOCAL","D1_VUNIT","D1_TOTAL","D1_CONTA","D1_CC","D1_CF","D1_TES","D1_ITEMCTA","D1_CLVL"}
 			If GetNewPar("MV_ALTQTRT","N")=="S"
 				AAdd(aCposGD,"D1_QUANT")
 			EndIf
			aCfg 	:= {64,"SA2",.F.,"SF1","SD1","+",""	,GetSESNew('RTE'),"","N",aAtualiza,aLpC	,aLpI,aBotoes,aTeclas,AClone(aPergs)	,aClone(aPE),.T.,DESCREM+STR0167,DESCREM,.T.,,aCposGD,{.F.,.F.}	,"64"}
	EndCase
	              
	//Monta Array com os campos e os titulos que devem ser exibidos na mBrowse
	AAdd(aCfg,MontCabBrow(aCfg))	
	
EndIf //lRet (1)
	
Return aCfg

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ConsisteNf  ³ Autor ³ Leandro C. G.         ³ Data ³12/11/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua todas as consistencias necessarias para a gravacao de  ³±±
±±³			 ³uma Nota Fiscal                								³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GRAVANFGERAL												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Parametros
aCabNotaOri - cabecalho da Nota
		   [1] - campos do cabecalho
		   [2] - conteudo dos campos do cabecalho * pode ser uma formula, inclusive qdo for um totalizador
		   [3] - indica se o campo e totalizador (Default .F.)
aCpItensOri - campos dos itens (devem obedecer a sequencia do aHeader) 
aCitensOri  - conteudo dos itens da nota fiscal (devem odebecer a sequencia do aCols) * o conteudo de cada campo pode ser uma formula
aCfgNf  	- array com todas as configuracoes da Nota Fiscal
/*		  [SnTipo]		- codigo do tipo de Nota Fiscal
    	  [ScEspecie]	- codigo da especie da Nota Fiscal
    	  [ScCliFor]	- indica se e cliente("C") ou fornecedor("F")
		  [SlFormProp]	- indica se e formulario proprio(0) ou nao(1)
		  [SAliasHead]	- arquivo de cabecalho da nota
		  [SAliasCols]	- arquivo de itens da nota
		  [ScOpEstoq]	- indica se soma ou subtrai o estoque
		  [ScAliasFin]	- arquivo financeiro a atualizar
		  [ScOpFin]		- indica sinal para movimentacao finaceira
		  [ScTipoDoc]	- tipo de documento {N- ;C- ;D-	;B)
		  [SaAtualiza]	- array com as permissoes para efetuar movimentacoes
 		  [SaLancPadC]	- Array contendo o numero dos lancamentos padrao referentes a Cabecalho
		  [SaLancPadI]	- Array contendo o numero dos lancamentos padrao referentes a Itens


*/

Function ConsisteNf(aCfgNf,aCabNotaOri,aCitensOri,aCpItensOri)

Local nI,nX								//Flag's para Loop's
Local cAux	 	   := ""				//Auxiliar para conteudos tipo texto           
Local cCpMoeda     := ""				//nome do campo de moeda no array de cabecalho
Local nPosMoeda    := 0					//posicao do campo de moeda no array de cabecalho
Local aPos		   := {}				//Posicoes de campos em um array
Local lRet		   := .T.				//Indica consistencia da funcao
Local aCitens      := aClone(aCitensOri)
Local aCpItens     := aClone(aCpItensOri)
Local aCabNota     := aClone(aCabNotaOri)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizada em outras rotinas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private inclui    := .T.		//indica que e inclusao de dados (ExistChav())
Private n					//linha atual do acols
Private nMoedaCor := 1
Private aHeader   := {}
Private aNfItem	  := IIf(Type("aNfItem")=="U",{},aNfItem)
Private aNfCab	  := IIf(Type("aNfCab")=="U",{},aNfCab)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificando moeda corrente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCpMoeda  := PrefixoCpo(aCfgNf[SAliasHead])+"_MOEDA"
nPosMoeda := Ascan(aCabNota[1], AllTrim(cCpMoeda))
nMoedaCor := IIf(nPosMoeda>0,aCabNota[2][nPosMoeda],1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acertando parametro aCabNota³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Asize(aCabNota, 3)     
aCabNota[3] := IIf(Empty(aCabNota[3]) .Or. ValType(aCabNota[3]) != "A", {}, aCabNota[3])
Asize(aCabNota[3], Len(aCabNota[1]))
nI := 0
For nI := 1 to Len(aCabNota[1])
	aCabNota[3][nI] := IIf(Empty(aCabNota[3][nI]), .F., aCabNota[3][nI])
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistencias especiais que dependendem dos dados de gravacao de cada nota.Dentro desta rotina estao as consistencias ³
//³do TudOk e LinOk																										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !NfTudOk(aCfgNf[SAliasHead],aCfgNf[SAliasCols],aCfgNf[ScCliFor],aCabNotaOri,aCpItensOri,aCitensOri,,aCfgNf[ScTipoDoc],aCfgNf[SlFormProp])
	lRet := .F.
EndIf          
                                                    
If ! lLocxAuto                                               
	If lRet //lRet (1)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificando moeda corrente³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cCpMoeda  := PrefixoCpo(aCfgNf[SAliasHead])+"_MOEDA"
		nPosMoeda := Ascan(aCabNota[1], AllTrim(cCpMoeda))
		nMoedaCor := IIf(nPosMoeda>0,aCabNota[2][nPosMoeda],1)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executando a validacao do conteudo dos campos atraves do SX3³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !ConsisteSX3(aCabNota[1],aCabNota[2],aCabNota[3],aCpItens,aCitens)
			lRet := .F.
		EndIf
	EndIf //(1)
EndIf	
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CposObrig   ³ Autor ³ Leandro C. G.         ³ Data ³27/11/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica todos os campos obrigatorios de um arquivo de acordo ³±±
±±³			 ³como as configuracoes do SX3  					      				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICA              												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Parametros
cAlias	- Alias que se deseja saber o campos obrigatoios.
aCampos  - Campos que se deseja saber se sao obrigatorios.
*/

Function CposObrig(cAlias,aCampos)

Local aCpObrig		:= {}				//Array que guarda os campos obrigatorios
Local aArea			:= GetArea()            

DEFAULT aCampos	:=	{}

DBSelectArea("SX3")
DBSetOrder(1)
If MSSeek(cAlias+"01", .F.)
	While !Eof() .And. X3_ARQUIVO == cAlias
		If  X3OBRIGAT(X3_CAMPO) .And. (Len(aCampos) == 0 .Or. Ascan(aCampos,{|x| Alltrim(x)==X3_CAMPO}) >0)
			AADD(aCpObrig, X3_CAMPO)
		EndIf
		DBSkip()			
	EndDo
EndIf        
RestArea(aArea)

Return(aCpObrig)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CposObrigNf ³ Autor ³ Leandro C. G.         ³ Data ³27/11/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica todos os campos obrigatorios de um arquivo na 		³±±
±±³			 ³gravacao de uma Nota Fiscal		  											³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CONSISTENF  												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Parametros                   
cTipDoc 	- 	Tipo de documento da Nota Fiscal
			  	N - Normal ; C - Complemento ; D - Devolucao ; B - Beneficiamento
aObrigSX3	- Campos que sao obrigatorios de acordo com SX3
cAlias		- Alias que se deseja saber o campos obrigatoios
*/

Function CposObrigNf(cAlias,cTipDoc,aObrigSX3,aCampos)

Local aCpObrig := {}			//Array que guarda os campos obrigatorios
Local lRet	   := .T.			//Indica consistencia da funcao	
Local nPos
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistencias³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ        
Default cTipDoc   := ""
Default aObrigSX3 := IIf(!Empty(cAlias), CposObrig(cAlias,aCampos), {})
If Empty(cAlias)
	lRet := .F.
EndIf 
cPe	:=	LocxPE(30)
If !Empty(cPE)
	aObrigSX3	:=	ExecBlock(cPe,.F.,.F.,{aObriSX3,aCfgNF[SnTipo]})
Endif	

aCpObrig := aClone(aObrigSX3)       

If lRet //lRet (1)

	Do Case         
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³SF1 - Cabecalho de Entrada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case cAlias == "SF1"
			IIf(Ascan(aObrigSX3, "F1_FORNECE")<=0.And.ExisteCampo("F1_FORNECE",.T.)[1]	, AADD(aCpObrig, "F1_FORNECE")	,)
			IIf(Ascan(aObrigSX3, "F1_LOJA")<=0	.And.ExisteCampo("F1_LOJA",.T.)[1]			, AADD(aCpObrig, "F1_LOJA")	,)
			IIf(Ascan(aObrigSX3, "F1_DOC")<=0.And.ExisteCampo("F1_DOC",.T.)[1]				, AADD(aCpObrig, "F1_DOC")		,)
			IIf(Ascan(aObrigSX3, "F1_EMISSAO")<=0.And.ExisteCampo("F1_EMISSAO",.T.)[1]	, AADD(aCpObrig, "F1_EMISSAO") ,)
			IIf(Ascan(aObrigSX3, "F1_DTDIGIT")<=0.And.ExisteCampo("F1_DTDIGIT",.T.)[1]	, AADD(aCpObrig, "F1_DTDIGIT") ,)
			IIf(Ascan(aObrigSX3, "F1_MOEDA")<=0.And.ExisteCampo("F1_MOEDA",.T.)[1]			, AADD(aCpObrig, "F1_MOEDA"	)	,)
			IIf(Ascan(aObrigSX3, "F1_TXMOEDA")<=0.And.ExisteCampo("F1_TXMOEDA",.T.)[1]	, AADD(aCpObrig, "F1_TXMOEDA") ,)
			IIf(Ascan(aObrigSX3, "F1_TIPO")<=0.And.ExisteCampo("F1_TIPO",.T.)[1]			, AADD(aCpObrig, "F1_TIPO")	,) 
			IIf(Ascan(aObrigSX3, "F1_FORMUL")<=0.And.ExisteCampo("F1_FORMUL",.T.)[1]		, AADD(aCpObrig, "F1_FORMUL")  ,)
			IIf(Ascan(aObrigSX3, "F1_ESPECIE")<=0.And.ExisteCampo("F1_ESPECIE",.T.)[1]	, AADD(aCpObrig, "F1_ESPECIE") ,)
			IIf(Ascan(aObrigSX3, "F1_TIPODOC")<=0.And.ExisteCampo("F1_TIPODOC",.T.)[1]	, AADD(aCpObrig, "F1_TIPODOC")	,)
			If (nPos := Ascan(aCpObrig, "F1_COND"))> 0
				ADel(aCpObrig,nPos)		
				aSize(aCpObrig,Len(aCpObrig)-1)
			Endif			

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³SD1 - Itens de Entrada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case cAlias == "SD1"
			IIf(Ascan(aObrigSX3, "D1_COD")<=0.And.ExisteCampo("D1_COD",.T.)[1]			, AADD(aCpObrig, "D1_COD")		,)
			IIf(Ascan(aObrigSX3, "D1_UM")<=0.And.ExisteCampo("D1_UM",.T.)[1]				, AADD(aCpObrig, "D1_UM")		,)
			If !aCfgNF[SlRemito]
				IIf(Ascan(aObrigSX3, "D1_VUNIT")<=0.And.ExisteCampo("D1_VUNIT",.T.)[1]		, AADD(aCpObrig, "D1_VUNIT"	)	,)
				IIf(Ascan(aObrigSX3, "D1_TOTAL")<=0.And.ExisteCampo("D1_VUNIT",.T.)[1]		, AADD(aCpObrig, "D1_VUNIT"	)	,)
			Endif
			IIf(Ascan(aObrigSX3, "D1_TES")<=0.And.ExisteCampo("D1_TES",.T.)[1]			, AADD(aCpObrig, "D1_TES")		,)
			IIf(Ascan(aObrigSX3, "D1_LOCAL")<=0.And.ExisteCampo("D1_LOCAL",.T.)[1]		, AADD(aCpObrig, "D1_LOCAL"	)	,)
			IIf(Ascan(aObrigSX3, "D1_CF")<=0.And.ExisteCampo("D1_CF",.T.)[1]			, AADD(aCpObrig, "D1_CF")		,)		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³SF2 - Cabecalho de Saida³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case cAlias == "SF2"
			IIf(Ascan(aObrigSX3, "F2_TIPO")<=0.And.ExisteCampo("F2_TIPO",.T.)[1]			, AADD(aCpObrig, "F2_TIPO") 	,)
			IIf(Ascan(aObrigSX3, "F2_DOC")<=0.And.ExisteCampo("F2_DOC",.T.)[1]		  	, AADD(aCpObrig, "F2_DOC") 	,)
			IIf(Ascan(aObrigSX3, "F2_CLIENTE")<=0.And.ExisteCampo("F2_CLIENTE",.T.)[1]	, AADD(aCpObrig, "F2_CLIENTE")	,)
			IIf(Ascan(aObrigSX3, "F2_LOJA")<=0.And.ExisteCampo("F2_LOJA",.T.)[1]			, AADD(aCpObrig, "F2_LOJA") 	,)
			IIf(Ascan(aObrigSX3, "F2_COND")<=0.And.ExisteCampo("F2_COND",.T.)[1]			, AADD(aCpObrig, "F2_COND") 	,)
			IIf(Ascan(aObrigSX3, "F2_EMISSAO")<=0.And.ExisteCampo("F2_EMISSAO",.T.)[1]	, AADD(aCpObrig, "F2_EMISSAO")	,)
			IIf(Ascan(aObrigSX3, "F2_ESPECIE")<=0.And.ExisteCampo("F2_ESPECIE",.T.)[1]	, AADD(aCpObrig, "F2_ESPECIE")	,)
			IIf(Ascan(aObrigSX3, "F2_MOEDA")<=0.And.ExisteCampo("F2_MOEDA",.T.)[1]	  	, AADD(aCpObrig, "F2_MOEDA") 	,)
			IIf(Ascan(aObrigSX3, "F2_TXMOEDA")<=0.And.ExisteCampo("F2_TXMOEDA",.T.)[1]	, AADD(aCpObrig, "F2_TXMOEDA")	,)
			IIf(Ascan(aObrigSX3, "F2_TIPODOC")<=0.And.ExisteCampo("F2_TIPODOC",.T.)[1]	, AADD(aCpObrig, "F2_TIPODOC")	,)
			If (nPos := Ascan(aCpObrig, "F2_COND"))> 0
				ADel(aCpObrig,nPos)		
				aSize(aCpObrig,Len(aCpObrig)-1)
			Endif			

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³SD2 - Itens de Saida³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case cAlias == "SD2"
			If !aCfgNF[SlRemito]
				IIf(Ascan(aObrigSX3, "D2_PRCVEN")	<=0	.And.ExisteCampo("D2_PRCVEN",.T.)[1]	, AADD(aCpObrig, "D2_PRCVEN")	,)		
				IIf(Ascan(aObrigSX3, "D2_TOTAL") 	<=0	.And.ExisteCampo("D2_TOTAL",.T.)[1]	, AADD(aCpObrig, "D2_TOTAL")	,)		
			Endif
			IIf(Ascan(aObrigSX3, "D2_GERANF") 	<=0	.And.ExisteCampo("D2_GERANF",.T.)[1]	, AADD(aCpObrig, "D2_GERANF")	,)		
			IIf(Ascan(aObrigSX3, "D2_NUMSEQ")	<=0	.And.ExisteCampo("D2_NUMSEQ",.T.)[1]	, AADD(aCpObrig, "D2_NUMSEQ")	,)				
			IIf(Ascan(aObrigSX3, "D2_COD")		<=0	.And.ExisteCampo("D2_COD",.T.)[1]		, AADD(aCpObrig, "D2_COD")		,)				
			IIf(Ascan(aObrigSX3, "D2_UM")			<=0	.And.ExisteCampo("D2_UM",.T.)[1]		, AADD(aCpObrig, "D2_UM")		,)
			IIf(Ascan(aObrigSX3, "D2_CF")			<=0	.And.ExisteCampo("D2_CF",.T.)[1]		, AADD(aCpObrig, "D2_CF")		,)						
			IIf(Ascan(aObrigSX3, "D2_TES")		<=0	.And.ExisteCampo("D2_TES",.T.)[1]		, AADD(aCpObrig, "D2_TES")		,)				
			If aCfgNf[SlRemito] .And. aCfgNf[SnTipo] == 54 .And. Type("M->F2_TIPORET")=='C' .And. (M->F2_TIPORET == '1') .And. Ascan(aObrigSX3, "D2_LOCDEST")		<=0	.And.ExisteCampo("D2_LOCDEST",.T.)[1]
				AADD(aCpObrig, "D2_LOCDEST")
			EndIf
			If aCfgNf[SlRemito] .And. aCfgNf[SnTipo] == 54 .And. Type("M->F2_TIPORET")=='C' .And. M->F2_TIPORET == '1' .And. Ascan(aObrigSX3, "D2_TESENT")		<=0	.And.ExisteCampo("D2_TESENT",.T.)[1]
				AADD(aCpObrig, "D2_TESENT")
			EndIf
	EndCase
EndIf //(1)
	
Return aCpObrig 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CposAutogNf ³ Autor ³ Leandro C. G.         ³ Data ³27/11/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica todos os campos que possuem um conteudo padrao e 	³±±
±±³			 ³devolve tanto o campo como o conteudo padrao					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CONSISTENF  												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
                          
Parametros
cAlias		- Alias de onde devem ser buscados os campos e valores padrao (obrgit)
lFormP  	- Indica e formulario proprio ou nao
cAliasCF	- Alias do cliente (SA1) ou fornecedor (SA2) (obrigt)
aCposOri	- Campos do Alias em questao que estao sendo considerados
aDadosOri	- Conteudo dos campos do array aCposOri (deve ser bidimensional)
cTipDoc 	- Tipo de documento da Nota Fiscal
			  N - Normal ; C - Complemento ; D - Devolucao ; B - Beneficiamento
nLinha		- se o array aDadosOri possuir mais que uma linha e so deve ser tartada uma linha especifica, passa-se o numnero da linha atraves deste parametro.
			Se for nulo ou 0, considera todas as linhas 

Retorno
aRet		- Array contendo campos e conteudos inclusive os contedos padrao para o arquivo
		  [1] - nome dos campos incluindo os campos automaticos
		  [2] - conteudo dos campos incluindo o dos campos automaticos
*/

Function CposAutoNf(cAlias,cAliasCF,lFormP,aCposOri,aDadosOri,cTipDoc,nLinha)
                                                                
Local nI,nX,cI								//Flag para Loop
Local aPars	   		:= {}				//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())
Local nSavn			:= IIf(Type("n")=="N",n,0)
Local aRet			:= array(2)		//Array com os campos e os conteudos
/*										[1] - campos (aCpAuto)
										[2] - conteudos (aCpad)
*/

Private aCpos		:= IIf(!Empty(aCposOri),aClone(aCposOri),NIL)		//Campos referentes aos itens (aHeader)
Private aDados		:= IIf(!Empty(aDadosOri),aClone(aDadosOri),NIL)	//Conteudo dos itens
Private aCpAuto		:= {}			//Array contendo os campos que possuem um conteudo padrao/default
Private aCpad		:= {}			//Array contendo o conteudo dos campos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            
Aadd(aPars, {"cAlias"	,cAlias		,Sp4String	, "SF1"	,"SF2"	, "SD1"	, "SD2"	} )
Aadd(aPars, {"cAliasCF"	,cAliasCF	,Sp2String	, "SA1"	,"SA2"					} )
Aadd(aPars, {"cTipDoc"	,cTipDoc		,SpEmpty									} )
Aadd(aPars, {"aCpos"		,aCpos		,SpEmpty									} )
Aadd(aPars, {"aDados"	,aDados		,SpEmpty									} )
Aadd(aPars, {"lFormP"	,lFormP		,SpEmpty									} )
If !LocxParam("",aPars,.F.)
	Return({aCposOri,aDadosOri})
EndIf         
      
Default nLinha := 0
               
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem de todos os campos obrigatorios e seu respectivo conteudo, de acordo com o arquivo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³SF1 - Cabecalho de Entrada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case cAlias == "SF1"
		If ExisteCampo("F1_FORMUL",.T.)[1]
			AADD(aCpAuto, "F1_FORMUL")
			AADD(aCpad	, IIf(aCfgNf[SlFormProp],"S","N"))
		EndIf
		//ÄÄÄÄ
		If ExisteCampo("F1_STATUS",.T.)[1]
			AADD(aCpAuto, "F1_STATUS")
			AADD(aCpad	, "A")
		EndIf
		//ÄÄÄÄ
		If ExisteCampo("F1_RECBMTO",.T.)[1]
			AADD(aCpAuto, "F1_RECBMTO")
			AADD(aCpad	, dDataBase)
		EndIf
		//ÄÄÄÄ
		If ExisteCampo("F1_DTDIGIT",.T.)[1]
			AADD(aCpAuto, "F1_DTDIGIT")
			AADD(aCpad	, dDataBase)
		EndIf
		//ÄÄÄÄ
		If ExisteCampo("F1_EMISSAO",.T.)[1]
			AADD(aCpAuto, "F1_EMISSAO")
			AADD(aCpad	, dDataBase)
		EndIf
		//ÄÄÄÄ
		If ExisteCampo("F1_EST",.T.)[1]
			AADD(aCpAuto, "F1_EST")
			AADD(aCpad	, {'Posicione("'+cAliasCF+'",1,xFilial("'+cAliasCF+'")+M->F1_FORNECE+M->F1_LOJA,PrefixoCpo("'+cAliasCF+'")+"_EST")',.T.})
		EndIf
		//ÄÄÄÄ
		If ExisteCampo("F1_TIPO",.T.)[1]
			AADD(aCpAuto, "F1_TIPO")        	
			AADD(aCpad	, cTipDoc)
		EndIf
		//ÄÄÄÄ                 
		If ExisteCampo("F1_FILIAL",.T.)[1]		
			AADD(aCpAuto, "F1_FILIAL")
			AADD(aCpad	, xFilial('SF1'))
		EndIf
		//ÄÄÄÄ
		If ExisteCampo("F1_DUPL",.T.)[1]	
			AADD(aCpAuto, "F1_DUPL")
			AADD(aCpad	, {"IIf(MaFisRet(,'NF_BASEDUP')>0,M->F1_DOC,'')",.T.})
		Endif
		//ÄÄÄÄ                   
		If ExisteCampo("F1_MOEDA",.T.)[1]
			AADD(aCpAuto, "F1_MOEDA")
			AADD(aCpad	, 1)         
		EndIf
		//ÄÄÄÄ              
		If ExisteCampo("F1_TXMOEDA",.T.)[1]		
			AADD(aCpAuto, "F1_TXMOEDA")
//			AADD(aCpad	, {"xMoeda(1,1,M->F1_MOEDA,,TamSx3('F1_TXMOEDA')[2],,)",.T.})
			AADD(aCpad	, {"IIF(M->F1_MOEDA==1,0,RecMoeda(dDataBase,M->F1_MOEDA))",.T.})
		EndIf
		//ÄÄÄÄ              
		If ExisteCampo("F1_COND",.T.)[1]		
			AADD(aCpAuto, "F1_COND")
			AADD(aCpad	, {"IIf(Type('cCondicao')=='C',cCondicao,NIL)",.T.})
		EndIf
		//ÄÄÄÄ              
		If ExisteCampo("F1_TIPODOC",.T.)[1]
			AADD(aCpAuto, "F1_TIPODOC")
			AADD(aCpad	, StrZero(aCfgNF[SnTipo],2))
		EndIf
		//ÄÄÄÄ                  
		If ExisteCampo("F1_ESPECIE",.T.)[1]
			AADD(aCpAuto, "F1_ESPECIE")
			AADD(aCpad	, aCfgNF[ScEspecie])
		EndIf
		//ÄÄÄÄ                  
		If ExisteCampo("F1_TIPO",.T.)[1]
			AADD(aCpAuto, "F1_TIPO")
			AADD(aCpad	, aCfgNF[ScTipoDoc])
		EndIf
		//ÄÄÄÄ              
		If ExisteCampo("F1_ORIGLAN",.T.)[1]
			AADD(aCpAuto, "F1_ORIGLAN")
			AADD(aCpad	, IIf(aCfgNF[SlConFrDp][1],"F ",Iif(aCfgNF[SlConFrDp][2]," D","")))
		EndIf
		//ÄÄÄÄ              
		If ExisteCampo("F1_DESPESA",.T.)[1]
			AADD(aCpAuto, "F1_DESPESA")
			AADD(aCpad	, {"MaFisRet(,'NF_DESPESA')",.T.})
		EndIf
		//ÄÄÄÄ              
		If ExisteCampo("F1_DESCONT",.T.)[1]
			AADD(aCpAuto, "F1_DESCONT")
			AADD(aCpad	, {"MaFisRet(,'NF_DESCONTO')",.T.})
		EndIf
		//ÄÄÄÄ              
		If ExisteCampo("F1_FRETE",.T.)[1]
			AADD(aCpAuto, "F1_FRETE")
			AADD(aCpad	, {"MaFisRet(,'NF_FRETE')",.T.})
		EndIf
		//ÄÄÄÄ              
		If ExisteCampo("F1_SEGURO",.T.)[1]
			AADD(aCpAuto, "F1_SEGURO")
			AADD(aCpad	, {"MaFisRet(,'NF_SEGURO')",.T.})
		EndIf
		//ÄÄÄÄ              
		If ExisteCampo("F1_VALMERC",.T.)[1]
			AADD(aCpAuto, "F1_VALMERC")
			AADD(aCpad	, {"MaFisRet(,'NF_VALMERC')",.T.})
		EndIf
		//ÄÄÄÄ              
		If ExisteCampo("F1_VALBRUT",.T.)[1]
			AADD(aCpAuto, "F1_VALBRUT")
			AADD(aCpad	, Iif(MaFisFound(),{"MaFisRet(,'NF_TOTAL')",.T.},0))
		EndIf
		//ÄÄÄÄ              
		If aCfgNF[ScTipoDoc]  == "D"
			If ExisteCampo("F1_GERAPED",.T.)[1]
				AADD(aCpAuto, "F1_GERAPED")
				If ExistBlock('MT46205')
					AADD(aCpad	, { "If(ExecBlock('MT46205',.F.,.F.),'1','2')",.T. })
				Else
					AADD(aCpad	, "2" )
				Endif	
			EndIf
		Endif
		If aCfgNF[SnTipo]  == 63 //Retorno de beneficiamento
			If ExisteCampo("F1_GERAPED",.T.)[1]
				AADD(aCpAuto, "F1_GERAPED")
				AADD(aCpad	, "1" )
			EndIf
		Endif	
		//ÄÄÄÄ                  
		If ExisteCampo("F1_HORA",.T.)[1]
			AADD(aCpAuto, "F1_HORA")
			AADD(aCpad	, {"Substr(Time(),1,5)",.T.})
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³SD1 - Itens de Entrada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case cAlias == "SD1"         
		If ExisteCampo("D1_DOC",.T.)[1]	
			AADD(aCpAuto, "D1_DOC")
			AADD(aCpad	, {"M->F1_DOC", .T.})
		EndIf
		//ÄÄÄÄ				  
		If ExisteCampo("D1_FORMUL",.T.)[1]		
			AADD(aCpAuto, "D1_FORMUL")
			AADD(aCpad	, IIf(aCfgNf[SlFormProp],"S","N"))
		EndIf
		//ÄÄÄÄ				
		If ExisteCampo("D1_TIPO",.T.)[1]		
			AADD(aCpAuto, "D1_TIPO")
			AADD(aCpad	, cTipDoc)
		EndIf
		//ÄÄÄÄ				
		If ExisteCampo("D1_ESPECIE",.T.)[1]
			AADD(aCpAuto, "D1_ESPECIE")
			AADD(aCpad	, aCfgNF[ScEspecie])
		EndIf
		//ÄÄÄÄ				   
		If ExisteCampo("D1_DTDIGIT",.T.)[1]				
			AADD(aCpAuto, "D1_DTDIGIT")
			AADD(aCpad	, dDataBase)
		EndIf
		//ÄÄÄÄ				      
		If ExisteCampo("D1_EMISSAO",.T.)[1]				
			AADD(aCpAuto, "D1_EMISSAO")
			AADD(aCpad	, {"M->F1_EMISSAO", .T.})
		EndIf
		//ÄÄÄÄ				      
		If ExisteCampo("D1_SERIE",.T.)[1]				
			AADD(aCpAuto, "D1_SERIE")
			AADD(aCpad	, {"M->F1_SERIE", .T.})
		EndIf
		//ÄÄÄÄ				    
		If ExisteCampo("D1_LOJA",.T.)[1]				
			AADD(aCpAuto, "D1_LOJA")
			AADD(aCpad	, {"M->F1_LOJA", .T.})
		EndIf
		//ÄÄÄÄ				   
		If ExisteCampo("D1_FORNECE",.T.)[1]				
			AADD(aCpAuto, "D1_FORNECE")
			AADD(aCpad	, {"M->F1_FORNECE", .T.})
		EndIf
		//ÄÄÄÄ				      
		If ExisteCampo("D1_FILIAL",.T.)[1]				
			AADD(aCpAuto, "D1_FILIAL")
			AADD(aCpad	, xFilial('SD1'))
		EndIf
		//ÄÄÄÄ				    
		If ExisteCampo("D1_UM",.T.)[1]				
	    	AADD(aCpAuto, "D1_UM")
    		AADD(aCpad	, {"Posicione('SB1',1,xFilial('SB1')+M->D1_COD,'B1_UM')",.T.})
  		EndIf
		//ÄÄÄÄ    	         
		If ExisteCampo("D1_SEGUM",.T.)[1]				 
			AADD(aCpAuto, "D1_SEGUM")
			AADD(aCpad	, {"Posicione('SB1',1,xFilial('SB1')+M->D1_COD,'B1_SEGUM')",.T.})
		EndIf
		//ÄÄÄÄ    	            
		If ExisteCampo("D1_GRUPO",.T.)[1]				
			AADD(aCpAuto, "D1_GRUPO")
			AADD(aCpad	, {"Posicione('SB1',1,xFilial('SB1')+M->D1_COD,'B1_GRUPO')",.T.})
		EndIf
		//ÄÄÄÄ                  
		If ExisteCampo("D1_TP",.T.)[1]				
			AADD(aCpAuto, "D1_TP")
			AADD(aCpad	, {"Posicione('SB1',1,xFilial('SB1')+M->D1_COD,'B1_TIPO')",.T.})
		EndIf
		//ÄÄÄÄ    	         
		If ExisteCampo("D1_NUMSEQ",.T.)[1]				 
			AADD(aCpAuto, "D1_NUMSEQ")
			AADD(aCpad	, {"ProxNum()",.T.})
		EndIf
		//ÄÄÄÄ    	          
		If ExisteCampo("D1_CF",.T.)[1] .And.cPaisLoc <> "BRA"
			AADD(aCpAuto, "D1_CF")
			AADD(aCpad	, {"Posicione('SF4',1,xFilial('SF4')+M->D1_TES,'F4_CF')",.T.})
		EndIf		
		//ÄÄÄÄ
		If ExisteCampo("D1_IDENTB6",.T.)[1]
			AADD(aCpAuto, "D1_IDENTB6")
			AADD(aCpad	, {"BuscaIdentB6('SD1')",.T.})
		EndIf
		//ÄÄÄÄ
		If ExisteCampo("D1_RATEIO",.T.)[1]
			AADD(aCpAuto, "D1_RATEIO")
			AADD(aCpad	, "")
		EndIf
		//ÄÄÄÄ
		If ExisteCampo("D1_TIPODOC",.T.)[1]
			AADD(aCpAuto, "D1_TIPODOC")
			AADD(aCpad	, StrZero(aCfgNF[SnTipo],2))
		EndIf
		//ÄÄÄÄ
		If ExisteCampo("D1_QTDACLA",.T.)[1]
			AADD(aCpAuto, "D1_QTDACLA")
			AADD(aCpad	, If(aCfgNF[SlRemito],{"M->D1_QUANT",.T.},0))
		EndIf
		//ÄÄÄÄ
		If ExisteCampo("D1_ORIGLAN",.T.)[1]
			AADD(aCpAuto, "D1_ORIGLAN")
			AADD(aCpad	, IIf(aCfgNF[SlConFrDp][1],"FR",Iif(aCfgNF[SlConFrDp][2],"DP","")))
		EndIf
		//ÄÄÄÄ
		If ExisteCampo("D1_NUMDESP",.T.)[1]
			AADD(aCpAuto, "D1_NUMDESP")
			AADD(aCpad	, {Iif(Type("M->F1_NUMDES")=="C","M->F1_NUMDES",""),.T.})
		EndIf
		//ÄÄÄÄ
		If ExisteCampo("D1_ORIGEM",.T.)[1]
			AADD(aCpAuto, "D1_ORIGEM")
			AADD(aCpad	, {Iif(Type("M->F1_ORIGEM")=="C","M->F1_ORIGEM",""),.T.})
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³SF2 - Cabecalho de Saida³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case cAlias == "SF2"                      
		If ExisteCampo("F2_FILIAL",.T.)[1]			
			AADD(aCpAuto, "F2_FILIAL")
			AADD(aCpad	, xFilial('SF2'))
		EndIf
		//ÄÄÄÄ				
		If ExisteCampo("F2_FORMUL",.T.)[1]
			AADD(aCpAuto, "F2_FORMUL")
			AADD(aCpad	, IIf(aCfgNf[SlFormProp],"S","N"))
		EndIf
		//ÄÄÄÄ				
		If ExisteCampo("F2_TIPO",.T.)[1]			
			AADD(aCpAuto, "F2_TIPO")
			AADD(aCpad	, cTipDoc)
		EndIf
		//ÄÄÄÄ				     
		If ExisteCampo("F2_DTDIGIT",.T.)[1]
			AADD(aCpAuto, "F2_DTDIGIT")
			AADD(aCpad	, dDataBase)
		EndIf
		//ÄÄÄÄ				     
		If ExisteCampo("F2_EST",.T.)[1]					
			AADD(aCpAuto, "F2_EST")
			AADD(aCpad	, {'Posicione("'+cAliasCF+'",1,xFilial("'+cAliasCF+'")+M->F2_CLIENTE+M->F2_LOJA,PrefixoCpo("'+cAliasCF+'")+"_EST")',.T.})
		EndIf
		//ÄÄÄÄ				
		If !Empty(aCfgNF[ScOpFin])
			AADD(aCpAuto, "F2_DUPL")
			AADD(aCpad	, {"M->F2_DOC",.T.})
		Endif
		//ÄÄÄÄ                
		If ExisteCampo("F2_HORA",.T.)[1]					
			AADD(aCpAuto, "F2_HORA")
			AADD(aCpad	, {"SubStr(Time(),1,5)",.T.})
		EndIf
		//ÄÄÄÄ
		If 	ExisteCampo("F2_TIPOCLI",.T.)[1] .And. cAliasCF == "SA1"
			AADD(aCpAuto, "F2_TIPOCLI")
			AADD(aCpad	, {"Posicione('SA1',1,xFilial('SA1')+M->F2_CLIENTE+M->F2_LOJA,'A1_TIPO')",.T.})
		EndIf
		//ÄÄÄÄ
		If ExisteCampo("F2_MOEDA",.T.)[1]			
			AADD(aCpAuto, "F2_MOEDA")
			AADD(aCpad	, 1)         
		EndIf
		//ÄÄÄÄ                  
		If ExisteCampo("F2_TXMOEDA",.T.)[1]					
			AADD(aCpAuto, "F2_TXMOEDA")
//			AADD(aCpad	, {"xMoeda(1,1,M->F2_MOEDA,,TamSx3('F2_TXMOEDA')[2],,)",.T.})
			AADD(aCpad	, {"IIF(M->F2_MOEDA==1,0,RecMoeda(dDataBase,M->F2_MOEDA))",.T.})
		EndIf
		//ÄÄÄÄ                  
		If ExisteCampo("F2_COND",.T.)[1]		
			AADD(aCpAuto, "F2_COND")
			AADD(aCpad	, {"IIf(Type('cCondicao')=='C',cCondicao,NIL)",.T.})
		EndIf
		//ÄÄÄÄ                  
		If ExisteCampo("F2_TIPODOC",.T.)[1]
			AADD(aCpAuto, "F2_TIPODOC")
			AADD(aCpad	, StrZero(aCfgNF[SnTipo],2))
		EndIf
		//ÄÄÄÄ                  
		If ExisteCampo("F2_HORA",.T.)[1]
			AADD(aCpAuto, "F2_HORA")
			AADD(aCpad	, {"Substr(Time(),1,5)",.T.})
		EndIf
		//ÄÄÄÄ                  
		If ExisteCampo("F2_ESPECIE",.T.)[1]
			AADD(aCpAuto, "F2_ESPECIE")
			AADD(aCpad	, aCfgNF[ScEspecie])
		EndIf
		//ÄÄÄÄ                  
		If ExisteCampo("F2_TIPO",.T.)[1]
			AADD(aCpAuto, "F2_TIPO")
			AADD(aCpad	, aCfgNF[ScTipoDoc])
		EndIf
		//ÄÄÄÄ              
		If ExisteCampo("F2_DESPESA",.T.)[1]
			AADD(aCpAuto, "F2_DESPESA")
			AADD(aCpad	, Iif(MaFisFound(),{"MaFisRet(,'NF_DESPESA')",.T.},0))
		EndIf
		//ÄÄÄÄ              
		If ExisteCampo("F2_DESCONT",.T.)[1]
			AADD(aCpAuto, "F2_DESCONT")
			AADD(aCpad	, Iif(MaFisFound(),{"MaFisRet(,'NF_DESCONTO')",.T.},0))
		EndIf
		//ÄÄÄÄ              
		If ExisteCampo("F2_FRETE",.T.)[1]
			AADD(aCpAuto, "F2_FRETE")
			AADD(aCpad	, Iif(MaFisFound(),{"MaFisRet(,'NF_FRETE')",.T.},0))
		EndIf
		//ÄÄÄÄ              
		If ExisteCampo("F2_SEGURO",.T.)[1]
			AADD(aCpAuto, "F2_SEGURO")
			AADD(aCpad	, Iif(MaFisFound(),{"MaFisRet(,'NF_SEGURO')",.T.},0))
		EndIf
		//ÄÄÄÄ              
		If ExisteCampo("F2_VALMERC",.T.)[1]
			AADD(aCpAuto, "F2_VALMERC")
			AADD(aCpad	, Iif(MaFisFound(),{"MaFisRet(,'NF_VALMERC')",.T.},0))
		EndIf
		//ÄÄÄÄ              
		If ExisteCampo("F2_VALBRUT",.T.)[1]
			AADD(aCpAuto, "F2_VALBRUT")
			AADD(aCpad	,Iif(MaFisFound(), {"MaFisRet(,'NF_TOTAL')",.T.},0))
		EndIf
		//ÄÄÄÄ                  
		If ExisteCampo("F2_TIPOREM",.T.)[1]
			AADD(aCpAuto, "F2_TIPOREM")
			If aCfgNF[SnTipo] == 54
				AADD(aCpad	, '6')
			Else
				AADD(aCpad	, '0')
			EndIf
		EndIf

		If ExisteCampo("F2_TIPORET",.T.)[1]
			AADD(aCpAuto, "F2_TIPORET")
			AADD(aCpad	, AllTrim(Str(GetMv('MV_TIPORET'))))
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³SD2 - Itens de Saida³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case cAlias == "SD2"         
		If ExisteCampo("D2_DOC",.T.)[1]				
			AADD(aCpAuto, "D2_DOC")
			AADD(aCpad	, {"M->F2_DOC", .T.})
		EndIf
		//ÄÄÄÄ				
		If ExisteCampo("D2_NUMSEQ",.T.)[1]				
			AADD(aCpAuto, "D2_NUMSEQ")                    
			AADD(aCpad	, {"ProxNum()", .T.})
		EndIf
		//ÄÄÄÄ				     
		If ExisteCampo("D2_FORMUL",.T.)[1]						
			AADD(aCpAuto, "D2_FORMUL")
			AADD(aCpad	, IIf(aCfgNf[SlFormProp],"S","N"))
		EndIf
		//ÄÄÄÄ                  
		If ExisteCampo("D2_ESPECIE",.T.)[1]
			AADD(aCpAuto, "D2_ESPECIE")
			AADD(aCpad	, aCfgNF[ScEspecie])
		EndIf
		//ÄÄÄÄ				     
		If ExisteCampo("D2_TIPO",.T.)[1]						
			AADD(aCpAuto, "D2_TIPO")
			AADD(aCpad	, cTipDoc)
		EndIf
		//ÄÄÄÄ				   
		If ExisteCampo("D2_DTDIGIT",.T.)[1]						
			AADD(aCpAuto, "D2_DTDIGIT")
			AADD(aCpad	, dDataBase)
		EndIf
		//ÄÄÄÄ				      
		If ExisteCampo("D2_EMISSAO",.T.)[1]						
			AADD(aCpAuto, "D2_EMISSAO")
			AADD(aCpad	, {"M->F2_EMISSAO", .T.})
		EndIf
		//ÄÄÄÄ				      
		If ExisteCampo("D2_SERIE",.T.)[1]						
			AADD(aCpAuto, "D2_SERIE")
			AADD(aCpad	, {"M->F2_SERIE", .T.})
		EndIf
		//ÄÄÄÄ				    
		If ExisteCampo("D2_LOJA",.T.)[1]						
			AADD(aCpAuto, "D2_LOJA")
			AADD(aCpad	, {"M->F2_LOJA", .T.})
		EndIf
		//ÄÄÄÄ				   
		If ExisteCampo("D2_CLIENTE",.T.)[1]						
			AADD(aCpAuto, "D2_CLIENTE")
			AADD(aCpad	, {"M->F2_CLIENTE", .T.})
		EndIf
		//ÄÄÄÄ				
		If ExisteCampo("D2_FILIAL",.T.)[1]				
			AADD(aCpAuto, "D2_FILIAL")
			AADD(aCpad	, {'xFilial("SD2")',.T.})
		EndIf
		//ÄÄÄÄ				     
		If ExisteCampo("D2_UM",.T.)[1]						
		  	AADD(aCpAuto, "D2_UM")
    		AADD(aCpad	, {"Posicione('SB1',1,xFilial('SB1')+M->D2_COD,'B1_UM')",.T.})
  		EndIf
		//ÄÄÄÄ    	         
		If ExisteCampo("D2_SEGUM",.T.)[1]						 
			AADD(aCpAuto, "D2_SEGUM")
			AADD(aCpad	, {"Posicione('SB1',1,xFilial('SB1')+M->D2_COD,'B1_SEGUM')",.T.})
		EndIf
		//ÄÄÄÄ                  
		If ExisteCampo("D2_GRUPO",.T.)[1]						
			AADD(aCpAuto, "D2_GRUPO")
			AADD(aCpad	, {"Posicione('SB1',1,xFilial('SB1')+M->D2_COD,'B1_GRUPO')",.T.})
		EndIf
		//ÄÄÄÄ                  
		If ExisteCampo("D2_TP",.T.)[1]						
			AADD(aCpAuto, "D2_TP")
			AADD(aCpad	, {"Posicione('SB1',1,xFilial('SB1')+M->D2_COD,'B1_TIPO')",.T.})
		EndIf
		//ÄÄÄÄ
		If ExisteCampo("D2_PRUNIT",.T.)[1]						
			AADD(aCpAuto, "D2_PRUNIT")
			AADD(aCpad	, {"Posicione('SB1',1,xFilial('SB1')+M->D2_COD,'B1_PRV1')",.T.})
		EndIf
		//ÄÄÄÄ
 		If ExisteCampo("D2_CF",.T.)[1]	.And. cPaisLoc <> "BRA"
			AADD(aCpAuto, "D2_CF")
			AADD(aCpad	, {"Posicione('SF4',1,xFilial('SF4')+M->D2_TES,'F4_CF')",.T.})
		EndIf		
		//ÄÄÄÄ
		If ExisteCampo("D2_IDENTB6",.T.)[1]
			AADD(aCpAuto, "D2_IDENTB6")
			AADD(aCpad	, {"BuscaIdentB6('SD2')",.T.})
		EndIf 
		//ÄÄÄÄ		
		If ExisteCampo("D2_CONTA",.T.)[1]
			AADD(aCpAuto, "D2_CONTA")
			AADD(aCpad	, {"Posicione('SB1',1,xFilial('SB1')+M->D2_COD,'B1_CONTA')",.T.})
		EndIf 
		//ÄÄÄÄ		
		If ExisteCampo("D2_EST",.T.)[1]
			AADD(aCpAuto, "D2_EST")
			AADD(aCpad	, {'Posicione("'+cAliasCF+'",1,xFilial("'+cAliasCF+'")+M->F2_CLIENTE+M->F2_LOJA,PrefixoCpo("'+cAliasCF+'")+"_EST")',.T.})
		EndIf
		//ÄÄÄÄ		
		If ExisteCampo("D2_PESO",.T.)[1]
			AADD(aCpAuto, "D2_PESO")
			AADD(aCpad	, {"Posicione('SB1',1,xFilial('SB1')+M->D2_COD,'B1_PESO')",.T.})
		EndIf
		//ÄÄÄÄ		
		If ExisteCampo("D2_TPDCENV",.T.)[1]
			AADD(aCpAuto, "D2_TPDCENV")
			AADD(aCpad	, " " )
		Endif
		//ÄÄÄÄ		
		If ExisteCampo("D2_TIPODOC",.T.)[1]
			AADD(aCpAuto, "D2_TIPODOC")
			AADD(aCpad	, StrZero(aCfgNF[SnTipo],2))
		EndIf
		//ÄÄÄÄ		
		If ExisteCampo("D2_GERANF",.T.)[1]
			AADD(aCpAuto, "D2_GERANF" )
			If aCfgNf[SlRemito] .And. aCfgNf[ScTipoDoc] == "N" .And. ExisteCampo("D2_QTDAFAT",.T.)[1]
				AADD(aCpad	, {'Iif(Posicione("'+cAliasCF+'",1,xFilial("'+cAliasCF+'")+M->F2_CLIENTE+M->F2_LOJA,PrefixoCpo("'+cAliasCF+'")+"_CONFREM")=="1","N","S")',.T.}  )
			Else
				AADD(aCpad	, "N" )
			Endif
		Endif
		//ÄÄÄÄ		
		If (aCfgNf[SlRemito] .And. aCfgNf[ScTipoDoc] == "N" .And. ExisteCampo("D2_QTDAFAT",.T.)[1]) .Or. aCfgNf[SnTipo]==54
			AADD(aCpAuto, "D2_QTDAFAT")
		    If aCfgNf[SnTipo]==54
				AADD(aCpad	, {"M->D2_QUANT",.T.})
			Else
				AADD(aCpad	, {"Iif( M->D2_GERANF<>'N'.And. Posicione('SA1',1,xFilial('SA1')+M->F2_CLIENTE+M->F2_LOJA,'A1_CONFREM')#'1',M->D2_QUANT,0)",.T.})
			EndIf
		EndIf
		//ÄÄÄÄ		
		If aCfgNf[SlRemito] .And. aCfgNf[ScTipoDoc] == "N" .And. ExisteCampo("D2_TIPOREM",.T.)[1]
			AADD(aCpAuto, "D2_TIPOREM")
			If aCfgNF[SnTipo] == 54
				AADD(aCpad	, '6')
			Else
				AADD(aCpad	, '0')
			EndIf
		Endif
		//ÄÄÄÄ Campos de comissoes
		For nI := 1 to Fa440CntVen()
			If ExisteCampo("D2_COMIS"+AllTrim(Str(nI)),.T.)[1]
				Aadd(aCpAuto, "D2_COMIS"+AllTrim(Str(nI)) )
				Aadd(aCpad	, {"NfComis("+AllTrim(Str(nI))+")",.T.})
			EndIf
		Next nI
		//ÄÄÄÄ Campos referentes ao imposto
		lFim := .F.
		cI 	 := "0"
		While !lFim
			cI	:=	Soma1(cI)
			If 		ExisteCampo("D2_BASIMP"+cI,.T.)[1] .And.	;
			   		ExisteCampo("D2_VALIMP"+cI,.T.)[1] .And.	;
			   		ExisteCampo("D2_ALQIMP"+cI,.T.)[1]
				Aadd(aCpAuto, "D2_BASIMP"+cI )
				Aadd(aCpad	, Iif(MaFisFound(),{"IIf(MaFisFound('IT',n),MaFisRet(n,'IT_BASEIV"+cI+"'),0)",.T.},0))
				Aadd(aCpAuto, "D2_VALIMP"+cI )
				Aadd(aCpad	, Iif(MaFisFound(),{"IIf(MaFisFound('IT',n),MaFisRet(n,'IT_VALIV"+cI+"'),0)",.T.},0))
				Aadd(aCpAuto, "D2_ALQIMP"+cI )
				Aadd(aCpad	, Iif(MaFisFound(),{"IIf(MaFisFound('IT',n),MaFisRet(n,'IT_ALIQIV"+cI+"'),0)",.T.},0))
			Else
				lFim := .T.
			EndIf
		EndDo
EndCase
           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se todos os campos automaticos dos itens estao sendo considerados e possuem conteudo nos array's enviados por parametro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aCpAuto) > 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se algum conteudo automatico e formula³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aeval(aCpad, { |x| If(ValType(x)=="A",lForm:=.T.,) })

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe no parametro passado para a funcao, os campos automaticos e adiciona os que nao houverem, ³
	//³guardando a posicao de cada campo automatico no array passado por parametro no array aPos					³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aPos := {}
	For nI	:=	1	To Len(aCpAuto)
		Aadd(aPos, Ascan(aCpos,{|x| Alltrim(x)==aCpAuto[nI]} ))
	Next nI
	Aeval(aPos, { |x,y| IIf(x==0,Aadd(aCpos,aCpAuto[y]),) })

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza o array de conteudos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nI := 0
	For nI := IIf(nLinha==0,1,nLinha) to IIf(nLinha==0,Len(aDados),nLinha)
       
		n := nI       

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se existir algum conteudo que seja formula, carrega em variaveis de memoria o conteudo de todos os campos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IIf(lForm, Aeval(aCpos, { |x,y| IIf(y<=Len(aDados[nI]),&("M->"+x):=IIf(ValType(aDados[nI][y])!="A",aDados[nI][y],NIL),) }) ,)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carregando conteudos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nX := 0
		For nX := 1 to Len(aCpAuto)             
			If aPos[nX] == 0
				nAux := 0
				Aadd(aDados[nI], NIL)
				If ValType(aDados[nI][Len(aDados[nI])-1]) == "L"
					aDados[nI][Len(aDados[nI])]	:= aDados[nI][Len(aDados[nI])-1] 
					nAux := 1
				EndIf
				aDados[nI][Len(aDados[nI])-nAux]	:= IIf(ValType(aCpad[nX])!="A",aCpad[nX],ExecFormula(aCpad[nX][1],,))
				&("M->"+aCpAuto[nX]) := aDados[nI][Len(aDados[nI])-nAux]
			ElseIf Empty(aDados[nI][aPos[nX]]) 
				aDados[nI][aPos[nX]] := IIf(ValType(aCpad[nX])!="A",aCpad[nX],ExecFormula(aCpad[nX][1],,))
				&("M->"+aCpAuto[nX]) := aDados[nI][aPos[nX]]
			EndIf
		Next nX
	        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Acertando o array de origem³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Aeval(aPos, { |x,y| IIf(x>0,IIf(Empty(aDadosOri[nI][x]),aDadosOri[nI][x]:=aDados[nI][x],),) })

	Next nI
	
EndIf
                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando array de Devolucao da funcao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet[1] := aClone(aCpos)
aRet[2] := aClone(aDados)
     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura numero do item do aCols³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nSavn > 0 
	n := nSavn
EndIf
          
Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MontaHeader ³ Autor ³ Leandro C. G.         ³ Data ³28/11/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta o aHeader de acordo com os campos desejados				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO    												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Parametros

aCpos	- Campos que serao incluidos no aHeader

*/

Function MontaHeader(aCpos)
                              
Local aArea  	:= GetArea()			//Guarda configuracao da area atual          
Local aSX3		:= GetArea("SX3")
Local nI,nX	   							//Flag's para loop's	
Local aH		:= {}

DBSelectArea("SX3")
DBSetOrder(2)

nI := 0
For nI := 1 to Len(aCpos)
	If MSSeek(AllTrim(aCpos[nI]), .F.)
		AADD(aH,{ 	TRIM(x3titulo())	,;
					SX3->X3_CAMPO		,;
					SX3->X3_PICTURE		,;
					SX3->X3_TAMANHO		,;
					SX3->X3_DECIMAL		,;
					SX3->X3_VALID		,;
					SX3->X3_USADO		,;
					SX3->X3_TIPO		,;
					SX3->X3_ARQUIVO		,;
					SX3->X3_CONTEXT			})
	Else
		AADD(aH, {,,,,,,,,,})
	EndIf
Next nI

RestArea(aSX3)
RestArea(aArea)

Return(aH)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RestauraMatriz ³ Autor ³ Leandro C. G.      ³ Data ³28/11/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Restaura conteudo do aCols e do aHeader       				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO    												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Parametros

aSalvaCols		- aCols que estava salvo e deve ser restaurado
aSalvaHeader	- aHeader que estava sendo restaurado
*/

Function RestauraMatriz(aSalvaCols,aSalvaHeader)

IIf(Type("aCols")!="U".And.!Empty(aSalvaCols)		,aCols		:= aClone(aSalvaCols)		,)
IIf(Type("aHeader")!="U".And.!Empty(aSalvaHeader)	,aHeader	:= aClone(aSalvaHeader)	,)
	
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ConsisteSX3    ³ Autor ³ Leandro C. G.      ³ Data ³05/12/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua consistencias nos campos da Nota Fiscal de acordo com 	³±± 
±±³			 ³SX3                   										³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CONSISTENF												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
                     
Parametros

aCposc	 - campos de cabecalho que devem ser consistidos
aDadosC	 - dados referentes aos campos de cabecalho que devem ser consistidos
aCposI	 - campos de itens de Nota fiscal que devem ser consistidos
aDadosI	 - dados referentes aos campos de itens da Nota fiscal
aFormula - indica quais os conteudos de cabecalho sao totalizadores
*/

Function ConsisteSX3(aCposC,aDadosC,aTotaliz,aCposI,aDadosI)

Local nI,nX					//Flag's para loop's
Local cConteudo				//Conteudo de um determinado campo (pode ser o proprio conteudo ou tambem uma formula
Local lRet	:= .T.			//Indica consistencia da Funcao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizadas em outras funcoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IIf(Type("bRefresh")!="B",bRefresh:=&("{|| NIL }"),)
IIf(Type("bListRefresh")!="B",bListRefresh:=&("{|| NIL }"),)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica parametros dos dados de cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If	!Empty(aCposC) 		.And.	!Empty(aDadosC)		.And.;
    Len(aCposC) > 0 	.And.	Len(aDadosC) > 0	.And.;
    Len(aCposC)+1 == Len(aDadosC)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Acertana posicao referente a indicador de formula³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Default aTotaliz := Array(Len(aCposC))
	Asize(aTotaliz, Len(aCposC))
	Aeval(aTotaliz, { |x,y| If(x==NIL,aTotaliz[y]:=.F.,) })
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Consistindo campos de cabecalho³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nI := 0
	For nI := 1 to Len(aCposC)

		&("M->"+aCposC[nI]) := aDadosC[nI]
		__ReadVar := aCposC[nI]
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o conteudo do campo e totalizador ou e uma formula³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aTotaliz[nI]
			cConteudo := ExecTotal(aDadosC[nI],aCposI,aDadosI)
		ElseIf ValType(aDadosC[nI]) != "A"
			cConteudo := aDadosC[nI]
		ElseIf aDadosC[nI][2]
			cConteudo := ExecFormula(aDadosC[nI][1],aCposC,aDadosC)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Checando validacoes do SX3³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !CheckSX3(aCposC[nI],cConteudo)
			lRet := .F.
		EndIf
		
	Next nI                                                                
	
EndIf

If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica parametros dos dados de itens³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	!Empty(aCposI) 		.And.	!Empty(aDadosI)		.And.;
	    Len(aCposI) > 0 	.And.	Len(aDadosI) > 0	
	    
		nI := 0
		For nI := 1 to Len(aDadosI)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a linha nao esta deletada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aDadosI[nI][Len(aDadosI[nI])] .Or. Len(aDadosI) != Len(aCposI)+1
				Loop
			EndIf
			
			n  := nI 	//variavel utilizada em sub-rotinas de validacao. Representa o numero do item do acols
			nX := 0
			For nX := 1 to Len(aCposI)
				&("M->"+aCposI[nX]) := aDadosI[nI][nX]
				__ReadVar := aCposI[nX]
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se o conteudo do campo e formula³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ValType(aDadosI[nI][nX]) != "A"
					cConteudo := aDadosI[nI][nX]
				ElseIf aDadosI[nI][nX][2]
					cConteudo := ExecFormula(aDadosI[nI][nX][1],aCposI,aDadosI[nI])
				EndIf
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Checa validacoes do SX3³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !CheckSX3(aCposI[nX], cConteudo)	//so consiste dados quando nao for formula (valtype == A)
					lRet := .F.
				EndIf
				
			Next nX
		Next nI
		
	EndIf
	
EndIf //lRet (1)	

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NfTudOk        ³ Autor ³ Leandro C. G.      ³ Data ³12/12/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua as validacoes gerais na gravacao das notas fiscais  	³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CONSISTENF												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Parametros
cAliasC			-	Alias de cabecalho de Nota Fiscal
cAliasI			- 	Alias de Itens de Nota Fiscal
cAliasCF		- 	Alias referente ao arquivo de clientes ou fornecedor (SA1/SA2)
cTipDoc 		- 	Tipo de documento da Nota Fiscal
			  		N - Normal ; C - Complemento ; D - Devolucao ; B - Beneficiamento
lFormP			- Indica se tem formulario proprio(.T.) ou nao(.F.)
aCabNotaOri 	- 	Cabecalho da Nota
		   		[1] - campos do cabecalho
		   		[2] - conteudo dos campos do cabecalho * pode ser uma formula, inclusive qdo for um totalizador
		   		[3] - indica se o campo e totalizador (Default .F.)
		   		Obs.: se o campo for um totalizador, a formula para se totalizar deve ser colocada no lugar do conteudo [2]
           		e deve ser levado em consideracao que ira totalizar sempre o conteudo atual mais o conteudo da formula a cada item gravado
aCpItensOri 	- campos dos itens (aHeader) 
aCitensOri  	- conteudo dos itens da nota fiscal (aCols) * o conteudo de cada campo pode ser uma formula
nLinha			- se for 0 nao consiste atraves da LinOk, se for > 0 consiste apenas a linha passada pelo parametro e se for nulo consiste todas as linhas
*/

Function NfTudOk(cAliasC,cAliasI,cAliasCF,aCabNotaOri,aCpItensOri,aCitensOri,nLinha,cTipDoc,lFormP)

Local nI,nX							//Flag's para Loop's
Local aArea    := GetArea()
Local aAreaC   := GetArea(cAliasC)
Local lRet	   := .T.				//Indica consistencia da rotina
Local aAux	   := {}				//Array auxiliar
Local nPos	   := 0					//Posicao de um determinado campo numa matriz
Local cPrefix  := IIf(!Empty(cAliasC),cAliasC+"->"+PrefixoCpoc(cAliasC),"") //Prefixo do arquivo de cabecalho
Local cCliFor  := ""
Local cLoja    := ""
Local nSerie,nNF
Local nVend	   := 0					//Numero de vendedores utilizados no sistema                               
Local cSeriex  := ""				//Serie especifica para o cliente
Local aPars	   := {}				//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())
Local aCitens  := aClone(aCitensOri)
Local aCpItens := aClone(aCpItensOri)
Local aCabNota := aClone(aCabNotaOri)
Local cEspUSe	:=	""
Local cSerieNf :=""
Local nTotDup	:=	0             
Local nPosCxVal := 0
Local nPosCxCxa := 0
Local nPosCxBen := 0
Local nPosCxAdi := 0
Local nPosCxHis := 0
Local nAltera := GetMV("MV_ALTNUM",,1)
Local cNumAnt:=""
Local cAgente:= GETMV("MV_AGENTE")
Local nImpLst := 0
Local aDupli	:= IIf(Type("aDupl")=="U",{},aDupl)
Local cMesLim := ""
Local cAnoLim := ""

//utilizada na funcao a465Qtde
If Type("lCliente") == "U"
	Private lCliente := IIf(!Empty(cAliasCF).And.cAliasCF=="SA1",.T.,.F.)
EndIf
//Utilizada na funcao  
Private cVendedor := ""
           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"cAliasC"	, cAliasC	, Sp2String		,"SF1"	,"SF2"	} )
Aadd(aPars, {"cAliasI"	, cAliasI	, Sp2String		,"SD1"	,"SD2"	} )
Aadd(aPars, {"cAliasCF"	, cAliasCF	, Sp2String		,"SA1"	,"SA2"	} )
Aadd(aPars, {"aCabNota"	, aCabNota	, SpLenArray	,1		,3		} )
Aadd(aPars, {"aCitens"	, aCitens	, SpEmpty						} )
Aadd(aPars, {"cTipDoc"	, cTipDoc	, SpEmpty						} )
Aadd(aPars, {"lFormP"	, lFormP	, SpEmpty						} )
lRet := LocxParam("NFTUDOK",aPars)

If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida as linhas de itens³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If   nLinha == NIL .Or. nLinha > 0   
		aAux 		:= CposAutoNf(cAliasI,cAliasCF,lFormP,aCpItens,aCitens,cTipDoc,)
		aCpItens	:= aAux[1]
		aCitens	:= aAux[2]
		If !NfLinOk(cAliasI,aCpItens,cAliasCF,aCitens,cTipDoc,nLinha,lFormP)
			lRet := .F.
		EndIf
	EndIf
	
	If lRet //(2)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica campos de cabecalho obrigatorios³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !CposVazio(cAliasC,,cTipDoc,aCabNota,,)
			lRet := .F.
		EndIf
		
		If lRet //(3)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Variaveis sobre campos de cabecalho³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Como algumas validacoes foram retiradas de outros fontes, foi necessario preencher algumas ³
			//³variaveis para nao haver risco de que algum RDMake que possa ter sido criado considerando  ³ 
			//³a existencia de alguma das variaveis, desse problema										  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//cTipo
			cTipo := cTipDoc
			//cnFiscal
			nPos := Ascan(aCabNota[1], AllTrim(PrefixoCpo(cAliasC)+"_DOC"))
			IIf(nPos>0,cnFiscal:=aCabNota[2][nPos],"")
			//cSerie
			nPos := Ascan(aCabNota[1], AllTrim(PrefixoCpo(cAliasC)+"_SERIE"))
			IIf(nPos>0,cSerie:=aCabNota[2][nPos],"")
			//cEspecie
			nPos := Ascan(aCabNota[1], AllTrim(PrefixoCpo(cAliasC)+"_ESPECIE"))
			IIf(nPos>0,cEspecie:=aCabNota[2][nPos],"")    
			//cCondicao
			nPos := Ascan(aCabNota[1], AllTrim(PrefixoCpo(cAliasC)+"_COND"))
			IIf(nPos>0,cCondicao:=aCabNota[2][nPos],"")
			//cCliFor
			nPos := Ascan(aCabNota[1], IIf(cAliasC=="SF1","F1_FORNECE","F2_CLIENTE"))
			IIf(nPos>0,cCliFor:=aCabNota[2][nPos],"")
			//cLoja
			nPos := Ascan(aCabNota[1], AllTrim(PrefixoCpo(cAliasC)+"_LOJA"))
			IIf(nPos>0,cLoja:=aCabNota[2][nPos],"")

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se corres´ponde infiorma conduicao de pagamento e esta nao foi informada     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet .And. !l103Class .And. Empty(cCondicao) .And. !Empty(aCfgNf[ScOpFin]) .And. MaFisRet(,'NF_BASEDUP') > 0  
				SX3->(DbSetOrder(2))
				SX3->(DbSeek(AllTrim(PrefixoCpo(cAliasC)+"_COND")))
				Aviso(STR0038,STR0075+X3Titulo(AllTrim(PrefixoCpo(cAliasC)+"_COND")),{STR0021})				 //"ATENCAO!"###"Preencha o campo de cabecalho : "###"OK"
				lRet	:=	.F.			
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verfica vendedores³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet .And. cAliasC == "SF2" 
			
				nVend := Fa440CntVen()  
				nI := 0
				For nI := 1 to nVend
					cVendedor := &("SF2->F2_VEND"+AllTrim(Str(nVend)))
					If !ValidVend()
						Aviso(STR0038,STR0039+"("+cVendedor+")",{"OK"}) //"ATENCAO!"###"Codigo do vendedor invalido!"
						lRet := .F.
					EndIf
				Next nI
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Trava SB2 e SA1 ou SA2 para validar estoque e Credito³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lRet .And. LocxTrava(aCpItens,aCItens)
					lRet:=LocXAvStok(aCpItens,aCItens)
					If lRet .And. aCfgNF[ScCliFor] == "SA1" .And. aCfgNF[ScOpFin] == "+"
					   lRet:=LocXAvCred(aCpItens,aCItens)
					Endif						
					If !lRet
						SB2->(MsRUnLock())
						SA1->(MsRUnLock())
						SA2->(MsRUnLock())
					Endif
				Endif
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Validacoes de existencia da nota³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet .and. !l103Class
				cNumAnt:= cnFiscal
				lExisteFin:= 	!aDupNaoExiste(cAliasC ,cSerie,cnFiscal,cCliFor,cLoja,aCfgNF[ScEspecie],aDupli)
				If lExisteFin
					lRet:= .f.
				Else
					lExiste:=		!aNumNaoExiste(cAliasC ,cSerie,cnFiscal,cCliFor,cLoja,cEspecie)
					If  lExiste  
						If lFormP
							cNFiscal := StrZero(Val(cNFiscal)+1,tamsx3("F2_DOC")[1])
							While !aNumNaoExiste(cAliasC ,cSerie,cnFiscal,cCliFor,cLoja,cEspecie)
								cNFiscal := StrZero(Val(cNFiscal)+1,tamsx3("F2_DOC")[1])
							EndDo
						Else		
							Aviso(STR0018,STR0092+"("+cNumAnt+" / "+cSerie+") " +STR0068 ,{STR0021}) //"ATENCAO"###"Documento no."### "ja existe "###"OK"
							lRet:= .f.
						End
						If cNumAnt <> cNFiscal 
							If nAltera == 1	
							   MsgInfo(STR0089 + cNumAnt + STR0090 + cNFiscal, STR0091)  //  " O Numero do Documento foi alterado de: " ### " para: " ### " Numero"
							ElseIf nAltera == 2
								lRet:= MsgYesNo(STR0092 + cNumAnt +  STR0093 + cNFiscal  )  // " O documento no.: "  ###" ja existe, confirma alteracao da numeracao para: "
							Else	
								Aviso(STR0018,STR0047+"("+cNumAnt+" / "+cSerie+")",{STR0021}) //"ATENCAO"###"Verifique a numeracao da Nota Fiscal! Esta Nota ja existe."###"OK"
								lRet:= .f.
							EndIf
						
							If lRet  // Nao tirar pois e necessario acertar o numero nos itens da NF ( Validacao)
						    	nNF     := Ascan(aCpItens, {|x| Trim(x) == PrefixoCpo(cAliasI)+"_DOC"})
								If nNF > 0
									For nI := 1 to Len(aCItens)
	    					  			aCItensOri[nI][nNF] 	:= cNFiscal 
	    					  			aCItens[nI][nNF] 		:= cNFiscal 
   	 							Next    
								Endif
								nNF						:= Ascan(aCabNotaOri[1],PrefixoCpo(aCfgNf[SAliasHead])+ "_DOC")
								aCabNotaOri[2][nNF] 	:= cNFiscal
								aCabNota[2][nNF] 		:= cNFiscal
    						Else
								cnFiscal:= cNumAnt 
							EndIf  
						EndIf	
					EndIf
				EndIf	
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica a natureza                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet .And. MaFisRet(,"NF_BASEDUP") > 0 .And. Empty(MaFisRet(,"NF_NATUREZA")) .And. cTipDoc <> "D"
				If GetNewPar("MV_NFENAT",.F.)
					Aviso(STR0018,STR0040,{STR0021}) //"Preencha o codigo da natureza!"###"OK"
					lRet := .F.
				EndIf
			EndIf     
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica preenchimento do grupo de depositos se for remito de transferencia e o retorno for automatico.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aCfgNf[SlRemito] .And. aCfgNf[SnTipo] == 54 .And. Type("M->F2_TIPORET")=='C' .And. M->F2_TIPORET == '1' .And. Empty(M->F2_GRPDEP)
				Aviso(STR0018,STR0173,{STR0021}) //"ATENCAO"###"O Grupo de Almoxarifados deve ser Informado"###"OK"
			Endif	                          

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica preenchimento da condicao de pagamento quando nao for uma devolucao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet .and. !l103Class .And. !Empty(aCfgNF[ScOpFin]).And. MaFisRet(,"NF_BASEDUP") > 0 .And. Empty(cCondicao) .And. cTipo<>"D"  
				Aviso(STR0018,STR0041,{STR0021}) //"Preencha a condicao de pagamento!"###"OK"
				lRet := .F.
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verificando numeracao da Nota Fiscal em todos os itens³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        	nSerie	:= Ascan(aCpItens, {|x| Trim(x) == PrefixoCpo(cAliasI)+"_SERIE"})
        	nNF		:= Ascan(aCpItens, {|x| Trim(x) == PrefixoCpo(cAliasI)+"_DOC"})
			For nI := 1 to Len(aCitens)
    			If !aCitens[nI][Len(aCitens[nI])] .And. aCitens[nI][nNF] != cNFiscal .Or. aCitens[nI][nSerie] != cSerie
					Aviso(STR0018,STR0042+"("+cnFiscal+"-"+cSerie+"/"+aCitens[nI][nNF]+"-"+aCitens[nI][nSerie]+")",{STR0021})					    			 //"ATENCAO"###"Inconsistencias com a numeracao da Nota Fiscal em relacao a seus itens"###"OK"
					lRet := .F.
					Loop
    			EndIf
			Next nI
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controla se o valro total das duplica-³'
			//³tas bate com o total.                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet .and. !l103Class .And. !Empty(aCfgNf[ScOpFin]) .And. Len(aDupl) > 0 
				For nI := 1 To Len(aDupl)
					nTotDup += DesTrans(Extrae(aDupl[nI],5))
				Next nX
				If lRet .And. Abs(xMoeda(MaFisRet(,"NF_BASEDUP"),nMoedaNF,nMoedaCor,dDataBase,,nTaxa) - nTotDup) > SuperGetMV("MV_LIMPAG")
					Aviso(STR0018,STR0057,{STR0021})				 //"ATENCAO"### "Inconsistencias nos valores financeiros"###"OK"
					lRet	:= .F.
				EndIf
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o valor informado para o  ³
			//³SUSS nao eh maior que o valor da      ³ 
			//³factura                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			                                                            
			If lRet .And. cPaisLoc == "ARG" .And. SubStr(cAgente,6,1) == "S" .And.;
		       SF1->(FieldPos("F1_VALSUSS")) > 0 .And. aCfgNF[SnTipo] == 10
	
				If M->F1_VALSUSS > 	Abs(xMoeda(MaFisRet(,"NF_BASEDUP"),nMoedaNF,nMoedaCor,dDataBase,,nTaxa))
					Aviso(STR0018,STR0190,{STR0021}) //"ATENCAO"###"El valor informado para el S.U.S.S. es mayor que el total de la factura"###"OK"
					lRet := .F.
				EndIf
			EndIf
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso o fornecedor seja de alguma      ³
			//³cidade ou provincia que esteja no     ³ 
			//³parametro MV_RETIIBB valida para que  ³ 
			//|o mesmo seja obrigado a informar o    |
			//|campo F1_PROVENT ou F2_PROVENT        |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			                                                            
			If lRet .And. cPaisLoc == "ARG" .And. SF2->(FieldPos("F2_PROVENT")) > 0 .And.;
			   SF1->(FieldPos("F1_PROVENT")) > 0 .And. aCfgNF[SnTipo] <= 10 .And. aCfgNF[SnTipo] >= 6

				SA2->(DBSetOrder(1))	
				SA2->(MSSeek(xFilial("SA2")+cCliFor+cLoja))
				
				If cAliasC == "SF1"
					If Empty(M->F1_PROVENT) .And. (SA2->A2_EST$GetMV("MV_RETIIBB",,"CF|BA"))
						Aviso(STR0018,STR0199,{STR0021}) //"ATENCAO"###"Es necesario que informe la ciudad o provincia de entrega del producto o prestacion del servicio"###"OK"
						lRet := .F.
					EndIf
				Else
					If Empty(M->F2_PROVENT) .And. (SA2->A2_EST$GetMV("MV_RETIIBB",,"CF|BA"))
						Aviso(STR0018,STR0199,{STR0021}) //"ATENCAO"###"Es necesario que informe la ciudad o provincia de entrega del producto o prestacion del servicio"###"OK"
						lRet := .F.
					EndIf
				EndIf
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Consistencias para Formulario Proprio³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet .And. lFormP .and. !l103Class
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica a numeracao e serie da Nota de acordo com o tipo de cliente quando for Argentina³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cAliasCF == "SA1" 
					SA1->(DBSetOrder(1))	
					If !SA1->(MSSeek(xFilial("SA1")+cCliFor+cLoja))
		 				Aviso(STR0018,STR0045+"("+cCliFor+"/"+cLoja+")",{STR0021})				 //"ATENCAO"###"Cliente nao cadastrado"###"OK"
		 				lRet := .F.
					EndIf
				EndIf
  
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica numero de itens³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If	lRet .And. (cModulo=="FIS")
					If Len(aCitens) > a460NumIt(cSerie)		
						Aviso(STR0018,STR0046+"("+AllTrim(Str(Len(aCitens)))+")",{STR0021}) //"ATENCAO"###"Quantidade de itens invalida!"###"OK"
						lRet := .F.
					EndIf
				EndIf
			EndIf

		EndIf //lRet (3)			     
	EndIf //lRet (2)
EndIf //lRet (1)
                                  
 
If lRet .And. Type("cCxCaixa")!="U" .And. Type("nCxValor")!="U" .And.;
			  !Empty(cCxCaixa) .And. !Empty(nCxValor)
			  
	lRet := NFVldCxa(3,cCxBenef,nCxValor,cCxCaixa,cCxAdian,cCxHistor)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validacao para data de emissao                         ³
//³Se a data de emissao for maior q 3 meses somente podera³
//³incluir a nota com TES q nao calcule impostos          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "CHI" .and. AllTrim(FunName()) == "MATA101N" .and. lRet
	If M->F1_EMISSAO < dDataBase
		For nAt:=1 To Len(oLstImp:aArray)
			nImpLst += oLstImp:aArray[oLstImp:nAt][4]
		Next

		If Val(SubStr(Dtos(dDataBase),5,2)) - 2 == 0
			cMesLim := "12"
			cAnoLim := AllTrim(Str(Val(SubStr(Dtos(dDataBase),1,4)) - 1))
		ElseIf 	Val(SubStr(Dtos(dDataBase),5,2)) - 2 < 0
			cMesLim := AllTrim(StrZero(12 - ((Val(SubStr(Dtos(dDataBase),5,2)) - 2)* -1),2))
			cAnoLim := AllTrim(Str(Val(SubStr(Dtos(dDataBase),1,4)) - 1))
		Else	
			cMesLim := AllTrim(StrZero(Val(SubStr(Dtos(dDataBase),5,2)) - 2,2))
			cAnoLim := SubStr(Dtos(dDataBase),1,4)
		EndIf	
		
		If	Dtos(M->F1_EMISSAO) < cAnoLim+cMesLim+"01" .And. nImpLst > 0
			Aviso(STR0018,STR0194 + STR0195,{STR0021})                                            
			lRet :=.F.
		EndIf	
	EndIf
EndIf

If lRet .And. cPaisLoc == "SAL" .And. !LocxCliSer(cSerie)
   //"Atencao!"###"Os tipos de documento e cliente sao incompativeis."###
   //"A serie iniciada por 0(zero) deve ser usada para o documento do tipo Credito Fiscal, "  		
   //"enquanto a serie iniciada por 1(um) deve ser utilizada para Fatura."  								
   //"A serie da Nota de Remissao se inicia com 2(dois), da Nota de Credito com 3(tres) e da Nota de Debito com 4(quatro)."   
   //"Ok"
   Aviso(STR0209,STR0210+chr(13)+STR0213+STR0214+STR0216,{OemToAnsi(STR0211)})
   lRet  := .F.
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada para incluir consistencias do tudok³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPet := LocxPEt(16)
If lRet .And. !Empty(cPEt)
	lRet:=ExecTemplate(cPEt,.F.,.F.)		
Endif	
cPe	:=	LocxPE(16)
If lRet .And. !Empty(cPE)
	lRet:=ExecBlock(cPE,.F.,.F.)		
Endif	
	 
RestArea(aArea)
RestArea(aAreaC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tirar o foco do campo selecionaod para que nao se valide  ³
//³novamente quando se MATA o objeto DIALOG principal (Bruno)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. Type("oBSomaItens")=="O"
	oBSomaItens:SetFocus()
Endif	

Return lRet
                                   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ExecTotal      ³ Autor ³ Leandro C. G.      ³ Data ³06/12/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua o calculo para campos de um arquivo de cabecalho a     ³±± 
±±³			 ³partir dos dados de seus itens							           	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ EXECTOTAL												                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                     
/*Parametros
cTotaliz	- formula utilizada para conteudo totalizador Ex.: M->D1_TOTAL
aCpos		- nome dos campos referentes aos itens (aHeader[2])
aItens		- Dados dos itens de onde deve ser executada a formula. A formula e executada para cada item
  			somando-se o novo conteudo com o conteudo anterior
*/

Function ExecTotal(cTotaliz,aCpos,aItens)

Local 	nResult := 0
Default aItens 	:= {}      

If Empty(aCpos) .Or. Empty(aItens)
	Return(nResult)
EndIf

nI := 0
For nI := 1 to Len(aItens)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a linha nao esta deletada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ValType(aItens[nI][Len(aItens[nI])]) == "L" .And. aItens[nI][Len(aItens[nI])]
		Loop
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atribui valor dos campos em variaveis de memoria³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ           
	Aeval(aCpos, { |x,y| IIf(x!=NIL,&("M->"+x):=If(ValType(aItens[nI][y])!="A",aItens[nI][y],NIL),) })
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa totalizador³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nResult	+= &cTotaliz
Next nI

Return(nResult)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ExecFormula    ³ Autor ³ Leandro C. G.      ³ Data ³07/12/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua o uma formula a partir de dados de um array ou nao 	 ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO 												    				 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                     
/*Parametros
cFormula	- formula utilizada para conteudo 
aCpos		- nome dos campos serao carregados em memoria antes de executar a formula
aItens		- conteudo dos campos
lMem		- Flag que indica se os campos devem ser carregados em memoria ou nao
*/

Function ExecFormula(cFormula,aCpos,aDados)

Local xResult
     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se deve carregar campos em memoria³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aCpos) .And. !Empty(aDados)
	Asize(aDados, Len(aCpos))
	Aeval(aCpos, { |x,y| If(x!=NIL,&("M->"+x):=If(ValType(aDados[y])!="A",aDados[y],NIL),) })
EndIf

xResult := &cFormula        

Return(xResult)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NfLinOk        ³ Autor ³ Leandro C. G.      ³ Data ³17/12/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua validacoes referentes a itens de uma Nota Fiscal    	³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CONSISTENF / GENERICO									    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                     
/*Parametros
cAliasI		- 	Alias de Itens de Nota Fiscal
aCposOri	- campos dos itens (posicoes [2] do aHeader) 
cAliasCF	- Indica se e cliente ou fornecedor (SA1-Cliente ; SA2-Fornecedor)     
aItensOri	- conteudo dos itens da nota fiscal (aCols) * o conteudo de cada campo pode ser uma formula
cTipDoc 	- Tipo de documento da Nota Fiscal
			  N - Normal ; C - Complemento ; D - Devolucao ; B - Beneficiamento
nLinha		- Indica a linha do aDadosIOri que deve ser validada                          ]
lFormP		- indica se e formulario proprio ou nao

Obs.: no caso de haver apenas um linha a ser consistida em aDadosIOri, a mesma dever ser um array, nao esquecer de que o parametro aDadosIOri deve ter sempre duas dimensoes
*/

Function NfLinOk(cAliasI,aCposIOri,cAliasCF,aDadosIOri,cTipDoc,nLinha,lFormP)

Local nI,nX,nZ		 															//Flag's para Loop's
Local lQtdeZero	:= .F. // Permite qtde maior que Zero, F4_QTDZERO = SIM
Local cCampo   	:= ""															//Nome de campos
Local cPrefixI 	:= IIf(!Empty(cAliasI),cAliasI+"->"+PrefixoCpo(cAliasI),"")	//Prefixo do alias de itens
Local cPrefDev 	:= ""			 												//Prefixo do alias da Nota Original de uma devolucao
Local aAux		:= {}															//Array auxiliar
Local aDadosI	:= aClone(aDadosIOri)
Local aCposI	:= aClone(aCposIOri)
Local lForm		:= .F.															//Indica se algum conteudo refersntes aos campos do parametro aCposI e uma formula 	
Local lRet		:= .T.															//Indica consistencia da funcao
Local aAuxI	    := IIf(!Empty(aDadosI),aClone(aDadosI),{})					//Array auxiliar com o conteudo dos dados
Local nSalvaN   := IIf(Type("n")!="U",n,0)									//Salva linha atual de um possivel aCols que esteja sendo utilizado
Local nQuantAux := 0															//Somatoria das quantidades de uma nota de origem de uma devolucao
Local nValaVista,nValDigita
Local nOrdSB8
Local	lUsaVenc:= (SuperGetMv('MV_LOTVENC')=='S')
Local cAliasVld	:= ""
Local lVldLocal := .F.
Local nTotLin   := 0
      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posicoes dos campos do array de dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nPosCod:=nPosSerRem:=nPosUm:=nPosSegUm:=nPosItemPc:=nPosQuant:=nPosVunit:=nPosTotal:=nPosTes				:= 0
Local nPosCFo:=nPosLocal:=nPoslote:=nPosLoteCtl:=nposIdentB6:=nPosOp:=nPosNfOri:=nPosSerOri			:= 0
Local nPosItemOri:=nPosCodvei:=nPosViagem:=nPosCliFor:=nPosLoja:=nPosDtVld:=nPosLocaliz:=nPosSerie	:= 0
Local nPosPedido:=nPosItemPv:=nPosRemito:=nPosItemRem:=nPosEmissao:=nPosNumSer							:= 0//alexandre

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizadas em outras funcoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cA100For
If Type("n")=="U"
	Private n := 0				//numero de cada linha de dados
EndIf
Private cTipo
Private cLoja
//utilizada na funcao a465Qtde
If Type("lCliente") == "U"
	Private lCliente := IIf(!Empty(cAliasCF).And.cAliasCF=="SA1",.T.,.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valores padrao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Default nLinha  := 0    									
cPrefdev		:= IIf(cAliasI=="SD1","SD2->D2","SD1->D1")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificando a posicao dos campos que serao utilizados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nX := 0
For nX := 1 To Len(aCposI)
	cCampo := AllTrim(aCposI[nx])
	Do Case
	Case cCampo == IIf(cAliasI=="SD1","D1_FORNECE","D2_CLIENTE")
		nPosCliFor  := nx
	Case cCampo == PrefixoCpo(cAliasI)+"_LOJA"
		nPosLoja    := nx
	Case cCampo == PrefixoCpo(cAliasI)+'_COD'
		nPosCod		:= nx
	Case cCampo == PrefixoCpo(cAliasI)+'_UM'
		nPosUm		:= nx
	Case cCampo == PrefixoCpo(cAliasI)+'_SEGUM'
		nPosSegUM	:= nx
	Case cCampo == PrefixoCpo(cAliasI)+'_PEDIDO'
		nPosPedido	:= nx
	Case cCampo == PrefixoCpo(cAliasI)+'_ITEMPC'
		nPosItemPC	:= nx
	Case cCampo == PrefixoCpo(cAliasI)+'_QUANT'
		nPosQuant	:= nx
	Case cCampo == PrefixoCpo(cAliasI)+IIf(cAliasI=="SD1","_VUNIT","_PRCVEN")
		nPosVunit	:= nx
	Case cCampo == PrefixoCpo(cAliasI)+'_TOTAL'
		nPosTotal 	:= nx
	Case cCampo == PrefixoCpo(cAliasI)+'_TES'
		nPosTes		:= nx
	Case cCampo == PrefixoCpo(cAliasI)+'_CF'
		nPosCFO		:= nx
	Case cCampo == PrefixoCpo(cAliasI)+'_LOCAL'
		nPosLocal	:= nx
	Case cCampo == PrefixoCpo(cAliasI)+'_NUMLOTE'
		nPosLote	:= nx
	Case cCampo == PrefixoCpo(cAliasI)+'_LOTECTL'
		nPosLoteCtl	:= nx
	Case cCampo == PrefixoCpo(cAliasI)+'_IDENTB6'
		nPosIdentB6	:= nx
	Case cCampo == PrefixoCpo(cAliasI)+'_OP'
		nPosOP		:= nx
	Case cCampo == PrefixoCpo(cAliasI)+'_NFORI'
		nPosNFOri	:= nx
	Case cCampo == PrefixoCpo(cAliasI)+'_SERIORI'
		nPosSerOri	:= nx
	Case cCampo == PrefixoCpo(cAliasI)+'_ITEMORI'
		nPosItmOri	:= nx
	Case cCampo == PrefixoCpo(cAliasI)+'_CODVEI'
		nPosCodVei	:= nx
	Case cCampo == PrefixoCpo(cAliasI)+'_VIAGEM'
		nPosViagem	:= nx				
	Case cCampo == PrefixoCpo(cAliasI)+"_DTVALID"
		nPosDtVld	:=	nX
	Case cCampo == PrefixoCpo(cAliasI)+"_LOCALIZ"
		nPosLocaliz := nX
	Case cCampo == PrefixoCpo(cAliasI)+"_NUMSERI"
		nPosNumSer  := nX
	Case cCampo == PrefixoCpo(cAliasI)+"_SERIE"
		nPosSerie   := nX
	Case cCampo == PrefixoCpo(cAliasI)+"_SERIREM"
		nPosSerRem   := nX
	Case cCampo == PrefixoCpo(cAliasI)+"_ITEMPV"
		nPosItemPv  := nX
	Case cCampo == PrefixoCpo(cAliasI)+"_REMITO"
		nPosRemito  := nX
	Case cCampo == PrefixoCpo(cAliasI)+"_TPDCENV"
		nPosTPDCENV := nX
	Case cCampo == PrefixoCpo(cAliasI)+"_ITEMREM"
		nPosItemRem := nX
	Case cCampo == PrefixoCpo(cAliasI)+"_EMISSAO"
		nPosEmissao := nX
	EndCase
Next nx

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Varrendo todos os itens³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nI := 0
For nI := IIf(nLinha>0,nLinha,1) to IIf(nLinha>0,nLinha,Len(aDadosI))
                             
	nQuantAux := 0 //Alexandre Silva
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a linha nao esta deletada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aDadosI[nI][Len(aDadosI[nI])]
		Loop
	EndIf
        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta variaveis utilizadas por outras funcoes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	n 			:= nI    
	cA100For := IIf(nPosCliFor>0.And.cAliasI=="SD1",aDadosI[IIf(!Empty(nLinha),nLinha,1)][nPosCliFor],"") //codigo do fornecedor (usada em rotinas de validacao)
	cLoja		:= IIf(nPosLoja>0,aDadosI[IIf(!Empty(nLinha),nLinha,1)][nPosLoja],"")
	cTipo    := cTipDoc
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica campos de preenchimento obrigatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !l103Class
		If lRet .And. !CposVazio(,cAliasI,cTipDoc,,aCposI,aDadosI[nI])
			lRet := .F.
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetuando as validacoes genericas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Permite gravar a nota com quantidade zero quando for nota de complemento ou devolução³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. !MaTesSel(aDadosI[nI][nPosTes]) .And. nPosQuant > 0	.And. aDadosI[nI][nPosQuant] <= 0
			Aviso(STR0018,STR0048,{STR0021}) //"ATENCAO"###"Quantidade invalida!"###"OK"
			lRet := .F.
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica Preenchimento de Remito e Item de Remito³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. 	( (nPosRemito>0.And.!Empty(aDadosI[nI][nPosRemito])) .And. (nPosItemRem==0.Or.Empty(aDadosI[nI][nPosItemRem])) ) .Or.;
				( (nPosItemRem>0.And.!Empty(aDadosI[nI][nPosItemRem])) .And. (nPosRemito==0.Or.Empty(aDadosI[nI][nPosRemito])) ) 
			Aviso(STR0018,STR0049,{STR0021}) //"ATENCAO"###"Preencha corretamente os campos de Remito e Item de Remito."###"OK"
			lRet := .F.
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Nota Fiscal de Origem³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. cTipDoc $'PI' .And. (nPosNfOri==0 .Or. Empty(aDadosI[nI][nPosNFOri]))
			Aviso(STR0018,STR0050,{STR0021}) //"ATENCAO"###"Preencha os dados da Nota Original"###"OK"
	   		lRet := .F.
	  	EndIf
	  	// Obriga preenchimento de D2_LOCALIZ qdo fatura nao vier de um pedido
	  	// e o produto tem controle de localizacao pela MV_LOCALIZ = "S" (sempre que 
	  	// a quantidade nao for zero)
	  	If ( lRet ) .And. ( SuperGetMV("MV_LOCALIZ")=="S" ) .And.;
	  		 &("Val('"+aDadosI[nI][nPosTes]+"') > 500").And.;
			(nPosQuant > 0	.And. aDadosI[nI][nPosQuant] > 0) // Alteracao conforme BOPS 66.670
			cAliasVld := Alias()
			DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek( xFilial("SB1")+aDadosI[nI][nPosCod] )
			If ( SB1->B1_LOCALIZ == "S" )
				If ( nPosPedido = 0 ) 
					If ( Empty(aDadosI[nI][nPosLocaliz]) )
		   			lVldLocal := .T.
		   		Endif
		   	Else
		   		If ( Empty(aDadosI[nI][nPosPedido]) ) .And. ( Empty(aDadosI[nI][nPosLocaliz]) )
		   			lVldLocal := .T.
		   		Endif
		   	Endif
		   	If lVldLocal
			   	Aviso(STR0018,STR0198,{STR0021}) //"ATENCAO"###"Infome o endereco fisico no estoque para produtos que usam controle de localizacao"###"OK"
				  	lRet := .F.
			   Endif
			Endif
			DbSelectArea(cAliasVld)
	  	Endif
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o TES selecionado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. &("Val('"+aDadosI[nI][nPosTes]+"') "+IIf(cAliasI=="SD1",">","<=")+" 500" )
		Aviso(STR0018,STR0051+"("+aDadosI[nI][nPosTes]+")",{STR0021})			 //"ATENCAO"###"TES invalida para este Documento!"###"OK"
		lRet := .F.
	EndIf
	If lRet .And. !SF4->(MsSeek(xFilial("SF4")+aDadosI[nI][nPostes]))
		Aviso(STR0018,STR0052+"("+aDadosI[nI][nPosTes]+")",{STR0021}) //"ATENCAO"###"TES invalida"###"OK"
		lRet := .F.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica casas decimais e arredondamento do valor total³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCampo:=PrefixoCpo(cAliasI)+"_TOTAL"
//	If lRet .And. Iif(MaTesSel(aDadosI[nI][nPosTes]).And.aDadosI[nI][nPosQuant]==0,aDadosI[nI][nPosVUnit]<>aDadosI[nI][nPosTotal],	Round(aDadosI[nI][nPosVUnit]*aDadosI[nI][nPosQuant],MsDecimais(nMoedaNF)) <> Round(aDadosI[nI][nPosTotal],MsDecimais(nMoedaNF)))
	If lRet .And. Iif(MaTesSel(aDadosI[nI][nPosTes]).And.aDadosI[nI][nPosQuant]==0,aDadosI[nI][nPosVUnit]<>aDadosI[nI][nPosTotal],(Abs(aDadosI[nI][nPosTotal]-(aDadosI[nI][nPosVUnit]*aDadosI[nI][nPosQuant]))>(	1/(10**(Iif(MsDecimais(nMoedaNF)==0,1,MsDecimais(nMoedaNF))-1)))/2)) .and. !l103Class
		Aviso(STR0018,STR0053,{STR0021})			 //"ATENCAO"###"Inconsistencia nos valores do documento"###"OK"
		
		lRet := .F.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validando lotes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. cTipDoc == 'D' .And. (Rastro(aDadosI[nI][nPosCod],"S")) .And. (nPosLote == 0 .Or. Empty(aDadosI[nI][nPosLote]))
		If (nPosTes>0) .And. (SF4->(MsSeek(xFilial("SF4")+aDadosI[nI][nPostes])))
			If SF4->F4_ESTOQUE=="S"
				Aviso(STR0018,STR0054,{STR0021}) //"ATENCAO"###"Preencha o Sub-Lote"###"OK"
				lRet := .F.
			Endif
		Endif
	EndIf
	If lRet .And. cTipDoc == 'D' .And. (Rastro(aDadosI[nI][nPosCod],"L")) .And. (nPosLoteCtl == 0 .Or. Empty(aDadosI[nI][nPosLoteCtl]))
		If (nPosTes>0) .And. (SF4->(MsSeek(xFilial("SF4")+aDadosI[nI][nPostes])))
			If SF4->F4_ESTOQUE=="S"
				Aviso(STR0018,STR0055,{STR0021}) //"ATENCAO"###"Preencha o Lote"###"OK"
				lRet := .F.
			Endif
		Endif
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Campos de acordo com o TES³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. SF4->F4_PODER3 == "D" .And. (nPosIdentB6 == 0 .Or. Empty(aDadosI[nI][nPosIdentB6]))
		Aviso(STR0018,STR0056,{STR0021}) //"ATENCAO"###"Falha de preenchimento no campo 'XX_IDENTB6'"###"OK"
		lRet := .F.
	Endif
	cCampo:=PrefixoCpo(cAliasI)+"_TOTAL"
/*	If lRet .And. !MaTesSel(aDadosI[nI][nPosTes]) .And. ;
		(Abs(aDadosI[nI][nPosTotal]-(aDadosI[nI][nPosVUnit]*aDadosI[nI][nPosQuant]))>(	1/(10**(	MsDecimais(nMoedaNF)-1)))/2)*/
	If lRet .And. !MaTesSel(aDadosI[nI][nPosTes]) .And. ;
		(Abs(aDadosI[nI][nPosTotal]-(aDadosI[nI][nPosVUnit]*aDadosI[nI][nPosQuant]))>(	1/(10**(Iif(MsDecimais(nMoedaNF)==0,1,MsDecimais(nMoedaNF))-1)))/2) .and. !l103Class
		Aviso(STR0018,STR0053,{STR0021}) //"ATENCAO"###"Inconsistencias nos valores do documento"###"OK"
		lRet := .F.
	EndIf

    ///////////////////////////////////////
    // Valida Qtde = 0 qdo F4_QTDZERO = Sim
    If ( lRet ) .And. ( SF4->F4_QTDZERO == "1" ) // Alteracao conforme BOPS 66.652
    	lQtdeZero := .T.
    Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nao poder haver F2_TIPOREM == "1" e F4_PODER3 <> "R"                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. aCfgNF[SlRemito] .And. aCfgNF[ScTipoDoc]=="N" .And. aCfgNF[SAliasHead]=="SF2" .And. M->F2_TIPOREM==_RMCONS  .And. SF4->F4_PODER3 <> "R" 
		Aviso(STR0018,STR0051+" ("+aDadosI[nI][nPosTes]+")"+CRLF+;
				STR0129,{STR0021})			 //"ATENCAO"###"TES invalida para este Documento!"###"Remesas de consignacao deven usar TES de 'Remesa a terceiros'"###"OK"
		lRet := .F.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacoes para SF1/SD1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If lRet .And. cAliasI == "SD1"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Para retorno simbólico eh obrigatorio informar um TES com devolucao de poder de 3ros.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. cTipDoc == 'B' .And. aCfgNF[SnTipo] == 63 .And. (nPosIdentB6 == 0 .Or. Empty(aDadosI[nI][nPosIdentB6]) )
			Aviso(STR0018,STR0050,{STR0021}) //"ATENCAO"###"Preencha os dados da Nota Original"###"OK"
	   		lRet := .F.
	  	EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o pruduto esta bloqueado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. BlqInvent(aDadosI[nI][nPosCod],aDadosI[nI][nPosLocal])
			Aviso(STR0018,STR0058+" ("+aDadosI[nI][nPosCod]+STR0059+aDadosI[nI][nPosLocal]+")",{STR0021})			 //"ATENCAO"###"Produto inventariado"###" Almox: "###"OK"
			lRet := .F.
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica Preenchimento de Pedido e Item de Compra³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. 	( (nPosPedido>0.And.!Empty(aDadosI[nI][nPosPedido])) .And. (nPosItemPc==0.Or.Empty(aDadosI[nI][nPosItemPC])) ) .Or.;
				( (nPosItemPc>0.And.!Empty(aDadosI[nI][nPosItemPC])) .And. (nPosPedido==0.Or.Empty(aDadosI[nI][nPosPedido])) ) 
			Aviso(STR0018,STR0060,{STR0021})			 //"ATENCAO"###"Confira os dados referentes ao Pedido de Compra e seu respectivo item"###"OK"
			lRet := .F.
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valida OP selecionada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. nPosOp >0 .And. (( !Empty(aDadosI[nI][nPosOp]).And.!ExistCpo("SC2",aDadosI[nI][nPosOp]) );
				.Or. ( !Empty(aDadosI[nI][nPosOP]) .And. !Empty(SC2->C2_DATRF) ))
			Aviso(STR0018,STR0061+" ("+AllTrim(Str(aDadosI[nI][nPosOP]))+")",{STR0021})			 //"ATENCAO"###"OP invalida"###"OK"
			lRet := .F.
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Campos e funcionalidades de acordo com TES³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. SF4->F4_ESTOQUE == 'S' .And. !A103Alert(aDadosI[nI][nPosCod],aDadosI[nI][nPosLocal],( Type('l103Auto') <> 'U' .And. l103Auto ))
			lRet := .F.
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a quantidade clasificada eh valida ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. aCfgNF[ScTipoDoc] == "N" .And. nPosRemito*nPosItemRem*nPosSerRem > 0 .And. !Empty(aDadosI[n][nPosRemito]) .And.;
			Posicione('SD1',1,xFilial("SD1")+aDadosI[n][nPosRemito]+aDadosI[n][nPosSerRem]+M->F1_FORNECE+M->F1_LOJA+aDadosI[n][nPosCod]+aDadosI[n][nPosItemRem],"D1_QTDACLA") < aDadosI[n][nPosQuant]
			Aviso(STR0018,STR0012+" ("+aDadosI[n][nPosSerRem]+"/"+aDadosI[n][nPosRemito]+")"+CRLF+STR0143+;
			STR(Posicione('SD1',1,xFilial("SD1")+aDadosI[n][nPosRemito]+aDadosI[n][nPosSerRem]+M->F1_FORNECE+M->F1_LOJA+aDadosI[n][nPosCod]+aDadosI[n][nPosItemRem],"D1_QTDACLA"),15,2);
			,{STR0021})			 //"ATENCAO"###"Quantiade clasificada nao disponivel"###"OK"
			lRet := .F.
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄ¿
		//³Integracao³
		//ÀÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. IntTMS() .And. nPosCodVei >0 .And. nPosViagem >0 .And. !Empty(aDadosI[nI][nPosCodVei]) .And. !Empty(aDadosI[nI][nPosViagem])
			Aviso(STR0018,STR0062,{STR0021})			 			     //"ATENCAO"###"Preencha os dados referentes ao TMS"###"OK"
			lRet := .F.
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica quantidade disponivel no SB6³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. SF4->F4_PODER3 == 'D'
			nZ := 0
			For nZ := 1 to Len(aAuxI)
				If 	aDadosI[nZ][nPosNfOri]  	== aDadosI[nI][nPosNfOri]  	.And. ;
					aDadosI[nZ][nPosSerOri] 	== aDadosI[nI][nPosSerOri] 	.And. ;
					aDadosI[nZ][nPosIdentB6] 	== aDadosI[nI][nPosIdentB6]  	.And. ;
					!aDadosI[nI][Len(aDadosI[nI])]
					nQuantAux += aDadosI[nZ][nPosQuant]
				EndIf
			Next
			dbSelectArea("SB6")
			dbSetOrder(3)
			If lRet .And. MSSeek(xFilial()+aDadosI[nI][nPosIdentB6]+aDadosI[nI][nPosCod]+"R", .F.)
				If nQuantAux > SB6->B6_SALDO
					Aviso(STR0018,STR0063+" ("+AllTrim(Str(nQuantAux))+"/"+AllTrim(Str(SB6->B6_SALDO))+")",{STR0021})			 //"ATENCAO"###"Quantidade superior ao saldo a ser devolvido"###"OK"
					lRet := .F.
				EndIf
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se todos os campos foram encontrados ele verifica a cotacao          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. 	nPosPedido > 0 .And. nPosItemPc > 0 .And.!Empty(aDadosI[nI][nPosPedido]) .And.;
				!Empty(aDadosI[nI][nposItemPc]) .And. !(cModulo=="FIS")
			DBSelectArea("SC7")
			DBSetOrder(1)
			If MSSeek(xFilial()+aDadosI[nI][nPosPedido]+aDadosI[nI][nPosItemPc], .F.)
				If lRet .And. aDadosI[nI][nPosCod] != C7_PRODUTO
					Aviso(STR0018,STR0064,{STR0021})			 //"ATENCAO"###"Produto invalido de acordo com o Pedido de Compras"###"OK"
					lRet := .F.
				ElseIf lRet .And. aDadosI[nI][nPosVunit] > 0 .And. C7_ITEMSC == "CT"
					DBSelectArea("SC8")
					DBSetOrder(3)
					MSSeek(xFilial()+SC7->C7_NUMSC+SC7->C7_PRODUTO+aDadosI[nI][nPosCliFor]+aDadosI[nI][nPosLoja], .F.)
					DBSetOrder(1)
					If Found() .And. C8_AVISTA > 0
						DBSelectArea("SM2")
						Set SoftSeek On
						MSSeek(SC8->C8_DTVISTA)
						If !Found()
							DBSkip(-1)
						EndIf
						nValaVista := SC8->C8_AVISTA/IIF( SM2->M2_MOEDA2>0,SM2->M2_MOEDA2,1)
						MSSeek(aDadosI[nI][nPosEmissao], .F.)
						If !Found()
							DBSkip(-1)
						EndIf
						nValDigita := aDadosI[nI][nPosVunit]/IIf(SM2->M2_MOEDA2>0,SM2->M2_MOEDA2,1)
						Set SoftSeek Off
						If nValaVista != nValDigita
							Aviso(STR0018,STR0065+" ("+AllTrim(Str(nValDigita))+"/"+AllTrim(Str(nValaVista)),{STR0021}) //"ATENCAO"###"Incosistencias no valor unitario digitado de acordo com a cotacao"###"OK"
							lRet := .F.
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacoes para SF2/SD2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If lRet .And. cAliasI == "SD2"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica Preenchimento de Pedido e Item de Venda³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. 	( (nPosPedido>0.And.!Empty(aDadosI[nI][nPosPedido])) .And. (nPosItemPv==0.Or.Empty(aDadosI[nI][nPosItemPv])) ) .Or.;
				( (nPosItemPv>0.And.!Empty(aDadosI[nI][nPosItemPv])) .And. (nPosPedido==0.Or.Empty(aDadosI[nI][nPosPedido])) ) 
			Aviso(STR0018,STR0066,{STR0021})			 //"ATENCAO"###"Confira o preenchimento do Pedido de Venda e seu respectivo item"###"OK"
			lRet := .F.
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Efetuar a avaliacao do Saldo en Estoque  quando nao existe pedido³
		//³ de vendas (no caso de existir, a quantidade ja esta reservada.   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. SF4->F4_ESTOQUE == "S" .And. (aCfgNF[SlRemito] .Or. Empty(aDadosI[nI][nPosRemito]) .Or. aDadosI[nI][nPosTPDCENV]=="1" .Or.aDadosI[nI][nPosTPDCENV]==_RMCONS )
			If !SaldoOk(aDadosI[nI][nPosCod],aDadosI[nI][nPosLocal],aDadosI[nI][nPosQuant],IIf(nPosLoteCtl>0,aDadosI[nI][nPosLoteCtl],""),IIf(nPosLote>0,aDadosI[nI][nPosLote],""),IIf(nPosLocaliz>0,aDadosI[nI][nPosLocaliz],""),IIf(nPosNumSer>0,aDadosI[nI][nPosNumSer],""),IIf(nPosPedido>0,!Empty(aDadosI[nI][nPosPedido]),.F.) ,aDadosI[nI][nPosQuant] ) 
				Aviso(STR0018,STR0070,{STR0021})			 //"ATENCAO"###"Nao e permitido tornar o saldo em estoque negativo"###"OK"
				lRet	:=	.F.
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica quantidade disponivel no SB6³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. SF4->F4_PODER3 == 'D'
			nZ := 0
			For nZ := 1 to Len(aAuxI)
				If 	aDadosI[nZ][nPosNfOri]  	== aDadosI[nI][nPosNfOri]  	.And. ;
					aDadosI[nZ][nPosSerOri] 	== aDadosI[nI][nPosSerOri] 	.And. ;
					aDadosI[nZ][nPosIdentB6] 	== aDadosI[nI][nPosIdentB6]  	.And. ;
					!aDadosI[nI][Len(aDadosI[nI])]
					nQuantAux += aDadosI[nZ][nPosQuant]
				EndIf
			Next
			DBSelectArea("SB6")
			DBSetOrder(3)
			If lRet .And. MSSeek(xFilial()+aDadosI[nI][nPosIdentB6]+aDadosI[nI][nPosCod]+"R", .F.)
				If nQuantAux > SB6->B6_SALDO
					Aviso(STR0018,STR0071+" ("+AllTrim(Str(nQuantAux))+"/"+AllTrim(Str(SB6->B6_SALDO))+")",{STR0021}) //"ATENCAO"###"Quantidade superior ao saldo disponivel para Devolucao"###"OK"
					lRet := .F.
				EndIf
			EndIf
		EndIf
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetuando as validacoes genericas ... continuacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacoes para devolucoes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. cTipDoc == "D" .And. nPosNfOri > 0 .And. nPosSerOri > 0 .And. nPosItmOri > 0 .And. !Empty(aDadosI[nI][nPosNFOri])
		//lRet := Ma410VldQEK( aDadosI[nI][nPosCliFor],aDadosI[nI][nPosLoja],aDadosI[nI][nPosNFOri],aDadosI[nI][nPosSerOri],aDadosI[nI][nPosItmOri],aDadosI[nI][nPosCod]) 
 		//If lRet  //Lucas, tirado temporariamente
			DBSelectArea(If(cAliasI=="SD1","SD2","SD1"))
			DBSetOrder(If(cAliasI=="SD1",3,1))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona Nota de Origem³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If MsSeek(xFilial()+aDadosI[nI][nPosNFOri]+aDadosI[nI][nPosSerOri]+aDadosI[nI][nPosCliFor]+aDadosI[nI][nPosLoja]+aDadosI[nI][nPosCod]+aDadosI[nI][nPosItmOri])
				///////////////////////////////////////////////////////////////////////////
				// Caso o TES permita valor ZERO pelo campo F4_QTDZERO, pula esta validacao
				If .F.
				If ( !lQtdeZero ) // Alteracao conforme BOPS 66.652
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se devolucao possui desconto especial³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If DevZFranca(&(cPrefDev+"_COD"))
						If NoRound(aDadosI[nI][nPosVUnit],TamSX3(IIf(cAliasI=="SD1","D2_PRCVEN","D1_VUNIT"))[2]) <> NoRound((&(cPrefDev+"_TOTAL")+&(cPrefDev+"_DESCZFR"))/&(cPrefDev+"_QUANT"),TamSX3(IIf(cAliasI=="SD1","D2_PRCVEN","D1_VUNIT"))[2])
							Aviso(STR0018,STR0073,{STR0021})			 //"ATENCAO"###"Inconsistencias nos valores em relacao a Nota Original"###"OK"
							lRet := .F.
						EndIf
					Else
						If NoRound(aDadosI[nI][nPosVUnit],TamSX3(IIf(cAliasI=="SD1","D2_PRCVEN","D1_VUNIT"))[2]) <> NoRound(&(IIf(cAliasI=="SD1","SD2->D2_PRCVEN","SD1->D1_VUNIT"))+(&(IIf(cAliasI=="SD1","SD2->D2_DESCON","SD1->D1_DESC"))/&(cPrefDev+"_QUANT")),TamSX3(IIf(cAliasI=="SD1","D2_PRCVEN","D1_VUNIT"))[2])
							Aviso(STR0018,STR0073,{STR0021})			 //"ATENCAO"###"Inconsistencias nos valores em relacao a Nota Original"###"OK"
							lRet := .F.
							EndIf
						EndIf
					Endif
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Soma quantidade total³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nZ := 0
				For nZ := 1 to Len(aAuxI)
					If 	aAuxI[nZ][nPosCod]     		== &(cPrefDev+"_COD")		.And. ;
							aAuxI[nZ][nPosNfOri]			== &(cPrefDev+"_DOC")		.And. ;
							aAuxI[nZ][nPosSerOri] 			== &(cPrefDev+"_SERIE")	.And. ;
							aAuxI[nZ][nPosItmOri] 			== &(cPrefDev+"_ITEM")		.And. ;
							!aAuxI[nI][Len(aAuxI[nI])]
						nQuantAux += aAuxI[nZ][nPosQuant]
					EndIf
				Next
				If lRet .And. nQuantAux > (&(cPrefDev+"_QUANT") - &(cPrefDev+"_QTDEDEV"))
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Avisa caso a soma da quantidade devolvida ultrapassar a quantidade original      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Aviso(STR0018,STR0074+" ("+AllTrim(Str(nQuantAux))+"/"+AllTrim(Str(&(cPrefDev+"_QUANT")-&(cPrefDev+"_QTDEDEV")))+" )",{STR0021}) //"ATENCAO"###"Quantidade invalida para devolucao. Verifique a quantidade disponivel na Nota Original"###"OK"
					lRet := .F.
				EndIf
			EndIf    
		//EndIf
    EndIf
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada para inclusao de consistencias na LINOK³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPet := LocxPEt(17)
If lRet .And. !Empty(cPEt)
	lRet:= ExecTemplate(cPEt,.F.,.F.)		
Endif	
cPe	:=	LocxPE(17)
If lRet .And. !Empty(cPE)
	lRet:= ExecBlock(cPE,.F.,.F.)		
Endif	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaurando valores da entrada da funcao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IIf(nSalvaN>0.And.Type("n")!="U",n:=nSalvaN,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe a necessidade de aumentar o numero maximo de itens|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("oGetDados")=="O"
	If lRet .And. (nLinha == Len(aCols) .And. (nLinha == oGetDados:nMax .Or. nLinha > oGetDados:nMax))
		AEval(aCols,{|x| nTotLin += Iif(!x[Len(aHeader)+1]	,1,0) })
		If nTotLin < LjGetMaxIt(cSerie)
			oGetDados:nMax := (Len(aCols) + 1)
		EndIf
	EndIf
Endif
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CposVazio      ³ Autor ³ Leandro C. G.      ³ Data ³14/12/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica todos os campos obrigatorios para gravacao de uma  	³±± 
±±³			 ³Nota Fiscal													³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LinOk     												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Parametros
cAliasC		-	Alias de cabecalho de Nota Fiscal
cAliasI		- 	Alias de Itens de Nota Fiscal
cTipDoc 	- 	Tipo de documento da Nota Fiscal
			  	N - Normal ; C - Complemento ; D - Devolucao ; B - Beneficiamento
aCabNota 	-	Cabecalho da Nota
		   		[1] - campos do cabecalho
		   		[2] - conteudo dos campos do cabecalho * pode ser uma formula, inclusive qdo for um totalizador
		   		[3] - indica se o campo e totalizador (Default .F.)
aCpItens 	- 	campos dos itens (devem obedecer a sequencia do aHeader) 
aCitens  	- 	conteudo do item da nota fiscal (devem odebecer a sequencia do aCols) * o conteudo de cada campo pode ser uma formula
				deve ser passado um item por vez
lObrigSX3	-	Indica se devem ser verificados os obrigatorios do SX3
lObrigNF		-  Indica se devem ser verificados os obrigatorios proprios da rotina
*/

Function CposVazio(cAliasC,cAliasI,cTipDoc,aCabNota,aCpItens,aCitens,lObrigSX3,lObrigNF)

Local nI,nX								//Flag's para loop's
Local aObrigC	   := {}				//Array com os campos obriagtorios de cabecalho
Local aObrigI	   := {}				//Array com os campos obriagtorios de itens
Local aPos		   := {}				//Posicoes de campos em um array
Local lRet		   := .T.				//Indica consistencia da Funcao
Local nPos		   := 0          
Local aPars	   	   := {}				//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())
DEFAULT lObrigSX3	:=	.T.
DEFAULT lObrigNF	:=	.T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cAliasI)
	Aadd(aPars	, {"cAliasI"	, cAliasI	, Sp2String		,"SD1"	,"SD2"	} )
	Aadd(aPars	, {"aCpItens"	, aCpItens	, SpEmpty						} )
	Aadd(aPars	, {"aCitens"	, aCitens	, SpEmpty						} )
EndIf
If !Empty(cAliasC)
	Aadd(aPars	, {"cAliasC"	, cAliasC	, Sp2String		,"SF1"	,"SF2"	} )
	Aadd(aPars	, {"aCabNota"	, aCabNota	, SpLenArray	,1		,3		} )
EndIf
Aadd(aPars	, {"lObrigSX3"	, lObrigSX3	, SpValType	,	"L"	} )
Aadd(aPars	, {"lObrigNF"	, lObrigNF	, SpValType	,	"L"	} )

lRet := LocxParam("CPOSVAZIO",aPars)

If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca campos obrigatorios nos arquivos de nota fiscal, de acordo com SX3³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lObrigSX3
		IIf(!Empty(cAliasC),aObrigC:=CposObrig(cAliasC,aCabNota[1]),)
		IIf(!Empty(cAliasI),aObrigI:=CposObrig(cAliasI,aCpItens),)
	Endif                                          
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona os campos obrigatorios especificamente na gravacao de uma Nota Fiscal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lObrigNF
		IIf(!Empty(cAliasC),aObrigC:=CposObrigNf(cAliasC,cTipDoc,aObrigC,aCabNota[1]),)
		IIf(!Empty(cAliasI),aObrigI:=CposObrigNf(cAliasI,cTipDoc,aObrigI,aCpItens),)
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se todos os campos obrigatorios, de cabecalho, estao presentes e preenchidos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cAliasC)
		nI := 0
		For nI := 1 to Len(aObrigC)
			nPos := Ascan(aCabNota[1], AllTrim(aObrigC[nI]))
			If aObrigC[nI] != (PrefixoCpo(cAliasC)+"_FILIAL") .And. ; //o campo de filial possui valor automatico
			   (nPos <= 0 .Or. ValType(aCabNota[2][nPos]) == "A" .Or. Empty(aCabNota[2][nPos]))
				SX3->(DBSetOrder(2))
				SX3->(MSSeek(aObrigC[nI],.F.))
				Aviso(STR0038,STR0075+X3Titulo(aObrigC[nI]),{STR0021})				 //"ATENCAO!"###"Preencha o campo de cabecalho : "###"OK"
				lRet := .F.
				Exit
			EndIf
		Next nI
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se todos os campos obrigatorios, de itens, estao presentes e preenchidos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cAliasI)
		nI := 0
		For nI := 1 to Len(aObrigI)
			If aObrigI[nI] != (PrefixoCpo(cAliasI)+"_FILIAL")
				nPos := Ascan(aCpItens, {|x| Upper(AllTrim(x)) == Upper(AllTrim(aObrigI[nI]))})
				If  nPos == 0 .Or. Empty(aCitens[nPos])
					SX3->(DBSetOrder(2))
					SX3->(MsSeek(aObrigI[nI],.F.))
					Aviso(STR0038,STR0076+X3Titulo(aObrigI[nI]),{STR0021}) //"ATENCAO!"###"Preencha o campo de Item : "###"OK"
					lRet := .F.
					Exit
				EndIf
			EndIf
		Next nI
	EndIf

EndIf //lRet (1)
	
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³HeaderCpos     ³ Autor ³ Leandro C. G.      ³ Data ³17/12/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Devolve um array apenas com o nome dos campos baseados no 	³±± 
±±³          ³aHeader que estiver declarado									³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO    												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function HeaderCpos()

Local aCpos := {}

If Type("aHeader") != "U"
	Aeval(aHeader, { |x| IIf(Len(x)>=2.And.!Empty(x[2]),Aadd(aCpos, x[2]),) })
EndIf
	
Return(aCpos)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GravaFina     ³ Autor ³ Leandro C. G.          ³ Data ³ 24.01.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava movimentacoes do financeiro                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LocXNF                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Parametros
cAliasC		- Alias do cabecalho da Nota Fiscal que esta sendo gravada (SF1/SF2)
cAlaisFin	- Alias do arquivo financeiro que sera atualizado (SE1/SE2)
aDuplOri	- Array contendo os dados referentes aos vencimentos
'			  [x][1] - Serie da NF
			  [x][2] - Numero da NF
			  [x][3] - Parcela referente ao vencimento
			  [x][4] - Data do Vencimento
			  [x][5] - Valor do Vencimento      
cTipoFin	- tipo do titulo a ser gravado no financeiro   
cSinal 	- indica sinal de operacao financeira (+ = receber ou - = pagar)
cTipDoc 	- Tipo de documento da Nota Fiscal
			  N - Normal ; C - Complemento ; D - Devolucao ; B - Beneficiamento
Obs. :Considera que o arquivo de Notas Fiscais estao posicionados antes da chamada da funcao
Obs. :Considera que as variaveis de impostos estao carregadas
*/

Function GravaFina(cAliasC,cAliasFin,aDuplOri,cTipoFin,cSinal,cTipDoc,aFin,aRecnoI)

Local nI,nX																				//Flag's para Loop's
Local aArea   	:= GetArea()
Local lRet		:= .T.				//Indica consistencia da funcao
Local aRetIrrf	:= {}
Local cPrefFin	:= IIf(!Empty(cAliasFin),cAliasFin+"->"+PrefixoCpo(cAliasFin),"")	//Prefixo do Alias do arquivo Financeiro que sera atualizado
Local cPrefC   := IIf(!Empty(cAliasC),cAliasC+"->"+PrefixoCpo(cAliasC),"")  		//Prefixo do Alias de Cabecalho da Nota Fiscal
Local cNatureza:= aFin[ScNatureza]
Local nTamData := IIf(__SetCentury(),10,8)
Local nTotDup  := 0																	//Valor total das duplicatas gravadas
Local aRecSE1  := {}
Local nBaseDup := MaFisRet(,"NF_BASEDUP")
Local nTotCruz	:= 0
Local dDataCnd := dDataBase
Local nValFat  := 0
Local nMcompra := 0
Local nTaxa 	:= 0
Local aPars	   := {}						//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())
Local aRet	 	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizadas em outras rotinas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aCaixaFin:= xCxFina()			// Caixa Geral do Financeiro
Private l103Auto := .T.
Private cNFiscal := ""
Private cSerie   := ""
PRIVATE nValFun  := MaFisRet(,"NF_FUNRURAL")
Private aDupl    := aClone(aDuplOri)		//Array contendo os dados referentes aos vencimentos
/*			  								[x][1] - Serie da NF
											[x][2] - Numero da NF
											[x][3] - Parcela referente ao vencimento
											[x][4] - Data do Vencimento
											[x][5] - Valor do Vencimento      
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Aadd(aPars, {"cAliasC"		, cAliasC	, Sp2String		,"SF1"	,"SF2"	} )
Aadd(aPars, {"cAliasFin"	, cAliasFin	, Sp2String		,"SE1"	,"SE2"	} )
Aadd(aPars, {"cTipoFin"		, cTipoFin	, SpEmpty						} )
Aadd(aPars, {"cSinal"		, cSinal	, Sp2String		,"+"	,"-"	} )
Aadd(aPars, {"cTipDoc"		, cTipDoc	, SpEmpty						} )
lRet := LocxParam("GRAVAFINA",aPars)

If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega variaveis de acordo com a Nota Fiscal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ASize(aFin,SnMaxFin)
	nMoedaNF  := &(cPrefC+"_MOEDA")
	If aFin[SnMoedaFin]==Nil
	 	aFin[SnMoedaFin]:=nMoedaNF
	Endif
	nMoedaCor := aFin[SnMoedaFin]
	If aFin[ScNatureza]==Nil.Or.Empty(aFin[ScNatureza])
		cNatureza := &(cPrefC+"_NATUREZ")
	 	aFin[ScNatureza]:= cNatureza
	Else
		cNatureza:=aFin[ScNatureza]
	Endif
	nTaxa	  	:= &(cPrefC+"_TXMOEDA")
	cNFiscal := &(cPrefC+"_DOC")
	cSerie   := &(cPrefC+"_SERIE")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica numero de vendedores do sistema³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVend := Fa440CntVen()  

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega o array com os vencimentos da duplicata³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(aDuplOri)
		LxA103Dupl(nBaseDup,nMoedaCor,&(cPrefC+"_EMISSAO"),&(cPrefC+"_COND"),@aDuplOri,,,,,,aFin[ScNatureza])
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de Entrada apos geracao de SE1/SE2   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPet := LocxPEt(38)
	If !Empty(cPEt)
		aDuplOri	:=	ExecTemplate(cPEt,.F.,.F.,{aDuplOri,aFin})
	EndIf
	cPe	:=	LocxPE(38)
	If !Empty(cPE)
		aDuplOri	:=	ExecBlock(cPE,.F.,.F.,{aDuplOri,aFin})
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera titulo de no financeiro                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cAliasFin == "SE1"
		aRet	:=	GravaSE1(aDuplOri,aRecnoI,aFin)
	Else
		aRet	:=	GravaSE2(aDuplOri,Iif(aCfgNF[SAliasHead] == "SF1",SF1->F1_EMISSAO,SF2->F2_EMISSAO),aFin)
	Endif                                      
	RecLock(aCfgNf[SAliasHead],.F.)
	If aCfgNf[SAliasHead] == "SF2"
		&(aCfgNf[SAliasHead]+"->"+Substr(aCfgNf[SAliasHead],2,2)+"_VALFAT") := aRet[2][1]
	Endif
	&(aCfgNf[SAliasHead]+"->"+Substr(aCfgNf[SAliasHead],2,2)+"_PREFIXO"):= aRet[2][2]
	&(aCfgNf[SAliasHead]+"->"+Substr(aCfgNf[SAliasHead],2,2)+"_DUPL"   ):= aRet[2][3]
	MsUnLock()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera titulo de recolhimento de impostos no financeiro    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aCfgNf[ScAliasFin]=="SE2"
		GeraTitImp(cAliasC)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de Entrada apos geracao de SE1/SE2   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPet := LocxPEt(37)
	If !Empty(cPEt)
		ExecTemplate(cPEt,.F.,.F., aRet[1])
	EndIf
	cPe	:=	LocxPE(37)
	If !Empty(cPE)
		ExecBlock(cPE,.F.,.F., aRet[1])
	EndIf

	If aCfgNF[ScCliFor] == "SA1"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorna os valores da Comissao.              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( SuperGetMv("MV_TPCOMIS")=="O" )
			For nX := 1 To Len(aRet[1])
				dbSelectArea("SE1")
				MsGoto(aRet[1][nX])
				Fa440CalcE(IIf(cTipoFin=="D","MATA100","MATA460") )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Ponto de Entrada apos geracao das comissoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cPet := LocxPEt(25)
				If !Empty(cPEt)
					ExecTemplate(cPEt,.F.,.F., aRet[1])
				EndIf
				cPe	:=	LocxPE(25)
				If !Empty(cPE)
					ExecBlock(cPE,.F.,.F., aRet[1])
				EndIf
			Next
		EndIf
	Endif	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a baixa de titulos com pagamento a vista         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aCfgNf[ScAliasFin]=="SE1"
		BaixAutSE1(cCondicao,aRet[1],aCaixaFin)
	Endif
	
EndIf //lRet (1)
	
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CarregaLanc   ³ Autor ³ Guilherme C. Leal      ³ Data ³ 24.01.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a carga dos lancamentos padronizados por tipo de NF            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LocXNF                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function CarregaLanc(nTipo)
            
Local aRet 		:= array(2)	//Retorno da funcao 
/*								[1] - aLpC
								[2] - aLpI
*/

Private aLpC	:= {}			//Array contendo o numero dos lancamentos padrao referentes a Cabecalho
Private aLpI	:= {}			//Array contendo o numero dos lancamentos padrao referentes a Itens
Private aLpCDel:= {}			//Array contendo o numero dos lancamentos padrao referentes a Cabecalho
Private aLpIDel:= {}			//Array contendo o numero dos lancamentos padrao referentes a Itens

Do Case
	Case nTipo == 1
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}	
		aLpCDel 	:= {"635"}			;	aLpIDel 	:= {"630"}	
	Case nTipo == 2
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}	
		aLpCDel 	:= {"635"}			;	aLpIDel 	:= {"630"}	
	Case nTipo == 3
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}	
		aLpCDel 	:= {"635"}			;	aLpIDel 	:= {"630"}	
	Case nTipo == 4
		aLpC 		:= {"642"}			;	aLpI 		:= {"640"} 
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"} 
	Case nTipo == 5
		aLpC 		:= {"642"}			;	aLpI 		:= {"640"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"} 
	Case nTipo == 6
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}	
		aLpCDel	    := {"635"}			;	aLpIDel 	:= {"630"}	
	Case nTipo == 7
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}	
		aLpCDel 	:= {"635"}			;	aLpIDel 	:= {"630"}	
	Case nTipo == 8
		aLpC 		:= {"660"}			;	aLpI 		:= {"650"}                               
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}                               
	Case nTipo == 9
		aLpC 		:= {"660"}			;	aLpI 		:= {"650"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}                               
	Case nTipo == 10
		aLpC 		:= {"660","950"}	;	aLpI 		:= {"650"}
		aLpCDel 	:= {"665","955"}	;	aLpIDel 	:= {"655"}
	Case nTipo == 11
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}	
		aLpCDel 	:= {"635"}			;	aLpIDel 	:= {"630"}	
	Case nTipo == 12
		aLpC 		:= {"642"}			;	aLpI 		:= {"640"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}
	Case nTipo == 13
		aLpC 		:= {"660"}			;	aLpI 		:= {"650"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}
	Case nTipo == 14
		aLpC 		:= {"660"}			;	aLpI 		:= {"650"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}
	Case nTipo == 50
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}	
		aLpCDel 	:= {"635"}			;	aLpIDel 	:= {"630"}	
	Case nTipo == 51
		aLpC 		:= {"642"}			;	aLpI 		:= {"640"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}
	Case nTipo == 52
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}	
		aLpCDel 	:= {"635"}			;	aLpIDel 	:= {"630"}	
	Case nTipo == 53
		aLpC 		:= {"642"}			;	aLpI 		:= {"640"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}
	Case nTipo == 54
		aLpC 		:= {"710"}			;	aLpI 		:= {"720"}
		aLpCDel 	:= {"650"}			;	aLpIDel		:= {"655"}
	Case nTipo == 60
		aLpC 		:= {"660","950"}	;	aLpI 		:= {"650"}
		aLpCDel 	:= {"665","955"}	;	aLpIDel 	:= {"655"}
	Case nTipo == 61
		aLpC 		:= {"620"}			;	aLpI 		:= {"610"}	
		aLpCDel 	:= {"635"}			;	aLpIDel 	:= {"630"}	
	Case nTipo == 62
		aLpC 		:= {"642"}			;	aLpI 		:= {"640"}
		aLpCDel 	:= {"665"}			;	aLpIDel 	:= {"655"}
	Case nTipo == 63
		aLpC 		:= {"642"}			;	aLpI 		:= {"640"}
		aLpCDel 	:= {"665"}			;	aLpIDel	    := {"655"}
	Case nTipo == 64
		aLpC 		:= {"750"}			;	aLpI 	:= {"650"}
		aLpCDel 	:= {"650"}			;	aLpIDel	:= {"655"}
EndCase

aRet[1] := aLpC
aRet[2] := aLpI
//aRet[3] := aLpCDel
//aRet[4] := aLpIDel

Return(aRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBILNF       º Leandro C.G. ³Microsiga º Data ³  28/12/01  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua atualizacoes Contabeis sobre uma Nota Fiscal        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GRAVANFGERAL                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Parametros
cAliasC		-	Alias de cabecalho de Nota Fiscal
cAliasI		- 	Alias de Itens de Nota Fiscal
nRecno 		-	Numero do registro no arquivo de cabecalho
aRecno		-	Numero dos registros nos arquivos de itens
aLpC		-	Array contendo o numero dos lancamentos padrao referentes a Cabecalho
aLpI		-	Array contendo o numero dos lancamentos padrao referentes a Itens
lVerCtbil	-	Indica se deve mostrar na tela o lancamento contabil
lAglutina	-	Indica se deve aglutinar lancamentos contabeis
*/

Function CtbilNF(cAliasC,cAliasI,nRecno,aRecno,aLpC,aLpI,lVerCtbil,lAglutina)

Local aArea         := GetArea()
Local cArquivo      := ""         				//Nome do arquivo da contabilidade
Local lCtbilC     	:= .F.						//Indica se existe lancamento padrao para cabecalho
Local lCtbilI		:= .F. 					//Indica se existe lancamento padrao para itens
Local lCtbil  		:= .F.						//Indica se existe algum lancamento padrao (tanto cabecalho quanto item)
Local lLanctOk      := .F.						//Indica se foi lancamento contabil foi gerado com sucesso
Local lRet			:= .T.						//Indica consistencia da funcao
Local lVer641		:= .F.						//Entrada de NF Devolucao/Beneficiamento ( Cliente ) - Itens do Rateio
Local lVer651		:= .F.						//Entrada de NF Normal ( Fornecedor ) - Itens do Rateio
Local lVer950		:= .F.						//Indica se deve ou nao gerar lancamentos contabeis referentes a importacao
Local lVer965		:=	.F.
Local aPars	   		:= {}						//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())
Private nTotalLcto  := 0						//Acumula totais dos lancamentos padores de cada item
Private nHdlPrv	    := 0						//Guarda a evolucao da funcao HeadProva
Private cLote		:= ""  						//Lote utilizado nas rotinas contabeis
                         
Default nRecno      := 0
Default aRecno      := {}
Default aLpC		:= {}
Default aLpI		:= {}
Default lVerCtbil   := .F.            
Default lAglutina   := .F.
            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"nRecno"	, nRecno	, SpEmpty						} )
Aadd(aPars, {"cAliasC"	, cAliasC	, Sp2String		,"SF1"	,"SF2"	} )
Aadd(aPars, {"cAliasI"	, cAliasI	, Sp2String		,"SD1"	,"SD2"	} )
Aadd(aPars, {"aLpC"		, aLpC		, SpValType		,"A"			} )
Aadd(aPars, {"aLpI"		, aLpI		, SpValType		,"A"			} )
lRet := LocxParam("CTBILNF",aPars)

If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica existencia dos lancamentos contabeis recebidos e dos lancamentos fixos (SDE)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IIf(!Empty(aLpC), Aeval(aLpC, { |x| lCtbilC := IIf(!lCtbilC,VerPadrao(x),lCtbilC) }), )
	IIf(!Empty(aLpI), Aeval(aLpI, { |x| lCtbilI := IIf(!lCtbilI,VerPadrao(x),lCtbilI) }), )
	DBSelectArea(cAliasC)
	MSGoto(nRecno)
	//Confirma posicionamento do arquivo de cabecalho
	If Recno() != nRecno
		lCtbilC := .F.
	EndIf
	lVer641	:= cAliasC == "SF1" .And. VerPadrao('641') .And. Recno() == nRecno .And. SF1->F1_TIPO $ 'BD'		// Entrada de NF Devolucao/Beneficiamento ( Cliente ) - Itens do Rateio
	lVer651	:= cAliasC == "SF1" .And. VerPadrao('651') .And. Recno() == nRecno .And. !(SF1->F1_TIPO $ 'BD')	// Entrada de NF Normal ( Fornecedor ) - Itens do Rateio
	lVer950 := cAliasC == "SF1" .And. VerPadrao('950') .And. Recno() == nRecno .And. AllTrim(SF1->F1_TIPO_NF) $ "123456789AB" .And. GetMV("MV_EASY") == "S"
	lVer965 := cAliasC == "SF1" .And. VerPadrao('965') .And. Recno() == nRecno .And. AllTrim(SF1->F1_TIPO_NF) $ "123456789AB" .And. GetMV("MV_EASY") == "S"
	lCtbil  := lCtbilC .Or. lCtbilI .Or. lVer641 .Or. lVer651 .Or. lVer965
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o cabecalho dos Lancamentos Contabeis OnLine   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  lCtbil
		DBSelectArea("SX5")
		MSSeek(xFilial()+IIf(cAliasC=="SF1","09COM","09FAT"), .F.)
		cLote 	 := IIf(Found(),Trim(X5DESCRI()),IIf(cAliasC=="SF1","COM ","FAT "))
		nHdlPrv  := HeadProva(cLote,FunName(),Subs(cUsuario,7,6),@cArquivo)
		If nHdlPrv <= 0
			Help(" ",1,"A100NOPRV")
			lRet := .F.
		EndIf
	EndIf
	
	If lRet //(2)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera Lancamento contabil  a partir de cabecalho ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCtbilC
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³aLpC e um array com o numero dos	lancamentos padrao referentes ao Cabecalho da Nota Fiscal   ³
			//³Para cada um dos lancamentos padrao roda-se a funcao "DetProva" atraves do 		    			³
			//³comando "Aeval" onde "x" sera o numero de cada lancamento padrao			  				       	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Aeval(aLpC, { |x| IIf((x!="950".Or.lVer950).And.VerPadrao(x), nTotalLcto+=DetProva(nHdlPrv,x,FunName(),cLote), ) })
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera Lancamento contabil  a partir de itens  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCtbilI .And. !Empty(aRecno)
			nI := 0                                           
			For nI := 1 to Len(aRecno)
				DBSelectArea(cAliasI)
				MSGoto(aRecno[nI])
				//Confirma posicionamento do arquivo
				If Recno() == aRecno[nI]
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³aLpI e um array com o numero dos lancamentos padrao referentes aos itens da Nota      		   ³
					//³Para cada um dos lancamentos padrao roda-se a funcao "DetProva" atraves do 						³
					//³comando "Aeval" onde "x" sera o numero de cada lancamento padrao			  							³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Aeval(aLpI, { |x| IIf(VerPadrao(x), nTotalLcto+=DetProva(nHdlPrv,x,FunName(),cLote), ) })
				EndIf
			Next nI
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera Lancamento contabil  a partir de itens de importacao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCtbilI .And. !Empty(aRecIMP) .And. lVer965
			nI := 0                                           
			For nI := 1 to Len(aRecIMP)
				SWN->(	MSGoto(aRecIMP[nI][2]))
				SD3->(	MSGoto(aRecIMP[nI][1]))
				SB1->(DbSetOrder(1))
				SB1->(DbSeek(xFilial("SB1")+SWN->WN_PRODUTO))
				DbSelectArea('SD3')
				//Confirma posicionamento do arquivo
				If Recno() == aRecIMP[nI][1]
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³aLpI e um array com o numero dos lancamentos padrao referentes aos itens da Nota      		   ³
					//³Para cada um dos lancamentos padrao roda-se a funcao "DetProva" atraves do 						³
					//³comando "Aeval" onde "x" sera o numero de cada lancamento padrao			  							³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nTotalLcto+=DetProva(nHdlPrv,'965',FunName(),cLote)
				EndIf
			Next nI
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera lancamentos contabeis dos rateios por centro de custo sobre o arquivo SDE³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	If cAliasI == "SD1" 
			DBSelectArea("SF1")               
			MsGoto(nRecno)  
			If Recno() == nRecno .And. (lVer641 .Or. lVer651)
				DBSelectArea("SDE")
				DBSetOrder(1)
				If MsSeek(xFilial()+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA, .F.)
					While !Eof() .And. ;
					xFilial()+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA == DE_FILIAL+DE_DOC+DE_SERIE+DE_FORNECE+DE_LOJA
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Lancamento contabil 641- Devolucao / Beneficiamento ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Lancamento contabil 651- NF Entrada- Itens          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nTotalLcto	+= DetProva(nHdlPrv,IIf(lVer641,'641','651'),FunName(),cLote)
						DBSkip()
					EndDo
				EndIf
			EndIf
		EndIf 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Finalizando lancamentos contabeis³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  lCtbil .And. nHdlPrv > 0 .And. nTotalLcto > 0
			RodaProva(nHdlPrv, nTotalLcto)
			lLanctOk := cA100Incl(cArquivo,nHdlPrv,3,cLote,lVerCtbil,lAglutina)
			If lLanctOk .And. nRecno > 0
				RecLock(cAliasC,.F.)
				Replace &(cAliasC+"->"+PrefixoCpo(cAliasC)+"_DTLANC") With If(aCfgNf[SaPergs][SlCtbEmiss],dDataBase,&(cAliasC+"->"+PrefixoCpo(cAliasC)+"_EMISSAO") )
				MsUnLock()
				If !Empty(aRecIMP) .And. lVer965
					For nI:= 1 To Len(aRecIMP)
						SD3->(MsGoTo(aRecIMP[nI][1]))
						RecLock('SD3',.F.)
						Replace D3_DTLANC With dDataBase
						MsUnLock()
					Next
				Endif
			Endif
		EndIf
	EndIf //lRet (2)
EndIf //lRet (1)
	
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GRAVAIMPOSTO  º Leandro C.G. ³Microsiga º Data ³  10/01/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua atualizacoes de impostos sobre uma Nota Fiscal      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*Parametros
cAliasC		-	Alias de cabecalho de Nota Fiscal
cAliasI		- 	Alias de Itens de Nota Fiscal
cAliasCF	- 	Alias do Cliente ou fornecedor (SA1/SA2)
nRecno 		-	Numero do registro no arquivo de cabecalho
aRecno		-	Numero dos registros nos arquivos de itens
aCpItens    -   Campos dos itens (posicoes [2] do aHeader - usar funcao HeaderCpos) 
aCitens     -   Conteudo dos itens da nota fiscal (aCols)
cTipDoc 	- 	Tipo de documento da Nota Fiscal
			  	N - Normal ; C - Complemento ; D - Devolucao ; B - Beneficiamento
lFinaliza   -   Indica se deve finalizar o MatxFis()
*/                   

Function GravaImposto(cAliasC,cAliasI,cAliasCF,aCpItens,aCitens,cTipDoc,nRecnoC,aRecnoI,lFinaliza)

Local   cPrefix	  := IIf(!Empty(cAliasC),cAliasC+"->"+PrefixoCpo(cAliasC),"")  //Prefixo do arquivo de cabecalho
Local   lRet	  := .T.														  //Indica consistencia das rotinas
Local 	aPars	  := {}														  //Array para a funcao de validacao de parametros (Olhar funcao LocxParam())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizadas em sub-rotinas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nValFrete := 0
Private nValDesc  := 0
Private aImpS     := {}
//Private cEspecie  := ""
Private cVenda    := "NORMAL"
Private cNFiscal  := ""
Private cSerie    := ""
Private l103Class := .F.
Private lInclui   := .T.
Private aRecSF3	  := {}
Private Inclui 	  :=.T.
Private cTipo     := cTipDoc
         
Default lFinaliza := .T.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"cAliasC"	, cAliasC	, Sp2String		,"SF1"	,"SF2"	} )
Aadd(aPars, {"aRecnoI"	, aRecnoI	, SpEmpty						} )
Aadd(aPars, {"cAliasI"	, cAliasI	, Sp2String		,"SD1"	,"SD2"	} )
Aadd(aPars, {"cAliasCF"	, cAliasCF	, Sp2String		,"SA1"	,"SA2"	} )
Aadd(aPars, {"aCitens"	, aCitens	, SpEmpty						} )
Aadd(aPars, {"aCpItens"	, aCpItens	, SpEmpty						} )
Aadd(aPars, {"cTipDoc"	, cTipDoc	, SpEmpty						} )
Aadd(aPars, {"nRecnoC"	, nRecnoC	, SpEmpty						} )
lRet := LocxParam("GRAVAIMPOSTO",aPars)
 
If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posicionando arquivo de cabecalho³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	&(cAliasC+"->(DbGoto("+AllTrim(Str(nRecnoC))+"))")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carregando variaveis utilizadas em sub-rotinas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cNFiscal := &(cPrefix+"_DOC")
	cSerie   := &(cPrefix+"_SERIE")
	cEspecie := &(cPrefix+"_ESPECIE")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializando variaveis para calculos de impostos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !MaFisFound()
		If !InicializaFis(MontaHeader(aCpItens),aCItens,cAliasC,cAliasI,cAliasCF,cTipDoc)
			lRet := .F.
		EndIf
	Endif                                       
	
	If lRet //(2)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executando atualizacoes de impostos para cada item³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		For nZ	:=	1	To Len(aRecnoI)
			If aRecnoI[nZ] # 0 
				&(cAliasI+"->(DbGoTo("+AllTrim(Str(aRecnoI[nZ]))+"))")
				RecLock(cAliasI,.F.)
				MaFisWrite(2,cAliasI,nZ,(cAliasI=='SD2'))
				If cAliasI=="SD2" .And. SD2->D2_QUANT >0 .And. GetNewPar('MV_DESCSAI','1') =='2'
				  	SD2->D2_TOTAL 		:= SD2->D2_TOTAL - SD2->D2_DESCON
				  	SD2->D2_PRCVEN		:= NoRound(SD2->D2_TOTAL/SD2->D2_QUANT,TamSX3("D2_PRCVEN")[2])   
				EndIf	
				MsUnlock()
			Endif
		Next	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executando atualizacoes de impostos por cabecalho ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock(cAliasC,.F.)
		MaFisWrite(2,cAliasC)
		If cAliasC == 'SF2' .And. GetNewPar('MV_DESCSAI','1') =='2'
			SF2->F2_VALMERC    := MaFisRet(,"NF_VALMERC")-MaFisRet(,"NF_DESCONTO")
		Endif
		MsUnlock()
		If lFinaliza
			MaFisEnd()
		Endif   
		
	EndIf //lRet (2)		
EndIf //lRet (1)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³InicializaFis º Leandro C.G. ³Microsiga º Data ³  20020111  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua atualizacoes de impostos sobre uma Nota Fiscal      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Parametros
aH      	- aHeader
aC      	- aCols
cAliasC 	- Alias do Cabecalho da NF
cAliasI 	- Alias dos Itens da NF
cAliasCF	- Alias do cliente ou fornecedor (SA1/SA2)
cTipDoc 	- Tipo de documento da Nota Fiscal
			  N - Normal ; C - Complemento ; D - Devolucao ; B - Beneficiamento
*/

Function InicializaFis(aH,aC,cAliasC,cAliasI,cAliasCF,cTipDoc,lRecalc,lVisual)

Local lRet  	:= .T.		//Indica consistencia da funcao
Local aPars		:= {}		//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())
Local	cAOri		:=	""   
Local	cAval		:=	""
Local	cNfOri	:=	""
Local nX	:=	0
Local nPosTes	:= 0
Local nPosCFO	:= 0
Local nPosCod  := 0
Local nPosQtd  := 0
Local nI		:= 0
Local cNumDesp  := ""
Local cOrigem   := ""
DEFAULT lRecalc:=	.F.
DEFAULT lVisual:=	.F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo Parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"aH"		, aH		, SpEmpty					} )
Aadd(aPars, {"aC"		, aC		, SpEmpty					} )
Aadd(aPars, {"cAliasC"	, cAliasC	, Sp2String	, "SF1"	, "SF2"	} )
Aadd(aPars, {"cAliasI"	, cAliasI	, Sp2String	, "SD1"	, "SD2"	} )
Aadd(aPars, {"cAliasCF"	, cAliasCF	, Sp2String	, "SA1"	, "SA2"	} )
Aadd(aPars, {"cTipDoc"	, cTipDoc	, SpEmpty					} )
Aadd(aPars, {"lRecalc"	, lRecalc	, SpValType,	"L"		} )
lRet := LocxParam("INICIALIZAFIS",aPars)
/*
If cAliasI == "SD1"
	SD2->(DBSetOrder(3))
	cAOri		:=	"SD2"   
	cAval		:=	"SD1->D1_NFORI"
	cNfOri	:=	"SD1->(D1_FILIAL+D1_NFORI+D1_SERIORI+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEMORI)"
Else
	SD1->(DBSetOrder(1))
	cAOri	:=	"SD1"
	cAval	:=	"SD2->D2_NFORI"
	cNfOri:=	"SD2->(D2_FILIAL+D2_NFORI+D2_SERIORI+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEMORI)"
Endif
*/            
If lRet //(1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializando Varivaeis³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If lVisual .And. cAliasI=="SD2" .And. GetNewPar('MV_DESCSAI','1') =='2' .And. SF2->F2_DESCONT > 0
		nPosUni:=Ascan(aH,{|x| Alltrim(x[2])=="D2_PRCVEN"})
		nPosDes:=Ascan(aH,{|x| Alltrim(x[2])=="D2_DESCON"})
		nPosTot:=Ascan(aH,{|x| Alltrim(x[2])=="D2_TOTAL" })
		nPosQtd:=Ascan(aH,{|x| Alltrim(x[2])=="D2_QUANT" })
		
		For nI:= 1 To Len(aC)
			aC[nI][nPosTot]	+=	aC[nI][nPosDes]
			aC[nI][nPosUni]	:=	Round(aC[nI][nPosTot]/aC[nI][nPosQtd],MsDecimais(SF2->F2_MOEDA))
		Next
	Endif
	
	MaFisIni('      ',' ',IIf(cAliasCF=="SA1","C","F"),cTipDoc,Nil,MaFisRelImp("MT100",{cAliasC,cAliasI}),,.F.,,,StrZero(aCfgNF[SnTipo],2))
	If lFacImport .And. (l103Class .Or. (l103Visual .And. Empty(SF1->F1_STATUS)))
		nPosTes:=Ascan(aH,{|x| Alltrim(x[2])=="D1_TES"})
		nPosCFO:=Ascan(aH,{|x| Alltrim(x[2])=="D1_CF"})
		nPosCod:=Ascan(aH,{|x| Alltrim(x[2])=="D1_COD"})
		nPosNumDesp:=Ascan(aH,{|x| Alltrim(x[2])=="D1_NUMDESP"}) 
		nPosOrigem :=Ascan(aH,{|x| Alltrim(x[2])=="D1_ORIGEM"})
		If SF1->F1_TIPO_NF $ "5678"
			SWN->(DbSetOrder(2))
			If SWN->(MsSeek(xFilial("SWN")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
				If SYD->(MsSeek(xFilial("SYD")+SWN->WN_TEC+SWN->WN_EX_NCM+SWN->WN_EX_NBM))
					If !Empty(SYD->YD_TES)
						If SF4->(MSSeek(xFilial("SF4")+SYD->YD_TES))
							SW6->(DbSetOrder(1))
							If SW6->(MsSeek(xFilial("SW6")+SF1->F1_HAWB)) .And. (nPosNumDesp > 0)
                            	cNumDesp := SW6->W6_DI_NUM
                            EndIf
                            SW9->(DbSetOrder(3))
							If SW9->(MsSeek(xFilial("SW9")+SF1->F1_HAWB)) .And. (nPosOrigem > 0)
                            	cOrigem := Iif(SW9->(FieldPos("W9_PROCE")) > 0,SW9->W9_PROCE,"")
							EndIf
							For nI:=1 to Len(aC)
								If Empty(aC[nI,nPosTes])
									aC[nI,nPosTes]:=SF4->F4_CODIGO
									aC[nI,nPosCFO]:=SF4->F4_CF
									cPet := LocxPEt(40)
									If !Empty(cPet)
										aC[nI,nPosTes] := ExecTemplate(cPEt,.F.,.F.)
										aC[nI,nPosCFO]:=SF4->F4_CF
									EndIf	
									cPe	:=	LocxPE(40)
									If !Empty(cPe)
										aC[nI,nPosTes] := Execblock(cPE,.F.,.F.)
										aC[nI,nPosCFO]:=SF4->F4_CF
									EndIf	
								EndIf
								If nPosNumDesp > 0
									aC[nI,nPosNumDesp]:= cNumDesp
								EndIf
								If nPosOrigem > 0
									aC[nI,nPosOrigem] := cOrigem 
								EndIf
							Next
						Endif
					EndIf
				Endif
			Endif
		Else
			
			If SD1->(FieldPos("D1_TESDES")) > 0
				SD1->(DbSetOrder(1))
				If SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))			
					aRecNo := {}
					While SD1->(!Eof()) .and.;
						 SD1->D1_DOC == SF1->F1_DOC .and.;
						 SD1->D1_SERIE == SF1->F1_SERIE .and.;
						 SD1->D1_FORNECE == SF1->F1_FORNECE .and.;
						 SD1->D1_LOJA == SF1->F1_LOJA
						 AADD(aRecNo,SD1->(Recno()))
						 SD1->(DbSkip())
					End 				
					SW6->(DbSetOrder(1))
					If SW6->(MsSeek(xFilial("SW6")+SF1->F1_HAWB)) .And. (nPosNumDesp > 0)
						cNumDesp := SW6->W6_DI_NUM
                    EndIf
                    SW9->(DbSetOrder(3))
					If SW9->(MsSeek(xFilial("SW9")+SF1->F1_HAWB)) .And. (nPosOrigem > 0)
     	            	cOrigem := Iif(SW9->(FieldPos("W9_PROCE")) > 0,SW9->W9_PROCE,"")
					EndIf
 					For nI:=1 to Len(aC)
				    	SD1->(DbGoTo(aRecNo[nI]))	      
						SF4->(DbSetOrder(1))
						SF4->(DbSeek(xFilial("SF4")+SD1->D1_TESDES))									
						aC[nI,nPosTes]:=SD1->D1_TESDES
						aC[nI,nPosCFO]:=SF4->F4_CF
						If nPosNumDesp > 0
							aC[nI,nPosNumDesp]:= cNumDesp
						EndIf
						If nPosOrigem > 0
							aC[nI,nPosOrigem] := cOrigem
						EndIf
					Next nI
				EndIf	
			Else			
				cFilSWW:=xFilial("SWW")
				nI:=0
				If SWW->(MsSeek(cFilSWW+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
					While ! SWW->(EOF()).AND.SWW->WW_FILIAL==cFilSWW .AND.;
       					SWW->WW_NF_COMP == SF1->F1_DOC     .AND.;
	       				SWW->WW_SE_NFC  == SF1->F1_SERIE   .AND.;
		       			SWW->WW_FORNECE == SF1->F1_FORNECE .AND.;
		       			SWW->WW_LOJA    == SF1->F1_LOJA
						SWD->(DbSetOrder(3))
	       				If SWD->(DbSeek(xFilial("SWD")+Left(SWW->WW_DESPESA,3)+SWW->WW_NF_COMP+SWW->WW_HAWB)) 
							SW6->(DbSetOrder(1))
							If SW6->(MsSeek(xFilial("SW6")+SF1->F1_HAWB)) .And. (nPosNumDesp > 0)
								cNumDesp := SW6->W6_DI_NUM
                    		EndIf
                    		SW9->(DbSetOrder(3))
							If SW9->(MsSeek(xFilial("SW9")+SF1->F1_HAWB)) .And. (nPosOrigem > 0)
       	                    	cOrigem := Iif(SW9->(FieldPos("W9_PROCE")) > 0,SW9->W9_PROCE,"")
							EndIf
							For nI:=1 to Len(aC)
		       					SYB->(DbSetOrder(1))
								If SYB->(MSSeek(xFilial("SYB")+SWD->WD_DESPESA))
									If aC[nI,nPosCod] == SYB->YB_COD_I 
										SF4->(DbSetOrder(1))
										SF4->(DbSeek(xFilial("SF4")+SWD->WD_TES))									
										aC[nI,nPosTes]:=SWD->WD_TES
										aC[nI,nPosCFO]:=SF4->F4_CF
									Endif
								EndIf            
								If nPosNumDesp > 0
									aC[nI,nPosNumDesp]:= cNumDesp
								EndIf
								If nPosOrigem > 0
									aC[nI,nPosOrigem] := cOrigem
								EndIf
							Next nI							
						Endif
						SWW->(DbSkip())
					Enddo
				Endif
		EndIf			
		If SF1->F1_TIPO_NF=="9"
				If SuperGetMV("MV_DESPSD1",,"N")=="S"
					LocxInsDes(aH,aC)
				Endif
		Endif	
		MaColsToFis(aH,aC,,"MT100",lRecalc,lVisual)
		If Type("oGetDados")=="O"
			oGetDados:nMax:=Len(aC)
		Endif
	EndIf	
	Else
		MaColsToFis(aH,aC,,"MT100",lRecalc,lVisual)	
	Endif
	If lFacImport
		MaFisAlt('NF_SERIENF',cSerie) //Forzar a serie na MATXFIS paar que seja gravado corretamente
		If SF1->F1_TIPO_NF$"9"
			MaFisAlt('NF_FRETE',0)
			MaFisAlt('NF_SEGURO',0)
			MaFisAlt('NF_DESPESA',SF1->F1_DESPESA)
			MaFisAlt('NF_DESCONTO',SF1->F1_DESCONT)		
		ElseIf SF1->F1_TIPO_NF $ "AB"
			MaFisAlt('NF_DESPESA',0)
		Else
			MaFisAlt('NF_DESPESA',0)
			MaFisAlt('NF_FRETE',0)
		Endif
		Eval(bDoRefresh)
	Endif
EndIf //lRet (1)
	
Return(lRet)
 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BUSCAIDENTB6  º Leandro C.G. ³Microsiga º Data ³  16/01/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca o campo XX_IDENB6 na Nota Original para uma Devolucaoº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Parametros
cAliasI - Alias do Item da NF de Devolucao

Obs.: Campos referentes ao Alias devem estar declarados em variaveis de memoria

*/

Function BuscaIdentB6(cAliasI)
                                   
Local cIdentB6 := "" 																		//Codigo sequencial no arquivo SB6                               
Local cAliasO  := IIf(!Empty(cAliasI),IIf(cAliasI=="SD1","SD2","SD1"),"")				//Alias do item da Nota de Origem
Local cPref		:= IIf(!Empty(cAliasI),"M->"+PrefixoCpo(cAliasI),"")                            
Local cCF		:= IIf(!Empty(cAliasI),IIf(cAliasI=="SD1","_FORNECE","_CLIENTE"),"")	//Complemento dos campos de acordo com cliente ou fornecedor para nota de devolucao
Local cCFo		:= IIf(!Empty(cAliasI),IIf(cAliasI=="SD1","_CLIENTE","_FORNECE"),"")	//Complemento dos campos de acordo com cliente ou fornecedor para nota de origem
Local cNfOri,cSeriOri,cItOri,cCliFor,cCod,cLoja  											//Conteudo de Campos para posicioanr a Nota Original

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o TES e de Devolucao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cAliasI) .And. (cAliasI == "SD1" .Or. cAliasI == "SD2") .And.;
	Posicione('SF4',1,xFilial('SF4')+&(cPref+"_TES"),'F4_PODER3') == "D"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montando campos necessarios para chave de posicionamento da nota original³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cNfori 		:= &(cPref+"_NFORI") 	+ Space(TamSX3(PrefixoCpo(cAliasO)+"_DOC")[1]-Len(&(cPref+"_NFORI")))
   cSeriOri 	:= &(cPref+"_SERIORI") 	+ Space(TamSX3(PrefixoCpo(cAliasO)+"_SERIE")[1]-Len(&(cPref+"_SERIORI")))
	cCliFor     := &(cPref+cCF) 			+ Space(TamSX3(PrefixoCpo(cAliasO)+cCFo)[1]-Len(&(cPref+cCF)))
	cLoja 		:= &(cPref+"_LOJA")	  	+ Space(TamSX3(PrefixoCpo(cAliasO)+"_LOJA")[1]-Len(&(cPref+"_LOJA")))
	cCod 			:= &(cPref+"_COD")		+ Space(TamSX3(PrefixoCpo(cAliasO)+"_COD")[1]-Len(&(cPref+"_COD")))
	cItOri 		:= &(cPref+"_ITEMORI")	+ Space(TamSX3(PrefixoCpo(cAliasO)+"_ITEM")[1]-Len(&(cPref+"_ITEMORI")))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posicionando a Nota Original³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	&( cAliasO + "->(DBSetOrder(" + IIf(cAliasO=="SD1","1","3") + "))" )
	If &(cAliasO+"->(MSSeek('"+xFilial(cAliasO)+cNfOri+cSeriOri+cCliFor+cLoja+cCod+cItOri+"',.F.))")
		cIdentB6 := &(cAliasO+"->"+PrefixoCpo(cAliasO)+"_IDENTB6")
	EndIf		
EndIf

Return(cIdentB6)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CARREGABOTOES ºLeandro C.G.  ³Microsiga º Data ³  05/02/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os botoes necessarios para a tela de acordo com o tipo º±±
±±º			 ³de Nota Fiscal junto as suas respectivas funcoes			 	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MONTACFGNF                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Parametros
nTipo    - tipo de nota fiscal
*/

Function CarregaBotoes(nTipo)

Local bPMSDlgNF	:= {|| PmsDlgNF(aRotina[__nOpcx][4],&("M->"+cP3+"DOC"),&("M->"+cP3+"SERIE"),&("M->"+cP3+IIf(cP3=="F1_","FORNECE","CLIENTE")),&("M->"+cP3+"LOJA"),aCfgNF[ScTipoDoc])} // Chamada da Dialog de Gerenc. Projetos
Local aRet		:= {}
Local lRet      := .F.
Local cTipDoc   := ""

Do Case
	                                      
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Botoes para Notas de Entrada quando nao for devolucao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case StrZero(nTipo,2) $ "10|60"
		AAdd(aRet ,	{'PEDIDO'		,{|| lReajuste:=.T.,LxA103ForF4(),ModxAtuObj()}	,STR0077,"3"	}) //'Pedidos de Compras [F5]'
		AAdd(aRet ,	{'PEDIDO'		,{|| lReajuste:=.T.,LxA103ItemPC()}					,STR0078,"3"	})	 //'Pedidos de Compras( por item ) [F6]'
		AAdd(aRet , {'RECALC'		,{|| lConsLoja:=!Empty(cLoja),LxA103NFORI()}		,STR0085,"3"	}) //'Nota Fiscal Original ( Devolucao/Beneficiamento ) [F7]'
		If StrZero(nTipo,2) $ "10"
			AAdd(aRet , {'AUTOM'			,{|| lRet:=SCMToNF()}									,GetDescRem()+STR0079,"3"	})  //'Remitos [F8]'
		Endif

		AAdd(aRet ,	{'S4WB013N'		,{|| MontaRATCC()}                 					,STR0080,"3"	}) //'Rateio por Centro de Custo [F9]'

		If IntePms() .And.!IsRemito(1,"'"+StrZero(nTipo,2)+"'")
			Aadd(aRet	   ,{'PROJETPMS'		,{|| Eval(bPmsDlgNF)}									,STR0083,"" }) //'Gerenciamento de Projetos [F10]'
		EndIf
	Case StrZero(nTipo,2) $ "08|09|12|62"
		Aadd(aRet	   ,{'S4WB013N'			,{|| MontaRATCC()}                 					,STR0080,"3"	}) //'Rateio por Centro de Custo [F9]'
		If StrZero(nTipo,2) $ "08|09"
	  		AAdd(aRet      ,{'CONTAINR'	,   {|| LxN466ForF6(nTipo),}	,STR0221,"3"	}) //"Prorrateo del custo de los productos <F6>"
	  	EndIf	
		If IntePms().And. !IsRemito(1,"'"+StrZero(nTipo,2)+"'")
			Aadd(aRet	   ,{'PROJETPMS'		,{|| Eval(bPmsDlgNF)}									,STR0083,""   	}) //'Gerenciamento de Projetos [F10]'
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Botoes para Notas de Entrada quando for devolucao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case StrZero(nTipo,2) $ "04|05|51|53"
      If  !(StrZero(nTipo,2) $ '51/53')
			Aadd(aRet	   ,{'AUTOM'		,{|| lRet:=SCMToNF()}										,GetDescRem()+STR0088,"3"	})  //'Remitos [F6]'
      Endif
		Aadd(aRet	   ,{'RECALC'		,{|| lConsLoja:=!Empty(cLoja),LxA103NFORI()}			,STR0085,"3"	}) //'Nota Fiscal Original ( Devolucao/Beneficiamento ) [F7]'
  		Aadd(aRet	   ,{'NOVACELULA'	,{|| A103LoteF4()}												,STR0086,"3"	}) //'Lotes Disponiveis [F8]'
		Aadd(aRet	   ,{'S4WB013N'	,{|| MontaRATCC()}                 					,STR0080,"3"	}) //'Rateio por Centro de Custo [F9]'
		If IntePms().And. !IsRemito(1,"'"+StrZero(nTipo,2)+"'")
			Aadd(aRet	   ,{'PROJETPMS'	,{|| Eval(bPmsDlgNF)}										,STR0083,""	})	 //'Gerenciamento de Projetos [F10]'
		EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Botoes para Notas de Saida quando nao for Devolucao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case StrZero(nTipo,2) $ "01|02|03|11|50|52|54"
		cTipDoc := IIf(StrZero(nTipo,2)=="01","N",IIf(StrZero(nTipo,2)$"02|03","C","B"))
		AAdd(aRet		,{'RECALC'		, 	{|| LocxStock('1',"M->D2_QUANT") },STR0122,"3"	})		//Consulta ao Estoque [F4]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Botoes para Notas de SAIDA   que sejam devolucoes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case StrZero(nTipo,2) $ "06|07|61"
		AAdd(aRet		,{'PLNPROP'		,	{|| LocXStock('2','M->D2_QUANT')	 },STR0122,"3"	})		//Consulta ao Estoque [F4]
		AAdd(aRet		,{'RECALC'		,	{|| LocXStock('2','M->D2_NFORI')	 },STR0085,"3"	})		//"Nota Fiscal Original [F7]"
		If StrZero(nTipo,2) $ "06/07" 
	  		AAdd(aRet       ,{'CONTAINR'	,   {|| LxN466ForF6(nTipo),}	,STR0221,"3"	}) //"Prorrateo del custo de los productos <F6>"
		EndIf
	Case StrZero(nTipo,2) $ "13"
		AAdd(aRet ,	{'CONTAINR'		,{|| LocXNfDesp(2)	}	,STR0141+STR0087,"3"	}) //'Facturas de entrada [F4]'
		Aadd(aRet ,	{'S4WB013N'		,{|| MontaRATCC()	}	,STR0080,"3"	}) //'Rateio por Centro de Custo [F9]'
		If IntePms().And. !IsRemito(1,"'"+StrZero(nTipo,2)+"'")
			Aadd(aRet	   ,{'PROJETPMS'		,{|| Eval(bPmsDlgNF)}									,STR0083	}) //'Gerenciamento de Projetos [F10]'
		EndIf
	Case StrZero(nTipo,2) $ "14"
		AAdd(aRet ,	{'CONTAINR'		,{|| LocXNfDesp(1)	}	,STR0141+STR0087,"3"	}) //'Facturas de entrada [F4]'
		Aadd(aRet ,	{'S4WB013N'		,{|| MontaRATCC()	}	,STR0080,"3"	}) //'Rateio por Centro de Custo [F9]'
		If IntePms().And. !IsRemito(1,"'"+StrZero(nTipo,2)+"'")
			Aadd(aRet	   ,{'PROJETPMS'		,{|| Eval(bPmsDlgNF)}									,STR0083	}) //'Gerenciamento de Projetos [F10]'
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Botoes para Retorno simbolico(CONSIGNACAO)       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case StrZero(nTipo,2) $ "63"
		Aadd(aRet	   ,{'RECALC'		,{|| lConsLoja:=!Empty(cLoja),LxA103NFORI()}			,STR0085,"3"	}) //'Nota Fiscal Original ( Devolucao/Beneficiamento ) [F7]'
  		Aadd(aRet	   ,{'NOVACELULA'	,{|| A103LoteF4()}											,STR0086,"3"	}) //'Lotes Disponiveis [F8]'

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Botoes para Entrada Transferencia                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case StrZero(nTipo,2) $ "64"
		Aadd(aRet	   ,{'RECALC'		,{|| NfTrfOri(M->F1_FILORIG) }		,DESCREM+STR0166,"3"	}) //
EndCase

Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CARREGATECLAS ºLeandro C.G.  ³Microsiga º Data ³  05/02/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define todas as teclas com suas respectivas funcoes de 	  º±±
±±º			 ³acordo com o tipo de Nota Fiscal							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MONTACFGNF                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Parametros
nTipo    - tipo de nota fiscal
*/
Function CarregaTeclas(nTipo)
Local bPMSDlgNF	:= {|| PmsDlgNF(aRotina[__nOpcx][4],&("M->"+cP3+"DOC"),&("M->"+cP3+"SERIE"),&("M->"+cP3+IIf(cP3=="F1_","FORNECE","CLIENTE")),&("M->"+cP3+"LOJA"),aCfgNF[ScTipoDoc])} // Chamada da Dialog de Gerenc. Projetos
Local aRet		:={}
Local bTeclaF4	:= {|| NIL } 			//Bloco de codigo para tecla F4

Do Case
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Teclas para Notas de Entrada que nao sejam devolucoes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case StrZero(nTipo,2) $ "08/09/10/12/60"
		cPet := LocxPEt(19)
		bTeclaF4 := IIf(!Empty(cPEt),{ || ExecTemplate(cPEt,.F.,.F.)},{|| A103F4()})
		cPe	:=	LocxPE(19)
		bTeclaF4 := IIf(!Empty(cPE),{ || ExecBlock(cPE,.F.,.F.)},{|| A103F4()})
		If StrZero(nTipo,2) $ "08/09"     
	   	   	AAdd(aRet 		,{VK_F6     ,{|| LxN466ForF6(nTipo) },"3"	}) //'Nota Fiscal de Credito/Debito NCI/NDP [F6]'			
	   	EndIf   	
		If StrZero(nTipo,2) $ "10/60"
			AAdd(aRet		,{VK_F4		, bTeclaF4                   ,"3"})					//Consulta de Pedidos de Compra em Aberto
			AAdd(aRet		,{VK_F5		,{|| LxA103ForF4() 				} ,"3"})						//Pedido de compra
			AAdd(aRet		,{VK_F6		,{|| LxA103ItemPC() 			} ,"3"})						//Pedido de Compra por Item 
			AAdd(aRet 		,{VK_F7		,{|| lConsLoja:=!Empty(cLoja),LxA103NFORI() }	,"3"}) //'Nota Fiscal Original ( Devolucao/Beneficiamento )'
			If !StrZero(nTipo,2) $ "60"
		 		AAdd(aRet		,{VK_F8		,{|| SCMToNF() 			} ,"3"})		//'Remitos'
			Endif
		Endif

		AAdd(aRet		,{VK_F9		,{|| MontaRATCC() 			} ,"3"})		//Rateio por Centro de Custo

		If IntePms().And.!IsRemito(1,"'"+StrZero(nTipo,2)+"'")
			AAdd(aRet	,{VK_F10	,{|| Eval(bPmsDlgNF)		}})		//Gerenciamento de Projetos
		EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Teclas para Notas de Entrada que sejam devolucoes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case StrZero(nTipo,2) $ "04|05|51|53"
		AAdd(aRet,{VK_F7 ,{|| LxA103NFORI() 					} ,"3"})		//Notas Orignais da Devolucao
		AAdd(aRet,{VK_F8 ,{|| A103LoteF4() 					} ,"3"})		//Lotes Disponiveis
      If  !(StrZero(nTipo,2) $ '51/53')
			AAdd(aRet,{VK_F6 ,{|| lRet:=SCMToNF()			} ,"3"})		//'Remitos'
		Endif
		AAdd(aRet		,{VK_F9		,{|| MontaRATCC() 			} ,"3"})		//Rateio por Centro de Custo
		If IntePms().And. !IsRemito(1,"'"+StrZero(nTipo,2)+"'")
			AAdd(aRet	,{VK_F10	,{|| Eval(bPmsDlgNF)		} })		//Gerenciamento de Projetos
		EndIf
		If IntTms()
			AAdd(aRet	,{VK_F11	,{|| A103RatVei() 		} ,"3"})		//Rateio por Veiculo/Viagem - <F11>
		EndIf                                                 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Teclas para Notas de SAIDA                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case StrZero(nTipo,2) $ "01|02|03|11|50|52|54"
		AAdd(aRet	,{VK_F4	,{|| LocxStock('1') },"3"})		//Consulta ao Estoque 
		AAdd(aRet	,{VK_F8	,{|| LocxStock('3') },"3"})		//Consulta Lote e localizacao
		If IntePms() .And.!IsRemito(1,"'"+StrZero(nTipo,2)+"'")
			AAdd(aRet	,{VK_F10	,{|| Eval(bPmsDlgNF)		} })		//Gerenciamento de Projetos
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Teclas para Notas de Saida que sejam devolucoes  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case StrZero(nTipo,2) $ "06|07|61"
		AAdd(aRet	,{VK_F4	,{|| LocxStock('1',"M->D2_QUANT") },"3"})		//Consulta ao Estoque
		If StrZero(nTipo,2) $ "06/07" 
	   	   	AAdd(aRet   ,{VK_F6 ,{|| LxN466ForF6(nTipo) },"3"	}) //'Nota Fiscal de Credito/Debito - NCP/NDI [F6]'
   	   	EndIf
		AAdd(aRet	,{VK_F7	,{|| LocXStock('2',"M->D2_NFORI") },"3"})		//NF Original
		AAdd(aRet	,{VK_F8	,{|| LocxStock('3') },"3"})		//Consulta Lote e localizacao
		If IntePms() .And.!IsRemito(1,"'"+StrZero(nTipo,2)+"'")
			AAdd(aRet	,{VK_F10	,{|| Eval(bPmsDlgNF)		} })		//Gerenciamento de Projetos
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Teclas para Notas de DESPESAS DE IMPORTACAO      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case StrZero(nTipo,2) $ "13"
		AAdd(aRet ,	{VK_F4	,{|| LocXNfDesp(2) },"3"}) 					//'Despesas de importacao'
		AAdd(aRet ,	{VK_F9	,{|| MontaRATCC() },"3"})		//Rateio por Centro de Custo
		If IntePms().And.!IsRemito(1,"'"+StrZero(nTipo,2)+"'")
			AAdd(aRet	,{VK_F10	,{|| Eval(bPmsDlgNF)		} })		//Gerenciamento de Projetos
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Teclas para Notas de conhecimento de frete       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case StrZero(nTipo,2) $ "14"
		AAdd(aRet ,	{VK_F4	,{|| LocXNfDesp(1) },"3"}) 					//'Despesas de importacao'
		AAdd(aRet ,	{VK_F9	,{|| MontaRATCC() },"3"})		//Rateio por Centro de Custo
		If IntePms().And.!IsRemito(1,"'"+StrZero(nTipo,2)+"'")
			AAdd(aRet	,{VK_F10	,{|| Eval(bPmsDlgNF)		} })		//Gerenciamento de Projetos
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Teclas para retorno simbolico (consignacao)      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case StrZero(nTipo,2) $ "63"
		AAdd(aRet,{VK_F7 ,{|| LxA103NFORI()     } ,"3"})		//Notas Orignais da Devolucao
		AAdd(aRet,{VK_F8 ,{|| A103LoteF4()    } ,"3"})		//Lotes Disponiveis

	Case StrZero(nTipo,2) $ "64"
		Aadd(aRet	   ,{VK_F4		,{|| NfTrfOri(M->F1_FILORIG) } ,"3" }) // Remitos de Transferencia

EndCase 

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CarregaAtualizaº              ³Microsiga º Data ³  21/01/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ 			                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametro aAtualiza³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#Define SlCtbilOL  1
#Define SlAtuEstq  2
#Define SlAtuFina  3
#Define SlAtuImp   4
#Define SlAtuLF    5
#Define SlConsist  6

*/

Function CarregaAtualiza(nTipo,lTela)
Local aRet:=Array(SnMaxAtua)
If nTipo < 50 //Notas fiscais
	aRet[SlCtbilOL]:= .T.//lTela
	aRet[SlAtuEstq]:= .T.
	aRet[SlAtuFina]:= .T.
	aRet[SlAtuImp] := .T.
	aRet[SlAtuLF]  := .T.
	aRet[SlConsist]:= !(lTela)
Else //Remitos
	aRet[SlCtbilOL]:= .T.//lTela
	aRet[SlAtuEstq]:= .T.
	aRet[SlAtuFina]:= .F.
	aRet[SlAtuImp] := .F.
	aRet[SlAtuLF]  := .F.
	aRet[SlConsist]:= !(lTela)
Endif
Return(aRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NFRATEIOCC    º Leandro C.G. ³Microsiga º Data ³  21/01/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava rateios por centro de custo para um item de uma NF    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO	                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Parametros
aRatCC		- array contendo os rateios de cada item
			  [1] - Item da Nota Fiscal	
			  [2] - Itens de Rateios por centro de custo
nOpc		- indicador inclusao ou exclusao -- Default 1
  			  (1) - inclusao
  			  (2) - exclusao
aCusto		- Custo de todos os itens em todas as moedas
			  [1] - Custo moeda1
			  [2] - Custo moeda2
			  [3] - Custo moeda3
			  [4] - Custo moeda4
			  [5] - Custo moeda5
_lGeraLanc	- Indica se deve gerar lancamento contabil
*/

Function NfRateioCC(aRatCC,nOpc,aCusto,nItem)

Local aArea  		:= GetArea()
Local nI							//flag para loop's
Local aRecSDE		:= {}			//array contendo numero dos registros do SDE que devem ser excluidos
Local lRet			:= .T.			//Indica consistencia da funcao
Local aHeaderSDE	:= {}			//Aheader sobre o arquivo de rateios por nota fiscal
Local aPars	   		:= {}			//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())
Default nOpc 		:= 1               

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Esta variavel define se dentro da rotina Lxa103SD1AtuSDE, deve gerar os lancamentos contabeis ou nao³
//³Neste caso, como na rotina de nota fiscal existe uma rotina que gera todos os lancamentos		 ³
//³contabeis referentes a uma Nota Fiscal, nao pode ser gerado nenhum lancamento em outra funcao     ³
//³Funcao que gera os lancamentos contabeis : CtbilNF											 	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lGeraLanc   := .F.			
             
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo Parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"aRatCC"	, aRatCC	, SpEmpty				} )
lRet := LocxParam("NFRATEIOCC",aPars)
Aeval(aRatCC, { |x| Asize(x, 2) } )

If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader para utilizacao na gravacao do SDE       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DBSelectArea("SX3")
	DBSetOrder(1)
	MsSeek("SDE")
	While !EOF() .And. (X3_ARQUIVO == "SDE")
		If X3uso(X3_USADO) .And. cNivel >= X3_NIVEL
			AADD(aHeaderSDE,{ 	Trim(x3titulo())	,X3_CAMPO	,X3_PICTURE	,;
								X3_TAMANHO			,X3_DECIMAL	,X3_VALID	,;
								X3_USADO			,X3_TIPO	,X3_ARQUIVO	,;
								X3_CONTEXT 										} )
		EndIf
		DBSkip()
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica inclusao ou exclusao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Lxa103SD1AtuSDE(nOpc,aRatCC,aRecSDE,aHeaderSDE,aCusto)
	
EndIf //lRet (1)
	                         
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NfGravaCusto  º Leandro C.G. ³Microsiga º Data ³  21/01/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca custo para um item de uma Nota Fiscal			      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO	                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Parametros
cAliasI		- Alias referente ao item da Nota Fiscal (SD1/SD2)
cTipDoc 	- Tipo de documento da Nota Fiscal
			  N - Normal ; C - Complemento ; D - Devolucao ; B - Beneficiamento
nItem		- Item da Nota Fiscal (n - linha do aCols) -- usado apenas quando cAliasI == "SD1"

oBS.:
Considera que os aqruivos de itens da Nota Fiscal e TES estao posicionados no registro correto

*/

Function NfGravaCusto(cAliasI,cTipDoc,nItem)
             
Local aCusto 	:= {}			//array contendo o custo do item nas moedas correntes
Local aEnvcus	:= {}
Local lRet 		:= .T.			//Indica consistencia da funcao
Local aPars	    := {}			//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())

Private aDupl:={}				//Utiizada na funcao a103Custo e precisava ser declarada                 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo Parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars		, {"cAliasI"	, cAliasI	, Sp2String	, "SD1"	, "SD2"	} )
Aadd(aPars		, {"cTipDoc"	, cTipDoc	, SpEmpty					} )
If cAliasI == "SD1" .And. (Empty(nItem) .Or. nItem <= 0)
	Aadd(aPars	, {"nItem"		, nItem		, SpEmpty					} )
EndIf                                                                      
lRet := LocxParam("NFGRAVACUSTO",aPars)
                
If lRet //(1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Armazena o custo em todas as moedas e Grava Custo na Nota Fiscal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cAliasI == "SD1"
		nTaxa		:= SF1->F1_TXMOEDA
		nMoedaNF	:= SF1->F1_MOEDA
		aCusto := Lxa103Custo(nItem)
		If !GravaCusNF(cAliasI,aCusto)
			lRet := .F.
		EndIf
	Else
		nTaxa		:= SF2->F2_TXMOEDA
		nMoedaNF	:= SF2->F2_MOEDA
		If nMoedaNF <= 1
			nTaxa	:=	0
		Endif	
		aEnvCus :=	{	SD2->D2_TOTAL		,;
						SD2->D2_VALIPI		,;
						SD2->D2_VALICM		,;
						SF4->F4_CREDIPI		,;
						SF4->F4_CREDICM		,;
						SD2->D2_NFORI		,;
						SD2->D2_SERIORI		,;
						SD2->D2_COD			,;
						SD2->D2_LOCAL		,;
						SD2->D2_QUANT		,;
						If(SF4->F4_IPI=='R',SD2->D2_VALIPI,0)		}
		aCusto  := PegaCMAtu(SD2->D2_COD,SD2->D2_LOCAL,If(SF4->F4_PODER3=="D","D",cTipDoc),aEnvCus,cTipDoc=="D")
		aCusto  := GravaCusD2(aCusto,If(SF4->F4_PODER3=="D","D",cTipDoc))
	EndIf
	
EndIf //lRet (1)
	
Return(aCusto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATUDIFCUSREM  º Leandro C.G. ³Microsiga º Data ³  24/01/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Quando for classificacao de remito, atualiza o custo 	     º±± 
±±º			 ³original de acordo com o custo da movimentacao atual		  º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ATUSCMNF	                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aCusto : Array com os custos da nota fiscal.               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
     
Parametros

Obs.: Considera que os arquivos SF1 e SD1 do remito esta posicionado no registro correto

*/

Function AtuDifCusREM(aCusto,nQuant,nSigno,lAbreSF1)
                                  
Local nQtdMoeda:= 5						//Numero de moedas utilizadas no sistemas
Local aCM   	:= Array(nQtdMoeda)		//Custo medio atualizado em todas as moedas para atualizacao do SB2
Local aCunitREM:= Array(nQtdMoeda)		//Custo unitario na movimentacao original em todas as moedas
Local aValDif  := Array(nQtdMoeda)
Local aVatuB2  := Array(nQtdMoeda)
Local aCmB2    := Array(nQtdMoeda)
Local dData		
Local nMoeda   
Local nTxMoeda 
Local cAliasSF1 := "SF1"		
DEFAULT lAbreSF1	:=	.T.
If lAbreSF1
	If Select("__LOCXSF1") == 0
		ChkFile("SF1",.F.,"__LOCXSF1")
	Else
		dbSelectArea("__LOCXSF1")
	Endif
	cAliasSF1	:=	"__LOCXSF1"
Endif
(cAliasSF1)->(DbSetOrder(1))
(cAliasSF1)->(MSSeek(xFilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_TIPO))

//Data da movimentacao original
dData		:= IIf(!Empty((cAliasSF1)->F1_DTDIGIT),(cAliasSF1)->F1_DTDIGIT,(cAliasSF1)->F1_EMISSAO)
//Moeda referente a movimentacao original
nMoeda   := IIf(!Empty((cAliasSF1)->F1_MOEDA).And.(cAliasSF1)->F1_MOEDA>0,(cAliasSF1)->F1_MOEDA,1)
//Taxa da moeda da movimentacao original na data da movimentacao
nTxMoeda := IIf(nMoeda == 1 ,1,If(!Empty((cAliasSF1)->F1_TXMOEDA).And.(cAliasSF1)->F1_TXMOEDA>0,(cAliasSF1)->F1_TXMOEDA,RecMoeda(dData,nMoeda)))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posicionando SB2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DBSelectArea("SB2")
MSSeek(xFilial()+SD1->D1_COD+SD1->D1_LOCAL)
If EOF()
	CriaSB2(SD1->D1_COD,SD1->D1_LOCAL)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Buscando o custo original da movimentacao em todas as moedas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aeval(aCunitREM	, {|x,y| aCunitREM[y] := xMoeda(SD1->D1_CUSORI,1,y,dData,,,If(y=nMoeda,nTxMoeda,Nil)) / SD1->D1_QUANT 					} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tirar o custo da quantidade a ser corrigida, do DB2 e do remito, com o custo original     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aeval(aVatuB2	, {|x,y| aVatuB2[y] := &("SB2->B2_VATU"+AllTrim(Str(y))) - (aCunitREM[y] * nQuant *nSigno)  	} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizando valor total e custo medio em todas as moedas no arquivo SB2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("SB2",.F.)
Aeval(aVatuB2	, {|x,y| &("SB2->B2_VATU"	+AllTrim(Str(y))	+" := "+AllTrim(Str(x)) )	} )
//Aeval(aCmB2		, {|x,y| &("SB2->B2_CM"		+AllTrim(Str(y))	+" := "+AllTrim(Str(x)) )	} )
MsUnlock()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizando o valor do custo da movimentacao original³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("SD1", .F.)
Aeval(aCunitREM	, {|x,y| &("SD1->D1_CUSTO"+IIf(y==1,"",AllTrim(Str(y)))+" -= "+AllTrim(Str(nSigno*aCunitREM[y]*nQuant)) ) } )
MsUnlock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Somar o novo custo da quantidade corrigida , do SB2 e do remito, com o custo novo         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aeval(aVatuB2	, {|x,y| aVatuB2[y] := &("SB2->B2_VATU"+AllTrim(Str(y))) + (aCusto[y] * nQuant *nSigno)  	} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificando o novo custo medio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aeval(aCmB2		, {|x,y| aCmB2[y] := IIf(aVatuB2[y]>0,aVatuB2[y] / SB2->B2_QATU,0)	} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizando valor total e custo medio em todas as moedas no arquivo SB2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("SB2",.F.)
Aeval(aVatuB2	, {|x,y| &("SB2->B2_VATU"	+AllTrim(Str(y))	+" := "+AllTrim(Str(x)) )	} )
Aeval(aCmB2		, {|x,y| &("SB2->B2_CM"		+AllTrim(Str(y))	+" := "+AllTrim(Str(x)) )	} )
MsUnlock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizando o valor do custo da movimentacao original³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("SD1", .F.)
Aeval(aCusto   	, {|x,y| &("SD1->D1_CUSTO"+IIf(y==1,"",AllTrim(Str(y)))+" += "+AllTrim(Str(nSigno*aCusto[y]*nQuant)) ) } )
MsUnlock()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RetValor  ºLeandro C.G. ³Microsiga     º Data ³  24/01/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Posiciona uma arquivo devolvendo o valor de acordo com a   º±±
±±º          ³formula enviada como parametro. Reposiciona os arquivos na  º±±
±±º			 ³saida da rotina											  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Parametros
cAlias		- Alias do arquivo que deve ser posiionado
nOrdem		- Indice do arquivo
cExpr		- Expressao para posicionar o arquivo
cFormula	- Formula que sera executada apos posicionamento do arquivo
cTipo		- Tipo do conteudo do resultado da formula. Se este parametro for passado mesmo que o resultado da formula seja nulo, retorna um valor valido segundo suas propriedades
			("C") - caractere
			("A") - Array
			("N") - Numerico
			("L") - Logico (boolean)
lTpSeek		- Se refere ao Seek realizado pelo parametro cExpr. MSSeek( ...., lTpSeek) Default .F.
*/

Function RetValor(aAlias,nOrdem,cExpr,cFormula,cTipo,lTpSeek)

Local aArea 		:= GetArea()
Local nRecno,nIndex,xRet

Default nOrdem  	:= 1                 
Default lTpSeek 	:= .F.

If !Empty(cAlias) 

	DbSelectArea(cAlias)
	
	nRecno := Recno()
	nIndex := IndexOrd()

	DbSetOrder(nOrdem)
	If MsSeek(cExpr, lTpSeek)
		xRet := &(cFormula)
	EndIf
                               
	IIf(nRecno>0,MSGoto(nRecno),)
	IIf(nIndex>0,DBSetOrder(nIndex),)

	RestArea(aArea)
	
EndIf

If Empty(xRet) .And. !Empty(cTipo)
	Do Case	
		Case cTipo == "A"
			xRet := {}
		Case cTipo == "C"
			xRet := ""
		Case cTipo == "N"
			xRet := 0
		Case cTipo = "L"
			xRet := .F.	
	EndCase
EndIf

Return xRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³COMPENSANCC ºLeandro C.G. ³Microsiga   º Data ³  04/02/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Chama tela de compensacao de titulos financeiros para uma  º±±
±±º			 ³NCC            											  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GRAVANFGERAL                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Parametros
cAliasI		- Alias do arquivo de itens da Nota Fiscal
cTipoFin	- Tipo do titulo financeiro referente a nota fiscal
aPergs		- Array contendo o conteudo das perguntas feitas na tela de Nota Fiscal
			[SlAmarraca 1]	-   Incluir Amarraçäo  ? (Cli.xProd.) ou (For.xProd.)
			[SlGerCtbil 2]	-   Lancamentos On-Line?
			[SlVerCtbil 3]	- 	Mostra Lanç.Contab ?
			[SlAglutina 4]	-	Aglut Lançamentos  ?
			[SlQbraAliq 5]	-	Quebra do Rodap   ? Por Alíquota    /  Por Imposto
			[SlCtbEmiss 6]	-	Contabiliza por    ? Emissao         /  Data Base                    
			
Obs.: Considera que o arquivo de cabecalho da Nota Fiscal SF1 ja esta posicionado no registro correto

*/

Function CompensaNCC(cAliasI,cTipoFin,aPergs)
    
Local lRet  := .T.		//Retorno da funcao
Local aPars	:= {}		//Array para a funcao de validacao de parametros (Olhar funcao LocxParam())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistindo parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPars, {"cAliasI"	, cAliasI	, Sp2String	, "SD1"	, "SD2"	} )
lRet := LocxParam("COMPENSANCC",aPars)

Default aPergs   := {}
Default cTipoFin := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona SE1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DBSelectArea("SE1")
DBSetOrder(2)
If lRet 

	SX5->(DBSetOrder(1))
   SX5->(MsSeek(xFilial("SX5")+"09FAT"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Declara variaveis necessarias e chama funcao. As variaveis a serem declaradas foram retiradas³
	//³do MATA465																					³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PRIVATE cLote	:=""	// Utilizado para Contabilizacao
	PRIVATE VALOR 	:= 0 	// Utilizada para Contabilizacao
	PRIVATE nTamTit := TamSX3("E1_PREFIXO")[1]+TamSX3("E1_NUM")[1]+TamSX3("E1_PARCELA")[1]
	PRIVATE nTamTip := TamSX3("E1_TIPO")[1]
	PRIVATE nTamLoj := TamSX3("E1_LOJA")[1]
	Fa330Comp(cAliasI,,1,oMainWnd,IIf(SX5->(Found()),Trim(X5Descri()),"FAT "),"COMPENSANCC")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restaura valores dos parametros com base no aPergs³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aeval(aPergs,{|x,y| &("MV_PAR"+StrZero(y,2)) := x })

Else
	lRet := .F.
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACIONAF4    ºLeandro C.G. ³Microsiga   º Data ³  07/02/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Chama tela de compensacao de titulos financeiros para uma  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GRAVANFGERAL                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Parametros
cAliasI		- Alias do arquivo de itens da Nota Fiscal
cTipoFin	- Tipo do titulo financeiro referente a nota fiscal
aPergs		- Array contendo o conteudo das perguntas feitas na tela de Nota Fiscal
			[SlAmarraca 1]	-   Incluir Amarraçäo  ? (Cli.xProd.) ou (For.xProd.)
			[SlGerCtbil 2]	-   Lancamentos On-Line?
			[SlVerCtbil 3]	- 	Mostra Lanç.Contab ?
			[SlAglutina 4]	-	Aglut Lançamentos  ?
			[SlQbraAliq 5]	-	Quebra do Rodap   ? Por Alíquota    /  Por Imposto
			[SlCtbEmiss 6]	-	Contabiliza por    ? Emissao         /  Data Base                    
			
Obs.: Considera que o arquivo de cabecalho da Nota Fiscal SF1 ja esta posicionado no registro correto

*/
        
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MONTAPE     ºLeandro C.G. ³Microsiga   º Data ³  14/02/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega todos os pontos de entrada em suas devidas posicoesº±±
±±º			 ³de acordo com o tipo de Nota Fiscal						  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MONTACFGNF                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Parametros
nTipo    - tipo de nota fiscal
		   (1)  - Nota fiscal ou fatura de Vendas
		   (2)  - NDC
		   (3)  - NCE	   	
		   (4)  - NCC
		   (5)  - NDE
		   (6)  - ND1
		   (7)  - NCP
		   (8)  - NCI
		   (9)  - NDP
		   (10) - Nota Fiscal ou Fatura de Compras
		   (11) - Beneficiamento / Fornecedor
		   (12) - Beneficiamento / Cliente
			(13) - Remito faturamento normal
			(14) - Remito faturamento Devolucao
			(15) - Remito compras normal
			(16) - Remito compras Devolucao
*/

Function MontaPE(nTipo)

Local aRet	:= Array(SnMaxPE,2)	//Retorno da funcao		
/*								[1]	- No inicio da rotina da tela que cria a EnchoiceBar
								[2] 	- Antes de comecar a montagem da tela, aCols e aHeader
								[3]	- Apos o Ponto de entrada anterior
								[4]	- No inicio da Rotina de Gravacao
								[5] 	- Apos gravacao do Livro Fiscal
								[6]	- Permite alterar o valor da duplicata
								[7]	- Integracao com o Celerina, depois de gravar a Nota fiscal
								[8]	- Apos gravacao do arquivo de cabecalho da Nota e todas as atualizacoes referentes a este arquivo
								[9]	- Apos gravacao do arquivo de cabecalho da Nota e antes das atualizacoes referentes a este arquivo
								[10]	- Apos atualizacoes do arquivo SB2
								[11]	- Apos a gravacao da Nota Fiscal fora da transacao
								[12]	- Na atualizacao do arquivo SC9
								[13]	- Retorna a quantidade da segunda unidade de medida
								[14]	- Apos a gravacao do SD1 e todas as atualizacoes referentes a este arquivo
								[15]	- Apos a gravacao do SD1 
								[16]	- Apos as validacoes da rotina TudOk
								[17]	- Apos as validacoes de cada item (LinOk)
								[18]	- Apos a gravacao do arquivo financeiro
								[19]	- Tecla F4 - Pedidos de Compra em Aberto
								[20]	- Permite alterar a condicao de pagamento
								[21]	- Altera os vencimentos da duplicata
								[22]	- Deixa alterar a data inicial da condicao de pagamento
								[23]	- Alteracao do numero e prefixos do aqruivo financeiro
								[24]	- Apos confirmar o numero da Nota Fiscal
								[25]	- Apos a geracao das comissoes
								[26]	- Num sei
								[27]	- Num sei
								[28]	- Num sei
								[29]	- Num sei
								[30]	- Depois de definir os campos obrigatorios (generico)
								.:sempre que for incluido um ponto de entrada sera preciso altera o "Define" no inicio do fonte de nome "SnMaxPE"
*/

Default nTipo := 0

For nX:=1	To SnMaxPE
	aRet[nX][1]	:=	""
	aRet[nX][2]	:=	"LOCXPE"+StrZero(nX,2)
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando os pontos de entrada de acordo com o tipo da Nota³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case

	Case nTipo == 1                       	
		aRet[04][1]	:= "M460PROC"	;	aRet[08][1]	:= "SF2460I"
		aRet[09][1]	:= "MTASF2"		;	aRet[10][1]	:= "GRVCOSB2"	
		aRet[11][1]	:= "A467GRAV"	;	aRet[12][1]	:= "SC6460X"
		aRet[13][1]	:= "MSD2UM2"	;	aRet[14][1]	:= "MSD2460" 	
		aRet[21][1]	:= "ME4_COND"	;	aRet[22][1]	:= "M460COND"	
		aRet[24][1]	:= "M460NUM"  	;	aRet[25][1]	:= "FA440COM"	
		aRet[26][1]	:= "MS520VLD"	;	aRet[27][1]	:= "SF2520E"  
		aRet[31][1]	:= "M467SQNF" 	;	aRet[32][1]	:= "M467FILT"  
		aRet[36][1]	:= "A467VEN"  

	Case nTipo == 2
		aRet[04][1]	:= "M460PROC"  ;	aRet[05][1]	:= "M465SF3D"	
		aRet[08][1]	:= "M465SF2"   ;	aRet[09][1]	:= "MTASF2"		
		aRet[10][1]	:= "GRVCOSB2"	;	aRet[11][1]	:= "A467GRAV"	
		aRet[12][1]	:= "SC6460X"  	;	aRet[13][1]	:= "MSD2UM2"	
		aRet[14][1]	:= "M465SD2"	;	aRet[16][1]	:= "M465BOK"
		aRet[21][1]	:= "ME4_COND"	;	aRet[22][1]	:= "M460COND"	
		aRet[24][1]	:= "M460NUM"  	;	aRet[25][1]	:= "FA440COM"	
		aRet[26][1]	:= "MS520VLD"	;	aRet[27][1]	:= "SF2520E"
		aRet[31][1] := "M465SQNF"	;	aRet[32][1] := "M465FILT"  
		aRet[36][1]	:= "A467VEN"  
	Case nTipo == 3
		aRet[04][1]	:= "M460PROC"  ;	aRet[05][1]	:= "M465SF3D"	
		aRet[08][1]	:= "M465SF2"   ;	aRet[09][1]	:= "MTASF2"		
		aRet[10][1]	:= "GRVCOSB2"	;	aRet[11][1]	:= "A467GRAV"	
		aRet[12][1]	:= "SC6460X"  	;	aRet[13][1]	:= "MSD2UM2"	
		aRet[14][1]	:= "M465SD2"	;	aRet[16][1]	:= "M465BOK"
		aRet[21][1]	:= "ME4_COND"	;	aRet[22][1]	:= "M460COND"	
		aRet[24][1]	:= "M460NUM"  	;	aRet[25][1]	:= "FA440COM"	
		aRet[26][1]	:= "MS520VLD"	;	aRet[27][1]	:= "SF2520E"
		aRet[31][1] := "M465SQNF"	;	aRet[32][1] := "M465FILT"  
		aRet[36][1]	:= "A467VEN"  

	Case nTipo == 4
		aRet[01][1] := "MT103BUT" 	;	aRet[02][1] := "MT103NFE" 	
		aRet[03][1] := "MT100F4"	;	aRet[04][1] := "MT100GRV"	
		aRet[05][1] := "M465SF3"	;	aRet[06][1] := "A103VLR"		
		aRet[07][1] := "GQREENTR"	;	aRet[08][1] := "M465SF1"
		aRet[11][1] := "MT100AGR" 	;	aRet[14][1] := "M465SD1"		
		aRet[16][1] := "M465BOK"  	;	aRet[17][1] := "MT100LOK"	
		aRet[18][1] := "MT100GE2"	;	aRet[19][1] := "A100F4CP"	
		aRet[20][1] := "A103CND2" 	;	aRet[23][1] := "MT100DP"	
		aRet[28][1] := "SD1100E"	;	aRet[29][1] := "SF1100E"		
		aRet[31][1] := "M465SQNF"	;	aRet[32][1] := "M465FILT"  
	Case nTipo == 5
		aRet[01][1] := "MT103BUT" 	;	aRet[02][1] := "MT103NFE" 	
		aRet[03][1] := "MT100F4"	;	aRet[04][1] := "MT100GRV"	
		aRet[05][1] := "M465SF3"	;	aRet[06][1] := "A103VLR"		
		aRet[07][1] := "GQREENTR"	;	aRet[08][1] := "M465SF1"
		aRet[11][1] := "MT100AGR" 	;	aRet[14][1] := "M465SD1"		
		aRet[16][1] := "M465BOK"  	;	aRet[17][1] := "MT100LOK"	
		aRet[18][1] := "MT100GE2"	;	aRet[19][1] := "A100F4CP"	
		aRet[20][1] := "A103CND2" 	;	aRet[23][1] := "MT100DP"	
		aRet[28][1] := "SD1100E"	;	aRet[29][1] := "SF1100E"		
		aRet[31][1] := "M465SQNF"	;	aRet[32][1] := "M465FILT"  
	Case nTipo == 6
		aRet[04][1]	:= "M460PROC" 	;	aRet[08][1]	:= "M466SF2"
		aRet[09][1]	:= "MTASF2"		;	aRet[10][1]	:= "GRVCOSB2"	
		aRet[11][1]	:= "A466DBTO"	;	aRet[12][1]	:= "SC6460X"
		aRet[13][1]	:= "MSD2UM2"	;	aRet[14][1]	:= "M466SD2" 	
		aRet[21][1]	:= "ME4_COND"	;	aRet[22][1]	:= "M460COND"	
		aRet[24][1]	:= "M460NUM"  	;	aRet[25][1]	:= "FA440COM"		
		aRet[26][1]	:= "MS520VLD"	;	aRet[27][1]	:= "SF2520E"
		aRet[31][1]	:= "M466SQNF"	;	aRet[32][1]	:= "M466FILT"  
		aRet[36][1]	:= "A467VEN"  
	Case nTipo == 7
		aRet[04][1]	:= "M460PROC" 	;	aRet[08][1]	:= "M466SF2"
		aRet[09][1]	:= "MTASF2"		;	aRet[10][1]	:= "GRVCOSB2"	
		aRet[11][1]	:= "A466DBTO"	;	aRet[12][1]	:= "SC6460X"
		aRet[13][1]	:= "MSD2UM2"	;	aRet[14][1]	:= "M466SD2" 	
		aRet[21][1]	:= "ME4_COND"	;	aRet[22][1]	:= "M460COND"	
		aRet[24][1]	:= "M460NUM"  	;	aRet[25][1]	:= "FA440COM"	
		aRet[26][1]	:= "MS520VLD"	;	aRet[27][1]	:= "SF2520E"
		aRet[31][1]	:= "M466SQNF"	;	aRet[32][1]	:= "M466FILT"  
	Case nTipo == 8
		aRet[01][1] := "MT103BUT" 	;	aRet[02][1] := "MT103NFE" 	
		aRet[03][1] := "MT100F4"	;	aRet[04][1] := "MT100GRV"	
		aRet[06][1] := "A103VLR"	;	aRet[07][1] := "GQREENTR"	
		aRet[08][1] := "M466SF1"  	;	aRet[11][1] := "A466CRTO"	
		aRet[14][1] := "M466SD1"	;	aRet[16][1] := "MT100TOK"
		aRet[17][1] := "MT100LOK"	;	aRet[18][1] := "MT100GE2"	
		aRet[19][1] := "A100F4CP"	;	aRet[20][1] := "A103CND2"
		aRet[23][1] := "MT100DP"	;	aRet[28][1] := "SD1100E"	
		aRet[29][1] := "SF1100E"	;	aRet[31][1] := "M466SQNF"	
		aRet[32][1]	:= "M466FILT"  
	Case nTipo == 9
		aRet[01][1] := "MT103BUT" 	;	aRet[02][1] := "MT103NFE" 	
		aRet[03][1] := "MT100F4"	;	aRet[04][1] := "MT100GRV"	
		aRet[06][1] := "A103VLR"	;	aRet[07][1] := "GQREENTR"	
		aRet[08][1] := "M466SF1"  	;	aRet[11][1] := "A466CRTO"	
		aRet[14][1] := "M466SD1"  	;	aRet[16][1] := "MT100TOK"
		aRet[17][1] := "MT100LOK"	;	aRet[18][1] := "MT100GE2"	
		aRet[19][1] := "A100F4CP"	;	aRet[20][1] := "A103CND2"
		aRet[23][1] := "MT100DP"	;	aRet[28][1] := "SD1100E"	
		aRet[29][1] := "SF1100E"	;	aRet[31][1] := "M466SQNF"	
		aRet[32][1] := "M466FILT"  
	Case nTipo == 10
		aRet[01][1] := "MT103BUT" 	; aRet[02][1] 	:= "MT103NFE" 	
		aRet[03][1] := "MT100F4"	; aRet[04][1] 	:= "MT100GRV"	
	 	aRet[06][1] := "A103VLR"	; aRet[07][1] 	:= "GQREENTR"	
	 	aRet[08][1] := "SF1100I"	; aRet[11][1]	:= "MT100AGR"	
		aRet[14][1] := "SD1100I"	; aRet[15][1] 	:= "M100GRAV" 	
		aRet[16][1] := "MT100TOK"	; aRet[17][1] 	:= "MT100LOK"	
		aRet[18][1] := "MT100GE2"	; aRet[19][1] 	:= "A100F4CP"	
		aRet[20][1] := "A103CND2"	; aRet[23][1] 	:= "MT100DP"	
		aRet[28][1]	:= "SD1100E"	; aRet[29][1] 	:= "SF1100E"	
	Case nTipo == 11
		aRet[04][1]	:= "M460PROC"	; aRet[08][1] := "SF2460I"
		aRet[09][1]	:= "MTASF2"		; aRet[10][1] := "GRVCOSB2"	
		aRet[11][1]	:= "A467GRAV"	; aRet[12][1] := "SC6460X"
		aRet[13][1]	:= "MSD2UM2"	; aRet[14][1] := "MSD2460" 	
		aRet[21][1]	:= "ME4_COND"	; aRet[22][1] := "M460COND"	
		aRet[24][1]	:= "M460NUM"	; aRet[25][1] := "FA440COM"	
		aRet[26][1]	:= "MS520VLD"	; aRet[27][1] := "SF2520E"
		aRet[31][1]	:= "M467SQNF"	; aRet[32][1] := "M467FILT"  
		aRet[36][1]	:= "A467VEN"  
	Case nTipo == 12
		aRet[01][1] := "MT103BUT" 	; aRet[02][1] := "MT103NFE" 	
		aRet[03][1] := "MT100F4"	; aRet[04][1] := "MT100GRV"	
		aRet[06][1] := "A103VLR"	; aRet[07][1] := "GQREENTR"	
		aRet[08][1] := "SF1100I"	; aRet[11][1] := "MT100AGR"	
		aRet[14][1] := "SD1100I"	; aRet[15][1] := "M100GRAV" 	
		aRet[16][1] := "MT100TOK"	; aRet[17][1] := "MT100LOK"	
		aRet[18][1] := "MT100GE2"	; aRet[19][1] := "A100F4CP"	
		aRet[20][1] := "A103CND2" 	; aRet[23][1] := "MT100DP"		
		aRet[28][1] := "SD1100E"	; aRet[29][1] := "SF1100E"		
EndCase 

Aeval(aRet, { |x,y| IIf(Empty(x),aRet[y]:="",) } )

Return(aRet)

/*
                 
.:considera que e uma nota gerada sobre o arquivo SD1 e que o mesmo esta posicionado cobre o registro correto                     

Function CarregaTms()

Local aArea   	:= GetArea()  
Local cItemCG	:= ""
Local nItRatVei := 0
Local nItRatFro := 0
Local aRatVei   := {}
local aRatFro   := {}
  
If IntTMS()
	DBSelectArea("SDG")
	dbSetOrder(3)
	If MsSeek(xFilial("SD1")+SD1->D1_NUMSEQ+SD1->D1_COD)
		If cItemSDG <> SD1->D1_ITEM  
			cItemSDG	:= SD1->D1_ITEM  							
			If Empty(SDG->DG_CODVEI) .And. Empty(SDG->DG_VIAGEM) //Verifica se o Rateio foi por Veiculo/Viagem ou por Frota
				Aadd(aRatFro,{cItemSDG,{}})
				nItRatFro++
			Else
				Aadd(aRatVei,{cItemSDG,{}})
				nItRatVei++
			EndIf    						
		EndIf                             						 
	 	Do While !Eof() .And. xFilial("SD1")+SD1->D1_NUMSEQ+SD1->D1_COD==DG_FILIAL+DG_NUMSEQ+DG_CODDES
			If Empty(SDG->DG_CODVEI) .And. Empty(SDG->DG_VIAGEM) //Verifica se o Rateio foi por Veiculo/Viagem ou por Frota
		    	Aadd(aRatFro[nItRatFro][2],{SDG->DG_ITEM, SDG->DG_TOTAL,.F.})		                    		                   
		    Else
				Aadd(aRatVei[nItRatVei][2],{SDG->DG_ITEM,SDG->DG_CODVEI, SDG->DG_VIAGEM, SDG->DG_TOTAL,.F.})		                       	 
		    EndIf   	 
	        dbSkip()
     	EndDo  
	EndIf
EndIf	

*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOCXPARAM   ºLeandro C.G. ³Microsiga   º Data ³  19/02/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua a consistencia dos parametros na entrada das funcoesº±±
±±º			 ³de acordo com o tipo de consistencia desejada				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GENERICO                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
        
Parametros
cProg		- 	nome da funcao de onde serao checados os parametros
aPars		- 	dados sobre cada paramtero que deve ser consistido
				[1]	- nome do parametro
				[2] - conteudo do parametro
				[3] - tipo da validacao                                    
				... qdo tipo de validacao for SpValor ([3] == SpValor)
					[4] valor minimo 
					[5] valor maximo
				... qdo tipo de validacao for SpLenArray ([3] == SpLenArray)
					[4] Length minimo
					[5] Length maximo
				... qdo tipo de validacao for Sp2String ([3] == Sp2String)
					[4] String 1
					[5] String 2
				... qdo o tipo de validacao for Sp4String
					[4] String 1
					[5] String 2
					[6] String 3
					[7] String 4
lMensagem	-	indica se deve mostrar ou nao mensagem de erro (Default .T.)

-------------------------			
-- TIPOS DE VALIDACOES --
-------------------------
SpEmpty		- verifica se o conteudo esta vazio
SpValor		- verifica se o valor numerico esta dentro de dois limites (maximo e minimo). Neste caso o parametro aPars 
			possuira duas posicoes especiais ([4]-limite minimo / [5]-limite maximo
SpLenArray	- verifica se o Length do array esta dentro de dois limites (maximo e minimo). Neste caso o paramteros aPars
			possuira duas posicoes especiais ([4]-limite minimo / [5]-limite maximo
Sp2String	- verifica se o conteudo e igual a uma de duas string's. Neste caso o parametro aPars possuira duas posicoes
			especiais ([4]-string1 / [5]-string2)
Sp4String	- verifica se o conteudo e igual a uma de quatro string's. Neste caso o parametro aPars possuira quatro posicoes
			especiais ([4]-string1 / [5]-string2 / [6]-string3 / [7]-string4)
SpValType	- verifica o tipo do conteudo de um parametro. Neste caso o parametro aPars possuira uma posicao especial
			([4] - tipo desejado ("A";"C";"L";"N"...)
*/

Function LocxParam(cFunc,aPars,lMensagem)

Local lRet		  := .T.					//Indica inconsistencias
Local nI									//Flag para loop's

Default lmensagem := .T.
Default aPars     := {}
Default cFunc	  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificando parametros da propria funcao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
            
 	Aeval(aPars, { |x,y| IIf(ValType(aPars[y])!="A",aPars[y]:={},),IIf(Len(x)<3,Asize(x,3),), IIf(aPars[y][3]==NIL,aPars[y][3]:=0,), IIf(aPars[y][1]==NIL,aPars[y][1]:="",) } )
               
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validando todos os parametros³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nI := 0
	For nI := 1 to Len(aPars)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Validando parametros de acordo com o tipo selecionado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do Case
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o conteudo esta vazio³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Case aPars[nI][3] == SpEmpty
				If aPars[nI][2] == NIL
					If lMensagem
						Alert(STR0010+cFunc+CRLF+STR0011+aPars[nI][1])
					EndIf
					lRet := .F.
				EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o valor numero se encontra dentro dos limites estabelecidos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Case aPars[nI][3] == SpValor
				Asize(aPars[nI],5)
				IIf(aPars[nI][4]==NIL,aPars[nI][4]:=0,)
				IIf(aPars[nI][5]==NIL,aPars[nI][5]:=0,)
				If aPars[nI][2] == NIL .Or. aPars[nI][2] < aPars[nI][4] .Or. aPars[nI][2] > aPars[nI][5]
					If lMensagem
						Alert(STR0010+cFunc+CRLF+STR0011+aPars[nI][1])
					EndIf
					lRet := .F.
				EndIf				
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica o Lenght minimo de um array³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Case aPars[nI][3] == SpLenArray
				Asize(aPars[nI],5)
				IIf(aPars[nI][4]==NIL,aPars[nI][4]:=0,)
				IIf(aPars[nI][5]==NIL,aPars[nI][5]:=0,)
				If ValType(aPars[nI][2]) != "A" .Or. ;
				   Len(aPars[nI][2]) < aPars[nI][4] .Or. Len(aPars[nI][2]) > aPars[nI][5]
					If lMensagem
						Alert(STR0010+cFunc+CRLF+STR0011+aPars[nI][1])
					EndIf
					lRet := .F.
				EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o contudo e igual a uma de duas strings      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Case aPars[nI][3] == Sp2String
				Asize(aPars[nI],5)
				IIf(aPars[nI][4]==NIL,aPars[nI][4]:="",)
				IIf(aPars[nI][5]==NIL,aPars[nI][5]:="",)
				If aPars[nI][2] == NIL .Or. (aPars[nI][2] != aPars[nI][4] .And. aPars[nI][2] != aPars[nI][5])
					If lMensagem
						Alert(STR0010+cFunc+CRLF+STR0011+aPars[nI][1])
					EndIf
					lRet := .F.
				EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o contudo e igual a uma de quatro strings      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Case aPars[nI][3] == Sp4String
				Asize(aPars[nI],7)
				IIf(aPars[nI][4]==NIL,aPars[nI][4]:="",)
				IIf(aPars[nI][5]==NIL,aPars[nI][5]:="",)
				IIf(aPars[nI][6]==NIL,aPars[nI][6]:="",)
				IIf(aPars[nI][7]==NIL,aPars[nI][7]:="",)
				If aPars[nI][2] == NIL .Or. ;
				   (aPars[nI][2] != aPars[nI][4] .And. aPars[nI][2] != aPars[nI][5] .And. aPars[nI][2] != aPars[nI][6] .And. aPars[nI][2] != aPars[nI][7])
					If lMensagem
						Alert(STR0010+cFunc+CRLF+STR0011+aPars[nI][1])
					EndIf
					lRet := .F.
				EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o tipo do contudo e do tipo desejado ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Case aPars[nI][3] == SpValType
				Asize(aPars[nI],4)
				IIf(aPars[nI][4]==NIL,aPars[nI][4]:="",)
				If ValType(aPars[nI][2]) != aPars[nI][4]
					If lMensagem
						Alert(STR0010+cFunc+CRLF+STR0011+aPars[nI][1])
					EndIf
					lRet := .F.
				EndIf

		EndCase
					
	Next nI

EndIf

Return(lRet)
                            
                                     
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SCMToNF   ºAutor  ³Alexandre           º Data ³  20020216   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Mostra os remitos que sera amarrados ao documento sendo di-º±±
±±º          ³gitado (devolucao ou NF de entrada)                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SCMToNF()
Local aRecs    := {}
Local aRet     := {}
Local aAreaSD1 := GetArea()
Local nI       := 0
Local nDescri  := 0
Local nPorDesc	:= 0
Local nItemRem := 0
Local nUm      := 0
Local nSegum   := 0
Local nCod     := 0
Local nLocal   := 0
Local nQuant   := 0
Local nRemito  := 0
Local nItem    := 0
Local nTes     := 0
Local nCF      := 0
Local nSeriRem := 0
Local nLOTEFOR := 0
Local nLOTECTL := 0
Local nNUMLOTE := 0
Local nDTVALID := 0
Local nIPI     := 0
Local nQtSegUm := 0
Local nConta   := 0
Local nCCusto  := 0
Local cTipoDoc := ""
Local cCliFor:= IIf(aCfgNF[SAliasHead]=="SF1",M->F1_FORNECE,M->F2_CLIENTE)
Local cLoja  := IIf(aCfgNF[SAliasHead]=="SF1",M->F1_LOJA,M->F2_LOJA)
Local nPosSolici := 0
Local cCampo := "" ,cItem	:=	""
Local cSeek  := "'" + xFilial('SD1')+cCliFor+cLoja + "'"

//Alteracao para buscar o remito de SD1 ALEXANDRE SILVA
Local cWhile := "!EOF() .And. SD1->D1_FILIAL+SD1->D1_FORNECE+SD1->D1_LOJA== " + cSeek
Local cCondicao := ""
Local cPe		:=	""
Local cPeT		:=	""
Local aCposF4:= {"D1_DOC",;
						"D1_FORNECE",;
						"D1_LOJA"   ,;
						"D1_ITEM"   ,;
						"D1_COD"	,;
						"D1_UM"     ,;
						"D1_QUANT"  ,;
						"D1_QTDACLA",;
						"D1_SEGUM"  ,;
						"D1_QTSEGUM",;
						"D1_LOCAL"  ,;
						"D1_PEDIDO" }
				 
Local nFEPP := 0
Local nIE	:= 0	
Local  	cTipConv := GetNewPar("MV_ALTTXNF",'1')
Local nTaxaNf	:= 0   
Local nTaxaPed	:= 0
Private aColsSD1 	:= aCols

cPet := LocxPEt(34)
If !Empty(cPet)
	cCondicao	:=	ExecTemplate(cPEt,.F.,.F.,)
EndIf
cPe	:=	LocxPE(34)
If !Empty(cPe)
	cCondicao	:=	Execblock(cPE,.F.,.F.,)
EndIf


If Empty(cCliFor) .Or. Empty(cLoja)
	Aviso(cCadastro,STR0094,{STR0021}) //"Llene los datos del encabezado."###"OK"
	Return
EndIf

For nI:=1 to Len(aHeader)
	Do Case
		Case  Alltrim(aHeader[nI][2]) == "D1_DESCRI"
			nDescri  := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_DESC"
			nPorDesc	:= nI
		Case  Alltrim(aHeader[nI][2]) == "D1_ITEMREM"
			nItemRem := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_UM"
			nUm      := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_SEGUM"
			nSegum   := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_COD"
			nCod     := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_LOCAL"
			nLocal   := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_QUANT"
			nQuant   := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_REMITO"
			nRemito  := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_SERIREM"
			nSeriRem := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_ITEM"
			nItem    := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_TES"
			nTes     := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_CF"
			nCf      := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_LOTEFOR"
			nLoteFor := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_LOTECTL"
			nLoteCtl := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_NUMLOTE"
			nNumLote := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_DTVALID"
			nDtValid := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_IPI"
			nIpi     := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_VUNIT"
			nVunit   := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_TOTAL"
			nTotal   := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_QTSEGUM"
			nQTSegum := nI
		Case  Alltrim(aHeader[nI][2]) == "D1_CONTA"
			nConta := nI							
		Case  Alltrim(aHeader[nI][2]) == "D1_CC"
			nCCusto := nI							
		Case  Alltrim(aHeader[nI][2]) == "D1_FEPP"
			nFepp := nI														
		Case  Alltrim(aHeader[nI][2]) == "D1_IE"
			nIE   := nI																					
		Case  Alltrim(aHeader[nI][2]) == "D1_VALDESC"
			nDesc := nI                               
	Endcase
Next nI
//Alexandre Silva, verifica o tipo de documento.
If aCfgNF[SnTipo] == 4 .Or. aCfgNF[SnTipo] == 5
	cTipoDoc := "51/53"
ElseIf aCfgNF[SnTipo] == 10
	cTipoDoc := "60"
Else 
	Return
EndIf

If nRemito * nSeriRem * nItemRem > 0 
	cCondicao 	+= "DTOS(D1_DTDIGIT)<='"+Dtos(dDataBase)+"' .And. D1_QTDACLA > 0 .And. AllTrim(D1_TIPO) == aCfgNF["+AllTrim(Str(ScTipoDoc))+"] .And. AllTrim(D1_TIPODOC) $ Alltrim('"+cTipoDoc+"').And. " +;
				   "Iif(Ascan(aColsSD1,{ |X| X["+Alltrim(str(nRemito))+"]+ X["+Alltrim(Str(nSeriRem))+"] +X["+Alltrim(Str(nItemRem))+"] == SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_ITEM})==0,.T.,.F. )"
	aRet 	:= LocxF4("SD1",10,cWhile,cSeek,aCposF4,,DESCREM,cCondicao,.T.,,,,"LockSCM(Agrid[6,oLBCli:nAt])",.F.)  // Retorna os Recnos das linhas selecionadas
Else
	Alert(STR0098 + CHR(10) + ; //"Para utilizar esta opcao se faz necessario que os seguintes campos estejam em uso e disponiveis:"
	"D1_REMITO"   + CHR(10) + ;
	"D1_SERIREM"  + CHR(10) + ;
	"D1_ITEMREM")
EndIf

If ValType(aRet)=="A" .And. Len(aRet)==3
	aRecs := aRet[3]
EndIf

If ValType(aRecs)!="A" .Or. (ValType(aRecs)=="A" .And. Len(aRecs)==0)
	Return
Else
//	aCols:={}
EndIf
cItem	:=	StrZero(0,TamSx3('D1_ITEM')[1])
nI:=0
For nI := 1 To Len(aRecs)

	If ( nCod > 0  .And.  !Empty(aCOLS[Len(aCols)][nCod]))
		AAdd(aCols,Array(Len(aHeader)+1))
	EndIf
 	aCols[Len(aCols)][Len(aHeader)+1]:=.F.
	SD1->(dbGoto(aRecs[nI]))
	SB1->(MsSeek(xFilial("SB1")+SD1->D1_COD))
	SC7->(dbSetOrder(1)) // C7_FILIAL+C7_NUM+C7_ITEM
	SC7->(MsSeek(xFilial("SC7")+SD1->D1_PEDIDO+SD1->D1_ITEMPC))
	cItem	:=	Soma1(cItem)
	If (nDescri  >  0  ,  aCOLS[Len(aCols)][nDescri ] := SD1->D1_DESCRI ,)
	If (nItemRem >  0  ,  aCOLS[Len(aCols)][nItemRem] := SD1->D1_ITEM   ,)
	If (nUm      >  0  ,  aCOLS[Len(aCols)][nUm     ] := SD1->D1_UM     ,)
	If (nSegum   >  0  ,  aCOLS[Len(aCols)][nSegum  ] := SD1->D1_SEGUM  ,)
	If (nCod     >  0  ,  aCOLS[Len(aCols)][nCod    ] := SD1->D1_COD	  ,)
	If (nSeriRem >  0  ,  aCOLS[Len(aCols)][nSeriRem] := SD1->D1_SERIE  ,)
	If (nLocal   >  0  ,  aCOLS[Len(aCols)][nLocal  ] := SD1->D1_LOCAL  ,)
	If (nQuant   >  0  ,  aCOLS[Len(aCols)][nQuant  ] := SD1->D1_QTDACLA,)
	If (nRemito  >  0  ,  aCOLS[Len(aCols)][nRemito ] := SD1->D1_DOC	  ,)
	If (nItem    >  0  ,  aCOLS[Len(aCols)][nItem   ] := cItem ,)
	If (nTes     >  0  ,  aCOLS[Len(aCols)][nTes    ] := SD1->D1_TES    ,)
	If (nCF      >  0  ,  aCOLS[Len(aCols)][nCF     ] := SD1->D1_CF     ,)
	If (nLOTEFOR >  0  ,  aCOLS[Len(aCols)][nLOTEFOR] := SD1->D1_LOTEFOR,)
	If (nLOTECTL >  0  ,  aCOLS[Len(aCols)][nLOTECTL] := SD1->D1_LOTECTL,)
	If (nNUMLOTE >  0  ,  aCOLS[Len(aCols)][nNUMLOTE] := SD1->D1_NUMLOTE,)
	If (nDTVALID >  0  ,  aCOLS[Len(aCols)][nDTVALID] := SD1->D1_DTVALID,)
	If (nIPI     >  0  ,  aCOLS[Len(aCols)][nIPI    ] := SD1->D1_IPI    ,)
	If (nQtSegUm >  0  ,  aCOLS[Len(aCols)][nQtSegUm] := SD1->D1_QTSEGUM,)
	If (nConta   >  0  ,  aCOLS[Len(aCols)][nConta  ] := If(!Empty(SD1->D1_CONTA),SD1->D1_CONTA,SB1->B1_CONTA),)	
	If (nCCusto  >  0  ,  aCOLS[Len(aCols)][nCCusto ] := If(!Empty(SD1->D1_CC),SD1->D1_CC,SB1->B1_CC),)	

	If cPaisLoc == "CHI"
		If (nFEPP    >  0  ,  aCOLS[Len(aCols)][nFEPP   ] := SD1->D1_FEPP   ,)	
		If (nIE      >  0  ,  aCOLS[Len(aCols)][nIE     ] := SD1->D1_IE     ,)	
	EndIf	
	If Select("__LOCXSF1") == 0
		ChkFile("SF1",.F.,"__LOCXSF1")
	Else
		dbSelectArea("__LOCXSF1")
	Endif
	__LOCXSF1->(DbSetOrder(1))
	__LOCXSF1->(MSSeek(xFilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_TIPO))
	nTaxaNF		:= Iif(MaFisRet(,'NF_TXMOEDA')==0,Recmoeda(dDatabase,M->F1_MOEDA),MaFisRet(,'NF_TXMOEDA'))
	nTaxaPed		:= Iif(cTipConv=='1',Iif(__LOCXSF1->F1_TXMOEDA=0,RecMoeda(__LOCXSF1->F1_EMISSAO,__LOCXSF1->F1_MOEDA),__LOCXSF1->F1_TXMOEDA),RecMoeda(dDatabase,__LOCXSF1->F1_MOEDA))
	If nVUnit   >  0
		If SD1->D1_VUNIT <> 0
			nPrecio := xMoeda(SD1->D1_VUNIT,__LOCXSF1->F1_MOEDA,MAFISRET(,'NF_MOEDA'),M->F1_EMISSAO,,nTaxaPed,nTaxaNF)
		Else
			If ! Empty(SD1->D1_PEDIDO)
				nPrecio := xMoeda(SC7->C7_PRECO,SC7->C7_MOEDA,MAFISRET(,'NF_MOEDA'),M->F1_EMISSAO,,nTaxaPed,nTaxaNF)
			Else
				nPrecio := SB1->B1_UPRC
			EndIf
		EndIf
		aCOLS[Len(aCols)][nVunit] := nPrecio
	EndIf

	If nTotal > 0
		IF SD1->D1_VUNIT <> 0
			nPrecio := xMoeda(SD1->D1_VUNIT,__LOCXSF1->F1_MOEDA,MAFISRET(,'NF_MOEDA'),M->F1_EMISSAO,,nTaxaPed,nTaxaNF)
		ELSE
			IF .NOT. EMPTY(SD1->D1_PEDIDO)
				nPrecio := xMoeda(SC7->C7_PRECO,SC7->C7_MOEDA,MAFISRET(,'NF_MOEDA'),M->F1_EMISSAO,,nTaxaPed,nTaxaNF)
			ELSE
				nPrecio := SB1->B1_UPRC
			ENDIF
		ENDIF
		aCOLS[Len(aCols)][nTotal] := (nPrecio * SD1->D1_QTDACLA)
	Endif

	If nDesc > 0
		IF SD1->D1_VALDESC <> 0
			If SD1->D1_QTDACLA == SD1->D1_QUANT
				aCols[Len(aCols)][nDesc] :=xMoeda(SD1->D1_VALDESC,__LOCXSF1->F1_MOEDA,MAFISRET(,'NF_MOEDA'),M->F1_EMISSAO,,nTaxaPed,nTaxaNF)
			Else
				aCols[Len(aCols)][nDesc] :=xMoeda(SD1->D1_VALDESC*SD1->D1_QTDACLA/SD1->D1_QUANT,__LOCXSF1->F1_MOEDA,MAFISRET(,'NF_MOEDA'),M->F1_EMISSAO,,nTaxaPed,nTaxaNF)
			Endif
		Else
			dbSelectArea("SC7")
			dbSetOrder(1)
			If SC7->(MsSeek(xFilial("SC7")+SD1->D1_PEDIDO+SD1->D1_ITEMPC,.F.))
				If SD1->D1_QTDACLA == SC7->C7_QUANT
					aCols[Len(aCols)][nDesc] :=xMoeda(SC7->C7_VLDESC,SC7->C7_MOEDA,MAFISRET(,'NF_MOEDA'),M->F1_EMISSAO,,nTaxaPed,nTaxaNF)
				Else
					aCols[Len(aCols)][nDesc] :=xMoeda(SC7->C7_VLDESC*SC7->C7_QUANT/SD1->D1_QTDACLA ,SC7->C7_MOEDA,MAFISRET(,'NF_MOEDA'),M->F1_EMISSAO,,nTaxaPed,nTaxaNF)
				Endif
			EndIf
		EndIf
	Endif

   If nPorDesc	 > 0
		If SD1->D1_DESC <> 0
			aCOLS[Len(aCols)][nPorDesc ] := SD1->D1_DESC
		Else
			dbSelectArea("SC7")
			dbSetOrder(1)
			If SC7->(MsSeek(xFilial("SC7")+SD1->D1_PEDIDO+SD1->D1_ITEMPC,.F.))
				aCols[Len(aCols)][nPorDesc] := SC7->C7_DESC
			EndIf
		Endif
	Endif

	cPet := LocxPEt(35)
	If !Empty(cPet)
		ExecTemplate(cPEt,.F.,.F.,)
	EndIf
	cPe	:=	LocxPE(35)
	If !Empty(cPe)
		Execblock(cPE,.F.,.F.,)
	EndIf
	AEval(aHeader,{|x,y| If(aCols[Len(aCols)][y]==NIL,aCols[Len(aCols)][y]:=CriaVar(x[2]),) })
	MaColsToFis(aHeader,aCols,Len(aCols),"MT100",.T.)
Next nI

Eval(bDoRefresh)
oGetDados:obrowse:refresh()
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Atualiza o browse de quantidade de produtos.³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
AtuLoadQt()
RestArea(aAreaSD1)
Return

//--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Function AtuDadosFin(cAliasFin,cAliasHead)
Local cPrefixo:= ""
Local cSeek   := ""
Local nInd    := 0
Local cWhile  :=""

If cAliasHead == "SF1"
	cCondicao    := SF1->F1_COND
	If cAliasFin == "SE2"
		nInd     := 6
		cPrefixo := IIf(Empty(SF1->F1_PREFIXO),&(GetMV("MV_2DUPREF")),SF1->F1_PREFIXO)
		cSeek    := "'" + xFilial(cAliasFin)+SF1->F1_FORNECE+SF1->F1_LOJA+cPrefixo+SF1->F1_DUPL + "'"
		cWhile   := "E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM=="+cSeek
    Else
		nInd     := 2
		cPrefixo := IIf(Empty(SF1->F1_PREFIXO),&(GetMV("MV_2DUPREF")),SF1->F1_PREFIXO)
		cSeek    := "'" + xFilial(cAliasFin)+SF1->F1_FORNECE+SF1->F1_LOJA+cPrefixo+SF1->F1_DUPL + "'"
		cWhile   := "E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM=="+cSeek
    EndIf    
Else
	cCondicao    := SF2->F2_COND
	If cAliasFin == "SE2"
		nInd     := 6
		cPrefixo := IIf(Empty(SF2->F2_PREFIXO),&(GetMV("MV_1DUPREF")),SF2->F2_PREFIXO)
		cSeek    := "'" + xFilial(cAliasFin)+SF2->F2_CLIENTE+SF2->F2_LOJA+cPrefixo+SF2->F2_DUPL + "'"
		cWhile   := "E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM=="+cSeek
    Else
		nInd     := 2
		cPrefixo := IIf(Empty(SF2->F2_PREFIXO),&(GetMV("MV_1DUPREF")),SF2->F2_PREFIXO)
		cSeek    := "'" + xFilial(cAliasFin)+SF2->F2_CLIENTE+SF2->F2_LOJA+cPrefixo+SF2->F2_DUPL + "'"
		cWhile   := "E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM=="+cSeek
    EndIf    
EndIf	

If cAliasFin == "SE2"
	aRecSE2 := aClone(LocxGrid(cAliasFin,cWhile,,,,cSeek,nInd,,,,)[6])
	aRecSE1 := {}
Else
	aRecSE2 := {}
	aRecSE1 := aClone(LocxGrid(cAliasFin,cWhile,,,,cSeek,nInd,,,,)[6])
EndIf
Eval(bDoRefresh)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATUNUMNF  ºAutor  ³Leandro C. G.       º Data ³  28/02/2002   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza a numeracao das notas fiscais no arquivo de tabelas º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GravaNfGeral                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Parametros

cNFiscal	- Numero da Nota Fiscal
cSerie		- Serie da Nota Fiscal
cTipDoc 	- Tipo de documento da Nota Fiscal
			  N - Normal ; C - Complemento ; D - Devolucao ; B - Beneficiamento
cAliasCF	- Alias do cliente ou fornecedor (SA1/SA2)

*/

Function AtuNumNF(cNFis,cSerie,cTipDoc,cAliasCF)

Local cTabela   := ""
Local cChave    := ""
Local cTipoDoc  := ""
Local cSerAtu   := ""
Local lRet 		:= .T.
Local lLimMax   := .F.
Local nRegSX5   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posicionando SX5³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DBSelectArea("SX5")
DBSetOrder(1)
If cPaisLoc == "SAL"
   //Verifica se atingiu numeracao maxima - El Salvador
   lLimMax  := cNFiscal == Repl("9",TamSx3("L1_DOC")[1])
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acertando formato da numeracao da Nota fiscal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNFis := StrZero(Val(cNFiscal)+1,Tamsx3("F2_DOC")[1])
cTabela := "01"
cChave  := cSerie

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua atualizacao da numeracao da nota³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If DBSeek(xFilial("SX5")+cTabela+cChave)	
	RecLock("SX5",.F.)
	Replace X5_DESCRI 	With cNFis
	Replace X5_DESCSPA	With cNFis
	Replace X5_DESCENG	With cNFis
	MsUnLock()
Else
	RecLock("SX5",.T.)
	Replace X5_FILIAL 	With xFilial()
	Replace X5_TABELA 	With cTabela
	Replace X5_CHAVE  	With cChave
	Replace X5_DESCRI 	With cNFis
	Replace X5_DESCSPA 	With cNFis
	Replace X5_DESCENG 	With cNFis
	MsUnLock()
EndIf

If lLimMax
   nRegSX5  := Recno()
   cTipoDoc := Substr(SX5->X5_CHAVE,1,1)		      
   cSerAtu  := Substr(SX5->X5_CHAVE,2,2)		      		      
   //Cria nova serie caso tenha atingido a numeracao maxima
   If LjCriaSerie(cSerAtu,cTipoDoc)	
      //Exclui o registro do SX5 da serie anterior
      LjCriaSerie(@cSerAtu,cTipoDoc,nRegSX5)	      
   EndIf   
EndIf
                        
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³NFNumNota ³ Autor ³Leandro C. G.          ³ Data ³05.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica qual a serie de Nota a ser considerada             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function NFNumNota()

Local nVezes    := 0
Local nTamNota  := Len(SF2->F2_DOC)
Local lContinua := .T.
Local nTimeOut  := GetNewPar("MV_NOTAOUT",20)*1000
Local nOpcA     := 0
Local aSerNF    := {}
Local cNumero   := ""
Local oDlg
Local oQual
Local oTimer
Local cCadastro  := OemToAnsi(STR0095) //"Notas"
Local cFilSx5	 := xFilial("SX5")

Default cSerie 	 := ""

IF Type("__lChgX5Fil") == "U" .Or. __lChgX5Fil == NIl
	__lChgX5FIL := ExistBlock("CHGX5FIL")
Endif

IF __lChgX5FIL
	cFilSx5 := ExecBlock("CHGX5FIL",.f.,.f.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Trava o parametro do SX6 por seguranca                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( GetMv("MV_NUMITEN",.T.) )

	While ( lContinua .And. !SX6->(MsRLock()) )
		Inkey(1)
		nVezes++
		If ( nVezes > 200 )
			lContinua := .F.
		EndIf
	EndDo
Else
	lContinua := .F.
EndIf

cTabela := "01"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica as series de notas fiscais validas                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lContinua )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o cliente quando for Argentina³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAliasC		:= aCfgNf[SAliasHead]                                
	cPrefC		:= PrefixoCpo(aCfgNf[SAliasHead])
	cCliFor		:= IIf(cAliasC=="SF1","_FORNECE","_CLIENTE")
	
	DbSelectArea("SX5")
	dbSetOrder(1)
	MsSeek(cFilSX5+cTabela,.F.)

	While ( SX5->X5_FILIAL == cFilSX5 .And. ;
			SX5->X5_TABELA == cTabela .And. lContinua )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se a S‚rie for CPF, n„o mostra no aChoice, pois ‚ utilizada ³
		//³ internamente para emissao de Cupom Fiscal.                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( AllTrim(SX5->X5_CHAVE) != "CPF" .And. AllTrim(SX5->X5_CHAVE) != "CP" )
			If !cPaisLoc == "ARG" .Or. (aCfgNf[ScCliFor] == "SA1" .And. Upper(Alltrim(SX5->X5_CHAVE)) == Upper(AllTrim(cSerie)) )
				nVezes := 0
				While ( !SX5->(MsRLock()) .And. lContinua )
					nVezes ++
					If ( nVezes > 20 )
						aSerNF    := {}
						lContinua := .F.
					EndIf
				EndDo
				AADD( aSerNF,{PadR(SX5->X5_CHAVE,3),StrZero(Val(X5Descri()),nTamNota)})
				If ExistBlock("SX5NOTA")
					If !ExecBlock("SX5NOTA",.F.,.F.)
						aSize(aSerNF,Len(aSerNF)-1)
					EndIf
				EndIf
			EndIf
		EndIf
		dbSelectArea("SX5")
		dbSkip()
	EndDo
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem da janela de exibicao                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( Len(aSerNF) != 0 )
	DEFINE MSDIALOG oDlg TITLE cCadastro From 140,320 To 280,560 OF oMainWnd PIXEL
	oTimer:= TTimer():New(nTimeOut,{|| oDlg:End() },oDlg)
	oTimer:Activate()
	@ 001,010 LISTBOX oQual VAR cVarQ ;
		FIELDS HEADER OemToAnsi(STR0138),cCadastro ; //"Serie"
		SIZE 105,042 ;
		ON DBLCLICK (If(NFNumTroca(@aSerNF,oQual:nAt,@oTimer,nTimeOut),oQual:Refresh(),oDlg:End())) NOSCROLL PIXEL
	oQual:SetArray(aSerNF)  
	oQual:bLine := { || {aSerNf[oQual:nAT,1],aSerNf[oQual:nAT,2]}}
	DEFINE SBUTTON FROM 051,058 TYPE 1 ACTION (nOpcA := oQual:nAt,oDlg:End()) ENABLE OF oDlg PIXEL
	If ( cModulo!="TMK" )
		DEFINE SBUTTON FROM 051,088 TYPE 2 ACTION (oDlg:End()) ENABLE OF oDlg
	EndIf
	ACTIVATE MSDIALOG oDlg VALID (oTimer:End(),.T.) CENTERED
	If ( lContinua .And. nOpcA != 0 )
		cSerie := aSerNF[nOpcA][1]
		cNumero:= aSerNF[nOpcA][2]
	Else
		lContinua := .F.
	EndIf
Else
	Help(" ",1,"A460FLOCK")
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Trava o registro escolhido                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lContinua )
	dbSelectArea("SX5")
	dbSetOrder(1)
	If ( MsSeek(cFilSX5+"01"+cSerie) )
		nVezes := 0
		While ( !SX5->(MsRLock()) )
			nVezes ++
			If ( nVezes > 10 )
				Help(" ",1,"A460FLOCK")
				lContinua := .F.
			EndIf
		EndDo
		If ( lContinua )
			SX5->X5_DESCRI  := cNumero
			SX5->X5_DESCSPA := cNumero
			SX5->X5_DESCENG := cNumero
		EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Destrava os registro do SX5                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX5->(MsRUnLock())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Destrava o parametro                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( GetMv("MV_NUMITEN",.T.) )
	SX6->(MsRUnLock())
EndIf

Return lContinua

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATUNUMIT  ºAutor  ³Leandro C. G.       º Data ³  04/03/2002   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza o numero e serie das Notas Fiscais nos itens quando º±± 
±±º			 ³for alterado o numero ou serie no cabecalho						 º±± 
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AtuNumIt(cNumeroNF)

Local nNF,nSerie,nI                        
Local cMnf		:= Iif(ValType(cNumeroNF)<> "C","M->"+PrefixoCpo(aCfgNf[SAliasHead])+"_DOC",cNuMeroNF)
Local cMserie	:= IIf(Type("aCfgNf")=="A","M->"+PrefixoCpo(aCfgNf[SAliasHead])+"_SERIE","")
Local cNFiscal,cSerie
        
If Type("aHeader") == "A" .And. Type("aCols") == "A" .And. Type("aCfgNf") == "A" .And. ;
   Type(cMnf) != "U" .And. Type(cMserie) != "U"
	nNF			:= Ascan(aHeader, { |x| AllTrim(x[2])==PrefixoCpo(aCfgNf[SAliasCols])+"_DOC" })
	nSerie		:= Ascan(aHeader, { |x| AllTrim(x[2])==PrefixoCpo(aCfgNf[SAliasCols])+"_SERIE" })
	cNFiscal	:= &(cMnf)
	cSerie		:= &(cMserie)
	If nNF > 0 .And. nSerie > 0
		Aeval(aCols, { |x,y| IIf(x[nNF]!=cNFiscal,aCols[y][nNF]:=cNFiscal,), IIf(x[nSerie]!=cSerie,aCols[y][nSerie]:=cSerie,) })	
	EndIf
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NFCOMIS   ºAutor  ³Leandro C. G.       º Data ³  05/03/2002   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Devolve o valor de comissao padrao referente ao vendedor     º±± 
±±º			 ³desejado 														º±± 
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Parametros
nVend	- numero do vendedor 

*/

Function NFComis(nVend)
	       
Local nComis	:= 0			//Valor de comissao retornado pela funcao

/*
aDados		- Clone do aCols + campos de conteudo padrao e obrigatorio
aCpos		- Campos referentes aos itens da Nota
n			- Item atuzal do aCols ou aDados
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se todas as variaveis necessarias estao declaradas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nVend != NIL .And. nVend > 0 .And. Type("n") == "N" .And. n > 0 .And. Type("aDados") == "A" .And.;
   Type("aCpos") == "A"
            
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posicao dos campos nos itens da Nota³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosProd	:= Ascan(aCpos, "D2_COD")
	nPosClie	:= Ascan(aCpos, "D2_CLIENTE")
	nPosLoja	:= Ascan(aCpos, "D2_LOJA")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o vendedor escolhido esta indicado no cabecalho³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Type("M->F2_VEND"+AllTrim(Str(nVend))) != "U" .And. &("M->F2_VEND"+AllTrim(Str(nVend))) != NIL .And. AllTrim(&("M->F2_VEND"+AllTrim(Str(nVend)))) != ""

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca comissao conforme indicado no produto³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SB1->(DBSetOrder(1))
		If nPosProd > 0	.And. SB1->(MSSeek(xFilial("SB1")+aDados[n][nPosProd])) 
			If !Empty(SB1->B1_COMIS) .And. SB1->B1_COMIS > 0
				nComis := SB1->B1_COMIS
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca comissao do cliente³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                   
		SA1->(DBSetOrder(1))
		If !(nComis > 0) .And. nPosClie > 0 .And. nPosLoja > 0 .And. SA1->(MSSeek(xFilial("SA1")+aDados[n][nPosClie]+aDados[n][nPosLoja]))
			If !Empty(SA1->A1_COMIS) .And. SA1->A1_COMIS > 0
				nComis := SA1->A1_COMIS
			EndIf
		EndIf	 
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca comissao do vendedor³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SA3->(DBSetOrder(1))			
		If !(nComis > 0) .And. SA3->(MSSeek(xFilial("SA3")+&("M->F2_VEND"+AllTrim(Str(nVend)))))
			nComis := SA3->A3_COMIS											
		EndIf
				
	EndIf
EndIf
	
Return(nComis)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NFCOMISTOT ºAutor  ³Leandro C. G.       º Data ³  05/03/2002  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Recalcula o valor de comissao padrao referente ao vendedor   º±± 
±±º			 ³desejado em todos os itens da Nota fiscal						º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºObs       ³ GravaNfGeral                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Parametros
nVend	- numero do vendedor 

*/

Function NFComisTot(nVend)
	       
Local nComis	:= 0			//Valor de comissao retornado pela funcao
Local nSavn		:= IIf(Type("n")=="N",n,0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavel utilizada na funcao NFComis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aDados	:= {}
Private aCpos	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se todas as variaveis necessarias estao declaradas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nVend != NIL .And. nVend > 0 .And. Type("aCols") == "A" .And. Type("aHeader") == "A"
            
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o vendedor escolhido esta indicado no cabecalho³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Type("M->F2_VEND"+AllTrim(Str(nVend))) != "U" .And. &("M->F2_VEND"+AllTrim(Str(nVend))) != NIL 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posicao do campo de comissao nos itens da Nota³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosComis	:= Ascan(aHeader,{ |x| AllTrim(x[2])=="D2_COMIS"+AllTrim(Str(nVend)) } )
               
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alterando o valor de comissao em todos os itens³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPosComis > 0 
			aDados	:= aClone(aCols)
			aCpos	:= HeaderCpos()
			For nI := 1 to Len(aCols)
				n := nI
				aCols[nI][nPosComis] := NFComis(nVend)		
			Next nI
		EndIf
				
	EndIf
EndIf
        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura numeracao do aCols³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nSavn > 0
	n := nSavn
EndIf
	
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATUCLIFOR  ºAutor  ³Leandro C. G.       º Data ³  06/03/2002  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza codigo do cliente ou fornecedor e da loja nos itens º±± 
±±º			 ³quando alterar o conteudo de cabecalho               			º±± 
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

*/

Function AtuCliFor()

Local nPosCliFor	:= 0				//Posicao do campo de cliente no aHeader
Local nPosLoja		:= 0				//Posicao do campo de loja no aHeader
Local lCliFor		:= .F.				//Indica se deve atualizar cliente
Local lLoja			:= .F.				//Indica se deve atualizar loja
Local lAltCond      := .F. 
Local lAltNat       := .F.
Local cCliForLoj    := ""
If Type("aCfgNf") == "A" .And. Type("aCols") == "A" .And. Type("aHeader") == "A" .And. Len(aCols) > 0

	nPosCliFor 	:= Ascan(aHeader, { |x| AllTrim(x[2])==IIf(aCfgNf[SAliasCols]=="SD2","D2_CLIENTE","D1_FORNECE")	})
	nPosLoja 	:= Ascan(aHeader, { |x| AllTrim(x[2])==IIf(aCfgNf[SAliasCols]=="SD2","D2_LOJA"	,"D1_LOJA")	 	})

	lCliFor 	:= nPosCliFor > 0 .And. Type(IIf(aCfgNf[SAliasHead]=="SF2","M->F2_CLIENTE","M->F1_FORNECE")) 	!= "U"
	lLoja		:= nPosloja   > 0 .And. Type(IIf(aCfgNf[SAliasHead]=="SF2","M->F2_LOJA","M->F1_LOJA")) 		!= "U"
	
	If lCliFor .Or. lLoja
		Aeval(aCols, { |x,y| IIf(lCliFor,aCols[y][nPosCliFor]:=IIf(aCfgNf[SAliasHead]=="SF2",M->F2_CLIENTE,M->F1_FORNECE),),IIf(lLoja,aCols[y][nPosLoja]:=IIf(aCfgNf[SAliasHead]=="SF2",M->F2_LOJA,M->F1_LOJA),) })
	EndIf
	//Atualizacao da condicao de pagamento.
	If !Empty(aCfgNf[ScOpFin])
		If aCfgNf[SAliasHead] == "SF2"
			cCliForLoj := M->F2_CLIENTE+M->F2_LOJA
		Else
			cCliForLoj := M->F1_FORNECE+M->F1_LOJA
		EndIf
		If aCfgNf[ScCliFor]=="SA2"	
			If SA2->A2_COD+SA2->A2_LOJA <> 	cCliForLoj
				Posicione('SA2',1,xFilial('SA2')+cCliForLoj,"A2_NATUREZ")
			EndIf      
			
			If !Empty(SA2->A2_COND) .And. (SA2->A2_COND <> cCondicao)
				cCondicao := SA2->A2_COND
				lAltCond  := .T.
			EndIf
			
			If !Empty(SA2->A2_NATUREZ) .And. (SA2->A2_NATUREZ <> cNatureza)
				cNatureza := SA2->A2_NATUREZ
				lAltNat   := .T.
			EndIf
			
		Else                                   
			If SA1->A1_COD+SA1->A1_LOJA <> 	cCliForLoj
				Posicione('SA1',1,xFilial('SA1')+cCliForLoj,"A1_NATUREZ")
			EndIf

			If !Empty(SA1->A1_COND) .And. (SA1->A1_COND <> cCondicao)
				cCondicao := SA1->A1_COND
				lAltCond  := .T.
			EndIf 
			
			If !Empty(SA1->A1_NATUREZ) .And. (SA1->A1_NATUREZ <> cNatureza)
				cNatureza := SA1->A1_NATUREZ
				lAltNat  := .T.
			EndIf
		EndIf
		                   
		//Atualiza dados do Folder Financeiro...
		If (lAltCond .Or. lAltNat) .And. (Type('lLocxAuto') == 'U' .Or. !lLocxAuto)
			Eval(bDoRefresh)
		EndIf
	EndIf		
EndIf            

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LocXVal    ºAutor  ³Marcello            º Data ³  15/03/2002  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                              º±± 
±±º			 ³                                                     		    º±± 
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LocXVal(cVar)
Local cAux,lRet,aNF,lAltNota
Local nItens 	:= 0    
Local nItGeral	:= GetMV("MV_NUMITEN")
Local nCount := 0
Local nI     := 0
Local nX     := 0
Default cVar=ReadVar()
lRet     := .T.
lAltNota := .F.
If Type("oGetDados")=="O"
	nItGeral	:=	oGetDados:nMax 
Endif								

Do Case
	Case cVar=="F2_DOC"
		cNFiscal	:=	M->F2_DOC
		cSerie	:=	M->F2_SERIE
		LocxAtuFis(.T.,cNFiscal)
		Eval(bRefresh)		
	Case cVar=="F2_SERIE"
		cSerie:=M->F2_SERIE
		If aCfgNf[SlFormProp]
			SX5->(dbSetOrder(1))
			If !(SX5->(dbSeek(xFilial("SX5")+"01"+cSerie)))
				Help(" ",1,"A467SERIE")
				lRet:=.f.
			Else
				If (nItens := LjGetMaxIt(cSerie)) < nItGeral
					If !MsgYesNo(STR0215) //"A serie selecionada permite uma quantidade de itens para a nota/fatura inferior a serie atual. Deseja alterar a serie assim mesmo?"
						lRet := .F.
					Else
				  	   	cNFiscal	:=	Alltrim(X5DESCRI())
					   	M->F2_DOC:=	cNFiscal
					    
						// Acerta a quantidade de intens da nota, conforme a serie.
						If Type("oGetDados")=="O"
							oGetDados:nMax := nItens
						Endif								
						
						// Cancela a quantidade de itens excedentes da fatura
						nCount := Len(aCols)
						nI     := Len(aCols)
						While nCount > nItens
							If !aCols[nI][Len(aHeader)+1]
								n := nI
								For nX := 1 To 2
									LxA103Del(,nItens)
									aCols[nI][Len(aHeader)+1] := .T.
								Next nX
								nCount--
							EndIf
							nI--	
						End
						n := Len(aCols)
					EndIf
				Else    
					If nItens > nItGeral
						// Acerta a quantidade de itens da nota, conforme a serie.
						If Type("oGetDados")=="O"
							oGetDados:nMax := nItens
						Endif								
					EndIf
				
			  	   	cNFiscal	:=	Alltrim(X5DESCRI())
			   		M->F2_DOC:=	cNFiscal
				EndIf
			EndIf
			
			If lRet .And. cPaisLoc == "SAL" .And. !LocxCliSer(cSerie)
			   //"Atencao!"###"Os tipos de documento e cliente sao incompativeis."###
               //"A serie iniciada por 0(zero) deve ser usada para o documento do tipo Credito Fiscal, "  		
               //"enquanto a serie iniciada por 1(um) deve ser utilizada para Fatura."  											   
               //"A serie da Nota de Remissao se inicia com 2(dois), da Nota de Credito com 3(tres) e da Nota de Debito com 4(quatro)."                  
			   //"Ok"
			   Aviso(STR0209,STR0210+chr(13)+STR0213+STR0214+STR0216,{OemToAnsi(STR0211)})
			   lRet  := .F.
			EndIf   
		Endif
		LocxAtuFis(.F.,cNFiscal)
		Eval(bRefresh)
	Case cVar=="F1_DOC"
    	cNFiscal	:=	M->F1_DOC
		cSerie	:=	M->F1_SERIE
		LocxAtuFis(.T.,cNFiscal)
		If cPaisLoc == 'ARG' .And. ! lAltSerie	//Em argentina o calculo de impostos depende da serie
			MaFisAlt('NF_SERIENF',cSerie)
		Endif
		Eval(bRefresh)
	Case cVar=="F1_SERIE"
		cSerie:=M->F1_SERIE
		If aCfgNf[SlFormProp]
			SX5->(dbSetOrder(1))
			If !(SX5->(dbSeek(xFilial("SX5")+"01"+cSerie)))
				Help(" ",1,"A467SERIE")
				lRet:=.f.
			Else
				If (nItens := LjGetMaxIt(cSerie)) < nItGeral
					If !MsgYesNo(STR0215) //"A serie selecionada permite uma quantidade de itens para a nota/fatura inferior a serie atual. Deseja alterar a serie assim mesmo?"
						lRet := .F.
					Else
						cNFiscal	:=	Alltrim(X5DESCRI())
						M->F1_DOC:=	cNFiscal
					    
						// Acerta a quantidade de intens da nota, conforme a serie.
						If Type("oGetDados")=="O"
							oGetDados:nMax := nItens
						Endif								
						
						// Cancela a quantidade de itens excedentes da fatura
						nCount := Len(aCols)
						nI     := Len(aCols)
						While nCount > nItens
							If !aCols[nI][Len(aHeader)+1]
								n := nI
								For nX := 1 To 2
									LxA103Del(,nItens)                      
									aCols[nI][Len(aHeader)+1] := .T.
								Next nX
								nCount--
							EndIf
							nI--	
						End
						n := Len(aCols)
					EndIf
				Else    
					If nItens > nItGeral
						// Acerta a quantidade de itens da nota, conforme a serie.
						If Type("oGetDados")=="O"
							oGetDados:nMax := nItens
						Endif								
					EndIf
				
					cNFiscal	:=	Alltrim(X5DESCRI())
					M->F1_DOC:=	cNFiscal
				EndIf				
			EndIf
			If lRet .And. cPaisLoc == "SAL" .And. !LocxCliSer(cSerie)
			   //"Atencao!"###"Os tipos de documento e cliente sao incompativeis."###
               //"A serie iniciada por 0(zero) deve ser usada para o documento do tipo Credito Fiscal, "  		
               //"enquanto a serie iniciada por 1(um) deve ser utilizada para Fatura."  											   
               //"A serie da Nota de Remissao se inicia com 2(dois), da Nota de Credito com 3(tres) e da Nota de Debito com 4(quatro)."                  
			   //"Ok"
			   Aviso(STR0209,STR0210+chr(13)+STR0213+STR0214+STR0216,{OemToAnsi(STR0211)})
			   lRet  := .F.
			EndIf   			
		Endif
		LocxAtuFis(.F.,cNFiscal)
		Eval(bRefresh)
	Case Right(cVar,6)=="_MOEDA"
		nMoedaNF	:=	&cVar.
		nTaxa		:=RecMoeda(dDataBase,nMoedaNF)
		cAux		:="M->"+Left(cVar,2)+"_TXMOEDA"
		&cAux		:=nTaxa
		//Moeda para a duplicata
		nMoedaCor	:=	nMoedaNF
		MaFisAlt("NF_MOEDA",nMoedaNF)
		If AllTrim(FunName()) == "MATA101N" .or. AllTrim(FunName()) == "MATA102N"
			LocxAtuMoeda(aHeader,@aCols)
		EndIf                                                       
		Eval(bRefresh)
	Case Right(cVar,8)=="_TXMOEDA"
		nTaxa		:=	&cVar        
		MaFisAlt("NF_TXMOEDA",nTaxa)
		Eval(bRefresh)
	Case cVar=="F2_LOJA"  .And. aCfgNf[SlFormProp]
		If cPaisLoc == "ARG" .And. SF1->(FieldPos("F1_ECF")) > 0 .And. IIf(Type("lFiscal")#"U",lFiscal,.F.)
			If M->F2_ECF <> "S"
				aNF:=LocXFatAut()
			Else         
				aNF    := {"",LocXTipSer(aCfgNf[ScCliFor],aCfgNf[ScEspecie])}
				aNF[1] := GetNumCFis(aNF[2],aCfgNf[ScEspecie])
			EndIf
			lAltNota := .T.
		Else
			If Empty(cNFiscal)
				aNF := LocXFatAut()
				lAltNota := .T.
			EndIf
		EndIf

		If lAltNota			
			If Len(aNF)==0
			   lRet:=.F.
			Else
				cNFiscal	:=	aNF[1]
				cSerie	:=	aNF[2]
				M->F2_DOC	:=cNFiscal
				M->F2_SERIE	:=cSerie
				If cPaisLoc == 'ARG'	//Em argentina o calculo de impostos depende da serie
					MaFisAlt('NF_SERIENF',cSerie)
				Endif
				Eval(bRefresh)
				
				// Acerta a quantidade de intens da nota, conforme a serie.
				If Type("oGetDados")=="O"
					oGetDados:nMax := LjGetMaxIt(cSerie) 				
				Endif								
			Endif
		EndIf
	Case cVar=="F2_LOJA" .And. !aCfgNf[SlFormProp] .And. cPaisLoc =="ARG" 
		cSerie:= LocXTipSer(aCfgNf[ScCliFor],aCfgNf[ScEspecie]) // Trazer a serie automatica  para o documento
		M->F2_SERIE	:=	cSerie
	Case cVar=="F1_LOJA" .And. aCfgNf[SlFormProp]
		If cPaisLoc == "ARG" .And. SF1->(FieldPos("F1_ECF")) > 0 .And. IIf(Type("lFiscal")#"U",lFiscal,.F.)
			If M->F1_ECF <> "1"
				aNF:=LocXFatAut()
			Else 
				aNF    := {"",LocXTipSer(aCfgNf[ScCliFor],aCfgNf[ScEspecie])}
				aNF[1] := GetNumCFis(aNF[2],aCfgNf[ScEspecie])
			EndIf
			lAltNota := .T.
		Else
			If Empty(cNFiscal)
				aNF := LocXFatAut()
				lAltNota := .T.
			EndIf
		EndIf
		
		If lAltNota 		
			If Len(aNF)==0
			   lRet:=.F.
			Else
				cNFiscal	:=	aNF[1]
				cSerie		:=	aNF[2]
				M->F1_DOC	:=	cNFiscal
				M->F1_SERIE	:=	cSerie
				If cPaisLoc == 'ARG'	//Em argentina o calculo de impostos depende da serie
					MaFisAlt('NF_SERIENF',cSerie)
				Endif
				Eval(bRefresh)

				// Acerta a quantidade de intens da nota, conforme a serie.
				If Type("oGetDados")=="O"
					oGetDados:nMax := LjGetMaxIt(cSerie) 				
				Endif								
			Endif
		EndIf
	Case cVar=="F1_LOJA"  .And. !aCfgNf[SlFormProp]	.And. cPaisLoc =="ARG" 
		cSerie:= LocXTipSer(aCfgNf[ScCliFor],aCfgNf[ScEspecie]) // Trazer a serie automatica  para o documento
		M->F1_SERIE	:=	cSerie
	Case cVar=="F1_ECF" .And. aCfgNf[SlFormProp] .And. cPaisLoc =="ARG" .And. IIf(Type("lFiscal")#"U",lFiscal,.F.)
		If M->F1_ECF == "1"
			cSerie:= LocXTipSer(aCfgNf[ScCliFor],aCfgNf[ScEspecie]) // Trazer a serie automatica  para o documento
			M->F1_SERIE	:=	cSerie
			cNFiscal := GetNumCFis(cSerie,aCfgNf[ScEspecie])
			M->F1_DOC := cNFiscal
			LocxAtuFis(.T.,cNFiscal)
			Eval(bRefresh)
		Else
			cSerie:= ""
			M->F1_SERIE	:=	cSerie
			cNFiscal := ""
			M->F1_DOC := cNFiscal
			LocxAtuFis(.T.,cNFiscal)
			Eval(bRefresh)
			// Acerta a quantidade de intens da nota, conforme a serie.
			If Type("oGetDados")=="O"
				oGetDados:nMax := LjGetMaxIt(cSerie) 				
			Endif								
		EndIf
	Case cVar=="F2_ECF" .And. aCfgNf[SlFormProp] .And. cPaisLoc =="ARG" .And. IIf(Type("lFiscal")#"U",lFiscal,.F.)
		If M->F2_ECF == "S"
			cSerie:= LocXTipSer(aCfgNf[ScCliFor],aCfgNf[ScEspecie]) // Trazer a serie automatica  para o documento
			M->F2_SERIE	:=	cSerie
			cNFiscal := GetNumCFis(cSerie,aCfgNf[ScEspecie])
			M->F2_DOC := cNFiscal
			LocxAtuFis(.T.,cNFiscal)
			Eval(bRefresh)
		Else
			cSerie:= ""
			M->F2_SERIE	:=	cSerie
			cNFiscal := ""
			M->F2_DOC := cNFiscal
			LocxAtuFis(.T.,cNFiscal)
			Eval(bRefresh)
			// Acerta a quantidade de intens da nota, conforme a serie.
			If Type("oGetDados")=="O"
				oGetDados:nMax := LjGetMaxIt(cSerie) 				
			Endif								
		EndIf
EndCase
Return lRet
          
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³NFNumTroca  ³ Autor ³Eduardo Riera        ³ Data ³14.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua a Troca do Numero da Nota                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: Series de Nota Fiscal de Saida.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Array com as series da nota fiscal                   ³±±
±±³          ³ExpN2: Item da Nota de Saida                                ³±±
±±³          ³ExpO3: Objeto Timer                                         ³±±
±±³          ³ExpN4: Time Out.                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function NFNumTroca(aSerNf,nItem,oTimer,nTimeOut)

Local cCadastro := OemToAnsi(STR0139) //"Numero"
Local oTimer2
Local cNumero   := aSerNf[nItem][2]
Local lContinua := .T.

oTimer:Deactivate()

DEFINE MSDIALOG oDlg TITLE cCadastro From 12,60 To 15,77 OF oMainWnd
oTimer2 := TTimer():New(nTimeOut,{|| lContinua := .F.,oDlg:End() },oDlg)
oTimer2:Activate()
@ .8,.8 MSGET cNumero PICTURE "@!" WHEN Substr(cAcesso,50,1) == "S" VALID !Empty(cNumero)
DEFINE SBUTTON FROM 10,166  TYPE 1 ACTION oDlg:End() ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg

oTimer:Activate()

aSerNf[nItem][2] := cNumero

Return(lContinua)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LocxDelNF   ³ Autor ³Guilherme / Leandro C.G.³Data ³14.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chamada da Exclusao de Notas Fiscais                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LocxDelNF(cAlias,nRecno,lMostraCtb,lAglCtb,lContab,lCarteira,lTela,lPerg,lRSAuto)
Local lRet 			    := .T.
Local lValido 		:= .T.
Local aRecSC5 		:= {}
Local aPedPV  		:= {}   
Local nTotalLcto 	:= 0
Local cArquivo 		:= ""
Local aArea,aAreaItem,nQtdItem,cChaveItem
Local aAreaSalva, aCfgNFSalva, aCusto
Local	nRegSF1		:= 0
Local aItem 		:=	{}
Local aItens		:=	{}
Local aCab			:=	{}
Local nAuto			:=	0
Local	aStruSDB		:=	SDB->(DBSTRUCT())
Local nPosEstor	:=	Ascan(aStruSDB,{|x| x[1] == 'DB_ESTORNO'})
Local lRastro		:= .F.
Local cLoteSDA		:=	""
Local lContinua	:=	.T.
Local aRecSF8		:=	{}
Local	lVerPad655	:=	VerPadrao('655')
Local	lVerPad665	:=	VerPadrao('665')
Local	lVerPad995	:=	VerPadrao('995')
Local	lVerPad975	:=	VerPadrao('975')
Local cLoteCom := IIf(Found(),Trim(X5DESCRI()),"COM ")
Local lAtuEstoq := .T.
Local cDepTrf  	:= GetNewPar("MV_DEPTRANS","95")  // Dep.transferencia
Local cMyNumFor
Local aTiposOrig	:=	{	{01,"MATA467N/MATA468A/MATA468N/MATA460/MATA461/MATA460B" },;
								{02,"MATA465N"},;
								{03,"MATA465N"},;
								{04,"MATA465N"},;
								{05,"MATA465N"},;
								{06,"MATA466N"},;
								{07,"MATA466N"},;
								{08,"MATA466N"},;
								{09,"MATA466N"},;
								{10,"MATA101N/MATA100"},;
								{11,"MATA101N/MATA100"},;
								{12,"MATA101N/MATA100"},;
								{13,"MATA101N/MATA100/MATA119N"},;
								{14,"MATA101N/MATA100/MATA116N"}}
Local cFilOrig	:=	""
Local cOrigFin	:=	""
Local cCondIf   := ""
Local aRecIMP	:=	{}

DEFAULT lTela		:=	.F.
DEFAULT lPerg		:=	.T.
DEFAULT lRSAuto	:=	.F.

aCfgNF := MontaCfgNf(Val(&(aCfgNf[SAliasHead]+"->"+PrefixoCpo(aCfgNf[SAliasHead]) + "_TIPODOC")) ,aCfgNF[SaPergs],lTela)
NFSetPrv(aCfgNF)

cOrigFin	:=	IIf(Ascan(aTiposOrig,{|x| x[1] == aCfgNf[SnTipo]})==0,"",aTiposOrig[Ascan(aTiposOrig,{|x| x[1] == aCfgNf[SnTipo]})][2])

Private nHdlPrv	:=	0
Private lMSErroAuto	:=	.F.
If Type("aDupl") != "A"
	aDupl := {}
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 Mostra Lan‡.Contab ?  Sim/Nao                        ³
//³ mv_par02 Aglut. Lan‡amentos ?  Sim/Nao                        ³
//³ mv_par03 Lan‡.Contab.On-Line?  Sim/Nao                        ³
//³ mv_par04 Retornar PV        ?  Carteira/Apto a faturar        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (IIf(lPerg == .T. , MsgYesNo(OemToAnsi(STR0096),OemToAnsi(STR0097)), .T.))  //"Confirma estorno do documento ?"###"Aten‡„o"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a Tabela da MarkBrowse                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do Case
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tratamento dos Documentos de saida                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case cAlias == "SF2"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe uma nota de consignacao para fazer a exclu ³
		//³sao.                                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAreaSalva	:= GetArea()
		SD2->(dbSetOrder(3))
		If SD2->(MsSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA));
			.And. (SD2->D2_TPDCENV == _RMCONS)
			SF1->(DbSetOrder(1))
			If SF1->(MsSeek(xFilial("SF1")+SF2->F2_NFORI+SF2->F2_SERIORI+SF2->F2_CLIENTE+SF2->F2_LOJA+"B"))
				nRegSF1	:= SF1->(Recno())
			EndIf            
		EndIf                
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se eh um remito de transferencia de saida, caso seja,³
		//³pesquisa o remito de entrada correspondente para futura       ³
		//³exclusao do mesmo.                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SF2->(FieldPos("F2_TIPORET")) > 0
			If (SF2->F2_TIPODOC == "54") .And. (AllTrim(SF2->F2_ESPECIE) == "RTS") .And. (SF2->F2_TIPORET == "1")
				SF1->(DbSetOrder(1))
				If SF1->(MsSeek(xFilial("SF1")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA+"N"))
					While !SF1->(Eof()) .And. (xFilial("SF1")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA+"N" == ;
					      SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA+"N")
						      
						If (SF1->F1_TIPODOC == "64") .And. (AllTrim(SF1->F1_ESPECIE) == "RTE")
      						nRegSF1	:= SF1->(Recno())
							MsgInfo("El remito de entrada, correspondiente al remito de salida elegido por el usuario, sera borrado automaticamente.")
					      	Exit
					 	Else
					    	SF1->(dbSkip())
						EndIf
					End
	
					// Caso tenha sido encontrado o remito de entrada, realiza a
					// exclusao do mesmo.
					If nRegSF1 > 0
						SF1->(dbGoto(nRegSF1))
						aCfgNFSalva	:= aClone(aCfgNF)
						aCfgNF 		:= MontaCfgNf(64,aCfgNF[SaPergs],.F.)
						lRet    := LocxDelNF("SF1",nRegSF1,lMostraCtb,lAglCtb,lContab,lCarteira,.F.,.F.,.T.)
						aCfgNF  := aClone(aCfgNFSalva)						
						nRegSF1 := 0
					EndIf

					// Caso o usuario tenha optado em abortar o processo, eh necessario 
					// tambem interromper a exclusao do remito de saida.				
					If !lRet        
						Return(lRet)
					EndIf
				EndIf
			EndIf
		EndIf
		RestArea(aAreaSalva)
		
		cPet := LocxPEt(26)
		If !Empty(cPEt)
 			If !ExecTemplate(cPEt,.F.,.F.)
				Return .F.
 			Endif	
 		EndIf
		cPe	:=	LocxPE(26)
		If !Empty(cPE)
 			If !ExecBlock(cPE,.F.,.F.)
				Return .F.
 			Endif	
 		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o estorno do documento de saida pode ser feito     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRegSD2 := {}
		aRegSE1 := {}
		aRegSE2 := {}				
		If lValido .And. MaCanDelF2(cAlias,SF2->(RecNo()),@aRegSD2,@aRegSE1,@aRegSE2,cOrigFin)
			cPet := LocxPEt(27)
			If !Empty(cPEt)
 				ExecTemplate(cPEt,.F.,.F.)
 			EndIf
			cPe	:=	LocxPE(27)
			If !Empty(cPE)
 				ExecBlock(cPE,.F.,.F.)
 			EndIf
         
			If !aCfgNF[SlRemito]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Retorna o remito de saida                                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
				aArea    :=GetArea()
				aAreaItem:=SD2->(GetArea())
				SD2->(DbSetOrder(3))
				For nI:= 1 to Len(aRegSD2)
					SD2->(MsGoto(aRegSD2[nI]))
					cChaveItem  := xFilial("SD2")+SD2->D2_REMITO+SD2->D2_SERIREM+SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_COD+SD2->D2_ITEMREM
					nQtdItem    := SD2->D2_QUANT
					If !Empty(SD2->D2_REMITO) .And. SD2->(MsSeek(cChaveItem))
						NFAtuSCN(nQtdItem,-1)
					EndIf
				Next nI
				RestArea(aAreaItem)
				RestArea(aArea)
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cancela a baixa dos titulos com pagamento a vista.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			CaBxAutSE1()
			
			If lUsaCor //libera o numero correlativo
				If SF2->(FieldPos("F2_DTDIGIT"))>0 .And. !Empty(SF2->F2_DTDIGIT)
					CORR_EXCL(SF2->F2_DTDIGIT,SF2->F2_NUMCOR)
				Else
					CORR_EXCL(SF2->F2_EMISSAO,SF2->F2_NUMCOR)
				Endif
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Estorna o documento de saida.                                  ³
			//³ Se for nota de consignacao forca o parametro MV_PDEVLOC como 1 ³
			//³ para devolver o produto na localizacao original.               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
			If ( nRegSF1 > 0 ) // IF -> alteracao conforme BOPS 66.670
				SF2->(MaDelNFS(aRegSD2,aRegSE1,aRegSE2,lMostraCtb,lAglCtb,lContab,lCarteira,,1	))
			Else
				SF2->(MaDelNFS(aRegSD2,aRegSE1,aRegSE2,lMostraCtb,lAglCtb,lContab,lCarteira 	))
			Endif
		EndIf
		MsUnLockAll()
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Libera Faturas de Importacao                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .and. aCfgNf[SAliasCols] == "SD1"
			If cPaisLoc == "ARG" .and. !Empty(SF1->F1_HAWB)
				If !lBloqImp							
					   LibFatImp()
				EndIf    
			EndIf
        EndIf
		If SF2->F2_ESPECIE == "NCP" .and. GetMV("MV_EASY") == "S" .and. !Empty(SF2->F2_HAWB)
			DbSelectArea("SWN")
			DbSetOrder(2)
			If DbSeek(xFilial("SWN")+SF2->F2_DOC+SF2->F2_SERIE)
	   			While !Eof() .and.;
					WN_FILIAL == xFilial("SWN") .and.;
				   	WN_DOC == SF2->F2_DOC .and.;
				   	WN_SERIE == SF2->F2_SERIE
		   	
				   	SB1->(DbSetOrder(1))
 					SB1->(DbSeek(xFilial("SB1")+SWN->WN_PRODUTO))
		   	
				   	SD2->(DbSetOrder(1))
 					SD2->(DbSeek(xFilial("SD2")+SWN->WN_DOC+SWN->WN_SERIE+SWN->WN_FORNECE+SWN->WN_LOJA))
 					
 		   			If WN_TIPO_NF == "N"		   	
				   		aCusto := PegaCMAtu(SWN->WN_PRODUTO,SWN->WN_LOCAL)
		   					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Achar Custo das Moedas 3,4 e 5 pela RecMoeda³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If Len(aCusto)>0 .And. Len(aCusto)<5
							For nX := 1 To (5-Len(aCusto))
								aAdd(aCusto, 0)
						Next nX
						ElseIf Len(aCusto) == 0
							aCusto := PegaCMD3()
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Gravar no SD3 a 'DE8' para o Produto                  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RecLock('SD3',.T.)
						Replace D3_FILIAL  With xFilial('SD3')
						Replace D3_COD	   With SWN->WN_PRODUTO
						Replace D3_GRUPO   With SB1->B1_GRUPO
						Replace D3_TIPO    With SB1->B1_TIPO
						Replace D3_LOCAL   With SWN->WN_LOCAL
						Replace D3_UM	   With SB1->B1_UM
						Replace D3_CONTA   With SB1->B1_CONTA
						Replace D3_DOC	   With SWN->WN_DOC
						Replace D3_QUANT   With 0.00
						Replace D3_CF	   With 'DE8' 	//-- Identifica Movimentacao com Origem no SIGAEIC
						Replace D3_TM	   With '999'
						Replace D3_USUARIO With SubStr(cUsuario,7,15)
						Replace D3_NUMSEQ  With NumSeq()
						Replace D3_EMISSAO With SD2->D2_EMISSAO
						Replace D3_CHAVE   With 'E9' 	//-- N„o Alterar !!!
						Replace D3_QTSEGUM With SB1->B1_QTSEGUM
						Replace D3_SEGUM   With SB1->B1_SEGUM
						Replace D3_IDENT   With ""		//cNumSeqD1  //-- Diferencia as Movimentacoes
						Replace D3_CUSTO1  With aCusto[1]
						Replace D3_CUSTO2  With aCusto[2]
						Replace D3_CUSTO3  With aCusto[3]
						Replace D3_CUSTO4  With aCusto[4]
						Replace D3_CUSTO5  With aCusto[5]
						Replace D3_DOCSWN  With SWN->WN_PO_NUM
						Replace D3_ITEMSWN With SWN->WN_ITEM
						MsUnlock()
						aCM := aClone(aCusto)
						B2AtuComD3(aCM,,,,,,,,,,,,,,,,.F.)
					EndIf
			   		DbSelectArea("SWN")
					DbSkip()
				End
			EndIf

			DbSelectArea("SWN")
			DbSetOrder(1)
			If DbSeek(xFilial("SWN")+SF2->F2_DOC+SF2->F2_SERIE)
	   			While !Eof() .and.;
					WN_FILIAL == xFilial("SWN") .and.;
				   	WN_DOC == SF2->F2_DOC .and.;
				   	WN_SERIE == SF2->F2_SERIE
		   	
		   			If WN_TIPO_NF == "N"
						DbSelectArea("SD3")
						If DbSeek(xFilial("SD3")+SWN->WN_DOC+SWN->WN_PRODUTO)
						    //If D3_DOCSWN == SWN->WN_PO_NUM
								RecLock('SD3',.F.)
								Replace D3_ESTORNO	With "S"
								MsUnlock()
							//EndIf
						EndIf								
					EndIf
			   		DbSelectArea("SWN")
					DbSkip()
				End
			EndIf
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chama a mesma rotina para fazer a exclusao da nota de entrada ³
		//³associada a nota de consignacao.                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nRegSF1 <> 0
			SF1->(dbGoto(nRegSF1))
			SD1->(dbSetOrder(1))
			If	SD1->(MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_lOJA))
				aCfgNFSalva	:= aClone(aCfgNF)
				aCfgNF 		:= MontaCfgNf(63,aCfgNF[SaPergs],.F.)
				Do While !SD1->(EOF()) .And. xFilial("SF1")+SF1->F1_DOC+SF1->F1_SERIE ==;
					xFilial("SD1")+SD1->D1_DOC+SD1->D1_SERIE
					RecLock("SD1",.F.)
					Replace SD1->D1_QTDEDEV	With 0
					Replace SD1->D1_VALDEV	With 0 
					MsUnlock()                    

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Fazer o estorno da distribuicao do material³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        	       If Localiza(SD1->D1_COD) .And. Alltrim(SF1->F1_PEDVEND) == "AUTO"                             	
						aCAB  :={{"DA_PRODUTO",SD1->D1_COD   , nil},;
									{"DA_LOCAL"  ,SD1->D1_LOCAL  , nil},;
									{"DA_NUMSEQ" ,SD1->D1_NUMSEQ , nil},; 
									{"DA_DOC"    ,SD1->D1_DOC    , nil}} 
						cChave	:=	SD1->(D1_COD+D1_LOCAL+D1_NUMSEQ+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA)
						SDA->(DbSetOrder(1))                
						SDA->(MsSeek(xFilial('SDA')+cChave))
						cLoteSDA	:=	SDA->DA_LOTECTL
						lRastro	:=	Rastro(SDA->DA_PRODUTO)
						SDB->(DbsetOrder(1))
						SDB->(MsSeek(xFilial()+cChave))
						aItens	:=	{}
						While !SDB->(EOF()) .And. xFilial('SDB') == SDB->DB_FILIAL .And. cChave == ;
									SDB->(DB_PRODUTO+DB_LOCAL+DB_NUMSEQ+DB_DOC+DB_SERIE+DB_CLIFOR+DB_LOJA)							
							If SDB->DB_TM > "500" .Or. SDB->DB_TIPO # "D"
								SDB->(dbSkip())
								Loop
							EndIf
							If lRastro .And. !(cLoteSDA==SDB->DB_LOTECTL)
								SDB->(dbSkip())
								Loop
							EndIf

							aItem	:=	{}
							For nAuto:= 1 To Len(aStruSDB)
								AAdd(aItem,{SDB->(Field(nAuto)),SDB->(FieldGet(nAuto)),Nil})
							Next
							aItem[nPosEstor][2]	:=	"S"
							Aadd(aItens,aClone(aItem))
							SDB->(DbSkip())
						Enddo	
						lMSErroAuto := .F.       
						SX3->(DbSetOrder(1))                                       
						msExecAuto({|x,y,z,w| mata265(x,y,z,w)},aCab,aItens,4,.T.)
						If lMsErroAuto
							DisarmTransaction()
							MostraErro()
						Endif
					Endif
					SD1->(dbSkip())
				EndDo
				LocxDelNF("SF1",nRegSF1,lMostraCtb,lAglCtb,lContab,lCarteira,.F.,.F.,.T.)
				aCfgNF		:=	aClone(aCfgNFSalva)
			EndIf
   		EndIf
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Estorno da notas de importacao integracao Average.             ³
	  ³ Estornar Movimentos e apagar campo D1_TES para NF de Importação³ 
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
/*	Case lIntegracao .And. cAlias =="SF1" .and. AllTrim(SF1->F1_TIPO_NF) $ "123456789AB" .And.;
		(aCfgNF[SnTipo]==10 .Or. aCfgNF[SnTipo]==13 .Or. aCfgNF[SnTipo]==60) 
  		cPet	:=	LocxPEt(41)
		If !Empty(cPet)
			ExecTemplate(cPet,.F.,.F.)
		EndIf    
  		cPe	:=	LocxPE(41)
		If !Empty(cPe)
			ExecBlock(cPe,.F.,.F.)
		EndIf    
		DbSelectArea('SD1')
		DbSetOrder(1)
		MsSeek(xFilial()+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
		LocxDelRem()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tratamento para as Cargas                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   */
	Case cAlias == "SF1"
		lDesclassif	:=	 (lIntegracao .And. AllTrim(SF1->F1_TIPO_NF) $ "123456789AB" .And.;
			(aCfgNF[SnTipo]==10 .Or. aCfgNF[SnTipo]==13 .Or. aCfgNF[SnTipo]==60)) 
		cA100For:=SF1->F1_FORNECE
		cLoja   :=SF1->F1_LOJA

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa o cabecalho dos Lancamentos Contabeis OnLine   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( lMostraCtb .And. !__TTSinUse) .Or.!Empty(SF1->F1_DTLANC)
			DBSelectArea("SX5")
			MsSeek(xFilial()+"09COM")
			cLoteCom:=IIf(Found(),Trim(X5DESCRI()),"COM ")
			nHdlPrv:=HeadProva(cLoteCom,FunName(),Subs(cUsuario,7,6),@cArquivo)
			If nHdlPrv <= 0
				HELP(" ",1,"A100NOPRV")
			EndIf
		EndIf			

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera Lancamento contabil 665- Exclusao - Total       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 		If !lDesclassif
	 		If !LxMaCanDelF1(nRecno,@aRecSC5,aRecSE2,aCfgNf[SlConFrDp][1],aCfgNf[SlConFrDp][2],aCfgNf[SlRemito],lRSAuto,cOrigFin)
				Return .F.
			EndIf
		Endif
		cAliasGrid	:= "SD1"
		cSeekGrid 	:= "'" + xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA + "'"
		cWhileGrid	:= "SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA == " + cSeekGrid
		cCondIf     := "SD1->D1_ESPECIE == SF1->F1_ESPECIE"
		nIndGrid	:= 1
		aRecSD1		:= AClone(LocxGrid(cAliasGrid,cWhileGrid,cCondIf,,,cSeekGrid,nIndGrid,{"D1_DOC"},,,)[6])
		If lDesclassif
		
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  ³ Estorno da notas de importacao integracao Average.             ³
			  ³ Estornar Movimentos e apagar campo D1_TES para NF de Importação³ 
			  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
  			cPet	:=	LocxPEt(41)
			If !Empty(cPet)
				ExecTemplate(cPet,.F.,.F.)
			EndIf    
  			cPe	:=	LocxPE(41)
			If !Empty(cPe)
				ExecBlock(cPe,.F.,.F.)
			EndIf    
			DbSelectArea('SD1')
			DbSetOrder(1)
			MsSeek(xFilial()+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
			LocxDelRem(@aRecImp)
			If lVerPad975
				aAreaSalva		:=	GetArea()
				For nI := 1 to Len(aRecIMP)
					SWN->(	MSGoto(aRecIMP[nI][2]))
					SD3->(	MSGoto(aRecIMP[nI][1]))
					SB1->(DbSetOrder(1))
					SB1->(DbSeek(xFilial("SB1")+SWN->WN_PRODUTO))
					DbSelectArea('SD3')
					//Confirma posicionamento do arquivo
					If Recno() == aRecIMP[nI][1]                           
						nTotalLcto	+= DetProva(nHdlPrv,'975','MATA103',cLoteCom)
					EndIf
				Next nI
				RestArea(aAreaSalva)
			Endif
		Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apaga o pedido de vendas quando gerado pelo D1_GERAPV      ³ // Verificar
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		a103GrvPV(2,,aRecSC5)		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apaga o arquivo de Livros Fiscais (SF3)                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MaFisAtuSF3(2,"E",SF1->(RecNo()))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apaga as NFs de Despacho gravadas no SF3...                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc == "ARG" .and. SF1->F1_TIPO_NF $ "9"
			MaFisF3Eic(2)
		EndIf
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera os titulos no Contas a Pagar SE2                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !(cTipo$'DIB')
			LxA103SE2(2,aRecSE2)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorna Amarracao com SF8 de nota fiscal de frete        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aCfgNF[SlConFrDp][1]
			A116Grava(.T.,Nil,Nil,A116GetSF8(lContinua),.F.)
			If !lContinua
				Return .F.
			Endif	
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorna Amarracao com SF8 de nota fiscal de despesas     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aCfgNF[SlConFrDp][2]
			A119Grava(.T.,Nil,Nil,A119GetSF8(),.F.)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorna os titulos de NCC ao cliente                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		A103EstNCC()
		Endif
		For nx := 1 to Len(aRecSD1)
			dbSelectArea('SD1')
			MsGoto(aRecSD1[nx])
			dbSelectArea('SF4')
			dbSetOrder(1)
			MsSeek(xFilial()+SD1->D1_TES)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Estorna os arquivos de Gerenciamento de Projetos - 2:Estorno,3:Exclusao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If IntePMS() .And. !IsRemito(1,'SD1->D1_TIPODOC')
				PmsWriteNF(2,"SD1")
				PmsWriteNF(3,"SD1")
      	Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o arquivo de rateios por C.C.                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAux := BuscaSDE()
			Lxa103SD1AtuSDE(2,aClone(aAux[3]),aClone(aAux[2]),aClone(aAux[1]),LxA103Custo(nx))

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Estorna classificação dos remitos                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !aCfgNF[SlRemito]
				
				aArea		:=GetArea()
				aAreaItem:=SD1->(GetArea())
				SD1->(DbSetOrder(1))
				cChaveItem	:=	xFilial("SD1")+SD1->D1_REMITO+SD1->D1_SERIREM+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_COD+SD1->D1_ITEMREM
				aCusto		:=	{SD1->D1_CUSTO/SD1->D1_QUANT,SD1->D1_CUSTO2/SD1->D1_QUANT,SD1->D1_CUSTO3/SD1->D1_QUANT,SD1->D1_CUSTO4/SD1->D1_QUANT,SD1->D1_CUSTO5/SD1->D1_QUANT}
				nQtdItem		:=	SD1->D1_QUANT
				If !Empty(SD1->D1_REMITO) .And. SD1->(MsSeek(cChaveItem))
					NFAtuSCM(nQtdItem,-1,aCusto)
				EndIf
				RestArea(aAreaItem)
				RestArea(aArea)
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Apaga movimentacao no SD3 Qdo Documento de transferencica       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SD1->D1_TIPODOC == '64'
				cFilOrig := RetFilFor(SD1->D1_FORNECE,SD1->D1_LOJA)
				SD3->(DbSetOrder(3))   //D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ
				If SD3->(MsSeek(GetFilOri('SD3',cFilOrig)+SD1->D1_COD+cDepTrf+SD1->D1_NUMSEQ))
					RecLock("SD3",.F.)
					DbDelete()
					MsUnlock()
				EndIf
				SD2->(DbSetOrder(3))
				cMyNumFor := GetNumFor(cFilOrig)
				If !Empty(cMyNumFor) .And. SD2->(MsSeek( GetFilOri('SD2',cFilOrig)+SD1->D1_DOC+SD1->D1_SERIE+cMyNumFor+SD1->D1_COD))
					Reclock("SD2",.F.)
					D2_QTDAFAT += SD1->D1_QUANT
					MsUnlock()
				EndIf
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera Lancamento contabil 655- Exclusao - Itens       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 			If lVerPad655 .And. !Empty(SF1->F1_DTLANC)
				nTotalLcto	+= DetProva(nHdlPrv,'655','MATA103',cLoteCom)
			EndIf
			lAtuEstoq  := SF4->F4_ESTOQUE == "S"
         If !lDesclassif
				If Empty(SD1->D1_REMITO)
				   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				   //³ Estorna a baixa do pedido de compras SC7                 ³
				   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   LxA103SC7(2,lAtuEstoq)									
				   If lAtuEstoq 
					  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  //³Efetua o Estorno do Ativo Imobilizado                                   ³
					  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					  A103GrvAtf(2,SD1->D1_CBASEAF)
					  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  //³ Efetua estornos referentes a devolucao de mercadorias   ³
					  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					  LxA103SD2(2,nx,@aPedPV,IIf(aCfgNF[SnTipo] == 63 ,'D',Nil))
					  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  //³ Estornar lancamento no arquivo SD3  (RE5)             ³
					  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					  If !Empty(SD1->D1_OP) 
						  Lxa103EstRE5()
					  EndIf
					  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  //³ Estorna o controle de qualidade da Microsiga/Celerina   ³
					  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					  LxA103AtuQuali(SD1->D1_COD, SD1->D1_DOC, SD1->D1_SERIE, SD1->D1_FORNECE, SD1->D1_LOJA, SD1->D1_ITEM, cTipo, .F., 2)
					  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  //³ Estorna os saldos do arquivo SB2                         ³
					  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					  LxA103SB2(2)
					  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  //³ Estorna o arquivo de Saldo Em/De Poder de Terceiros  SB6 ³
					  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					  LxA103EstSB6()
					  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  //³ Estorna o Servico do WMS (DCF)                           ³
					  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					  A103EstDCF()
				   EndIf	  
				Endif
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Estorna  Amarracao no cadastro ProdutoxFornecedor SA5 SX5³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			LxA103AtuAmarr(2)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Apaga os dados referentes ao CIAP SF9                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			LxA103SF9(2)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Estorna o Movimento de Custo de Transporte - Integracao TMS             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If IntTMS()  .And. (Len(aRatVei)>0 .Or. Len(aRatFro)>0)
				EstornaSDG("SD1")
			EndIf								
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exclui o item da NF SD1                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If GetNewPar("MV_NGMNTES","N") == "S"
				NGSD1100E()
			EndIf
			cPet	:=	LocxPEt(28)
			If !Empty(cPEt)                   
				ExecTemplate(cPEt,.F.,.F.,aCfgNF[SlConFrDp])
			Endif
			cPe	:=	LocxPE(28)
			If !Empty(cPE)                   
				ExecBlock(cPE,.F.,.F.,aCfgNF[SlConFrDp])
			Endif
			If !lDesclassif
				RecLock('SD1',.F.,.T.)
				dbDelete()
				MsUnlock()
			Endif
		Next nX
		dbSelectArea('SF1')
		MsGoto(nRecno)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera Lancamento contabil 665- Exclusao - Total       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lVerPad665 .And. !Empty(SF1->F1_DTLANC)
			nTotalLcto	+= DetProva(nHdlPrv,'665','MATA103',cLoteCom)
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera Lancamento contabil 995- Exclusao - Total - EIC ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lIntegracao .And. lVerPad995 .And. !Empty(SF1->F1_DTLANC)
			nTotalLcto	+= DetProva(nHdlPrv,'995','MATA103',cLoteCom)
		EndIf

		If lUsaCor //libera o numero correlativo
			CORR_EXCL(SF1->F1_DTDIGIT,SF1->F1_NUMCOR)
		Endif
		If !lDesclassif
			RecLock('SF1',.F.,.T.)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apaga os titulo de recolhimento de impostos          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aCfgNf[ScAliasFin]=="SE2"
				ApagTitImp(cAlias)
			Endif

			cPet	:=	LocxPEt(29)
			If !Empty(cPEt)
				ExecTemplate(cPEt,.F.,.F.)
			EndIf
			cPe	:=	LocxPE(29)
			If !Empty(cPE)
				ExecBlock(cPE,.F.,.F.)
			EndIf

			dbDelete()
			MsUnlock()
		Endif	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Efetua a gravacao dos Lancamentos Contabeis               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lContab    .And. nHdlPrv > 0 .And. nTotalLcto > 0
			RodaProva(nHdlPrv,nTotalLcto)
			lLctoOk	:= cA100Incl(cArquivo,nHdlPrv,3,cLoteCom,lMostraCtb,lAglCtb)
			If lLctoOk .And. !Empty(aRecIMP) .And. lVerPad975
				For nI:= 1 To Len(aRecIMP)
					SD3->(MsGoTo(aRecIMP[nI][1]))
					If SD3->(Recno()) == aRecIMP[nI][1] .And. aRecIMP[nI][1]<>0
						RecLock('SD3',.F.)
						Replace D3_DTLANC With dDataBase
						MsUnLock()
					Endif
				Next
			Endif
		EndIf
	EndCase
Endif

MsUnLockAll()
Return(lRet)

//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Static Function NfAtuSCN(nQuant,nSigno)
Local nCN := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetuar tratamento dos Remitos de Vendas...            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("SD2",.F.)
Replace D2_QTDAFAT With D2_QTDAFAT - (nQuant * nSigno)
Replace D2_QTDEFAT With D2_QTDEFAT + (nQuant * nSigno)
If D2_QTDEFAT < 0
	Replace D2_QTDEFAT With 0
EndIf
MsUnLock()

Return Nil

//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Static Function NfAtuSCM(nQuant,nSigno,aCusto)
Local nCN := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Remito de entrada                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("SD1",.F.)
Replace D1_QTDACLA With D1_QTDACLA - (nQuant * nSigno)
MsUnlock()             

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza custo da movimentacao original de acordo com a movimentacao atual³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SF4->(DbSetOrder(1))
If SF4->(MsSeek(xFilial()+SD1->D1_TES)) .AND. SF4->F4_ESTOQUE == "S"
	ATUDIFCUSREM(aCusto,nQuant,nSigno)
Endif
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BUSCASDE  ºAutor  ³Leandro C.G.        º Data ³  19/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna dados referentes ao Rateio por Centro de Custo      º±±
±±º          ³relacionado a uma determinada Nota Fiscal             	  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Obs.: Considera que o arquivo de Notas Fiscais ja esta posicionado no registro correto

aRet	- 	Retorno da funcao
			[1] - aHeader do SDE
			[2] - Recno's do SDE           
			[3] - aRatCC

*/

Function BuscaSDE()

Local nItemSDE		:= 0
Local nUsadoSDE 	:= 0
Local aHeaderSDE	:= {}
Local aRecSDE		:= {}
Local aRatCC		:= {}
Local cItemSDE		:= ""
Local aRet			:= Array(3)
Local aArea			:= GetArea()

DBSelectArea("SDE")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona arquivo SDE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsSeek(xFilial("SDE")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)

While 	!Eof() 									.And.;
		xFilial('SDE')	== SDE->DE_FILIAL 		.And.;
		SF1->F1_DOC 	== SDE->DE_DOC 		.And.;
		SF1->F1_SERIE 	== SDE->DE_SERIE 		.And.;
		SF1->F1_FORNECE	== SDE->DE_FORNECE		.And.;
		SF1->F1_LOJA 	== SDE->DE_LOJA

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nUsadoSDE==0
		DBSelectArea("SX3")
		DBSetOrder(1)
		MsSeek("SDE")
		While	!EOF() .And. SX3->X3_ARQUIVO == "SDE"
			If X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
				nUsadoSDE++
				Aadd(aHeaderSDE,{ 	TRIM(X3Titulo())	,;
									SX3->X3_CAMPO		,;
									SX3->X3_PICTURE		,;
									SX3->X3_TAMANHO		,;
									SX3->X3_DECIMAL		,;
									SX3->X3_VALID		,;
									SX3->X3_USADO		,;
									SX3->X3_TIPO		,;
									SX3->X3_ARQUIVO		,;
									SX3->X3_CONTEXT 			})
			EndIf
			DBSelectArea("SX3")
			DBSkip()
		EndDo
	EndIf

	Aadd(aRecSDE,SDE->(RecNo()))					
	If cItemSDE <> 	SDE->DE_ITEMNF
		cItemSDE	:= SDE->DE_ITEMNF
		Aadd(aRatCC,{cItemSDE,{}})
		nItemSDE++
	EndIf
	Aadd(aRatCC[nItemSDE][2],Array(nUsadoSDE+1))
					
	For nY := 1 to Len(aHeaderSDE)
		If aHeaderSDE[nY][10] <> "V"
			aRatCC[nItemSDE][2][Len(aRatCC[nItemSDE][2])][nY] := SDE->(FieldGet(FieldPos(aHeaderSDE[nY][2])))
		Else
			aRatCC[nItemSDE][2][Len(aRatCC[nItemSDE][2])][nY] := SDE->(CriaVar(aHeaderSDE[nY][2]))
		EndIf
		aRatCC[nItemSDE][2][Len(aRatCC[nItemSDE][2])][nUsadoSDE+1] := .F.
	Next nY
	DBSelectArea("SDE")
	
	DBSkip()

EndDo

aRet[1] := aClone(aHeaderSDE)
aRet[2] := aClone(aRecSDE)
aRet[3] := aClone(aRatCC)

Return(aRet)
           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MONTARATCCºAutor  ³Leandro C.G.        º Data ³  20/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Chama a tela que efetua o rateio por centro de custos       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function MontaRatCC()

Local nPosItem		:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_ITEM"		} )
Local nPosCC		:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_CC"		} )
Local nPosConta	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_CONTA"		} )
Local nPosItemCta	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_ITEMCTA"	} )
Local nPosCLVL		:= Ascan(aHeader,{|x| AllTrim(x[2]) == "D1_CLVL"		} )
Local nPosRateio	:= aScan(aHeader,{|x| AllTrim(x[2]) == "D1_RATEIO"	} )

If 	nPosItem > 0 .And. nPosCC 		> 0 .And. nPosConta > 0 .And. nPosItemCta > 0 .And.;
	nPosClVl > 0 .And. nPosRateio 	> 0
	Lxa103RatCC()
Else
	Alert(STR0098 + CHR(10) + ; //"Para utilizar esta opcao se faz necessario que os seguintes campos estejam em uso e disponiveis:"
	"D1_ITEM"    + CHR(10) + ;
	"D1_CC"      + CHR(10) + ;
	"D1_CONTA"   + CHR(10) + ;
	"D1_ITEMCTA" + CHR(10) + ;
	"D1_CLVL"    + CHR(10) + ;
	"D1_RATEIO")
EndIf

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LocXFatAut ºAutor  ³Marcello            º Data ³  15/03/2002  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                              º±± 
±±º			 ³                                                     			º±± 
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LocXFatAut()
Local aNumNF:={},aRet:={}
If GetMV("MV_FACTAUT") == "N"
	If (Type("lLocxAuto") <> "U" .And. lLocxAuto)
		aRet := LocXSx5NF(,lLocxAuto,aAutoCab)
	Else
		aRet := LocXSx5NF(&(cNomeDlg))
	Endif
Else
	If !Empty(aPE[31][1]) .And.FindFunction("U_"+aPE[31][1])
		aNumNF := ExecBlock(aPe[31][1],.F.,.F.)
	ElseIf	FindFunction("U_"+aPE[31][2])
		aNumNF := ExecBlock(aPe[31][2],.F.,.F.)
	Else
		aNumNF := {"","",space(TamSx3('F2_SERIE')[1])}
	EndIf
	aRet:={AllTrim(aNumNF[1])+aNumNF[2],aNumNF[3]}
EndIf
Return(aRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LocXSx5NF  ºAutor  ³Marcello            º Data ³  15/03/2002  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                              º±± 
±±º			 ³                                                     			º±± 
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LocXSx5NF(oDlgPae,lLocxAuto,aAutoCab)
Local nTimes
Local aSerNF 	:= {}
Local nTamNota	:= TamSX3("F1_DOC")[1]
Local nTamSerie	:= TamSX3("F1_SERIE")[1]
Local oDlg,cCadastro := OemToAnsi(STR0099),cVarQ:="  ",oQual    //"Nr de Fatura"
Local nOpcA 	:= 0, lDone := .F.
Local lAbandona := .F., lInterno := .T.
Local nCntErro  := 0
Local nTimeOut	:=	GetMv("MV_NOTAOUT")
Local nPosNum   := 0
Local nPosSer   := 0
Local cLabelSer := OemToAnsi(STR0100)  //"Serie Factura"
Local cLabelDoc := OemToAnsi(STR0101)  //"NR de Factura"
PRIVATE lSX5Troca := .F.
vNumero :=""
cFiltro := ""
cPet	:=	LocxPEt(32)
If !Empty(cPet)
	cFiltro := ExecTemplate(cPet,.F.,.F.)
EndIf
cPe	:=	LocxPE(32)
If !Empty(cPe)
	cFiltro := ExecBlock(cPe,.F.,.F.)
EndIf
aSerNF := {}
If cPaisLoc == "SAL"
   cCadastro  := OemToAnsi(STR0217)  //"Num. Docto"        
   cLabelSer  := OemToAnsi(STR0218)  //"Serie Docto"
   cLabelDoc  := OemToAnsi(STR0219)  //"NR de Docto"   
EndIf
dbSelectArea("SX5")
dbSetOrder(1)
dbSeek( xFilial("SX5")+"01" )
If (Type("lLocxAuto") == "U" .Or. !lLocxAuto)

	While !Eof() .and. X5_FILIAL+X5_TABELA == xFilial("SX5")+"01"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Filtrar as Serie a serem mostradas...                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! Empty(cFiltro)
			If Subs(SX5->X5_CHAVE,1,3) $ cFiltro
				AADD( aSerNF,{ Padr( X5_CHAVE, 3 ), StrZero( Val( X5Descri() ),nTamNota ) } )
			EndIf
		Else
			AADD( aSerNF,{ Padr( X5_CHAVE, 3 ), StrZero( Val( X5Descri() ),nTamNota ) } )
		EndIf
		dbSkip()
	EndDo
	If (Len(aSerNF) == 0) .Or. lAbandona
		Help(" ",1,"A460FLOCK")
		Return( {} )
	Endif
	
	If Len(aSerNF) > 1 
		DEFINE MSDIALOG oDlg TITLE cCadastro From 10,30 To 19,68 OF oDlgPae //oMainWnd
		@ .5,.80 LISTBOX oQual VAR cVarQ Fields HEADER cLabelSer,cLabelDoc SIZE 130,42 ON DBLCLICK (aSerNF:=aSX5Troca(oQual:nAt,aSerNF,nTimeOut),oQual:Refresh()) NOSCROLL  //"Serie Factura"###"NR de Factura"
		oQual:SetArray(aSerNF)
		oQual:bLine := { || {aSerNf[oQual:nAT,1],aSerNf[oQual:nAT,2]}}
		DEFINE SBUTTON FROM 51,80  TYPE 1 ACTION (nOpca := 1,cNumero:=aSerNf[oQual:nAt,2],cSerie:=aSerNf[oQual:nAt,1],oDlg:End()) ENABLE OF oDlg
		DEFINE SBUTTON FROM 51,107 TYPE 2 ACTION (nOpcA := 3,oDlg:End()) ENABLE OF oDlg
		ACTIVATE MSDIALOG oDlg
	Else
		cNumero := aSerNf[1,2]
		cSerie  := aSerNf[1,1]
		nOpcA   := 1
	EndIf
	IF (nOpcA != 1)
		Return ( {} )
	Endif
	If cPaisLoc == "SAL" .And. !LocxCliSer(cSerie)
	   //"Atencao!"###"Os tipos de documento e cliente sao incompativeis."###
       //"A serie iniciada por 0(zero) deve ser usada para o documento do tipo Credito Fiscal, "  		
       //"enquanto a serie iniciada por 1(um) deve ser utilizada para Fatura."  									      
       //"A serie da Nota de Remissao se inicia com 2(dois), da Nota de Credito com 3(tres) e da Nota de Debito com 4(quatro)."          
	   //"Ok"
	   Aviso(STR0209,STR0210+chr(13)+STR0213+STR0214+STR0216,{OemToAnsi(STR0211)})
	   Return ( {} )	   
	EndIf
	If !lSX5Troca
		vNumero := cNumero
	Endif

Else

	nPosNum  := Ascan(aAutoCab, { |x| Upper(AllTrim(x[1]))=="F2_DOC"   })
	nPosSer  := Ascan(aAutoCab, { |x| Upper(AllTrim(x[1]))=="F2_SERIE" })
	
	If nPosNum > 0
		cNumero := aAutoCab[nPosNum][2]
	Else
		cNumero := Space(nTamNota)
	Endif
	If nPosSer > 0
		cSerie	:= aAutoCab[nPosSer][2]
	Else
		cSerie	:= Space(nTamSerie)
	Endif

Endif

If DbSeek( xFilial("SX5")+"01"+cSerie,.F. )
	If (Type("lLocxAuto") <> "U" .And. lLocxAuto)
		cNumero := IIf(Empty(cNumero),X5Descri(),cNumero)
	Endif
	cNumero:=StrZero(Val(cNumero),nTamNota)
	nTimes := 0
	While !MsRLock() .and. nTimes < 10
		nTimes++
		Inkey(.1)
		DbSeek( xFilial("SX5")+"01"+cSerie,.F. )
	End
	IF RecLock("SX5",.F.)
		Replace X5_DESCRI  With cNumero
		Replace X5_DESCENG With cNumero
		Replace X5_DESCSPA With cNumero
		MsUnlock()
	Else
		Return( {} )
	Endif
Else
	MsRUnLock()
	Return( {} )
EndIf
	
Return( { cNumero, cSerie } )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LocXStock ³ Autor ³ Lucas                 ³ Data ³ 08.05.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Apresenta consulta de estoque pressionando F4               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LocXStock(cTipo,cVar)

Local lGrade	:= GetMv("MV_GRADE")
Local nPProduto := aScan(aHeader,{|x| AllTrim(x[2])=="D2_COD" 		})
Local nPTes		:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_TES"		})
Local nPLocal	:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_LOCAL"	})
Local nPQuant 	:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_QUANT"	})
Local nPPrcVen  := aScan(aHeader,{|x| AllTrim(x[2])=="D2_PRCVEN"	})
Local nPIdent 	:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_IDENTB6"	})
Local nPSerie	:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_SERIORI"	})
Local nPosNF	:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_NFORI"	})
Local nPItemOri := aScan(aHeader,{|x| AllTrim(x[2])=="D2_ITEMORI"	})
Local aTeclas	:= {}
Local cProduto  := ""
Local cLocal    := ""
Local cTes      := ""
Local nItem     := n
Local nRecnoSD1 := 0
Local nRecnoSD2 := 0
Local aArea		 := {}

#IFDEF TOP
	If Alias() $ 'SF2||SF1' .And. !Empty(dbFilter())
		aArea	:=	{Alias()}						
	Else
		aArea		:= { Alias() , IndexOrd() ,  RecNo() }
	Endif
#ELSE	
	aArea		:= { Alias() , IndexOrd() ,  RecNo() }
#ENDIF	                                             
	
cProduto := aCols[n][nPProduto]
cLocal	 := aCols[n][nPLocal]
cTes	 := aCols[n][nPTes]

//Estas variaveis sao usadas dentro da F4Lote, por isto devem ser privates
Private	nPosLote		:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_NUMLOTE"})
Private	nPosLotCtl 	:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_LOTECTL"})
Private	nPosDValid	:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_DTVALID"})
Private	nPosPotenc 	:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_POTENCI"})

DEFAULT cVar	:=	READVAR()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva as taclas de atalhos para posterior restauracao                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTeclas := ContTeclas()

dbSelectArea("SF4")
dbSetOrder(1)
MsSeek(xFilial("SF4")+cTes)

If ( lGrade )
	MatGrdPrrf(@cProduto)
EndIf

cCpoQtd := "M->D2_QUANT"
cCpoPrc := "M->D2_PRCVEN"
Do Case                                    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³F4 para Nota fiscal original                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case cTipo == "2" .And. "D2_NFORI" $ cVar //Saida por devolucao         
		If F4NfOri(,,cVar,M->F2_CLIENTE,M->F2_LOJA,cProduto,"A466",,,@nRecnoSD1)
			LxA103SD1ToaCols(nRecnoSD1,nItem)
		EndIf	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³F4 para Localizacao Devolucao de poder de 3ros.                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case cTipo == "1" .And. aCfgNF[ScTipoDoc] == "N" .And. ( "D2_QUANT" $ cVar .And. SF4->F4_PODER3=="D" )
		If nPIdent*nPItemOri*nPSerie*nPosNF > 0
			A440F4( "SB6",cProduto,cLocal,"B6_PRODUTO","D",M->F2_CLIENTE,M->F2_LOJA,.F.,.F.,,"C")
		Else
			Aviso(STR0018,STR0098+CRLF+"D2_IDENTB6"+CRLF+"D2_SERIORI"+CRLF+"D2_NFORI"+CRLF+"D2_ITEMORI",{"OK"})					 //"Esta nota esta sendo digitada por outra estacao"
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³F4 para Rastreabilidade                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case cTipo == "3" .And. ( "D2_NUMLOTE" $ cVar .Or. "D2_LOTECTL" $ cVar )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Variaveis Privates utilizadas na  funcao  F4Lote                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If F4Lote(,,,"A467",cProduto,cLocal)
			MaFisAlt('IT_QUANT'  ,aCols[n,nPQuant],n)
		Endif	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³F4 para Localizacao Fisica                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case cTipo == "3" .And. "D2_LOCALIZ" $ cVar 
      If F4Localiz( ,,, "A467" )  //"A440" 
			MaFisAlt('IT_QUANT'  ,aCols[n,nPQuant],n)
		Endif
	Case cTipo $ "12" .And. (Empty(cVar) .Or. ( "D2_QUANT" $ cVar ) .Or. ( "D2_COD" $ cVar  ))
		If ( ExistBlock('A440STK') )
			ExecBlock('A440STK',.f.,.f.)
		Else
			A440Saldo(.F.)
		EndIf
EndCase
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Atualiza o browse de quantidade de produtos.³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
AtuLoadQt()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura as teclas de atalhos.                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ContTeclas(aTeclas)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a entrada da rotina                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(aArea[1])
If Len(aArea)>1
	dbSetOrder(aArea[2])
	MsGoto(aArea[3])
Endif
Return(.T.)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LocXAvStok³ Autor ³ Marcello             ³ Data ³ 19.03.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o saldo em estoque                                  ³±±
±±³          ³             											      		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Faturamento                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LocXAvStok(aCpItens,aCItens)

LOCAL lEstoque	:= .T.
LOCAL nx 		:= 0
LOCAL nQtd 		:= 0.00
LOCAL nPosLocal := 0, nPosQuant := 0.00,nPosPedido:=0
LOCAL nPosLotCtl:= 0, nPosNumLot := 0, nPosLocaliz := 0, nPosNumSer := 0
LOCAL cCodProd	:= CriaVar("D2_COD")
LOCAL cLocal	:= CriaVar("D2_LOCAL")
LOCAL cLoteCtl	:= CriaVar("D2_LOTECTL")
LOCAL cNumLote	:= CriaVar("D2_NUMLOTE")
LOCAL cLocaliz	:= ""
LOCAL cPedido 	:= ""
LOCAL cNumSer	:= ""
LOCAL aProd		:= {}
LOCAL nCols		:= 0
LOCAL cAux		:= ""
LOCAL	nPosProd   := Ascan( aCpItens,{ |x| Alltrim(x) == "D2_COD" } )
          
nPosTES    := Ascan( aCpItens,{ |x| Alltrim(x) == "D2_TES" } )
If nPosTES == 0
	Help(" ",1,"A467NOTES")
	lEstoque:=.F.
Else
	nPosLocal  := Ascan( aCpItens,{ |x| Alltrim(x) == "D2_LOCAL" } )
	nPosQuant  := Ascan( aCpItens,{ |x| Alltrim(x) == "D2_QUANT" } )
	nPosLotCtl := Ascan( aCpItens,{ |x| Alltrim(x) == "D2_LOTECTL" } )
	nPosNumLot := Ascan( aCpItens,{ |x| Alltrim(x) == "D2_NUMLOTE" } )
	nPosLocaliz:= Ascan( aCpItens,{ |x| Alltrim(x) == "D2_LOCALIZ" } )
	nPosNumSer := Ascan( aCpItens,{ |x| Alltrim(x) == "D2_NUMSERI" } )
	nPosRemito := Ascan( aCpItens,{ |x| Alltrim(x) == "D2_REMITO" } )
	nPosTPDCENV:= Ascan( aCpItens,{ |x| Alltrim(x) == "D2_TPDCENV"} )
	nPosPedido := Ascan( aCpItens,{ |x| Alltrim(x) == "D2_PEDIDO" } )

	SF4->( dbSetOrder(1) )
	nCols:=Len(aCpItens)+1
	For nX:=1 to Len(aCols)

		If (GetMV("MV_ESTNEG")=="N").Or. Rastro(aCItens[nX][nPosProd]) .Or. Localiza(aCItens[nX][nPosProd])

			If !aCItens[nX][nCols]
				SF4->( MsSeek(xFilial("SF4")+aCItens[nX,nPosTES]) )
				IF SF4->F4_ESTOQUE == "S" .And.(aCfgNF[SlRemito] .Or. Empty(aCItens[nX][nPosRemito]).Or.nPosTPDCENV==0 .Or. aCItens[nX][nPosTPDCENV]=="1".Or. aCItens[nX][nPosTPDCENV]==_RMCONS )
					If nPosLocaliz>0
						cLocaliz := aCItens[nX][nPosLocaliz]
					Else
						cLocaliz:= ""
					Endif
					If nPosNumser>0
						cNumSer := aCItens[nX][nPosNumSer]
					Else
						cNumSer:= ""
					Endif
					If nPosPedido>0
						cPedido := aCItens[nX][nPosPedido]
					Else
						cPedido:= ""
					Endif
					If nPosProd > 0
						cCodPro := aCItens[nX][nPosProd]
					Else
						cCodPro	:= ""
					EndIf
					If nPosLocal > 0
						cLocal := aCItens[nX][nPosLocal]
					Else
						cLocal := ""
					EndIf
					If nPosQuant > 0
						nQtd := aCItens[nX][nPosQuant]
					Else
						nQtd := 0
					EndIf
					If nPosLotCtl > 0
						cLoteCtl := aCItens[nX][nPosLotCtl]
					Else
						cLoteCtl := ""
					EndIf
					If nPosNumLot > 0
						cNumLote := aCItens[nX][nPosNumLot]
					Else
						cNumLote := ""
					EndIf
					cAux:=cCodPro+cLocal+cLoteCtl+cNumLote+cLocaliz+cNumSer+If(Empty(cPedido),".F.",".T.")
					nPos:=Ascan(aProd,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]+x[7]==cAux})
					If nPos==0
						Aadd(aProd,{cCodPro,cLocal,cLoteCtl,cNumLote,cLocaliz,cNumSer,If(Empty(cPedido),".F.",".T."),nQtd})
					Else
						aProd[nPos][8]+=nQtd
					Endif
				Endif
			Endif
		Endif	
	Next
				
	nCols:=Len(aProd)
	If nCols>0
		nX:=0
		lEstoque:=.T.
		While nX<nCols .and. lEstoque
			nX++
			If !SaldoOk(aProd[nX][1],aProd[nX][2],aProd[nX][8],aProd[nX][3],aProd[nX][4],aProd[nX][5],aProd[nX][6],&(aProd[nX][7]))
				Aviso(STR0018,STR0070,{STR0021})			 //"ATENCAO"###"Nao e permitido tornar o saldo em estoque negativo"###"OK"
				lEstoque := .F.
			EndIf
		Enddo
	EndIf
Endif
Return lEstoque 
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LocXAvCred³ Autor ³ Lucas                ³ Data ³ 08.05.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar o Valor digitado e verificar o limite de Credito.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Faturamento                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LocXAvCred(aCpItens,aCItens)
LOCAL lRet := .T.
LOCAL lCredito  := .F.
LOCAL lCredVenc := .F.
LOCAL lLibNoDp  := GetMV("MV_LIBNODP")=="S"
LOCAL nPosTES   := 0
LOCAL nPosQuant := 0
LOCAL nPosPreco := 0
LOCAL nVlrTotal := 0.00
LOCAL nPreco    := 0.00
LOCAL cBlCred   := ""
LOCAL aEmpenho  := {}
LOCAL nCols		:= 0

nPosTES		:= Ascan( aCpItens,{ |x| Alltrim(x) == "D2_TES" } )
nPosQuant	:= Ascan( aCpItens,{ |x| Alltrim(x) == "D2_QUANT" } )
nPosPreco	:= Ascan( aCpItens,{ |x| Alltrim(x) == "D2_PRCVEN" } )
nCols		:= Len(aCpItens)+1


//Bruno : Necesito somar os impostos
If nPosTES > 0
	nVlrTotal := 0.00
	SF4->( dbSetOrder(1) )
	For nI := 1 To Len(aCItens)
		If !aCItens[nI][nCols]
			SF4->( MsSeek(xFilial("SF4")+aCItens[nI,nPosTES]) )
			If ( SF4->F4_DUPLIC == "S" )
				nVlrTotal += ( aCItens[nI][nPosQuant]*aCItens[nI][nPosPreco] )
			EndIf
		Endif
	Next nI
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetuar a avaliacao do Cr‚dito...                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lCredito := MaAvalCred(SA1->A1_COD,SA1->A1_LOJA,nVlrTotal,nMoedaNF,.F.,@cBlCred,@aEmpenho)

If ! lCredito
	If !Empty(cBlCred)
		If     cBlCred == "01"
			cMsg := STR0102 //"01-Sin Limite de Cr‚dito"
		ElseIf cBlCred == "04"
			cMsg := STR0103 //"04-Limite de Cr‚dito Vencido"
		Else
			cMsg := STR0104 //"99-Otros"
		EndIf
		Help(" ",1,"A467LC",,cMsg,4,5)
	EndIf
EndIf
Return( lCredito )
//----------------------------------------------------------------------------------------------------------------------//
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ EICToNf  ºAutor  ³Microsiga           º Data ³  20020216   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Legenda				                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*
Function EICToNf()
Local aRecs    := {}
Local aRet     := {}
Local nI       := 0
Local nPosItem := 0
Local cCliFor  := M->F1_FORNECE
Local cLoja    := M->F1_LOJA
Local cSeek    := "'" + xFilial('SD1')+cCliFor+cLoja + "'"
Local nIndex   := 0
Local cWhile   := "!EOF() .And. SD1->D1_FILIAL+SD1->D1_FORNECE+SD1->D1_LOJA== " + cSeek
Local cCondicao:= "Empty(D1_TES)"
Local aCposF4  := {"D1_DOC",;
				    "D1_ITEM" ,;
				    "D1_COD"  ,;
				    "D1_UM"   ,;
				    "D1_QUANT",;
				    "D1_LOCAL" }
				                                
If Empty(cCliFor) .Or. Empty(cLoja)
	Aviso(cCadastro,STR0094,{STR0021}) //"Llene los datos del encabezado."###"OK"
	Return
EndIf

aRet 	:= LocxF4("SD1",nIndex,cWhile,cSeek,aCposF4,,STR0125,cCondicao,.T.,,,)  // Retorna os Recnos das linhas selecionadas "Notas Fiscais de Importação"
If ValType(aRet)=="A" .And. Len(aRet)==3
	aRecs := aRet[3]
EndIf

If ValType(aRecs)!="A" .Or. (ValType(aRecs)=="A" .And. Len(aRecs)==0)
	Return
Else
	aCols:={}
EndIf
nPosItem := AScan(aHeader,{|x| Upper(Alltrim(x[2]))=="D1_ITEM"})
For nI := 1 To Len(aRecs)
	SD1->(MsGoto(arecs[nI]))
	If Empty(M->F1_DOC)
		M->F1_DOC   := SD1->D1_DOC
		M->F1_SERIE := SD1->D1_SERIE
	EndIf
	AAdd(aCols,Array(Len(aHeader)+1))
	aCols[Len(aCols)][Len(aHeader)+1] := .F.
	AEval(aHeader,{|x,y| aCols[Len(aCols)][y]:=FieldGet(FieldPos(x[2])) })
	aCols[Len(aCols)][nPosItem]:= StrZero(Len(aCols),2)
Next nI
MaFisClear()
MaColsToFis(aHeader,aCols,,"MT100",.T.)
oGetDados:obrowse:refresh()
Return

*/
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LocxPesq  ³ Autor ³Bruno Sobieski         ³ Data ³23.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tratamento do Filtro e simulacao de SoftSeek na pesquisa.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LocxPesq(bFilBrow)
AxPesqui()
Eval(bFilBrw)
Return(.T.)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LocxLegenda³ Autor ³ Bruno Sobieski       ³ Data ³ 24.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOCXNF                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LocxLegenda(cAlias,lFiltra,cDescGer)
Local aLegenda := { 	{"DISABLE"   ,STR0013,{"01","10"}}  ,; //"NF Normal"
							{"BR_CINZA"  ,STR0015,{"11","12","52","62"}}  ,; //"NF de Beneficiamento"
							{"BR_AMARELO",STR0016,{"04","05","06","07"}}  ,; //"NF de Devolucao"
							{"BR_PINK"   ,STR0014,{"02","03","08","09"}}  ,; //"NF de Compl. Preco"
							{"BR_MARRON" ,DESCREM,{"50","60"}}  ,; //"Remito"
							{"BR_AZUL"	 ,DESCREM+STR0105,{"51","53","61"}} ,; 	//"Remito de devolucao"
							{"BR_PRETO"	 ,DESCREM+STR0185,{"54","64"}}} 	    //"Remito de Transferencia"
Local aLeg		:=	{}     
Local nX,nY             

DEFAULT cAlias		:=	aCfgNf[SAliasHead]
DEFAULT lFiltra	:=	GetMv('MV_FLTD1D2')
DEFAULT cDescGer	:=	aCfgnf[ScDescGer]

If cAlias == "SF1"
	AAdd(aLegenda,	{"BR_LARANJA",STR0163,{"13"}})      	//"Desp.imp./Frete"
	If lIntegracao
		AAdd(aLegenda,	{"BR_PRETO", STR0159,{"10"}} ) //"NF Importacao (classificada)"
		AAdd(aLegenda,	{"BR_VERDE", STR0160,{"10"}} ) //"NF Importacao ( nao classif.)"
	Endif
	AAdd(aLegenda,	{"BRANCO" ,DESCREM+STR0145,{"63"}}) 	//"Retorno simbolico"
Endif
If lFiltra
	For nX:=	1	To Len(aLegenda)
		For nY	:=	1 To Len(aLegenda[nX][3])
			If aLegenda[nX][3][nY] $ aCfgNf[ScFilRot]
				AAdd(aLeg, {aLegenda[nX][1], aLegenda[nX][2]})			
				Exit //nY
			Endif
		Next nY	
	Next nX
Else
	For nX:=	1	To Len(aLegenda)
		AAdd(aLeg, {aLegenda[nX][1], aLegenda[nX][2]})			
	Next
Endif

BrwLegenda(cDescGer,STR0017 ,aLeg)

Return .T.
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NFSetPrv   ³ Autor ³ Bruno Sobieski       ³ Data ³ 24.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega os valores do array de configuracao em variaveis   ³±±
±±³          ³ necessarias cada vez que muda o aCfgNF.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOCXNF                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function NFSetPRV(aNF)
nNFTipo		:= aNF[SnTipo]
cNFTipo		:= aNF[ScTipoDoc]
cEspecie 	:= aNF[ScEspecie]
lCliente		:= aNF[ScCliFor]=="SA1"
cCadastro	:=	aNF[ScDescri]

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NfAtuFlds  ³ Autor ³ Guilherme C.Leal     ³ Data ³ 24.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza variaveis do MATXFIS relativas ao calculo de impos³±±
±±³          ³ tos                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOCXNF                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NfAtuFlds(cCampo)
Local nPosTotal := 0
Local aSX7
If aSX7_Total == Nil
	aSX7_Total := SetSX7Total()
Endif

aSX7	:=	aClone(aSX7_Total)

/*
If AllTrim(cCampo)  == "M->D1_VUNIT" .Or. AllTrim(cCampo) == "M->D2_PRCVEN" .Or. ;
	 AllTrim(cCampo) == "M->D1_QUANT" .Or. AllTrim(cCampo) == "M->D2_QUANT" .Or. ;
	 AllTrim(cCampo) == "M->D1_DESC"  .Or. AllTrim(cCampo) == "M->D2_DESC" .Or. ;
	 AllTrim(cCampo) == "M->D1_VALDESC" .Or. AllTrim(cCampo) == "M->D2_DESCON" .Or. ;
  
		Ascan(aSX7_Total, {|x| x[1]==cCampo) > 0
 */		
For nX:= 1 To Len(aSX7_TOTAL)
	If aSX7_TOTAL[nX][1]==cCampo
		nPosTotal := AScan(aHeader,{|x| AllTrim(x[2]) == aSX7[nX][2] })
		If nPosTotal > 0 
			nPosRef := AT('MAFISREF("',Upper(aHeader[nPosTotal][6])) + 10
			cRefCols:=Upper(Substr(aHeader[nPosTotal][6],nPosRef,AT('","MT100",',aHeader[nPosTotal][6])-nPosRef ))
			If MaFisFound(Substr(cRefCols,1,2),n)
	  			If MaFisRet(n,cRefCols)   <> ACols[n][nPosTotal]
					MaFisAlt(cRefCols,aCols[n][nPosTotal],n)  
					//Executar a validação do total
					&("M->"+aHeader[nPosTotal][2])	:=	aCols[n][nPosTotal]
					MaFisRef(cRefCols,"MT100",aCols[n][nPosTotal])  
					//&(aHeader[nPosTotal][6])
					ModxAtuObj()
				EndIf	
			EndIf
		EndIf
	Endif
Next
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NFFldOk    ³ Autor ³ Guilherme C.Leal     ³ Data ³ 24.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Set Bloco para atualizacao dos campos, apos gatilhos.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOCXNF                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NFFldOk()
oGetDados:oBrowse:bEditCol := &("{|| NfAtuFlds('" + ReadVar() + "') }")
Return .T.
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GetDescRem ³ Autor ³ Bruno Sobieski       ³ Data ³ 04.06.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pega a descricao do remito.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOCXNF                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GetDescRem()
Local cDescRem	 :=	""
cDescRem	:=	STR0107 //"Remito"
Do Case 
	Case cPaisLoc == "CHI"
		cDescRem	:=	STR0109       //Guia de despacho
	Case cPaisLoc $ "PAR|COL|MEX"
		cDescRem	:=	STR0108		  // Remision
	Case cPaisLoc $ "POR|EUA"
		cDescRem	:=	STR0110      // Conduce
	Case cPaisLoc == "SAL"
		cDescRem	:=	STR0212      //"Nota de Remissao"						
EndCase		

Return cDescRem

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOCXPE    ºAutor  ³Bruno Sobieski      ºFecha ³  06/11/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define o nome do ponto de entrada que devera ser executado  º±±
±±º          ³em cada ponto.                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LocXPE(nPE)
Local cPE	:=	""
If Type("aPE")#"U"
   If !Empty(aPE[nPE][1]) .And. ExistBlock(aPE[nPE][1])
	  cPE	:=	aPE[nPE][1]
   ElseIf ExistBlock(aPE[nPE][2])
	  cPE	:=	aPE[nPE][2]
   EndIf	  
EndIf

Return	cPE	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOCXPET   ºAutor  ³Carlos A. Gomes Jr. ºFecha ³  07/06/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define o nome do ponto de entrada que devera ser executado  º±±
±±º          ³em cada ponto. Para Template.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP710                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LocXPET(nPE)
Local cPEt	:=	""
If Type("aPE")#"U"
   If !Empty(aPE[nPE][1]) .And. ExistTemplate(aPE[nPE][1])
	  cPEt	:=	aPE[nPE][1]
   ElseIf ExistTemplate(aPE[nPE][2])
	  cPEt	:=	aPE[nPE][2]
   EndIf	  
EndIf

Return	cPEt	

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LocxGrvPed   ³ Autor ³ Bruno Sobieski	  ³ Data ³ 21.06.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Criar um novo pedido em base a uma devolucao               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                      			                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 								                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOCXNF                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LocxGrvPed()
Local aHeadC6 	:= {}
Local nB			:=	0,nUsado	:=	0,nACols:=0,nCntFor	:= 0
Local aHeadBkp :=	aClone(aHeader)
Local aColsBkp	:=	aClone(aCols)
Local cCadAux	:=	""
Local aColsC6 := {}

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("SC6",.T.)
While ( !Eof() .And. (SX3->X3_ARQUIVO == "SC6") )
	If ((X3Uso(SX3->X3_USADO) .And. ;
		!( Trim(SX3->X3_CAMPO) == "C6_NUM" ) .And.;
		Trim(SX3->X3_CAMPO) #"C6_QTDEMP"  .And.;
		Trim(SX3->X3_CAMPO) #"C6_QTDENT") .And.;
		cNivel >= SX3->X3_NIVEL)
		Aadd(aHeadC6,{ Trim(X3Titulo()),;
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

ProcRegua(Len(aCols)+2)

SD1->(DbSetOrder(1))
SD1->(DbSeek(xFilial()+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
While !SD1->(EOF()) .And. SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA==;
									xFilial('SD1')+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
	If SF1->F1_TIPODOC == SD1->D1_TIPODOC      
		IncProc()
		//+------------------------------------------------------+
		//¦ Preenche aCols                                       ¦
		//+------------------------------------------------------+
		nB++
		nUsado := Len(aHeadC6)
		aadd(aColsC6,Array(nUsado+1))
		nAcols := Len(aColsC6)
		aColsC6[nAcols,nUsado+1] := .F.
		For nCntFor := 1 To nUsado
			Do Case
				Case ( Alltrim(aHeadC6[nCntFor,2]) == "C6_ITEM"   )
					aColsC6[nAcols,nCntFor] :=   STRZero(nB,2)
				Case ( Alltrim(aHeadC6[nCntFor,2]) == "C6_QTDVEN"  )
					aColsC6[nAcols,nCntFor] :=   SD1->D1_QUANT
				Case ( Alltrim(aHeadC6[nCntFor,2]) == "C6_PRCVEN"  )
					aColsC6[nAcols,nCntFor] :=   SD1->D1_VUNIT
				Case ( Alltrim(aHeadC6[nCntFor,2]) == "C6_OP"      )
					aColsC6[nAcols,nCntFor] :=   SD1->D1_OP
				Case ( Alltrim(aHeadC6[nCntFor,2]) == "C6_PRODUTO" )
					aColsC6[nAcols,nCntFor] :=   SD1->D1_COD
				Case ( Alltrim(aHeadC6[nCntFor,2]) == "C6_UM"      )
					aColsC6[nAcols,nCntFor] :=   SD1->D1_UM
				Case ( Alltrim(aHeadC6[nCntFor,2]) == "C6_SEGUM"   )
					aColsC6[nAcols,nCntFor] :=   SD1->D1_SEGUM
				Case ( Alltrim(aHeadC6[nCntFor,2]) == "C6_UNSVEN"  )
					aColsC6[nAcols,nCntFor] :=   SD1->D1_QTSEGUM
				Case ( Alltrim(aHeadC6[nCntFor,2]) == "C6_VALOR"   )
					aColsC6[nAcols,nCntFor] :=   SD1->D1_QUANT  *  SD1->D1_VUNIT
				Case ( Alltrim(aHeadC6[nCntFor,2]) == "C6_LOCAL"   )
					aColsC6[nAcols,nCntFor] :=   SD1->D1_LOCAL
				Case ( Alltrim(aHeadC6[nCntFor,2]) == "C6_TES"   )
					aColsC6[nAcols,nCntFor] :=   Posicione('SB1',1,xFilial('SB1')+SD1->D1_COD,'B1_TS')
				Case ( Alltrim(aHeadC6[nCntFor,2]) == "C6_CF"   )
					aColsC6[nAcols,nCntFor] :=   Posicione('SF4',1,xFilial('SB1')+Posicione('SB1',1,xFilial('SB1')+SD1->D1_COD,'B1_TS'),'F4_CF')
				OtherWise
					aColsC6[nAcols,nCntFor] :=   Criavar(Alltrim(aHeadC6[nCntFor,2]))
			Endcase
		Next nCntFor
	Endif			
	SD1->(DbSkip()	)
Enddo
IncProc(STR0126)	//'Inicializando dados do cabecalho'
RegToMemory("SC5",.F.)
SA1->(DbSetOrder(1))
SA1->(DbSeek(xFilial()+SF1->F1_FORNECE+SF1->F1_LOJA))
DbSelectArea("SC5")
M->C5_NUM      :=  Criavar('C5_NUM',.T.)
M->C5_TIPOCLI  :=  SA1->A1_TIPO
M->C5_LOJAENT  :=  SA1->A1_LOJA
M->C5_TABELA   :=  SA1->A1_TABELA
M->C5_MOEDA    :=  SF1->F1_MOEDA
M->C5_CLIENTE  :=  SA1->A1_COD
M->C5_LOJACLI  :=  SA1->A1_LOJA
M->C5_TIPOREM  :=  '0'
M->C5_DOCGER   :=  '1'
aCols    := aColsC6
aHeader  := aHeadC6
aColsC6  := {}
CurLen   := 70 - Len(aHeader)
nPosAtu  := 0
nPosAnt  := 9999
nColAnt  := 9999
//+------------------------------------------------------+
//¦ Variaveis Utilizadas pela Funcao a410Inclui          ¦
//+------------------------------------------------------+
Pergunte("MTA410",.F.)
dbSelectArea("SC5")
ALTERA := .F.
INCLUI := .T.
IncProc(STR0127)	//'Generando Pedido'
cCadAux  := cCadastro
cCadastro := OemToAnsi(STR0128) + DESCREM
If a410Inclui(Alias(),Recno(),3,.T.) == 1
	Reclock('SF1',.F.)
	Replace F1_PEDVEND	With	SC5->C5_NUM
	MsUnLock()
Endif
cCadastro   := cCadAux
aCols    := aClone(aHeadBkp)
aHeader  := aClone(aColsBkp)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NFSetImps ºAutor  ³Bruno Sobieski      ºFecha ³  06/24/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega os valores dos impostos na tela quando for visuali- º±±
±±º          ³zacao.                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NfSetImps(cAliasI)
Local	aArea		:=	GetArea()
Local aAreaSD1	:=	SD1->(GetArea())
Local	aAuxRef ,nX,nY
Local nRecno	:=	0
Local	cAOri    
Local cNfori	:=""
Local cAval		:= ""	 
Local lCarTudo	:=	!(cAliasI=="SD2" .And. GetNewPar('MV_DESCSAI','1') =='2')
aAuxRef	:=	MaFisRelimp(Nil,{cAliasI})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa a funcao fiscal                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nY:=1	To Len(aRecnos)
	(cAliasI)->(DbGoTo(aRecnos[nY]))
	MaFisIniLoad(nY)
	For nX := 1 To Len(aAuxRef)
		If lCarTudo .Or. !(aAuxRef[nX][3] $ "IT_VALMERC||IT_PRCUNI")
			MaFisLoad(aAuxRef[nX][3],(cAliasI)->(FieldGet(FieldPos(aAuxRef[nX][2]))),nY)
		Endif	
	Next nX                 
	MaFisEndLoad(nY,2)
Next	nY	

RestArea(aAreaSD1)
RestArea(aArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOCXTrava ºAutor  ³Bruno Sobieski      ºFecha ³  07/01/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tratamento de LOCK - Arquivo SB2                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LocxTrava(aCPitens,aCItens)
Local nI     := 0
Local aTrava := {}
Local nPosPrd:= 0
Local nPosLoc:= 0
Local lTrava := .T.
Local cCliFor:= ""
Local cLoja  := ""
If !InTransact()
	If aCfgNF[SAliasHead]=="SF2"
		cCliFor	:=	M->F2_CLIENTE
		cLoja		:=	M->F2_LOJA   
	Else
		cCliFor	:=	M->F1_FORNECE
		cLoja		:=	M->F1_LOJA   
	Endif
	nPosPrd:=aScan(aCPItens,{|x| AllTrim(x) == "D1_COD" 		.Or.	AllTrim(x) == "D2_COD"  })
	nPosLoc:=aScan(aCPItens,{|x| AllTrim(x) == "D1_LOCAL"	.Or. 	AllTrim(x) == "D2_LOCAL"})
	For nI := 1 to Len(aCols)
		IF ( Len(aCItens[nI]) > Len(aCPItens) ) .And. !(aCItens[ni][Len(aCItens[ni])])
			AADD(aTrava,aCItens[nI,nPosPrd]+aCItens[nI,nPosLoc])
		EndIf
	Next
	lTrava := MultLock("SB2",aTrava,1) .And.	MultLock(aCfgNF[ScCliFor],{cCliFor+cLoja},1) 
	If ( !lTrava )
		SB2->(MsRUnLock())
		SA1->(MsRUnLock())
		SA2->(MsRUnLock())
	EndIf
Endif
Return(lTrava)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NFVldCxa  ³ Autor ³ Bruno Sobieski       ³ Data ³ 10.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o OK dos dados de integracao com caixinha.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function NFVldCxa(nOpca,cBenef,nValor,cCaixa,cAdia,cHistor)
Local lRet		:=	.T.
Local lAdia		:=	.F.
Local nRecAdia	:=	0

DEFAULT cAdia	:=	""

If Empty(cBenef).Or.Empty(nValor).Or.Empty(cCaixa)
   Help("  ",1, "Obrigat" )
   Return .F.
Else
	If !Empty(cAdia)
		DbSelectArea("SEU")
		DbSetOrder(6)
		If DbSeek(xFilial()+cCaixa+"01"+Space(Len(EU_NROADIA))+cAdia)
   			If ( nValor <= SEU->EU_SLDADIA )
				RecLock("SEU",.F.)
				Replace EU_SLDADIA	With EU_SLDADIA-nValor
				MsUnlock()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se sobrou saldo no registro de adiantamento,                ³
				//³ pergunta-se se deseja REPASSAR O REMANESCENTE para o saldo  ³
				//³ do caixinha e com isso o adiantamento ficara com saldo zero,³
				//³ o que permitira que o mesmo seja baixado/rendido.           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If EU_SLDADIA> 0
					lAdia		:=	.T.
					nRecAdia	:=	RECNO()
				EndIf				
			Else
				Help(" ",1,"FA560SALDO")
				lRet :=	.F.
			Endif
		Else
			Alert(STR0220)
			lRet :=	.F.
		Endif
	Else
		SET->(DbSetOrder(1))
		If SET->(MsSeek(xFilial()+cCaixa)) .And. SET->ET_SALDO >= nValor
			Reclock("SET",.F.)
			Replace ET_SALDO	With ET_SALDO - nValor
			MsUnLock()
		Else
			Help(" ",1,"FA560SALDO")
			lRet :=	.F.
    	Endif
	Endif
	If lRet
		SA2->(DbSetOrder(1))
		SA2->(MsSeek(xFilial()+M->(F1_FORNECE+F1_LOJA)))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Insere ou altera comprovantes do adiantamento   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("SEU",.T.)
		Replace 	EU_FILIAL  	With 	xFilial()
		Replace 	EU_NUM     	With 	GetSXENum("SEU","EU_NUM")
		Replace 	EU_CAIXA   	With 	SET->ET_CODIGO
		Replace 	EU_VALOR   	With 	nValor
		Replace 	EU_BENEF   	With 	cBenef
		Replace 	EU_HISTOR  	With 	cHistor
		Replace 	EU_DTDIGIT 	With 	dDataBase  
		Replace 	EU_EMISSAO 	With    M->F1_EMISSAO
		Replace 	EU_TIPO    	With 	"00"         	// Reembolso
		Replace 	EU_NROADIA 	With 	cAdia     		// informa a que adiantamento se refere
		Replace 	EU_SEQCXA  	With 	SET->ET_SEQCXA
		Replace		EU_FORNECE	With	M->F1_FORNECE
		Replace		EU_NOME     With    SA2->A2_NOME
		Replace		EU_LOJA		With	M->F1_LOJA
		Replace		EU_NRCOMP	With	M->F1_DOC
		Replace		EU_CGC		With	SA2->A2_CGC

		If __lSX8
			ConfirmSX8()
		EndIf
	   nOpca := 1
	   lRet	:=	.T.
	Endif
Endif
If lAdia	.And.	(MsgYesNo(OemToAnsi(STR0131),OemToAnsi(STR0132))) //"¨Deseja transferir o saldo remanescente para o caixinha?"###"Adiantamento com saldo remanescente"
	SEU->(DbGoTo(nRecAdia))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza informacoes do registro de adiantamento            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	Fa560FcAdi(SEU->(Recno()),SEU->(EU_SLDADIA))
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NFAdianF4  ³ Autor ³ Bruno Sobieski       ³ Data ³ 10.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta uma tela com os adiantamentos em aberto.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function NFAdianF4(nValor,cAdian,oDlgPai)
Local cCadAnt	:=	cCadastro
Local aArea,aArrayF4	:=	{}
Local oDlg1,oQual
Local cVar1,lConfirmo
Local nQualnAt	:=	1
Local aTits	:=	{}
If Upper(ReadVar()) == "M->EU_NROADIA"
	aArea	:=	GetArea()
	DbSelectArea("SEU")
	DbSetOrder(6)
	MsSeek(xFilial()+SET->ET_CODIGO+"01") //Procuro adiantamentos
	While !EOF() .And. SET->ET_CODIGO == EU_CAIXA .And. EU_TIPO == "01"
		If (EU_SLDADIA-SF1->F1_VALBRUT) >= 0
			Aadd(aArrayF4,{EU_NUM,Dtoc(EU_DTDIGIT),TransForm(EU_VALOR,PesqPict("SEU","EU_VALOR")),TransForm(EU_SLDADIA,PesqPict("SEU","EU_SLDADIA")),EU_BENEF,EU_HISTOR})
		Endif
		DbSkip()
	Enddo
	If Len(aArrayF4) > 0
		SX3->(DbSetOrder(2))
		SX3->(DbSeek("EU_NUM"))
		AAdd(aTits,	OemToAnsi(X3Titulo()))
		SX3->(DbSeek("EU_DTDIGIT"))
		AAdd(aTits,	OemToAnsi(X3Titulo()))
		SX3->(DbSeek("EU_VALOR"))
		AAdd(aTits,	OemToAnsi(X3Titulo()))
		SX3->(DbSeek("EU_SLDADIA"))
		AAdd(aTits,	OemToAnsi(X3Titulo()))
		SX3->(DbSeek("EU_BENEF"))
		AAdd(aTits,	OemToAnsi(X3Titulo()))
		SX3->(DbSeek("EU_HISTOR"))
		AAdd(aTits,	OemToAnsi(X3Titulo()))

      cCadastro:= OemToAnsi(STR0084) // "Anticipos"
		lConfirmo	:=	.F.
      DEFINE MSDIALOG oDlg1 TITLE cCadastro From 9,20 To 19,80 OF oDlgPai

      @ 0.1,.7 LISTBOX oQual VAR cVar1 Fields HEADER aTits[1],aTits[2],aTits[3],aTits[4],aTits[5],aTits[6] SIZE 190,73 ON DBLCLICK (lConfirmo := .T.,nQualnAt:=oQual:nAt,oDlg1:End())
      oQual:SetArray(aArrayF4)
      oQual:bLine := { || {aArrayF4[oQual:nAT][1],aArrayF4[oQual:nAT][2],aArrayF4[oQual:nAT][3],aArrayF4[oQual:nAT][4],aArrayF4[oQual:nAT][5],aArrayF4[oQual:nAT][6]}}

      DEFINE SBUTTON FROM 5   ,200  TYPE 1 ACTION (lConfirmo	:=	.T. ,nQualnAt:=oQual:nAt,oDlg1:End()) ENABLE OF oDlg1
      DEFINE SBUTTON FROM 17.5,200  TYPE 2 ACTION oDlg1:End() ENABLE OF oDlg1

      ACTIVATE MSDIALOG oDlg1
		If lConfirmo
			cAdian	:=	aArrayF4[nQualnAt][1]
		Endif
		cCadastro	:=	cCadAnt
		RestArea(aArea)
	Endif
Endif
Return
//--------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Function LockSCM(nReg)

Local lMarca 	:= .F.
Local aAreaSD1	:= getArea()

SD1->(dbGoto(nReg))

If SD1->D1_QTDACLA > 0
	lMarca := .T.
Else
	Help(" ",1,"QUANTIMP")
EndIf

RestArea(aAreaSD1)

Return lMarca

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SaldoOk   ºAutor  ³Bruno Sobieski      ºFecha ³  07/15/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o saldo disponivel eh suficiente.               º±±
±±º          ³                                                            º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: .T. se a quantidade solicitada esta disponivel       ³±±
±±³          ³       .F. se a quantidade solicitada NAO esta disponivel   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do Produto         - Obrigatorio              ³±±
±±³          ³ExpC2: Local                     - Obrigatorio              ³±±
±±³          ³ExpN3: Quantidade                - Obrigatorio              ³±±
±±³          ³ExpC4: Lote de Controle          - Obrig. se Inf. Sub-Lote  ³±±
±±³          ³ExpC5: Sub-Lote                                             ³±±
±±³          ³ExpC6: Localizacao               - Obrig. se inf. Nr.Serie  ³±±
±±³          ³ExpC7: Numero de Serie                                      ³±±
±±³          ³ExpL8: Indica se considera saldo empenhado/reservado        ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SaldoOk(cCod,cLocal,nQuant,cLoteCtl,cNumLote,cLocaliz,cNumSer,lBaixaEmp)
Local lRet	:=	.T.

If GetMV("MV_ESTNEG") != "S" .And. SB2->(MsSeek(xFilial()+cCod+cLocal)).And.SaldoSB2(,.F.) <  (nQuant  - Iif(lBaixaEmp,SB2->B2_RESERVA,0))
	//O segundo parametro da funcao SaldoSB2 so trata empenhos, e nao reservas, por isto e que 
	//o campo B2_RESERVA eh consultado aqui
	lRet	:=	.F.
Endif
If lRet .And. Rastro(cCod) .And. SaldoLote(cCod,cLocal,cLoteCtl,cNumLote,lBaixaEmp) <  nQuant
	lRet	:=	.F.
Endif
If lRet	.And. Localiza(cCod).And.SaldoSBF(cLocal,cLocaliz,cCod,cNumSer,cLoteCtl,cNumLote,lBaixaEmp) <  nQuant 
	lRet	:=	.F.
Endif

Return  lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LocxNfDesp ³ Autor ³ Bruno Sobieski       ³ Data ³ 22.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta uma tela com as nota fiscais originais.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LocxNFDesp(nTipNota)
Local aRecs    := {}
Local aRet     := {}
Local aAreaSD1 := SD1->(GetArea())
Local aAreaSF1 := SF1->(GetArea())
Local nI       := 0,nX,nY,nSF1
Local cCampo := ""
Local cLocCQ	 := GetMv("MV_CQ")
Local cWhile := ""
Local cCondicao := ""
Local cQuery    := ""
Local aCposF4:= {}
Local lQuery := .F.	 
Local cRatDesp	 	:= SuperGetMV("MV_RATDESP")
Local nRatDesp   	:= Val(SubStr(cRatDesp,At("DESP=",cRatDesp)+5,1))
Local nRatFrete	:= Val(SubStr(cRatDesp,At("FR=",cRatDesp)+3,1))
Local nRatSeg  	:= Val(SubStr(cRatDesp,At("SEG=",cRatDesp)+4,1))
Local aStruSD1		:=	{}
Local cAliasSD1	:=	"SD1"
Local nUsado		:=	Len(aHeader)
Local nPesoTotal 	:= nVlrTotal	:= nPProduto:=	nPLocal	:=	nPTes	:=	nPNumCQ	:=	nPSegum 	:=	0
Local	nPConta 		:=	nPItemCta:=	nPCCusto :=	nPPeso:=	nPUM	:=	nPTotal	:=	nPVlUnit	:=	nPItem:=	0
Local cItem		   :=	StrZero(0,TamSX3('D1_ITEM')[1])
Local nDifTotal	:=	0
Local cPerg			:=	Iif(nTipNota == 1,'MT116A','MT119A')
Local nDecs			:=	MsDecimais(MAFISRET(,'NF_MOEDA'))

#IFDEF TOP
	lQuery	:=	TcSrvType()<>"AS/400"
#ENDIF	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se os campos de cabeçalho obrigatorios  ³
//³para o calculo de impostos  estão preenchidos.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DBSetOrder(2))
If Empty(M->F1_FORNECE).Or.Empty(M->F1_LOJA).Or. Empty(M->F1_DOC).Or. Iif(cPaisLoc=="ARG",Empty(M->F1_SERIE),.F.)
	Aviso(STR0038,STR0075,{STR0021})				 //"ATENCAO!"###"Preencha o campo de cabecalho : "###"OK"
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³   01 -  Valor da nota        mv_par01            ³
//³   02 -  Fornecedor/Cliente   mv_par02            ³
//³   03 -  Loja                 mv_par03            ³
//³   04 -  TES                  mv_par04            ³
//³   05 -  Data Inicial         mv_par05            ³
//³   06 -  Data Final           mv_par06            ³
//³   07 -  Aglutina produtos    mv_par07 Sim x Nao  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SX1->(DbSetOrder(1))
SX1->(DbSeek(cPerg+'02'))
Reclock('SX1',.F.)
Replace	X1_CNT01	With	M->F1_FORNECE	
MsUnLock()
SX1->(DbSeek(cPerg+'03'))
Reclock('SX1',.F.)
Replace	X1_CNT01	With	M->F1_LOJA	
MsUnLock()

If !Pergunte(cPerg,.T.)
	Return
Endif	
SF4->(DbSetOrder(1))
If SF4->(MsSeek(xFilial()+mv_par04))
	If SF4->F4_ESTOQUE <> "S"
	   Aviso(STR0018,STR0165, {"OK"},2)
	Endif
Else
	mv_par04 := "   "
Endif

SX3->(DbSetOrder(1))
SX3->(DbSeek("SF1"))
While !SX3->(EOF()) .And. SX3->X3_ARQUIVO == "SF1"
	If SX3->X3_BROWSE == "S" .And. cNivel >= SX3->X3_NIVEL
		AAdd(aCposF4,SX3->X3_CAMPO)		
	Endif
	SX3->(DbSkip())
Enddo	

cCondicao 	+= "DTOS(F1_DTDIGIT)>='"+DTOS(mv_par05)+"'.AND."
cCondicao 	+=	"DTOS(F1_DTDIGIT)<='"+DTOS(mv_par06)+"'.AND."
cCondicao	+= "F1_TIPO=='N'"
cSeek			:=	"xFilial('SF1')"
cWhile 		:=	"!EOF() .And. F1_FILIAL== '" + xFilial("SF1")+"'"
If !Empty(mv_par02).And.!Empty(mv_par03)
	cWhile	+= " .And. F1_FORNECE=='"+mv_par02+"'.AND.F1_LOJA=='"+mv_par03+"'"
	cSeek		+= "+'"+mv_par02+"'+'"+mv_par03+"'"
EndIf


aRet 	:= LocxF4("SF1",2,cWhile,cSeek,aCposF4,,'Facturas originales',cCondicao,.T.)  // Retorna os Recnos das linhas selecionadas

If ValType(aRet)=="A" .And. Len(aRet)==3
	aRecs := aRet[3]
EndIf

If ValType(aRecs)=="A" .And. ValType(aRecs)=="A" .And. Len(aRecs) > 0
	nPItem   :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_ITEM'})
	nPProduto:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_COD'})
	nPLocal	:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_LOCAL'})
	nPTes    :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_TES'})
	nPNumCQ 	:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_NUMCQ'})
	nPSegum 	:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_SEGUM'})
	nPConta 	:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_CONTA'})
	nPItemCta:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_ITEMCTA'})
	nPCCusto :=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_CC'})
	nPPeso	:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_PESO'})
	nPUM    	:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_UM'})
	nPTotal	:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_TOTAL'})
	nPVlUnit	:=	Ascan(aHeader,{|x| Alltrim(x[2]) == 'D1_VUNIT'})
	aCols	:=	{}
	For nSF1:=1 To Len(aRecs)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica os itens da nota de origem                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SF1->(DbGoto(aRecs[nSF1]))
		dbSelectArea("SD1")
		dbSetOrder(1)
		If Empty(aStruSD1)
			aStruSD1 := SD1->(dbStruct())
		EndIf
		If lQuery .And. aScan(aStruSD1,{|x| x[2]=="M"})==0
			cAliasSD1 := "SD1"
			cQuery := "SELECT * "
			cQuery += "FROM "+RetSqlName("SD1")+" SD1 "
			cQuery += "WHERE "
			cQuery += "SD1.D1_FILIAL='"+xFilial("SD1")+"' AND "
			cQuery += "SD1.D1_DOC='"+SF1->F1_DOC+"' AND "
			cQuery += "SD1.D1_SERIE='"+SF1->F1_SERIE+"' AND "
			cQuery += "SD1.D1_FORNECE='"+SF1->F1_FORNECE+"' AND "
			cQuery += "SD1.D1_LOJA='"+SF1->F1_LOJA+"' AND "
			cQuery += "SD1.D1_FORMUL='"+SF1->F1_FORMUL+"' AND "
			cQuery += "SD1.D_E_L_E_T_=' ' "
			cQuery += "ORDER BY "+SqlOrder(SD1->(IndexKey()))
			cQuery := ChangeQuery(cQuery)
	
			dbSelectArea("SD1")
			dbCloseArea()				 	
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD1,.T.,.T.)
			For nX := 1 To Len(aStruSD1)
				If aStruSD1[nX][2] <> "C"
					TcSetField(cAliasSD1,aStruSD1[nX][1],aStruSD1[nX][2],aStruSD1[nX][3],aStruSD1[nX][4])
				EndIf
			Next nX					
		Else
			MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
		EndIf
		While !Eof() .And. (cAliasSD1)->D1_FILIAL==xFilial("SD1") .And.;
				(cAliasSD1)->D1_DOC 		== SF1->F1_DOC 		.And.;
				(cAliasSD1)->D1_SERIE 	== SF1->F1_SERIE 		.And.;
				(cAliasSD1)->D1_FORNECE	== SF1->F1_FORNECE 	.And.;
				(cAliasSD1)->D1_LOJA 	== SF1->F1_LOJA
	
			If SF1->F1_FORMUL==(cAliasSD1)->D1_FORMUL .And. 	Empty((cAliasSD1)->D1_ORIGLAN)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se deve aglutinar os itens da nota fiscal de entrada³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If mv_par07 <> 1
					nX := 0
				Else
					nX	:= aScan(aCols, { |x| x[nPProduto] == (cAliasSD1)->D1_COD .And.;
						x[nPLocal] == (cAliasSD1)->D1_LOCAL .And.;
						x[nPNumCQ] == (cAliasSD1)->D1_NUMCQ })
				EndIf
				If nX == 0
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Faz a montagem de uma linha em branco no aCols.              ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
					Aadd(aCols,	Array(nUsado+1))
					nX	:= Len(aCols)
					For nY := 1 to Len(aHeader)
						aCols[nX][nY] := CriaVar(aHeader[nY][2])
					Next nY
					aCols[nX][nUsado+1] := .F.
					If nPItem > 0 
						cItem	:=	Soma1(cItem)
						If nPItem 	<> 0	;	aCols[nX,nPItem]  := cItem	;	EndIf				
					Endif
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Preenche os campos com base nas notas originais              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aCols[nX,nPProduto] 	:= (cAliasSD1)->D1_COD
				aCols[nX,nPLocal]   	:= (cAliasSD1)->D1_LOCAL
				aCols[nX,nPTes]    	:= MV_PAR04
				If nPNumCQ 	<> 0	;	aCols[nX,nPNumCQ]  	:= (cAliasSD1)->D1_NUMCQ	;	EndIf
				If nPSegum 	<>	0	;	aCols[nX,nPSegum]   	:= (cAliasSD1)->D1_SEGUM	; 	EndIf
				If nPConta 	>	0	;	aCols[nX,nPConta]		:= (cAliasSD1)->D1_CONTA	; 	Endif
				If nPItemCta>	0 	; 	aCols[nX,nPItemCta] 	:= (cAliasSD1)->D1_ITEMCTA	; 	Endif
				If nPCCusto >	0 	; 	aCols[nX,nPCCusto] 	:= (cAliasSD1)->D1_CC 		; 	Endif
				If nPPeso	<>	0	;	aCols[nX,nPPeso]  	+= (cAliasSD1)->D1_PESO		; 	EndIf
				aCols[nX,nPUM]    := (cAliasSD1)->D1_UM
				aCols[nX,nPTotal] += xMoeda((cAliasSD1)->D1_TOTAL,SF1->F1_MOEDA,MAFISRET(,'NF_MOEDA'),dDataBase,,SF1->F1_TXMOEDA,MAFISRET(,'NF_TXMOEDA'))

		  		cPet	:=	LocxPEt(44)
				If !Empty(cPet)
					ExecTemplate(cPet,.F.,.F.)
				EndIf    
		  		cPe	:=	LocxPE(44)
				If !Empty(cPe)
					ExecBlock(cPe,.F.,.F.)
				EndIf    
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza os acumuladores do rateio                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nPesoTotal += (cAliasSD1)->D1_PESO
				nVlrTotal  += xMoeda((cAliasSD1)->D1_TOTAL,SF1->F1_MOEDA,MAFISRET(,'NF_MOEDA'),dDataBase,,SF1->F1_TXMOEDA,MAFISRET(,'NF_TXMOEDA'))
			EndIf
			dbSelectArea(cAliasSD1)
			dbSkip()
		EndDo
		If lQuery
			dbSelectArea(cAliasSD1)
			dbCloseArea()
			ChkFile("SD1")
			dbSelectArea("SD1")
		EndIf
	Next nSF1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o rateio do frete nos itens                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTipNota	== 1 //Frete
		For nx := 1 to Len(aCols)
			If nRatFrete == 2 .And. nPesoTotal > 0
				aCols[nx][nPTotal]	:= NoRound((aCols[nx][nPPeso]/nPesoTotal)*mv_par01,nDecs,@nDifTotal)
				If NoRound(nDifTotal,nDecs) >= (1/(10**nDecs))
					aCols[nx][nPTotal]	+= NoRound(nDifTotal,nDecs)
					nDifTotal				-= NoRound(nDifTotal,nDecs)
				EndIf
				aCols[nx][nPVlUnit]	:= aCols[nx][nPTotal]
			Else
				aCols[nx][nPTotal]	:= NoRound((aCols[nx][nPTotal]/nVlrTotal)*mv_par01,nDecs,@nDifTotal)
				If NoRound(nDifTotal,nDecs) >= (1/(10**nDecs))
					aCols[nx][nPTotal]	+= NoRound(nDifTotal,nDecs)
					nDifTotal				-= NoRound(nDifTotal,nDecs)
				EndIf
				aCols[nx][nPVlUnit]	:= aCols[nx][nPTotal]
			EndIf
		Next
   Else //Despesa
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz o rateio da despesa                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX	:= 1 To Len(aCols)
			If nRatDesp == 2 .And. nPesoTotal > 0
				aCols[nX][nPTotal]	:= NoRound((aCols[nX][nPPeso]/nPesoTotal)*mv_par01,nDecs,@nDifTotal)
				If NoRound(nDifTotal,nDecs) >=  (1/(10**nDecs))
					aCols[nX][nPTotal]	+= NoRound(nDifTotal,nDecs)
					nDifTotal 				-= NoRound(nDifTotal,nDecs)
				EndIf
				aCols[nX][nPVlUnit]	:= aCols[nX][nPTotal]
			Else
				aCols[nX][nPTotal]	:= NoRound((aCols[nX][nPTotal]/nVlrTotal)*mv_par01,nDecs,@nDifTotal)
				If NoRound(nDifTotal,nDecs) >= (1/(10**nDecs))
					aCols[nX][nPTotal]	+= NoRound(nDifTotal,nDecs)
					nDifTotal 				-= NoRound(nDifTotal,nDecs)
				EndIf
				aCols[nX][nPVlUnit]	:= aCols[nX][nPTotal]
			EndIf
		Next nX
	Endif
Endif	

aRecsSF1	:=	AClone(aRecs)

MaFisClear()
MaColsToFis(aHeader,aCols,,"MT100",.T.)
Eval(bDoRefresh) //Atualiza o folder financeiro.
oGetDados:obrowse:refresh()
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Atualiza o browse de quantidade de produtos.³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
AtuLoadQt()
RestArea(aAreaSF1)                                                                      
RestArea(aAreaSD1)                                                                      
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LocxChePed ³ Autor ³ Alexandre Silva      ³ Data ³ 08.08.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Checa se existe um pedido asocioado a N.F.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF	-  Exclusao da Nota Fiscal                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LocxChePed(cAlias,nRecNo)
 
Local aAreaSD2  := SD2->(GetArea())
Local nRecnoSF2 := SF2->(Recno())
Local cSeek   := ""
Local lRet    := .F.
Local cAprPed	:=	GetNewPar('MV_APRPED','3') 

If cAprPed=='1'
	lRet	:=	.T.
ElseIf cAprPed=='2'
	lRet	:=	.F.
Else
	SF2->(DbGoTo(nRecNo))
	cSeek := xFilial("SF2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA
 
	DbSelectArea("SD2")
	DbSetOrder(3)
 
	If MsSeek(cSeek)
		Do While !Eof() .And. cSeek == xFilial("SD2")+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA
	   	If !Empty(D2_PEDIDO)
				If !MsgYesNo(STR0133 , STR0018)
	    	   	lRet := .T.
	      	EndIf    
	      	Exit
	    	EndIf
	  		dbSkip()
	 	EndDo
	EndIf 
 
	RestArea(aAreaSD2)
	SF2->(DbGoTo(nRecnoSF2))
Endif 

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VisualNfRem| Autor ³ Gilson da Silva      ³ Data ³ 29.08.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta uma tela visualizando a Nota Fiscal ou Remito.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do Arquivo          - Obrigatorio              ³±±
±±³          ³ExpC2: Posicao do Registro       - Obrigatorio              ³±±
±±³Uso       ³ AP7   	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function VisualNfRem(cAlias,nReg)
Private aPE		:=	Array(SnMaxPE,2)
Private aCfgNF	:=	{}
Private aRotina := {{ "", "AxPesqui", 2 },{ "" ,"LOCXDLGNF", 0, 2}}
Private lIntegracao	:= IF(GetMV("MV_EASY")=="S",.T.,.F.)    //Integracao SIGAEIC
Private lEICFinanc	:= IF(GetMV("MV_EASYFIN")=="S",.T.,.F.) //Integracao SIGAEIC - Financeiro
Private lFacImport	:= .F.
Private l103Class	:= .F.   
lLocxAuto 			:=	Iif(Type("lLocxAuto") <> "U", lLocxAuto, .F. )

DbSelectArea(cAlias)
MsGoTo(nReg)
aCfgNf := MontaCfgNf(Val(&(Substr(cAlias,2,2)+"_TIPODOC")),{},.T.)
NFSetPrv(aCfgNF)
LocxDlgNF(aCfgNf,2)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValidVend  | Autor ³Bruno Sobieski        ³ Data ³ 29.08.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o vendedor                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidVend()
Local cPe	:=	LocxPE(36)
Local cPet	:=	LocxPEt(36)
Private lRetv := .T.

IF !EMPTY(cVendedor)
	SA3->(dbSetOrder(1))
	lRetV :=	SA3->(MsSeek(xFilial("SA3")+cVendedor))
Endif
If !Empty(cPet)
	ExecTemplate(cPEt,.F.,.F.)
EndIf
If !Empty(cPe)
	Execblock(cPE,.F.,.F.)
EndIf

Return lRetV
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LocxGerRem ³ Autor ³ Marcello             ³ Data ³ 16.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera remisiones para as notas de importacao.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LocxGerRem(aCab,aRecIMP)
Local lRet := .T.  
DEFAULT aRecIMP	:=	{}

lFacImport := ( AllTrim(SF1->F1_TIPO_NF) $ "123456789AB" )
If lFacImport
    If SF1->F1_TIPO_NF $ "56789AB" .and. n == 1
       	aRecIMP	:=	LocxGrvCusImp(SF1->F1_DOC,SF1->F1_SERIE)
	EndIf		
Else
	Aviso(STR0018,STR0155+CRLF+STR0156+cTitRem+STR0157,{STR0021}) //"Esta nota fiscal nao e de importacao."###"A geracao de "###" e permitida somente para notas de importacao."
Endif
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NFxInclui  | Autor ³ Guilherme C. Leal    ³ Data ³ 06.09.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Prepara tela de Inclusão para LocxNF                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Tipo da NF                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NFxInclui(nTipo,bInit)
Local nX := 0
Local aPerg := {}
Private aCfgNF	:=	{}
Private aRotina := {}
Private aPE		:=	Array(SnMaxPE,2)
Private lIntegracao	:= IF(GetMV("MV_EASY")=="S",.T.,.F.)    //Integracao SIGAEIC
Private lEICFinanc	:= IF(GetMV("MV_EASYFIN")=="S",.T.,.F.) //Integracao SIGAEIC - Financeiro
Private lFacImport	:= .F.
Private l103Class	:= .F.   

For nX := 1 to 5
	AADD(aRotina,{"","",0,3})
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama o grupo de Perguntas e acerta o array de perguntas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Pergunte("MATXNF",.T.)
	Return .F.
Endif
AEval(aPergunta,{|x,y| AAdd(aPerg,&("MV_PAR"+StrZero(y,2))==1)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta array de configuracao da Nota Fiscal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCfgNF := MontaCfgNf(nTipo,aPerg,.T.)

NFSetPrv(aCfgNF)
bFunAuto := bInit
LocxDlgNF(aCfgNf,3)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NFxExclui  | Autor ³ Guilherme C. Leal    ³ Data ³ 06.09.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Prepara tela de Exclusão para LocxNF                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Tipo da NF                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NFxExclui(cAlias,bInit,nRecno)
Local nX := 0
Local aPerg 	:= {}
Private aCfgNF	:=	{}
Private aRotina:= {}
Private aPE		:=	Array(SnMaxPE,2)
Private lIntegracao	:= IF(GetMV("MV_EASY")=="S",.T.,.F.)    //Integracao SIGAEIC
Private lEICFinanc	:= IF(GetMV("MV_EASYFIN")=="S",.T.,.F.) //Integracao SIGAEIC - Financeiro
Private lFacImport	:= .F.
Private l103Class	:= .F.   

For nX := 1 to 5
	AADD(aRotina,{"","",0,5})
Next

DbSelectArea(cAlias)
MsGoTo(nRecno)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama o grupo de Perguntas e acerta o array de perguntas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Pergunte("MATXNF",.T.)
	Return .F.
Endif
AEval(aPergunta,{|x,y| AAdd(aPerg,&("MV_PAR"+StrZero(y,2))==1)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta array de configuracao da Nota Fiscal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCfgNF := MontaCfgNf(Val(&(Substr(cAlias,2,2)+"_TIPODOC")),aPerg,.T.)

NFSetPrv(aCfgNF)
bFunAuto := bInit
LocxDlgNF(aCfgNF,4)
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ChkButtons | Autor ³ Guilherme C. Leal    ³ Data ³ 06.09.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna somente botoes utilizados pata a opcao do nopcx    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: aRaay com os Botoes originalmente carregados         ³±±
±±³          ³ExpN1: nOpcx                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ChkButtons(aButtons,nOpc)
Local aBut := {}
AEval(aButtons, {|x,y| If(  Len(x)<4 .Or. Empty(x[4]) .Or. StrZero(nOpc,1)$x[4],AAdd(aBut,x),  ) } )

Return AClone(aBut)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ChkTeclas  | Autor ³ Guilherme C. Leal    ³ Data ³ 06.09.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna somente Teclas utilizados pata a opcao do nopcx    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: aRaay com os Teclas originalmente carregados         ³±±
±±³          ³ExpN1: nOpcx                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ChkTeclas(aTeclas,nOpc)
Local aTec := {}
AEval(aTeclas, {|x,y| If(  Len(x)<3 .Or. Empty(x[3]) .Or. StrZero(nOpc,1)$x[3],AAdd(aTec,x),  ) } )

Return AClone(aTec)

FUNCTION A467Lote()
Return .T.

FUNCTION A467LotCtl()
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NFGrpDep   | Autor ³ Guilherme C. Leal    ³ Data ³ 06.09.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tualiza campo de Grupo de Depositos apos Digitar Fornecedor³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Fornecedor                                           ³±±
±±³          ³ExpC1: Loja                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NFGrpDep(cFornece,cLoja)
Local 	aArea  := SA2->(GetArea())
SA2->(DbSetOrder(1))
If SA2->(MsSeek(xFilial("SA2")+cFornece+cLoja))
	M->F2_GRPDEP := SA2->A2_GRPDEP
EndIf
RestArea(aArea)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GerRemRet  ³ Autor ³ Guilherme C. Leal    ³ Data ³ 16.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera remitos de retorno automaticamente.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GerRemRet(aCab)
Local nTipoOri := aCfgNF[SnTipo]
Local aCfgOld  := AClone(aCfgNF)

If MaFisFound()
	MaFisEnd()
Endif
MsAguarde({|| GravaNfGeral(aHSF1,aISD1,aHSD1,60,aCfgNf[SaPergs],,.T.)},,STR0033,) //"Gravando Registros..." 

aCfgNF := AClone(aCfgOld)
NFSetPrv(aCfgNF)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NfFilDest  ³ Autor ³ Guilherme C. Leal    ³ Data ³ 16.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Filial destino para Remito de Transferencia         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NfFilDest(cNumFil)
Local aArea    := GetArea()
Local aAreaSM0 := SM0->(GetArea())
Local aAreaSX5 := SM0->(GetArea())

If !SM0->(MsSeek(cEmpAnt+cNumFil))
	Return .F.
EndIf
lRet := SX5->(MsSeek(xFilial("SX5")+'75'+cFilAnt+cEmpAnt+cNumFil))
If !lRet
	If MsgYesNo(STR0175,STR0038)
		lRet := AddFilSA2(cNumFil)
	EndIf
EndIf
If lRet .And. SA2->(MsSeek(xFilial('SA2')+AllTrim(X5Descri())))
	If aCfgNf[SAliasHead]=="SF2"
		M->F2_CLIENTE := SA2->A2_COD
		M->F2_LOJA    := SA2->A2_LOJA
	ElseIf aCfgNf[SAliasHead]=="SF1"
		M->F1_FORNECE := SA2->A2_COD
		M->F1_LOJA    := SA2->A2_LOJA
	EndIf
Else
	lRet := .F.
EndIf

RestArea(aAreaSX5)
RestArea(aAreaSM0)
RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AddFilSA2  ³ Autor ³ Guilherme C. Leal    ³ Data ³ 16.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria Filial do sistema como fornecedor no SA2              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF Qdo Remitos de Transferencia                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AddFilSA2(cNewFil)
Local lRet := .F.

DbSelectArea("SA2")
DbSetOrder(1)
lRet := ConPad1(,,,"SA2")
If lRet
	RecLock('SX5',.T.)
	X5_FILIAL  := xFilial('SX5')
	X5_TABELA  := '75'
	X5_CHAVE   := cFilAnt+cEmpAnt+cNewFil
	X5_DESCRI  := SA2->A2_COD+SA2->A2_LOJA
	X5_DESCSPA := SA2->A2_COD+SA2->A2_LOJA
	X5_DESCENG := SA2->A2_COD+SA2->A2_LOJA
	MsUnlock()
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NfTrfOri   ³ Autor ³ Guilherme C. Leal    ³ Data ³ 16.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca Documentos de saida na filial original.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF Qdo Remitos de Transferencia                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NfTrfOri(cNumFil)
Local aRecOri := {}
Local cAlias,nIndex,cWhile,cSeek,aCpos,cTitulo,cCondicao,cMyNumFor
Local cCampo      := ""
Local nPosCOD     := 0
Local nPosUM      := 0
Local nPosLOCAL   := 0
Local nPosQUANT   := 0
Local nPosVUNIT   := 0
Local nPosTOTAL   := 0
Local nPosTES     := 0
Local nPosCF      := 0
Local nPosIDENTB6 := 0
Local nPosLOTECTL := 0
Local nPosNUMLOTE := 0
Local nPosDTVALID := 0
Local nPosPOTENCI := 0

If Empty(cNumFil)
	Aviso(STR0018,OemToAnsi(STR0184),{STR0021}) //"Informe a Filial de Origem."
	Return .F.
EndIf
// Valida todos os dados da filial selecionada e preenche os campos de Fornecedor/Loja.
If !(NfFilDest(cNumFil) .And. LocXVal('F1_LOJA') .And. LxA103VFold('NF_CODCLIFOR',M->F1_FORNECE) .And. LxA103VFold('NF_LOJA',M->F1_LOJA))
	Return .F.	
EndIf

cMyNumFor := GetNumFor(cNumFil)
If Empty(cMyNumFor)
	Aviso(STR0018,OemToAnsi(STR0186),{STR0021}) //"Nao foram encontrados documentos de transferencia para essa filial."
	Return .F.
EndIf

cAlias    := "SF2"
nIndex    := 2   //F2_FILIAL+F2_CLIENTE+F2_LOJA+F2_DOC+F2_SERIE
cSeek     := "'" + GetFilOri('SF2',cNumFil) + cMyNumFor + "'"
cWhile    := "!EOF() .And. F2_FILIAL+F2_CLIENTE+F2_LOJA  == " + cSeek
cCondicao := "F2_TIPODOC == '54' .And. NFHasSD2It(Recno())"
aCpos     := {'F2_DOC','F2_SERIE','F2_EMISSAO'}

aRecOri := LocxF4(cAlias,nIndex,cWhile,cSeek,aCpos,,,cCondicao,,,,,,,.F.)
If !(ValType(aRecOri)=="A" .And. Len(aRecOri) >= 3 .And. ValType(aRecOri[3])=="A" .And. Len(aRecOri[3])> 0)
	Return .F.
EndIf

SF2->(MSGoto(aRecOri[3][1]))

cAlias    := "SD2"
nIndex    := 3   //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
cSeek     := "'" + SF2->(F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA) + "'"
cWhile    := "!EOF() .And. D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA  == " + cSeek
cCondicao := "D2_TIPODOC == '54' .And. D2_QTDAFAT > 0 .And. SD2->D2_ESPECIE == SF2->F2_ESPECIE"

aRecOri := LocxGrid(cAlias,cWhile,cCondicao,,,cSeek,nIndex,{'D2_COD'},,,,,,)
If !(ValType(aRecOri)=="A" .And. Len(aRecOri) >= 6 .And. ValType(aRecOri[6])=="A" .And. Len(aRecOri[6]) > 0)
	Return .F.
EndIf

For nI := 1 To Len(aHeader)
	cCampo := Upper(AllTrim(aHeader[nI][2]))
	Do Case
		Case cCampo == "D1_COD"
			nPosCOD := nI
		Case cCampo == "D1_UM"
			nPosUM := nI
		Case cCampo == "D1_LOCAL"
			nPosLOCAL := nI
		Case cCampo == "D1_QUANT"
			nPosQUANT := nI
		Case cCampo == "D1_VUNIT"
			nPosVUNIT := nI
		Case cCampo == "D1_TOTAL"
			nPosTOTAL := nI
		Case cCampo == "D1_TES"     
			nPosTES := nI
		Case cCampo == "D1_CF"
			nPosCF := nI
		Case cCampo == "D1_IDENTB6"
			nPosIDENTB6 := nI
		Case cCampo == "D1_LOTECTL"
			nPosLOTECTL := nI
		Case cCampo == "D1_NUMLOTE"
			nPosNUMLOTE := nI
		Case cCampo == "D1_DTVALID"
			nPosDTVALID := nI
		Case cCampo == "D1_POTENCI"
			nPosPOTENCI := nI
	EndCase	
Next nI

M->F1_DOC     := SF2->F2_DOC    
M->F1_SERIE   := SF2->F2_SERIE  
M->F1_EMISSAO := SF2->F2_EMISSAO
M->F1_NATUREZ := SF2->F2_NATUREZ
M->F1_DTDIGIT := dDataBase      
M->F1_MOEDA   := SF2->F2_MOEDA  
M->F1_TXMOEDA := SF2->F2_TXMOEDA

aCols := {}
For nI := 1 To Len(aRecOri[6])
	SD2->(MsGoto(aRecOri[6][nI]))
	oGetDados:AddLine()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³SD1 - Itens de Entrada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If(nPosCOD     > 0 ,aCols[Len(aCols)][nPosCOD]     := SD2->D2_COD    ,)
	If(nPosUM      > 0 ,aCols[Len(aCols)][nPosUM]      := SD2->D2_UM     ,)
	If(nPosLOCAL   > 0 ,aCols[Len(aCols)][nPosLOCAL]   := SD2->D2_LOCDEST,)
	If(nPosQUANT   > 0 ,aCols[Len(aCols)][nPosQUANT]   := SD2->D2_QTDAFAT,)
	If(nPosVUNIT   > 0 ,aCols[Len(aCols)][nPosVUNIT]   := SD2->D2_PRCVEN ,)
	If(nPosTOTAL   > 0 ,aCols[Len(aCols)][nPosTOTAL]   := SD2->D2_TOTAL  ,)
	If(nPosTES     > 0 ,aCols[Len(aCols)][nPosTES]     := SD2->D2_TESENT ,)
	If(nPosCF      > 0 ,aCols[Len(aCols)][nPosCF]      := Posicione("SF4",1,xFilial("SF4")+SD2->D2_TESENT,"F4_CF") ,)
	If(nPosIDENTB6 > 0 ,aCols[Len(aCols)][nPosIDENTB6] := SD2->D2_NUMSEQ ,)
	
	If Rastro(SD2->D2_COD)
		If(nPosLOTECTL > 0 ,aCols[Len(aCols)][nPosLOTECTL] := SD2->D2_LOTECTL ,)
		If(nPosNUMLOTE > 0 ,aCols[Len(aCols)][nPosNUMLOTE] := SD2->D2_NUMLOTE ,)
		If(nPosDTVALID > 0 ,aCols[Len(aCols)][nPosDTVALID] := SD2->D2_DTVALID ,)
		If(nPosPOTENCI > 0 ,aCols[Len(aCols)][nPosPOTENCI] := SD2->D2_POTENCI ,)
	EndIf

Next nI

MaFisClear()
MaColsToFis(aHeader,aCols,,"MT100",.T.)
oGetDados:nMax:=Len(aCols)
oGetDados:obrowse:refresh()
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GetFilOri  ³ Autor ³ Guilherme C. Leal    ³ Data ³ 16.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pega xfilial de um arquivo, para uma outra filial.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF Qdo Remitos de Transferencia                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetFilOri(cAlias,cNumFil)
DEFAULT cAlias  := Alias()
DEFAULT cNumFil := cFilAnt
If ( At( cAlias + 'E', cArqTab ) > 0 )
	Return( cNumFil )
Else
	Return( '  ' )
EndIf
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GetNumfor  ³ Autor ³ Guilherme C. Leal    ³ Data ³ 16.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o numero de Fornecedor DESTA filial em outra filial³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF Qdo Remitos de Transferencia                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetNumfor(cNumFil)
Local cMyNum := ''
If !SM0->(MsSeek(cEmpAnt+cNumFil))
	Return cMyNum
EndIf
If SX5->(MsSeek(GetFilOri('SX5',cNumFil)+'75'+cNumFil+cEmpAnt+cFilAnt))
	cMyNum := AllTrim(SX5->(X5Descri()))
EndIf

Return cMyNum
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RetForFil  ³ Autor ³ Guilherme C. Leal    ³ Data ³ 16.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o numero de Fornecedor de OUTRA filial NESTA       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF Qdo Remitos de Transferencia                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetForFil(cNumFil)
Local cNumFor	:=	''
If !SM0->(MsSeek(cEmpAnt+cNumFil))
	Return cNumFor
EndIf
If SX5->(MsSeek(xFilial("SX5")+'75'+cFilAnt+cEmpAnt+cNumFil))  .And. SA2->(MsSeek(xFilial('SA2')+AllTrim(X5Descri())))
	cNumFor  := AllTrim(X5Descri())
EndIf

Return cNumFor
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GerTrfRet  ³ Autor ³ Guilherme C. Leal    ³ Data ³ 16.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera entrada por transferencia.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF Qdo Remitos de Transferencia                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GerTrfRet(nRecOri,cFilDest)
Local aCposSF1   := {{},{}}
Local aCposSD1   := {{},{}}
Local cNumFilFor := NIL
Local cFilOri    := cFilAnt

Private aHeader := {}
Private aCols   := {}
cFilAnt := cFilDest

SF2->(DbGoto(nRecOri))

cNumFilFor := RetForFil(cFilOri)
If Empty(cNumFilFor)
	If MsgYesNo(STR0175,STR0038) .And. AddFilSA2(cFilOri)
		cNumFilFor := SA2->A2_COD+SA2->A2_LOJA
	Else
		Return .F.
	EndIf
EndIf
If !SA2->(MsSeek(xFilial('SA2')+cNumFilFor))
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³SF1 - Cabecalho de Entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AADD(aCposSF1[1], "F1_FILORIG"); AADD(aCposSF1[2], cFilOri         )
AADD(aCposSF1[1], "F1_DOC"    ); AADD(aCposSF1[2], SF2->F2_DOC     )
AADD(aCposSF1[1], "F1_SERIE"  ); AADD(aCposSF1[2], SF2->F2_SERIE   )
AADD(aCposSF1[1], "F1_FORNECE"); AADD(aCposSF1[2], SA2->A2_COD     )
AADD(aCposSF1[1], "F1_LOJA"   ); AADD(aCposSF1[2], SA2->A2_LOJA    )
AADD(aCposSF1[1], "F1_EMISSAO"); AADD(aCposSF1[2], SF2->F2_EMISSAO )
AADD(aCposSF1[1], "F1_DTDIGIT"); AADD(aCposSF1[2], dDataBase       )
AADD(aCposSF1[1], "F1_MOEDA"  ); AADD(aCposSF1[2], SF2->F2_MOEDA   )
AADD(aCposSF1[1], "F1_TXMOEDA"); AADD(aCposSF1[2], SF2->F2_TXMOEDA )
AADD(aCposSF1[1], "F1_TIPO"   ); AADD(aCposSF1[2], 'N' )
AADD(aCposSF1[1], "F1_FORMUL" ); AADD(aCposSF1[2], 'N' )
AADD(aCposSF1[1], "F1_ESPECIE"); AADD(aCposSF1[2], GetSESNew('RTE'))
AADD(aCposSF1[1], "F1_TIPODOC"); AADD(aCposSF1[2], '64' )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³SD1 - Itens de Entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aCposSD1[1], "D1_FILIAL" ); AADD(aCposSD1[2], 'xFilial("SD1")')
AADD(aCposSD1[1], "D1_COD"    ); AADD(aCposSD1[2], 'SD2->D2_COD    ')
AADD(aCposSD1[1], "D1_UM"     ); AADD(aCposSD1[2], 'SD2->D2_UM     ')
AADD(aCposSD1[1], "D1_LOCAL"  ); AADD(aCposSD1[2], 'SD2->D2_LOCDEST')
AADD(aCposSD1[1], "D1_QUANT"  ); AADD(aCposSD1[2], 'SD2->D2_QUANT  ')
AADD(aCposSD1[1], "D1_VUNIT"  ); AADD(aCposSD1[2], 'SD2->D2_PRCVEN ')
AADD(aCposSD1[1], "D1_TOTAL"  ); AADD(aCposSD1[2], 'SD2->D2_TOTAL  ')
AADD(aCposSD1[1], "D1_TES"    ); AADD(aCposSD1[2], 'SD2->D2_TESENT ')
AADD(aCposSD1[1], "D1_CF"     ); AADD(aCposSD1[2], 'Posicione("SF4",1,xFilial("SF4")+SD2->D2_TESENT,"F4_CF") ')
AAdd(aCposSD1[1], "D1_IDENTB6"); AADD(aCposSD1[2], 'SD2->D2_NUMSEQ ')
AAdd(aCposSD1[1], "D1_ESPECIE"); AADD(aCposSD1[2], 'GetSESNew("RTE")')
AAdd(aCposSD1[1], "D1_TIPODOC"); AADD(aCposSD1[2], '"64"')
AAdd(aCposSD1[1], "D1_TIPO"   ); AADD(aCposSD1[2], '"N"')

If Rastro(SD2->D2_COD)
	AADD(aCposSD1[1], "D1_LOTECTL"); AADD(aCposSD1[2], 'SD2->D2_LOTECTL ')
	AADD(aCposSD1[1], "D1_NUMLOTE"); AADD(aCposSD1[2], 'SD2->D2_NUMLOTE ')
	AADD(aCposSD1[1], "D1_DTVALID"); AADD(aCposSD1[2], 'SD2->D2_DTVALID ')
	AADD(aCposSD1[1], "D1_POTENCI"); AADD(aCposSD1[2], 'SD2->D2_POTENCI ')
EndIf

    SD2->(DbSetOrder(3))
	SD2->(MsSeek( GetFilOri("SD2",cFilOri)+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
	While !Eof() .And. SD2->D2_FILIAL == GetFilOri("SD2",cFilOri) .And.;
			SD2->D2_DOC == SF2->F2_DOC .And.;
			SD2->D2_SERIE == SF2->F2_SERIE .And.;
			SD2->D2_CLIENTE == SF2->F2_CLIENTE .And.;
			SD2->D2_LOJA == SF2->F2_LOJA
		        
			AAdd(aCols, Array( Len(aCposSD1[1])+1 ) )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³SD1 - Itens de Entrada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AEval(aCposSD1[1],{|x,y| aCols[Len(aCols)][y] := &(aCposSD1[2][y])  } )
			aCols[Len(aCols)][Len(aCposSD1[1])+1] := .F.
		dbSelectArea("SD2")
		dbSkip()
	EndDo

aHeader := CposToHead(aCposSD1[1])

MsAguarde( {|| lRetGravacao := GravaNfGeral(aCposSF1,aCols,aCposSD1[1],64,aCfgNf[SaPergs],,.F.,,)},,STR0179,)
cFilAnt := cFilOri
Return lRetGravacao

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NfVldDes   ³ Autor ³ Guilherme C. Leal    ³ Data ³ 16.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Local Destino digitado no Item.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF Qdo Remitos de Transferencia                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NfVldDes(cLocDest)
Local nPosLocal := AScan(aHeader,{ |x| UPPER(Alltrim(x[2]))=="D2_LOCAL" })
Local lRet := Vazio() .Or. Pertence(Posicione("SX5",1,xFilial("SX5")+'74'+M->F2_GRPDEP,"X5DESCRI()"))

DEFAULT cLocDest := &(ReadVar())

// Se a Transferencia for para a mesma filial, o depósito deve ser diferente.
IF (lRet .And. M->F2_FILDEST == cFilAnt .And. nPosLocal > 0 .And. ACols[n][nPosLocal] == cLocDest)
	Aviso(STR0018,STR0181,{STR0021}) // "O deposito Destino nao pode ser o mesmo de origem."
	lRet := .F.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NFVldDep   ³ Autor ³ Guilherme C. Leal    ³ Data ³ 16.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o grupo de depositos digitado.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF Qdo Remitos de Transferencia                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NFVldDep()
Local lRet := (Empty(SA2->A2_GRPDEP) .Or. (M->F2_GRPDEP == SA2->A2_GRPDEP))
If !lRet
	Aviso(STR0018,STR0180,{STR0021}) // "O Grupo de Deposito deve ser o mesmo informado no cadastro do fornecedor."
EndIf
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NFVldTES   ³ Autor ³ Guilherme C. Leal    ³ Data ³ 16.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o TES do documento de retorno.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF Qdo Remitos de Transferencia                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NFVldTES(cTesDest)
Local lRet := .F.
Local aAreaSF4 := GetArea('SF4')
DEFAULT cTesDest := &(ReadVar())
SF4->(DbSetOrder(1))
lRet := (SF4->(MsSeek(GetFilOri('SF4',M->F2_FILDEST)+cTesDest)))
If !lRet
	Aviso(STR0018,STR0182,{STR0021}) // "O TES Entrada indicado nao esta cadastrado na filial destino."
EndIf

RestArea(aAreaSF4)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GerSD3Trf ³ Autor ³ Guilherme C. Leal    ³ Data ³ 16.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria movimento no SD3 referente a Transferencia            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF Qdo Remitos de Transferencia                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GerSD3Trf(cAlias,nReg,nEvento,cFilOri)
Local cDepTrf  := GetNewPar("MV_DEPTRANS","95")  // Dep.transferencia
Local aCposSD3 := {}
Local nPosCpo  := 0
DbSelectArea(cAlias)
MsGoto(nReg)

//While !EOF() .And. cChave == &(IndexKey())
	Do Case
		Case nEvento == 1 // Faz a entrada no Deposito de TRansferencia.
			SB1->(DbSetOrder(1))
			SB1->(MsSeek(xFilial()+SD2->D2_COD))
			AAdd(aCposSD3, {"D3_FILIAL" , xFilial("SD3") ,NIL } )
			AAdd(aCposSD3, {"D3_USUARIO", SubStr(cUsuario,7,15),NIL } )
			AAdd(aCposSD3, {"D3_NUMSEQ" , SD2->D2_NUMSEQ ,NIL } )
			AAdd(aCposSD3, {"D3_TM"     , '499'          ,NIL } )
			AAdd(aCposSD3, {"D3_CF"     , 'DE4'          ,NIL } )
			AAdd(aCposSD3, {"D3_COD"    , SD2->D2_COD    ,NIL } )
			AAdd(aCposSD3, {"D3_ITEM"   , SD2->D2_ITEM   ,NIL } )
			AAdd(aCposSD3, {"D3_QUANT"  , SD2->D2_QUANT  ,NIL } )
			AAdd(aCposSD3, {"D3_UM"     , SD2->D2_UM     ,NIL } )
			AAdd(aCposSD3, {"D3_QTSEGUM", SD2->D2_QTSEGUM,NIL } )
			AAdd(aCposSD3, {"D3_SEGUM"  , SD2->D2_SEGUM  ,NIL } )
			AAdd(aCposSD3, {"D3_LOCAL"  , cDepTrf        ,NIL } )
			AAdd(aCposSD3, {"D3_GRUPO"  , SB1->B1_GRUPO  ,NIL } )
			AAdd(aCposSD3, {"D3_TIPO"   , SB1->B1_TIPO   ,NIL } )
			AAdd(aCposSD3, {"D3_EMISSAO", SD2->D2_EMISSAO,NIL } )
			AAdd(aCposSD3, {"D3_DOC"    , SD2->D2_DOC    ,NIL } )
			AAdd(aCposSD3, {"D3_LOTECTL", SD2->D2_LOTECTL,NIL } )
			AAdd(aCposSD3, {"D3_NUMLOTE", SD2->D2_NUMLOTE,NIL } )
			AAdd(aCposSD3, {"D3_DTVALID", SD2->D2_DTVALID,NIL } )
			AAdd(aCposSD3, {"D3_POTENCI", SD2->D2_POTENCI,NIL } )
			AAdd(aCposSD3, {"D3_PROJPMS", SD2->D2_PROJPMS,NIL } )
			AAdd(aCposSD3, {"D3_TASKPMS", SD2->D2_TASKPMS,NIL } )
			AAdd(aCposSD3, {"D3_LOCALIZ", SD2->D2_LOCALIZ,NIL } )
			AAdd(aCposSD3, {"D3_CHAVE"  , 'DE0'          ,NIL } )
            
			Reclock("SD3",.T.)
			AEval(aCposSD3,{|x,y| nPosCpo := FieldPos(x[1]),If(nPosCpo>0,FieldPut(nPosCpo,x[2]),) } )	
			MsUnlock()
			
		Case nEvento == 2 // Faz a Saida do Deposito de TRransferencia
		    SD2->(DbSetOrder(3))
			If Empty(RetForFil(cFilOri)) .Or. !SD2->(MsSeek( xFilial()+SD1->D1_DOC+SD1->D1_SERIE+RetForFil(cFilOri)+SD1->D1_COD))
				Return .F.
			EndIf
			Reclock("SD2",.F.)
			D2_QTDAFAT -= SD1->D1_QUANT
			MsUnlock()
			SD3->( DbSetOrder(3) ) //D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ
			If SD3->( MsSeek( xFilial()+SD2->( D2_COD+cDepTrf+D2_NUMSEQ ) ) )
				SB1->(DbSetOrder(1))
				SB1->( MsSeek( xFilial()+SD1->D1_COD ) )
				AAdd(aCposSD3, {"D3_FILIAL" ,  xFilial("SD3"),NIL } )
				AAdd(aCposSD3, {"D3_USUARIO",  SubStr(cUsuario,7,15),NIL } )
				AAdd(aCposSD3, {"D3_NUMSEQ" ,  SD1->D1_NUMSEQ,NIL } )
				AAdd(aCposSD3, {"D3_TM"     , '999'          ,NIL } )
				AAdd(aCposSD3, {"D3_CF"     , 'RE4'          ,NIL } )
				AAdd(aCposSD3, {"D3_COD"    , SD1->D1_COD    ,NIL } )
				AAdd(aCposSD3, {"D3_ITEM"   , SD1->D1_ITEM   ,NIL } )
				AAdd(aCposSD3, {"D3_QUANT"  , SD1->D1_QUANT  ,NIL } )
				AAdd(aCposSD3, {"D3_UM"     , SD1->D1_UM     ,NIL } )
				AAdd(aCposSD3, {"D3_QTSEGUM", SD1->D1_QTSEGUM,NIL } )
				AAdd(aCposSD3, {"D3_SEGUM"  , SD1->D1_SEGUM  ,NIL } )
				AAdd(aCposSD3, {"D3_LOCAL"  , cDepTrf        ,NIL } )
				AAdd(aCposSD3, {"D3_GRUPO"  , SB1->B1_GRUPO  ,NIL } )
				AAdd(aCposSD3, {"D3_TIPO"   , SB1->B1_TIPO   ,NIL } )
				AAdd(aCposSD3, {"D3_EMISSAO", SD1->D1_EMISSAO,NIL } )
				AAdd(aCposSD3, {"D3_DOC"    , SD1->D1_DOC    ,NIL } )
				AAdd(aCposSD3, {"D3_LOTECTL", SD1->D1_LOTECTL,NIL } )
				AAdd(aCposSD3, {"D3_NUMLOTE", SD1->D1_NUMLOTE,NIL } )
				AAdd(aCposSD3, {"D3_DTVALID", SD1->D1_DTVALID,NIL } )
				AAdd(aCposSD3, {"D3_POTENCI", SD1->D1_POTENCI,NIL } )
				AAdd(aCposSD3, {"D3_LOCALIZ", SD1->D1_LOCALIZ,NIL } )
				AAdd(aCposSD3, {"D3_CHAVE"  , 'RE0'          ,NIL } )
				Reclock("SD3",.T.)
				AEval(aCposSD3,{|x,y| nPosCpo := FieldPos(x[1]),If(nPosCpo>0,FieldPut(nPosCpo,x[2]),) } )	
				MsUnlock()
			EndIf
	EndCase

//	DbSelectArea(cAlias)
//	DbSkip()
//EndDo
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GerSD3Trf ³ Autor ³ Guilherme C. Leal    ³ Data ³ 16.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria movimento no SD3 referente a Transferencia            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF Qdo Remitos de Transferencia                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NFHasSD2It(nReg)
Local cAlias,nIndex,cSeek,cWhile,cCondicao
Local aAreaSF2 := GetArea("SF2")
Local aAreaSD2 := GetArea("SD2")
Local aRecOri  := {}
Local lRet     := .F.

SF2->(MsGoto(nReg))
cAlias    := "SD2"
nIndex    := 3   //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
cSeek     := "'" + SF2->(F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA) + "'"
cWhile    := "!EOF() .And. D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA  == " + cSeek
cCondicao := "D2_TIPODOC == '54' .And. D2_QTDAFAT > 0 .And. SD2->D2_ESPECIE == SF2->F2_ESPECIE"

aRecOri := LocxGrid(cAlias,cWhile,cCondicao,,,cSeek,nIndex,{'D2_COD'},,,,,,)
lRet    := (ValType(aRecOri)=="A" .And. Len(aRecOri) >= 6 .And. ValType(aRecOri[6])=="A" .And. Len(aRecOri[6]) > 0)

RestArea(aAreaSF2)
RestArea(aAreaSD2)

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RetFilFor  ³ Autor ³ Guilherme C. Leal    ³ Data ³ 16.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o da filial de um fornecedor X.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF Qdo Remitos de Transferencia                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetFilFor(cFornece,cLoja)
Local cFilFor
Local cChave := ""

cChave := xFilial("SX5")+'75'+cFilAnt+cEmpAnt
If !SX5->(MsSeek(cChave))
	Return NIL
EndIf

While cChave == Left(SX5->(X5_FILIAL+X5_TABELA+X5_CHAVE),Len(cChave))
	cCodFor := Alltrim(X5Descri())
	If cFornece+cLoja == cCodFor
		cFilFor := Substr(SX5->X5_CHAVE,5,2)
		Exit
	EndIf
    DbSkip()
EndDo

Return cFilFor


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GravaSE2  ºAutor  ³Bruno Sobieski      º Data ³  10/28/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gravacao do SE2                                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOCXNF                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GRAVASE2(aDupl,dDEmissao,aFin)
Local nX
Local cPref		:= IIf(aCfgNf[SAliasHead]=="SF1",&(GetMV("MV_2DUPREF")),cSerie)
Local nValDup	:=	0
Local nTotCruz	:=	0
Local nVlCruz	:=	0
Local nDifTam 	:= TamSX3("F1_DOC")[1]-6
Local nDupTot	:=	0                        
Local aRecSE2	:=	{}

Private	nResIRRF := 0
Private	nResInss := 0
Private	nResIss := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa a Natureza                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT cNatureza := ""

If Empty(cNatureza)
	cNatureza := &(SuperGetMV("MV_2DUPNAT"))
	MaFisAlt("NF_NATUREZA",cNatureza)	 
	aFin[ScNatureza] := cNatureza
EndIf
cPref+=Space(Len(SE2->E2_PREFIXO) - Len(cPref))

For nX := 1 to Len(aDupl)

	nValDup := DesTrans(Subs(aDupl[nx],28+nDifTam,20))
	dbSelectArea("SE2")
	RecLock("SE2",.T.)
	Replace	E2_FILIAL  With xFilial()     
	Replace E2_PREFIXO With cPref
	Replace E2_EMISSAO With dDEmissao
	Replace E2_EMIS1   With dDataBase
	Replace	E2_FORNECE With SA2->A2_COD
	Replace	E2_LOJA    With SA2->A2_LOJA
	Replace	E2_NOMFOR  With SA2->A2_NREDUZ
	Replace	E2_TIPO    With aCfgNf[ScEspecie]
	Replace E2_MOEDA   With aFin[SnMoedaFin]
	Replace	E2_LA      With "S"
	Replace E2_NUM     With Iif(Extrae(aDupl[nx],2)<> cNFiscal,cNFiscal,Extrae(aDupl[nx],2))
	Replace	E2_PARCELA With AllTrim(Extrae(aDupl[nx],3))
	Replace	E2_VENCORI With Ctod(Extrae(aDupl[nx],4))
	Replace	E2_VENCTO  With Ctod(Extrae(aDupl[nx],4))
	Replace	E2_VENCREA With DataValida(Ctod(Extrae(aDupl[nx],4)),.T.)
	Replace	E2_VALOR   With nValDup
	Replace	E2_SALDO   With nValDup
	Replace	E2_NATUREZ With aFin[ScNatureza] 
	Replace	E2_ORIGEM  With cFunName
	If cPaisLoc == "CHI"
		Replace  E2_CGC	With SA2->A2_CGC
	EndIf	

	If nX == Len(aDupl)
		nVlCruz := Abs(xMoeda(MaFisRet(,'NF_BASEDUP'),nMoedaNF,1,dDataBase,,nTaxa)) - Abs(nTotCruz)
	Else
		nVlCruz := Round(xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,,IIF(nMoedaNF==SE2->E2_MOEDA,0,nTaxa)),MsDecimais(aFin[SnMoedaFin]))
	Endif
	nTotCruz += nVlCruz
	dbSelectArea("SE2")
	a050DupPag(Iif(cFunName=="MATA101N","MATA100",cFunName),(nX==1),0)
	SE2->E2_VLCRUZ := nVlCruz
	nDupTot	+=	SE2->E2_VALOR
	AAdd(aRecSE2,SE2->(Recno()))

Next nx

nDupTot	:=	xMoeda(nDupTot,aFin[SnMoedaFin],nMoedaNF,dDataBase,,,nTaxa)	
Return {aRecSE2,{nDupTot,cPref,SE2->E2_NUM}}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GravaSE1  ºAutor  ³Bruno Sobieski      º Data ³  10/28/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gravacao do SE1                                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOCXNF                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GRAVASE1(aDupl,aRecnoI,aFin)
Local nX,j,nY
Local cPref		:= IIf(aCfgNf[SAliasHead]=="SF2",&(GetMV("MV_1DUPREF")),cSerie)
Local nValDup	:=	0
Local nTotCruz	:=	0
Local nVlCruz	:=	0
Local aVend 	:= {}
LOCAL bVend 	:= { |x| "SE1->E1_VEND"  + Str(x,1) }
LOCAL bVendF1 	:= { |x| If(SF1->(FieldPos("F1_VEND"+ Str(x,1)))>0,"SF1->F1_VEND"+ Str(x,1),"''") }
LOCAL bVendF2 	:= { |x| If(SF2->(FieldPos("F2_VEND"+ Str(x,1)))>0,"SF2->F2_VEND"+ Str(x,1),"''") }
LOCAL bPerComis:= { |x| "SE1->E1_COMIS" + Str(x,1) }
Local nQtdVend	:=	Fa440CntVen()
Local nDifTam 	:= TamSX3("F2_DOC")[1]-6
Local aRecSE1	:=	{}
Local nDupTot	:=	0              
Local cVend		:=	""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa a Natureza                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT cNatureza := ""

If Empty(cNatureza)
	cNatureza := &(SuperGetMV("MV_1DUPNAT"))
	MaFisAlt("NF_NATUREZA",cNatureza)	 
	aFin[ScNatureza] := cNatureza
EndIf
cPref+=Space(Len(SE1->E1_PREFIXO) - Len(cPref))
//Determinar os vendedores quando se trata de uma devolucao
If aCfgNF[ScTipoDoc] == "D"
	For nY := 1	To Len(aRecnoI)
		SD1->(MsGoTo(aRecnoI[nY]))
		If !Empty(SD1->D1_NFORI) .And. Len(aVend)<= nQtdVend
			For nX:= 1 to nQtdVend
				DbSelectArea ("SF2")
				DbSetOrder(1)
				MsSeek(xFilial()+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_FORNECE+SD1->D1_LOJA)
				//Para garantir que se nao se trata de uma nota de beneficiamento ou devolucao com a mesma numeracao
				While !Eof() .And. xFilial()+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_FORNECE+SD1->D1_LOJA == ;
						F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA
					If !F2_TIPO $ 'DB'
						If !Empty(&("SF2->F2_VEND" + Str(nX,1)))
							If Ascan(aVend,{|x| x[1]==&("SF2->F2_VEND" + Str(nX,1))}) == 0
								dbSelectArea("SD2")
								dbSetOrder(3)
								MsSeek(xfilial()+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_COD)
								While !Eof() .And. xFilial()+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_COD== ;
     									D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD
									//Para garantir que se trata do D2 relativo ao SF2
									If Alltrim(D2_ITEM)== Alltrim(SD1->D1_ITEMORI) .And. D2_TIPO == SF2->F2_TIPO	
										AAdd(aVend,{&("SF2->F2_VEND" + Str(nX,1)),&("SD2->D2_COMIS" + Str(nX,1))} )
										Exit
									Endif  
									DbSkip()	
								Enddo
							EndIf
						Endif
						Exit
					Endif  
					DbSelectArea('SF2')			
					DbSkip()
				Enddo							
			Next
		Endif
	Next	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pegar os vendedores que possam ter sido informados no cabecalho e ³
	//³que nao faziam parte da nota fiscal original 		               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If Len(aVend)<= nQtdVend
		For nX:=1 To nQtdVend                
			cVend	:=	&(Eval(bVendF1,nX))			
			If !Empty(cVend)
				DbSelectArea("SA3")
				DbSetOrder(1)
				If MsSeek(xFilial()+cVend)
					If Ascan(aVend,{|x| x[1] == cVend}) == 0
						Aadd(aVend,{SA3->A3_COD,SA3->A3_COMIS} )
					Endif
				Endif
			Endif
		Next
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pegar os vendedores informados no cabecalho  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aVend)<= nQtdVend
		For nX:=1 To nQtdVend
			cVend	:=	&(Eval(bVendF2,nX))			
			If !Empty(cVend)
				DbSelectArea("SA3")
				DbSetOrder(1)
				If MsSeek(xFilial()+cVend)
					If Ascan(aVend,{|x| x[1] == cVend}) == 0
						Aadd(aVend,{SA3->A3_COD,SA3->A3_COMIS} )
					Endif
				Endif
			Endif
		Next
	EndIf

Endif

SE4->(DbSeek(xFilial("SE4")+cCondicao))
For nX := 1 to Len(aDupl)
	nValDup := DesTrans(Subs(aDupl[nx],28+nDifTam,20))
	dbSelectArea("SE1")
	RecLock("SE1",.T.)
	Replace	E1_FILIAL  	With xFilial()     
	Replace E1_PREFIXO 	With cPref
	Replace E1_EMISSAO 	With dDatabase
	Replace E1_EMIS1   	With dDataBase
	Replace	E1_CLIENTE 	With SA1->A1_COD
	Replace	E1_LOJA    	With SA1->A1_LOJA
	Replace	E1_NOMCLI  	With SA1->A1_NREDUZ
	Replace	E1_TIPO    	With aCfgNf[ScEspecie]
	Replace E1_MOEDA   	With aFin[SnMoedaFin]
	Replace E1_TXMOEDA	With nTaxa
	Replace	E1_LA      	With "S"
	Replace E1_NUM     	With  IIf(Extrae(aDupl[nx],2)<> cNFiscal,cNFiscal,Extrae(aDupl[nx],2))
	Replace E1_SERIE   	With IIf(aCfgNF[SAliasHead] == "SF1",SF1->F1_SERIE,SF2->F2_SERIE)
	Replace	E1_PARCELA 	With AllTrim(Extrae(aDupl[nx],3))
	Replace	E1_VENCORI 	With Ctod(Extrae(aDupl[nx],4))
	Replace	E1_VENCTO  	With Ctod(Extrae(aDupl[nx],4))
	Replace	E1_VENCREA 	With DataValida(Ctod(Extrae(aDupl[nx],4)),.T.)
	Replace	E1_VALOR   	With nValDup
	Replace	E1_SALDO   	With nValDup
	Replace	E1_NATUREZ 	With aFin[ScNatureza] 
	Replace E1_SITUACA 	With "0"
	Replace E1_STATUS	With "A"
	Replace E1_DESCFIN  With SE4->E4_DESCFIN
	Replace E1_DIADESC  With SE4->E4_DIADESC

	If cPaisLoc == "CHI"
		Replace  E1_CGC	With SA1->A1_CGC
	EndIf	
	If nX == Len(aDupl)
		nVlCruz := Abs(xMoeda(MaFisRet(,'NF_BASEDUP'),nMoedaNF,1,dDataBase,,nTaxa)) - Abs(nTotCruz)
	Else
		nVlCruz := Round(xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,1,SE1->E1_EMISSAO,,IIF(nMoedaNF==SE1->E1_MOEDA,0,nTaxa)),MsDecimais(aFin[SnMoedaFin]))
	Endif
	nTotCruz += nVlCruz
	dbSelectArea("SE1")
	SE1->E1_VLCRUZ := nVlCruz
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula a comissao , se houver vendedor           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE1")
	If Len(aVend) >0
		For j:=1 To Len(aVend)
			Replace &(EVAL(bVend,j))      With aVend[j][1]
			Replace &(EVAL(bPerComis,j))  With aVend[j][2]
		Next j
	Endif
	MsUnLock()
	
	If SE1->E1_TIPO $ MV_CRNEG      // Resta
		dbSelectArea( "SA1" )
		AtuSalDup("-",SE1->E1_VALOR,SE1->E1_MOEDA,SE1->E1_TIPO,,SE1->E1_EMISSAO)
	EndIf

	a040DupRec(cFunName,(nX==1))
		
	nDupTot	+=	SE1->E1_VALOR
	
	AAdd(aRecSE1,SE1->(Recno()))
Next nx
nDupTot	:=	xMoeda(nDupTot,aFin[SnMoedaFin],nMoedaNF,dDataBase,,,nTaxa)	
Return {aRecSE1,{nDupTot,cPref,SE1->E1_NUM}}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BaixAutSE1ºAutor  ³Marcello            º Data ³  04/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Baixa dos titulos com pagamento a vista                     º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCond     = Condicao de pagamento                          ³±±
±±³          ³ aRecno    = Array com os numeros dos registros gravados no ³±±
±±³          ³             SE1                                            ³±±
±±³          ³ aCaixaFin = Array com o codigo do banco para a baixa       ³±±
±±³          ³             [1] = codigo do banco                          ³±±
±±³          ³             [2] = codigo da agencia                        ³±±
±±³          ³             [3] = codigo da conta                          ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOCXNF                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BaixAutSE1(cCond,aRecno,aCaixaFin)
Local aArea	 :=	{}
Local nRecSE4:= 0
Local nRecSE1:=	0
Local aBaixa :=	{}
Local cHist	 :=	""
Local cMotBx :=	""
Local nRec	 :=	0

nRecSE4:=SE4->(Recno())
SE4->(DbSeek(xFilial("SE4")+cCond))
If SE4->(FieldPos("E4_BXTITAV"))>0 .And. SE4->E4_BXTITAV=="1"
	aArea:=GetArea()
	cMotBx:="NOR"
	cHist :=STR0208  //"BAIXA AUTOMATICA"
    DbSelectArea("SE1")
    nRecSE1:=Recno()
	For nRec:=1 To Len(aRecno)
		DbGoto(aRecno[nRec])	
		If SE1->E1_VENCORI==dDataBase
			aBaixa:={}
			AADD(aBaixa,{"E1_PREFIXO" 	,E1_PREFIXO			, Nil})	// 01
			AADD(aBaixa,{"E1_NUM"     	,E1_NUM				, Nil})	// 02
			AADD(aBaixa,{"E1_PARCELA" 	,E1_PARCELA			, Nil})	// 03
			AADD(aBaixa,{"E1_TIPO"    	,E1_TIPO			, Nil})	// 04
			AADD(aBaixa,{"E1_MOEDA"    	,E1_MOEDA			, Nil})	// 05
			AADD(aBaixa,{"E1_TXMOEDA"	,E1_TXMOEDA			, Nil})	// 06
			AADD(aBaixa,{"AUTVALREC"	,0         			, Nil})	// 06
			AADD(aBaixa,{"AUTMOTBX"  	,cMotBx				, Nil})	// 07
			AADD(aBaixa,{"AUTDTBAIXA"	,dDataBase			, Nil})	// 08
			AADD(aBaixa,{"AUTDTCREDITO"	,dDataBase			, Nil})	// 09
			AADD(aBaixa,{"AUTHIST"   	,cHist				, Nil})	// 10
			AADD(aBaixa,{"AUTBANCO"  	,aCaixaFin[1]		, Nil})	// 11
			AADD(aBaixa,{"AUTAGENCIA"  	,aCaixaFin[2]		, Nil})	// 12
			AADD(aBaixa,{"AUTCONTA"  	,aCaixaFin[3]		, Nil})	// 13
			MSExecAuto({|x,y| FINA070(x,y)},aBaixa,3)
		Endif
	Next
	DbGoto(nRecSE1)
	RestArea(aArea)
Endif
SE4->(DbGoto(nrecSE4))
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CaBxAutSE1ºAutor  ³Marcello            ºFecha ³  15/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cancela a baixa dos titulos com pagamento a vista  para a   º±±
±±º          ³exclusao da nota fiscal.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CaBxAutSE1()
Local aArea	:= {}
Local aSE1	:= {}
Local aBaixa:= {}
Local cChSE1:= ""

If SE4->(FieldPos("E4_BXTITAV"))>0 .And. SE4->E4_BXTITAV=="1"
	aArea:=GetArea()
	DbSelectArea("SE1")
	aSE1:=GetArea()
	DbSetorder(2)
	cChSE1:=xFilial("SE1")+SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_PREFIXO+SF2->F2_DUPL
	If DbSeek(cChSE1)
		While (E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM)==cChSE1
			If E1_VENCORI==E1_EMISSAO .And. !Empty(E1_BAIXA)
				aBaixa:={}
				AADD(aBaixa,{"E1_PREFIXO" 	,E1_PREFIXO			, Nil})	// 01
				AADD(aBaixa,{"E1_NUM"     	,E1_NUM				, Nil})	// 02
				AADD(aBaixa,{"E1_PARCELA" 	,E1_PARCELA			, Nil})	// 03
				AADD(aBaixa,{"E1_TIPO"    	,E1_TIPO			, Nil})	// 04
				AADD(aBaixa,{"E1_MOEDA"    	,E1_MOEDA			, Nil})	// 05
				AADD(aBaixa,{"E1_TXMOEDA"	,E1_TXMOEDA			, Nil})	// 06
				MSExecAuto({|x,y| FINA070(x,y)},aBaixa,5)
			Endif
			DbSkip()
		Enddo
	Endif
	RestArea(aSE1)
	RestArea(aArea)
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GERATITIMPºAutor  ³Marcello            ºFecha ³ 28/10/2003  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera titulos de recolhimento de impostos                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Locxnf                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeraTitImp(cArq)
Local aImp:={}
Local nY:=0,nG:=0,nValTit:=0
Local cPref:="",cImp:="",cTipoTit:="",cHist:=""
Local cParcela:="",lOk
Local aArea:=GetArea()
Local aSA2:={},aSE2:={}

If cArq=="SF1"
	cHist:=SF1->F1_FORNECE+F1_LOJA
ElseIf cArq="SF2"
	cHist:=SF2->F2_CLIENTE+SF2->F2_LOJA
Endif
cTipoTit:=If(cPaisLoc=="ARG","RG ","TX ")
cPref:=IIf(aCfgNf[SAliasHead]=="SF1",&(GetMV("MV_2DUPREF")),cSerie)
aImp:=MaFisRet(,"NF_IMPOSTOS")
aImp:=ASort(aImp,,,{|x,y| x[1]<y[1]})
DbSelectArea("SA2")
aSA2:=GetArea()
dbSelectArea("SE2")
aSE2:=GetArea()
dbSetOrder(1)
nG:=Len(aImp)
cParcela:=SuperGetMV("MV_1DUP",,"1")
For nY:=1 To nG
	nValTit:=0
	cImp:=aImp[nY][1]
	DbSelectArea("SFB")
	If DbSeek(xFilial("SFB")+cImp)
		If !Empty(FB_FORNECE)
			While nY<=nG .And. aImp[nY][1]==cImp 
				nValTit+=aImp[nY][5]
				nY++
			Enddo
			nY--
		Endif
	Endif
	DbSelectArea("SE2")
	If nValTit<>0
		lOk:=.F.
		While !lOk
			If !(lOk:=!(DbSeek(xFilial("SE2")+cPref+cNFiscal+cParcela+cTipoTit+SFB->FB_FORNECE+SFB->FB_LOJA)))
				cParcela:=Soma1(cParcela)
			EndIf
		Enddo
		SA2->(dbSeek(xFilial("SA2")+SFB->FB_FORNECE+SFB->FB_LOJA))
		RecLock("SE2",.T.)
		Replace	E2_FILIAL  With xFilial("SE2")     
		Replace E2_PREFIXO With cPref
		Replace E2_EMISSAO With dDEmissao
		Replace E2_EMIS1   With dDataBase
		Replace E2_HIST    With cHist+"/"+aImp[nY][1]
		Replace	E2_FORNECE With SA2->A2_COD
		Replace	E2_LOJA    With SA2->A2_LOJA
		Replace	E2_NOMFOR  With SA2->A2_NREDUZ
		Replace E2_TIPO    With cTipoTit
		Replace	E2_MOEDA   With nMoedaCor
		Replace E2_TXMOEDA With nTaxa
		Replace	E2_LA      With "S"
		Replace E2_NUM     With cNFiscal
		Replace	E2_PARCELA With cParcela
		Replace E2_VENCORI With dDEmissao
		Replace E2_VENCTO  With dDEmissao
		Replace E2_VENCREA With DataValida(dDEmissao)
		Replace	E2_VALOR   With nValTit
		Replace	E2_SALDO   With nValTit
		Replace E2_VLCRUZ  With xMoeda(nValTit,nMoedaCor,1,dDataBase,,nTaxa)
		Replace	E2_NATUREZ With cNatureza
		Replace	E2_ORIGEM  With cFunName
		If cPaisLoc == "CHI"
			Replace  E2_CGC	With SA2->A2_CGC
		EndIf
		cParcimp:=Soma1(cParcela)
		MsUnLock()
	Endif
Next
RestArea(aSA2)
RestArea(aSE2)
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³APAGTITIMPºAutor  ³Marcello            ºFecha ³ 28/10/2003  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera titulos de recolhimento de impostos                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Locxnf                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ApagTitImp(cArq)
Local nY:=0,nG:=0,nValTit:=0
Local cPref:="",cImp:="",cTipoTit:="",cHist:=""
Local cParcela:="",cFilSE2:=xFilial("SE2")
Local aArea:=GetArea()
Local aSE2:={}

If cArq=="SF1"
	cHist:=SF1->F1_FORNECE+F1_LOJA
ElseIf cArq="SF2"
	cHist:=SF2->F2_CLIENTE+SF2->F2_LOJA
Endif
cTipoTit:=If(cPaisLoc=="ARG","RG","TX")
cPref:=IIf(aCfgNf[SAliasHead]=="SF1",&(GetMV("MV_2DUPREF")),cSerie)
dbSelectArea("SE2")
aSE2:=GetArea()
DbSetOrder(1)
If DbSeek(cFilSE2+cPref+cNFiscal)
	While cFilSE2+cPref+cNFiscal==(E2_FILIAL+E2_PREFIXO+E2_NUM) .And. !Eof()
		If cHist==Left(E2_HIST,Len(cHist))
			If Alltrim(E2_TIPO)==cTipoTit .And. Empty(E2_BAIXA)
				RecLock("SE2",.F.)
				DbDelete()
				MsUnLock()
			Endif
		Endif
		DbSkip()
	Enddo
Endif
RestArea(aSE2)
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³aNumNaoExiste ºAutor  ³Paulo Augusto   º Data ³  11/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a numeracao do documento ja esta sendo usada    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOCXNF                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function aNumNaoExiste(cAliasC,cSerie,cnFiscal,cCliFor,cLoja,cEspecie,cOrigem)
Local cAliasC2	:=	""                    
Local lRet		:=.T.
Local lReutiliza    := GetMv("MV_USAMNUM",,.T.)  //Determina se permite reutilizar o numero da NF
Local cSerieNf :=""
Local cTipContNF:= Iif (ValType(lFiscal)== "L" .and. lFiscal ,GetMV("MV_CONTNFI",,"I"),GetMV("MV_CONTNF"))

If Type("lLocxAuto") <> "U" .And. lLocxAuto
   Return .T.
EndIf
cOrigem := IIf(cOrigem == NIL,"GEN",cOrigem)
If cAliasC == "SF2" 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a Nota fiscal esta sendo digitada em outra estacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cSerieNf :=	Padr(cSerie,Len(Criavar("F2_SERIE",.F.))) 
	If IIf(cOrigem == "GEN",aCfgNF[SlFormProp],.T.) 
		If cMayUse == NIL .Or. cMayUse!=cNFiscal+cSerieNf+'S'
			FreeUsedCode()					                                             
			cMayUse := cNFiscal+cSerieNf+'S'
		Endif	
	Else		
		If cMayUse==NIL .Or. cMayUse!=cNFiscal+cSerieNf+cCliFor+cLoja
			FreeUsedCode()
			cMayUse := cNFiscal+cSerieNf+cTipo+cCliFor+cLoja
		EndIf
	Endif	
	If !Empty(cNFiscal) .And. !FreeForUse("SF2",cMayUse)
//		Aviso(STR0018,STR0037+"("+cNFiscal+")",{"OK"})					 //"Esta nota esta sendo digitada por outra estacao"
		lRet := .F.
	EndIf
	If lRet .And. IIf(cOrigem == "GEN",aCfgNF[SlFormProp],.T.) .And. cTipContNF == "M"
		If !Empty(cNFiscal) .And. !FreeForUse("SF1",cMayUse)
			FreeUsedCode()					                                             
  //			Aviso(STR0018,STR0037+"("+cNFiscal+")",{"OK"})					 //"Esta nota esta sendo digitada por outra estacao"
			lRet := .F.
		EndIf                                               
	Endif			
	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o controle de numeracao eh o mesmo   ³
	//³para todos os documentos ou se eh independente   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cSerieNf := 	Padr(cSerie,Len(Criavar("F1_SERIE",.F.))) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a Nota fiscal esta sendo digitada em outra estacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If IIf(cOrigem == "GEN",aCfgNF[SlFormProp],.T.)
		If cMayUse==NIL .Or. cMayUse!=cNFiscal+cSerieNf+'S'
			FreeUsedCode()					                                             
			cMayUse := cNFiscal+cSerieNf+'S'
		Endif	
	Else		
		If cMayUse==NIL .Or. cMayUse!=cNFiscal+cSerieNf+cCliFor+cLoja
			FreeUsedCode()
			cMayUse := cNFiscal+cSerieNf+cCliFor+cLoja
		EndIf
	Endif	
	If !Empty(cNFiscal)	.And. !FreeForUse("SF1",cMayUse)
		lRet := .F.
	EndIf
	If lRet .And. IIf(cOrigem == "GEN",aCfgNF[SlFormProp],.T.) .And. cTipContNF == "M"
		If !Empty(cNFiscal) .And. !FreeForUse("SF2",cMayUse)
			FreeUsedCode()					                                             
//			Aviso(STR0018,STR0037+"("+cNFiscal+")",{"OK"})					 //"Esta nota esta sendo digitada por outra estacao"
			lRet := .F.
		EndIf                                               
	Endif			

EndIf

// Verifica se a NF existe nos arquivos

cAliasC2	:=	Substr(cAliasC,1,2)+Iif(Substr(cAliasC,3,1)=='1','2','1')
(cAliasC2)->(DbSetOrder(1))
(cAliasC)->(DbSetOrder(1))
If &(cAliasC+"->(MSSeek('"+xFilial(cAliasC)+cnFiscal+cSerie+IIF(IIf(cOrigem=="GEN",aCfgNF[SlFormProp],.T.),"",cCliFor+cLoja)+"', .F.))") 
	While lRet .And. !(cAliasC)->(EOF()) .And. &(cAliasC+'->("'+xFilial(cAliasC)+cnFiscal+cSerie+'")') ==;
		 &(cAliasC+"->("+PrefixoCpo(cAliasC)+"_FILIAL+"+PrefixoCpo(cAliasC)+"_DOC+"+PrefixoCpo(cAliasC)+"_SERIE)")

		If (&(cAliasC+"->"+PrefixoCpo(cAliasC)+"_FORMUL") $ 'S ' .and. IIf(cOrigem == "GEN",aCfgNF[SlFormProp],.T.));
			.Or.(!(&(cAliasC+"->"+PrefixoCpo(cAliasC)+"_FORMUL") $ 'S ') .And. !IIf(cOrigem == "GEN",aCfgNF[SlFormProp],.T.))
			FreeUsedCode()
			lRet := .F.
		Endif
		(cAliasC)->(DbSkip())
	Enddo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verificar se o documento existe na outra tabela (SF1/SF2) quando é usado o ³
	//³mesmo numero de documento para todos os tipos de documento                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf (cTipContNF == "M" .And.	&(cAliasC2+"->(MSSeek('"+xFilial(cAliasC2)+cnFiscal+cSerie+IIF(IIf(cOrigem=="GEN",aCfgNF[SlFormProp],.T.),"",cCliFor+cLoja)+"', .F.))") )
	While lRet .And. !(cAliasC2)->(EOF()) .And. &(cAliasC2+'->("'+xFilial(cAliasC2)+cnFiscal+cSerie+'")') ==;
		 &(cAliasC2+"->("+PrefixoCpo(cAliasC2)+"_FILIAL+"+PrefixoCpo(cAliasC2)+"_DOC+"+PrefixoCpo(cAliasC2)+"_SERIE)")

	  	If (&(cAliasC2+"->"+PrefixoCpo(cAliasC2)+"_FORMUL") $ 'S ' .and. IIf(cOrigem == "GEN",aCfgNF[SlFormProp],.T.));
			.Or.(!(&(cAliasC2+"->"+PrefixoCpo(cAliasC2)+"_FORMUL") $ 'S ') .And. !IIf(cOrigem == "GEN",aCfgNF[SlFormProp],.T.))
			FreeUsedCode()
			lRet := .F.
		Endif
		(cAliasC2)->(DbSkip())
	Enddo
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validacoes de existencia da nota³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cAliasC)->(DbSetOrder(1))
If lRet .And. &(cAliasC+"->(MSSeek('"+xFilial(cAliasC)+cnFiscal+cSerie+cCliFor+cLoja+'N'+"', .F.))")
	FreeUsedCode()
	lRet := .F.
EndIf
			 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Controla a a existencia da Nota no SF3³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lRet
	DbSelectArea( "SF3" )
	DbSetOrder( 5 )
	If DbSeek( xFilial("SF3")+cSerie+cNFiscal,.F. )
		While !Eof() .And. (xFilial("SF3")+cSerie+cNFiscal) == (SF3->F3_FILIAL+SF3->F3_SERIE+SF3->F3_NFISCAL)
			//Devo controlar que a nota achada no SF3 seja de faturamento, não esteja anulada,
			// e se a numeracao dos formularios e independente, que seja da mesma especie.			
			If IIf(cOrigem == "GEN",aCfgNF[SlFormProp],.T.)
				If GetMv("MV_CONTNF") == "M"  .Or. (GetMv("MV_CONTNF") == "I" .And. Alltrim(F3_ESPECIE)	==	Alltrim(cEspecie) )
			   		If (LocxFormP(SF3->F3_ESPECIE,SF3->F3_TIPOMOV,SF3->F3_TES,SF3->F3_FORMUL))
			      		If IIf(Empty(F3_DTCANC),.T.,!lReutiliza)
				    		 lRet := .F.
				 		EndIf   
				 	EndIf
						 		
			   	EndIf
			ElseIf  F3_TIPO ==	cTipo .And. cCliFor+cLoja == F3_CLIEFOR+F3_LOJA .And. Alltrim(F3_ESPECIE)	==	Alltrim(cEspecie) .and. !(LocxFormP(SF3->F3_ESPECIE,SF3->F3_TIPOMOV,SF3->F3_TES,SF3->F3_FORMUL))
				If IIf(Empty(F3_DTCANC),.T.,!lReutiliza)			
			    	lRet := .F.
			   	EndIf   
          	EndIf
			DbSkip()
		EndDo
	EndIf
Endif

Return (lRet)        

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MontCabBrow   ºAutor  ³Julio Cesar     º Data ³  29/11/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria array com os campos que devem ser exibidos no mBrowse  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOCXNF                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function MontCabBrow(aCfg)

Local aCpos    := {}
Local aAreaSX3 := {}
Local aAreaAtu := GetArea()

dbSelectArea("SX3") 
aAreaSX3 := GetArea()
dbSetOrder(1)
dbSeek(aCfg[SAliasHead])
While !Eof() .And. (X3_ARQUIVO == aCfg[SAliasHead])
	If X3USO(X3_USADO) .And. (X3_BROWSE == "S")
		If (aCfg[ScCliFor] == "SA2") .And. (aCfg[SAliasHead] == "SF2") .And.;
		   (Trim(X3_CAMPO) == "F2_CLIENTE")
			AADD(aCpos,{ STR0187, SX3->X3_CAMPO } )
		ElseIf (aCfg[ScCliFor] == "SA1") .And. (aCfg[SAliasHead] == "SF1") .And.;
		   (Trim(X3_CAMPO) == "F1_FORNECE")
			AADD(aCpos,{ STR0188, SX3->X3_CAMPO } )
		Else
			AADD(aCpos,{ AllTrim(X3Titulo()), SX3->X3_CAMPO } )
		EndIf
	EndIf
	dbSkip()
End
RestArea(aAreaSX3)
RestArea(aAreaAtu)

Return(aCpos)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LocxAnula     ºAutor  ³Fernando Machimaº Data ³  04/12/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Permite anulacao das notas fiscais                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOCXNF                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LocxAnula(aCfgNF,__nOpcx,bFilBrw)

lAnulaSF3  := .T.
LocxDlgNF(aCfgNF,__nOpcx,bFilBrw)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºProgram   ³ LocxShowNFImp ºAuthor ³ José Lucas		 º Date ³   04/03/01  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescrição ³ Mostra todas as facturas envolvidas no processo de importação  º±±
±±º          ³ e solicita ao Usuário a execução da geração dos Remitos.       º±±
±±º          ³ antiga A101ShowNfImp()                                         º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LocxShowNFImp()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 			      												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LocxShowNFImp()
LOCAL aArea := GetArea()
LOCAL lRet  := .T.
LOCAL aCab  := {}
LOCAL aPicture := {}
LOCAL aCampos  := {"FATURA","F1_DOC","F1_SERIE"}
LOCAL oLbx
LOCAL cProcesso := SF1->F1_HAWB
LOCAL cNFImp    := SF1->F1_DOC
LOCAL cSerieImp := SF1->F1_SERIE
LOCAL nOpc		:= 0

If cPaisLoc == "CHI"
	
	aFaturas := {}
	
	DbSelectArea("SX3")
	DbSetOrder(2)
	For nI := 1 To Len(aCampos)
		If nI == 1
			AADD(aCab,"Tipo")
			AADD(aPicture,"@!")
		Else
			DbSeek(aCampos[nI])
			AADD(aCab,X3Titulo())
			AADD(aPicture,SX3->X3_PICTURE)
		EndIf
	Next nI
	DbSetOrder(1)
	
	DbSelectArea("SF1")
	DbSetOrder(5)
	If DbSeek(xFilial("SF1")+cProcesso)
		While !Eof() .and. SF1->F1_HAWB == cProcesso
			SD1->(DbSetOrder(1))
			SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
			If ! Empty(SD1->D1_TES)
				AADD(aFaturas,{TypeNFImp(SF1->F1_TIPO_NF),SF1->F1_DOC,SF1->F1_SERIE,SF1->F1_FORNECE,SF1->F1_LOJA})
			ElseIf SF1->F1_DOC == cNFImp .and. SF1->F1_SERIE == cSerieImp
				AADD(aFaturas,{TypeNFImp(SF1->F1_TIPO_NF),SF1->F1_DOC,SF1->F1_SERIE,SF1->F1_FORNECE,SF1->F1_LOJA})
			EndIf
			DbSkip()
		End
	EndIf
	
	If Len(aFaturas) > 0
		
		DEFINE MSDIALOG oDlgShow TITLE cLabelDoc;
		FROM 10,30 To 25,92 OF GetWndDefault()
		
		@ 8.9, 005 SAY OemToAnsi(STR0102) OF oDlgShow PIXEL
		@ 8.5, 035 GET cProcesso  OF oDlgShow PIXEL WHEN .F.
		
		oLbx := RDListBox(1.9, .5, 235 , 55.5, aFaturas, aCab,,aPicture,,{||DetDblclk("F")} )
		
		@ 91, 085 SAY OemToAnsi(STR0103) OF oDlgShow PIXEL
		
		DEFINE SBUTTON oButton FROM 89.4 ,179 TYPE 1 ACTION (nOpc:=1,oDlgShow:End()) ENABLE OF oDlgShow
		DEFINE SBUTTON oButton FROM 89.4 ,212 TYPE 2 ACTION (nOpc:=2,oDlgShow:End()) ENABLE OF oDlgShow
		
		ACTIVATE MSDIALOG oDlgShow
	EndIf
EndIf
RestArea(aArea)
Return( If(nOpc==1,aFaturas,{}) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºProgram   ³LocxAtuFis    ºAuthor ³Alexandre Silva       Date ³   24/01/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescrição ³ Faz a atuazalizacao do folder fiscal, quando for alterada a    º±±
±±º          ³ serie ou numero da nota fiscal.                                º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LocxAtuFis(lAtuNumDoc,cNumDoc)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³lAtuNumDoc Indica se foi alterado o numero da nota, ou a serie  ³±±
±±³          ³cNumDoc Numero da Fatura						            			   ³±±
±±³          ³ 			      								            			   ³±±
±±³          ³ 			      								            			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LocxAtuFis(lAtuNumDoc,cNumDoc)

Local nPosDoc := 0
Local cDesDoc := ""
Local xLivro 
Local nB	  := 0
Local nA	  := 0

If lAtuNumDoc
	xLivro := MaFisRet(,'NF_LIVRO')
	If Valtype(xLivro) == "A" .And. Len(xLivro) >  0
		nPosDoc	:= aScan(xLivro[1],{|x|x=="F3_NFISCAL"})
		If nPosDoc != 0
			For nA := 2 To Len(xLivro)
				xLivro[nA][nPosDoc] := cNumDoc
			Next nA
			MaFisAlt("NF_LIVRO",xLivro)
		EndIf
	EndIf                               
EndIf	
If ( Type("lLocxAuto") == "U" .Or. !lLocxAuto )
	If Len(oLstSF3:AARRAY)>0
		cDesDoc  := Rtrim(RetTitle("F3_NFISCAL"))		
		nPosDoc	:= aScan(oLstSF3:AHEADERS,{|x|RTrim(x)==cDesDoc})
		For nB := 1 to Len(oLstSF3:AARRAY)
	      oLstSF3:AARRAY[nB,nPosDoc]:= cNumDoc
		Next nB
		oLstSF3:Refresh()
	EndIf
Endif

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³A100ValImp³ Autor ³ Marcello              ³ Data ³ 09/09/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Validar a digita‡„o do valor do imposto.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function LocXValImp(cImpDigit,nImpCalc)
Local lRet	:=	.T.
Local nRnd	:=	MsDecimais(MaFisRet(,"NF_MOEDA"))
Local lModif :=	GetMv("MV_EDITIMP")
Local nDifer := 0, nDiferA := 0, nImpDigit

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Qdo for uma Factura de importacion nao permitir alterar ³
//³ os impostos,  pois  este foram  ingressados pelo modulo ³
//³ de importacao SIGAEIC/Average. 									³
//ÀÄLucasÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lIntegracao .and. lFacImport
	lRet:=.F.
Else
	nImpDigit	:= &cImpDigit
	nDiferA		:= nImpDigit - nImpCalc
	nDifer		:= nDiferA
	If !lModif .And. Abs(nDiferA) > ((1/(10**(nRnd-1)))/2)
		Help(" ",1,"NoAcreditar")
		lRet  := .F.
	Endif
Endif
Return( lRet )

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³BloqFatImp³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 03.02.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Bloqueia Quantidades em estoque das Faturas de Importacao   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³BloqFatImp()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SigaCusa                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BloqFatImp(lVerRes)			
Local cSeek := ""
Local nOrd  := 3
Local aArea := GetArea()
Local aAreaSB2, aAreaSB8, aAreaSDA
Local aSB2	:=	{}
Local aSB8	:=	{}
Local aSDA		:=	{}
Local lRet  := .F.
Local lPedido := .F.
DEFAULT lVerRes	:=	.F.

DbSelectArea("SB2")
aAreaSB2 := GetArea()
DbSelectArea("SB8")
aAreaSB8 := GetArea()
DbSelectArea("SDA")
aAreaSDA := GetArea()	

If SF1->F1_TIPO_NF == "5"
	lRet := .T.
EndIf

If lRet	.And.lVerRes
	DbSelectArea("SWN")
	DbSetOrder(3)
	If DbSeek(xFilial("SWN")+SF1->F1_HAWB)
		While !EOF() .and. ;
			WN_FILIAL==xFilial("SWN") .and. WN_HAWB == SF1->F1_HAWB .And.lRet

			If WN_TIPO_NF == "5" 
		
				SD1->(DbSetOrder(1))
				SD1->(DbSeek(xFilial("SD1")+SWN->WN_DOC+SWN->WN_SERIE+SWN->WN_FORNECE+SWN->WN_LOJA+SWN->WN_PRODUTO+SWN->WN_ITEM))
		
				DbSelectArea("SB2")
				DbSeek(xFilial("SB2")+SWN->WN_PRODUTO+SWN->WN_LOCAL)
            If (nPosRec	:=	Ascan(aSB2,{|x| x[1]==RECNO()})) == 0
					AAdd(aSB2,{Recno(),SWN->WN_QUANT})									
					nPosRec	:=	Len(aSB2)
				Else
				   aSB2[nPosRec][2]	+=	SWN->WN_QUANT
				Endif				

            If SaldoSB2(.T.) < aSB2[nPosRec][2]
            	lRet	:=	.F.
   			Endif   
	
				If Rastro(SWN->WN_PRODUTO).And.lRet
					If Rastro(SWN->WN_PRODUTO,"S") 
						nOrd  := 2
						cSeek := (xFilial("SB8")+SD1->D1_NUMLOTE+SD1->D1_LOTECTL+SD1->D1_COD+SD1->D1_LOCAL)
					Else
						nOrd  := 3
						cSeek := (xFilial("SB8")+SD1->D1_COD+SD1->D1_LOCAL+SD1->D1_LOTECTL)
					EndIf

					DbSelectArea("SB8")
					DbSetOrder(nOrd)
					If DbSeek(cSeek)
		            If (nPosRec	:=	Ascan(aSB8,{|x| x[1]==RECNO()})) == 0
							AAdd(aSB8,{Recno(),SWN->WN_QUANT})									
							nPosRec	:=	Len(aSB8)
						Else
						   aSB8[nPosRec][2]	+=	SWN->WN_QUANT
						Endif				
						If SaldoLote(SB8->B8_PRODUTO,SB8->B8_LOCAL,SB8->B8_LOTECTL,If(nOrd==2,SB8->B8_NUMLOTE,Nil),,,.T.)<aSB8[nPosRec][2]
      		      	lRet	:=	.F.
   					Endif   
					EndIf
				EndIf
			
				If Localiza(SWN->WN_PRODUTO) .And. lRet
					DbSelectArea("SDA")
					DbSetOrder(1)
					If dbSeek(xFilial("SDA")+SD1->D1_COD+SD1->D1_LOCAL+SD1->D1_NUMSEQ+SD1->D1_DOC)
		            If (nPosRec	:=	Ascan(aSDA,{|x| x[1]==RECNO()})) == 0
							AAdd(aSDA,{Recno(),SWN->WN_QUANT})									
							nPosRec	:=	Len(aSDA)
						Else
						   aSDA[nPosRec][2]	+=	SWN->WN_QUANT
						Endif				
						If  (SDA->DA_SALDO-SDA->DA_EMPENHO) < aSDA[nPosRec][2]
      		      	lRet	:=	.F.
   					Endif   
					EndIf
				EndIf
			EndIf
			DbSelectArea("SWN")
			DbSkip()
		End
	EndIf
EndIf				
If lRet	
	DbSelectArea("SWN")
	DbSetOrder(3)
	If DbSeek(xFilial("SWN")+SF1->F1_HAWB)
		While !EOF() .and. ;
			WN_FILIAL==xFilial("SWN") .and. WN_HAWB == SF1->F1_HAWB

			If WN_TIPO_NF == "5" .And. (lVerRES .Or. WN_DOC+WN_SERIE == SF1->F1_DOC+SF1->F1_SERIE)
		 
				 SD1->(DbSetOrder(1))
				 SD1->(DbSeek(xFilial("SD1")+SWN->WN_DOC+SWN->WN_SERIE+SWN->WN_FORNECE+SWN->WN_LOJA+SWN->WN_PRODUTO+SWN->WN_ITEM))

				 cTpOp := If(Empty(SD1->D1_OP),"F","P")

		        DbSelectArea("SB2")
				DbSeek(xFilial("SB2")+SWN->WN_PRODUTO+SWN->WN_LOCAL)
				RecLock("SB2",.F.)
				If lPedido
					Replace B2_RESERVA With B2_RESERVA+SWN->WN_QUANT 
					Replace B2_RESERV2 With B2_RESERV2+SWN->WN_QTSEGUM
				Else
					If cTpOp  == "P"	// OP PREVISTA
						Replace B2_QEMPPRE With B2_QEMPPRE+SWN->WN_QUANT
						Replace B2_QEPRE2  With B2_QEPRE2 +SWN->WN_QTSEGUM
					ElseIf cTpOp  == "F"	// OP FIRME
						Replace B2_QEMP  With B2_QEMP + SWN->WN_QUANT
						Replace B2_QEMP2 With B2_QEMP2+SWN->WN_QTSEGUM
					EndIf
				EndIf
				MsUnlock()
				
				If Rastro(SWN->WN_PRODUTO)
					If Rastro(SWN->WN_PRODUTO,"S") 
						nOrd  := 2
						cSeek := (xFilial("SB8")+SD1->D1_NUMLOTE+SD1->D1_LOTECTL+SD1->D1_COD+SD1->D1_LOCAL)
					Else
						nOrd  := 3
						cSeek := (xFilial("SB8")+SD1->D1_COD+SD1->D1_LOCAL+SD1->D1_LOTECTL)
					EndIf

					DbSelectArea("SB8")
					DbSetOrder(nOrd)
					If DbSeek(cSeek)
						RecLock("SB8",.F.)
						Replace SB8->B8_EMPENHO With (SB8->B8_EMPENHO + SWN->WN_QUANT)
						MsUnlock()
					EndIf
				EndIf
			
				If Localiza(SWN->WN_PRODUTO) 
					DbSelectArea("SDA")
					DbSetOrder(1)
					If dbSeek(xFilial("SDA")+SD1->D1_COD+SD1->D1_LOCAL+SD1->D1_NUMSEQ+SD1->D1_DOC)
						RecLock("SDA",.F.)
						Replace SDA->DA_EMPENHO With (SDA->DA_EMPENHO + SWN->WN_QUANT)
						MsUnlock()
					EndIf
				EndIf
			EndIf
			DbSelectArea("SWN")
			DbSkip()
		End
	EndIf
EndIf				
RestArea(aAreaSB2)
RestArea(aAreaSB8)
RestArea(aAreaSDA)
RestArea(aArea)
Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LibFatImp ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 03.02.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Libera Faturas de Importacao                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³LibFatImp()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³LocxNF                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LibFatImp(lNaoForca)

Local aArea := GetArea()
Local cSeek := ""
Local nOrd  := 3
Local lEncerra := .F.
Local aSWN, aSW6, aSD3, aSB8, aSDA, aSDB, aSB2
Local lRet  := .F.
Local lPedido := .F. 
Local cTpOp := " "

DEFAULT lNaoForca	:=	.F. 

dbSelectArea("SWN")
aSWN := GetArea()
dbSelectArea("SB2")
aSB2 := GetArea()
dbSelectArea("SW6")
aSW6 := GetArea()
dbSelectArea("SD3")
aSD3 := GetArea()
dbSelectArea("SB8")
aSB8 := GetArea()
dbSelectArea("SDA")
aSDA := GetArea()
dbSelectArea("SDB")
aSDB := GetArea()

//If SF1->F1_TIPO_NF $ "9AB5"
If lNaoForca
	If SF1->F1_TIPO_NF $ "5"
		lRet := .T.
	EndIf
Else                         
	If SF1->F1_TIPO_NF $ "9AB5"
		lRet := .T.
	Endif
Endif		
If lRet	
	DbSelectArea("SWN")
	DbSetOrder(3)
	If DbSeek(xFilial("SWN")+SF1->F1_HAWB)

		While !Eof() .and. ;
			WN_FILIAL==xFilial("SWN") .and. WN_HAWB == SF1->F1_HAWB
		
 			If WN_TIPO_NF $ "5"	.And.(!lNaoForca .Or. WN_DOC+WN_SERIE == SF1->F1_DOC+SF1->F1_SERIE) //Factura CIF/Fob
				DbSelectArea("SB2")
				DbSetOrder(1)
				If DbSeek(xFilial("SB2")+SWN->WN_PRODUTO+SWN->WN_LOCAL)

					SD1->(DbSetOrder(1))
					SD1->(DbSeek(xFilial("SD1")+SWN->WN_DOC+SWN->WN_SERIE+SWN->WN_FORNECE+SWN->WN_LOJA+SWN->WN_PRODUTO+SWN->WN_ITEM))
			        cTpOp := If(Empty(SD1->D1_OP),"F","P")

					If ! Empty(SWN->WN_QUANT)
						DbSelectArea("SB2")
						DbSeek(xFilial("SB2")+SWN->WN_PRODUTO+SWN->WN_LOCAL)
						RecLock("SB2",.F.)
						If lPedido
							Replace B2_RESERVA With B2_RESERVA - SWN->WN_QUANT 
							Replace B2_RESERV2 With B2_RESERV2 - SWN->WN_QTSEGUM
						Else
							If cTpOp == "P"	// OP PREVISTA
								Replace B2_QEMPPRE With B2_QEMPPRE - SWN->WN_QUANT
								Replace B2_QEPRE2  With B2_QEPRE2 - SWN->WN_QTSEGUM
							ElseIf cTpOp == "F"	// OP FIRME
								Replace B2_QEMP  With B2_QEMP - SWN->WN_QUANT
								Replace B2_QEMP2 With B2_QEMP2 - SWN->WN_QTSEGUM
							EndIf
						EndIf
						MsUnlock()					
					EndIf				        		        		
					If Rastro(SWN->WN_PRODUTO)
						If Rastro(SWN->WN_PRODUTO,"S") 
							nOrd  := 2
							cSeek := (xFilial("SB8")+SD1->D1_NUMLOTE+SD1->D1_LOTECTL+SD1->D1_COD+SD1->D1_LOCAL)
						Else
							nOrd  := 3
							cSeek := (xFilial("SB8")+SD1->D1_COD+SD1->D1_LOCAL+SD1->D1_LOTECTL)
						Endif

						DbSelectArea("SB8")
						DbSetOrder(nOrd)
						If DbSeek(cSeek)
							RecLock("SB8",.F.)
							Replace SB8->B8_EMPENHO With 0
							Replace SB8->B8_EMPENH2 With 0
							MsUnlock()
						EndIf
					Endif
				
					If Localiza(SWN->WN_PRODUTO) 
						DbSelectArea("SDA")
						DbSetOrder(1)
						If DbSeek(xFilial("SDA")+SD1->D1_COD+SD1->D1_LOCAL+SD1->D1_NUMSEQ+SD1->D1_DOC)
							RecLock("SDA",.F.)
							Replace SDA->DA_EMPENHO With 0
							Replace SDA->DA_EMP2    With 0						
							MsUnlock()
	    				EndIf

						DbSelectArea("SDB")
						DbSetOrder(1)
						If DbSeek(xFilial("SDB")+SD1->D1_COD+SD1->D1_LOCAL+SD1->D1_NUMSEQ+SD1->D1_DOC)
							RecLock("SDB",.F.)
							Replace SDB->DB_EMPENHO With 0
							Replace SDB->DB_EMP2    With 0						
							MsUnlock()
						EndIf
					EndIf
					lEncerra := .T.
				EndIf	
			EndIf	
			DbSelectArea("SWN")					
			DbSkip()
		End
	EndIf  
EndIf

RestArea(aSWN)
RestArea(aSW6)
RestArea(aSB2)
RestArea(aSD3)
RestArea(aSB8)
RestArea(aSDA)
RestArea(aSDB)
RestArea(aArea)
Return(lEncerra)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LocXTipSer  ³ Autor ³Paulo Augusto         ³ Data ³23.04.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Seleciona Serie do doc. conf. tipo do cliente/Fornecedor(ARG)³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
cAlias -  Alias para pesquisar no Arquivo de Clientes ou de Fornecedores
*/

Function LocXTipSer(cAlias,cTipoDoc)

Local cCodSerie  := "   "
Local cTipo      := ""
If Subs(cTipoDoc,1,1) <> "R"
	If cAlias =="SA1"
   	cTipo  := SA1->A1_TIPO 
	Else
	   cTipo  := SA2->A2_TIPO
	EndIf
	      
	If cTipo $ "N|I|X"
	   cCodSerie    := "A  "
	ElseIf cTipo $ "F|M|S"
	   cCodSerie    := "B  "
	ElseIf cTipo == "E"    		
	   cCodSerie    := "E  "
	Endif  		
Else
	cCodSerie    := "R  "
EndIf
Return (cCodSerie)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LocxGrvCusImp ³ Autor ³ Lucas            ³ Data ³20/12/96  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava o Custo dos itens de importacao e as suas DE6/RE6    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatA100 (Integracao com Modulo de Importacao)              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LocxGrvCusImp(cDoc,cSerie,cNBM,aCustoEnt)
Local aAreaAnt	:= GetArea()
Local aCusto	:= {}
Local aCustoRem := {}
Local aImpostos	:= {}
Local lSWNLote  := If(SWN->(FieldPos("WN_LOTECTL"))!=0,.T.,.F.)
Local lAtuSegUM := If(SWN->(FieldPos("WN_SEGUM"))!=0,.T.,.F.)
Local nPosSWN	:= 0
Local nQuant	:= 0
Local aTes      := {}
Local nPosTes   := 0
Local cTesDespacho := ""
Local nValorCus := 0.00
Local cFornece  := SF1->F1_FORNECE
Local cLoja     := SF1->F1_LOJA
Local nItem     := 1
Local nLenDoc   := TamSX3("F1_DOC")[1]
Local cNumRemito := ""
Local cSerRemito := ""
Local lMovtaSD3  := GetNewPar("MV_CUSTIMP","1") == "1"
Local aRecnoSD3	:=	{}
Local nPosAColsTes := AScan(aHeader,{|x| Upper(Alltrim(x[2]))$"D1_TES"})
/*
Local cLote		  :=	""
Local nHdlPrv	  :=	""
Local cArquivo   :=	""

lGeraLanc	:=	aCfgNf[SaPergs][SlGerCtbil]
If lGeraLanc
	DBSelectArea("SX5")
	MSSeek(xFilial()+"09EIC", .F.)
	cLoteCom := IIf(Found(),Trim(X5DESCRI()),"EIC " )
	nHdlPrv  := HeadProva(cLote,FunName(),Subs(cUsuario,7,6),@cArquivo)
	If nHdlPrv <= 0
		Help(" ",1,"A100NOPRV")
		lRet := .F.
	EndIf
Endif
*/
nMoedaCor := If(nMoedaCor==NIL,1,nMoedaCor)
If lMovtaSD3 .and. SF1->F1_TIPO_NF == "5"
	Return
EndIf
						
If lMovtaSD3	 //Ingresos e Custeos por Movimentos o Remitos

	DbSelectArea("SWN")
	DbSetOrder(1)
	DbSeek(xFilial("SWN")+cDoc+cSerie)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o Custo e as DE6 / RE6 para os Itens da NBM.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !Eof().and.WN_FILIAL==xFilial("SWN").and.WN_DOC==cDoc.and.WN_SERIE==cSerie

		If SWN->(FieldPos("WN_DESPSUB")) > 0
			nValorCus := Round(SWN->WN_VALOR-SWN->WN_DESPSUB,2)
		Else
			nValorCus := SWN->WN_VALOR	
		EndIf
	
		If nValorCus >= 0.00	

	    	SB1->(DbSetOrder(1))
    		SB1->(DbSeek(xFilial("SB1")+SWN->WN_PRODUTO))
    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posicionar os arquivos TES e PRODUTOS                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aTES := {}
			cTesDespacho := Space(3)
	
			If SWN->WN_TIPO_NF $ "5678"
				SYD->(DbSeek(xFilial("SYD")+SWN->WN_TEC+SWN->WN_EX_NCM+SWN->WN_EX_NBM))
				AADD(aTes,SYD->YD_TES)
			Else
				DbSelectArea("SWW")
				DbSetOrder(1)
				If DbSeek(xFilial("SWW")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
				While ! Eof().AND. WW_FILIAL==xFilial("SWW") .AND.;
       				WW_NF_COMP == SF1->F1_DOC     .AND.;
		    		WW_SE_NFC  == SF1->F1_SERIE   .AND.;
					WW_FORNECE == SF1->F1_FORNECE .AND.;
					WW_LOJA    == SF1->F1_LOJA
					
					DbSelectArea("SWD")
					DbSetOrder(3)
		    		If DbSeek(xFilial("SWD")+Left(SWW->WW_DESPESA,3)+SWW->WW_NF_COMP+SWW->WW_HAWB) 
		    			While !Eof() .and.;
		    				WD_DESPESA == Left(SWW->WW_DESPESA,3) .and.;
		    				WD_DOCTO == SWW->WW_NF_COMP .and.;
		    				WD_HAWB == SWW->WW_HAWB
                        	nPosTes := Ascan(aTes,SWD->WD_TES)
                        	If nPosTes == 0
              					AADD(aTes,If(Empty(SWD->WD_TES),aCols[n][nPosAColsTes],SWD->WD_TES))
		    				EndIf	 			
				   			DbSkip()
		   				End
		   			EndIf 
		   			DbSelectArea("SWW")			   			
			   		DbSkip()
				Enddo
				EndIf
				DbSelectArea("SWN")
            EndIf
            
			For nE := 1 To Len(aTes)
		
				SF4->(DbSeek(xFilial("SF4")+aTes[nE]))	
   	
		   		If !SF4->(EOF()) .AND. SF4->F4_ESTOQUE == "S"

					aCusto := {}
					If SWN->(FieldPos("WN_DESPSUB")) > 0
						AADD(aCusto,{WN_VALOR-WN_DESPSUB,{},0,"N","N","","",WN_PRODUTO,SB1->B1_LOCPAD,WN_QUANT})
					Else
						AADD(aCusto,{WN_VALOR,{},0,"N","N","","",WN_PRODUTO,SB1->B1_LOCPAD,WN_QUANT})
					EndIf			
   			
					aImpostos := DefImposto(aTes[nE]) 
					For nY:=1 to Len(aImpostos)
						nPosSWN := SWN->(FieldPos("WN_"+Substr(aImpostos[nY][2],1,7)))
						If nPosSWN > 0
							If ( aImpostos[nY][5] $ "S1" )
								aCusto[1][1] += SWN->(FieldGet(nPosSWN))
							EndIf
						EndIf
					Next nY     
	
					If SWN->WN_TIPO_NF $ "9"
						SYD->(MsSeek(xFilial("SYD")+SWN->WN_TEC+SWN->WN_EX_NCM+SWN->WN_EX_NBM))
						cTesDespacho := SYD->YD_TES
						// Compara se Tes do Despacho é diferente do Tes de gastos
						If cTesDespacho != aTes[nE]
							aImpostos := DefImposto(cTesDespacho) 
							For nY:=1 to Len(aImpostos)
								nPosSWN := SWN->(FieldPos("WN_"+Substr(aImpostos[nY][2],1,7)))
								If nPosSWN > 0
									If ( aImpostos[nY][5] $ "S1" )
										aCusto[1][1] += SWN->(FieldGet(nPosSWN))
									EndIf	
								EndIf
							Next nY
						EndIf	
		       		EndIf
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Calcula o Custo de Entrada de Cada Item NBM                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aCustoEnt := {}
					aCustoEnt := RetCusEnt(,aCusto)

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Gera lancamento no SD3 para cada item do SWN.                   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Empty(WN_NUMSEQ)
						RecLock("SWN",.F.)
						Replace WN_NUMSEQ	With ProxNum()
						MsUnLock()
					EndIf	

					If FieldPos("WN_LOCAL")>0
						MSGravaD3(WN_PRODUTO,;
							SubStr(WN_PO_NUM,1,6),;
							WN_ITEM,;
							WN_QUANT,;
							aCustoEnt[1],;
							,;
							If(lSWNLote,SWN->WN_LOTECTL,""),;
							If(lSWNLote,SWN->WN_DTVALID,;
							CtoD("  /  /  ")),;
							If(lAtuSegUM,SWN->WN_QTSEGUM,0),;
							If(lAtuSegUM,SWN->WN_SEGUM,"  "),;
							If(Empty(SWN->WN_LOCAL),SB1->B1_LOCPAD,SWN->WN_LOCAL))
					Else
						MSGravaD3(WN_PRODUTO,;
							SubStr(WN_PO_NUM,1,6),;
							WN_ITEM,;
							WN_QUANT,;
							aCustoEnt[1],;
							,;
							If(lSWNLote,SWN->WN_LOTECTL,""),;
							If(lSWNLote,SWN->WN_DTVALID,;
							CtoD("  /  /  ")),;
							If(lAtuSegUM,SWN->WN_QTSEGUM,0),;
							If(lAtuSegUM,SWN->WN_SEGUM,))		
					EndIf
					AAdd(aRecnoSD3,{SD3->(Recno()),SWN->(RECNO())} )
					If Empty(WN_NUMSEQ)
						RecLock("SWN",.F.)
						Replace WN_NUMSEQ	With ProxNum()
						MsUnLock()
					EndIf
					cPet	:=	LocxPEt(42)
					If !Empty(cPet)
						ExecTemplate(cPet,.F.,.F.)
					EndIf
					cPe	:=	LocxPE(42)
					If !Empty(cPe)
						ExecBlock(cPe,.F.,.F.)
					EndIf
/*					If lGeraLanc .And. VerPadrao("965")
						nTotal+=DetProva(nHdlPrv,"965",FunName(),cLoteCom,@nLinha)
					EndIf
*/
					Exit
				EndIf
			Next nE		
		EndIf	
		DbSelectArea("SWN")
		DbSkip()
	End
/*	If lGeraLanc .And. VerPadrao("960")
		nTotal+=DetProva(nHdlPrv,"960",FunName(),cLoteCom,@nLinha)
	EndIf
*/	
Else

	DbSelectArea("SWN")
	DbSetOrder(1)
	DbSeek(xFilial("SWN")+cDoc+cSerie)

	cSerRemito := If(MsPaisSerie(),"R","")
	cNumRemito := AllTrim(SF1->F1_HAWB)+Space(TamSX3("F1_DOC")[1]-Len(AllTrim(SF1->F1_HAWB)))
	
	nItem := 1	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava Remitos para registrar Ingresos e Custos para NF de Importacao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !Eof().and.WN_FILIAL==xFilial("SWN").and.WN_DOC==cDoc.and.WN_SERIE==cSerie

		If SWN->(FieldPos("WN_DESPSUB")) > 0
			nValorCus := Round(SWN->WN_VALOR-SWN->WN_DESPSUB,2)
		Else
			nValorCus := SWN->WN_VALOR	
		EndIf
	
		If nValorCus > 0.00	

	    	SB1->(DbSetOrder(1))
    		SB1->(DbSeek(xFilial("SB1")+SWN->WN_PRODUTO))
    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posicionar os arquivos TES e PRODUTOS                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aTES := {}
			cTesDespacho := Space(3)
	
			If SWN->WN_TIPO_NF $ "5678"
				SYD->(MsSeek(xFilial("SYD")+SWN->WN_TEC+SWN->WN_EX_NCM+SWN->WN_EX_NBM))
				AADD(aTes,SYD->YD_TES)
			Else	
				SWW->(MsSeek(xFilial("SWW")+cDoc+cSerie+cFornece+cLoja))
				While ! SWW->(EOF()).AND.SWW->WW_FILIAL==xFilial("SWW") .AND.;
       				SWW->WW_NF_COMP == cDoc .AND.;
		    		SWW->WW_SE_NFC  == cSerie .AND.;
					SWW->WW_FORNECE == cFornece .AND.;
					SWW->WW_LOJA    == cLoja
					SWD->(DbSetOrder(3))
		    		If SWD->(DbSeek(xFilial("SWD")+Left(SWW->WW_DESPESA,3)+SWW->WW_NF_COMP+SWW->WW_HAWB)) 
		    			DbSelectArea("SWD")
		    			While !Eof() .and.;
		    				WD_DESPESA == Left(SWW->WW_DESPESA,3) .and.;
		    				WD_DOCTO == SWW->WW_NF_COMP .and.;
		    				WD_HAWB == SWW->WW_HAWB
                        	nPosTes := Ascan(aTes,SWD->WD_TES)
                        	If nPosTes == 0
              					AADD(aTes,If(Empty(SWD->WD_TES),aCols[n][nPosAColsTes],SWD->WD_TES))
		    				EndIf	 			
				   			DbSkip()
		   				End
		   			EndIf 
		   			DbSelectArea("SWW")			   			
			   		SWW->(DbSkip())
				Enddo
			EndIf	

			DbSelectArea("SWN")
        
			For nE := 1 To Len(aTes)
		
				SF4->(DbSeek(xFilial("SF4")+aTes[nE]))	
   	
		   		If !SF4->(EOF()) .AND. SF4->F4_ESTOQUE == "S"

					aCusto := {}
					If SWN->(FieldPos("WN_DESPSUB")) > 0
						AADD(aCusto,{WN_VALOR-WN_DESPSUB,{},0,"N","N","","",WN_PRODUTO,SB1->B1_LOCPAD,WN_QUANT})
					Else
						AADD(aCusto,{WN_VALOR,{},0,"N","N","","",WN_PRODUTO,SB1->B1_LOCPAD,WN_QUANT})
					EndIf			
   			
					aImpostos := DefImposto(aTes[nE]) 
					For nY:=1 to Len(aImpostos)
						nPosSWN := SWN->(FieldPos("WN_"+Substr(aImpostos[nY][2],1,7)))
						If nPosSWN > 0
							If ( aImpostos[nY][5] $ "S1" )
								aCusto[1][1] += SWN->(FieldGet(nPosSWN))
							EndIf
						EndIf
					Next nY     
	
					If SWN->WN_TIPO_NF $ "9"
						SYD->(MsSeek(xFilial("SYD")+SWN->WN_TEC+SWN->WN_EX_NCM+SWN->WN_EX_NBM))
						cTesDespacho := SYD->YD_TES
						If cTesDespacho != aTes[nE]
							aImpostos := DefImposto(cTesDespacho) 
							For nY:=1 to Len(aImpostos)
								nPosSWN := SWN->(FieldPos("WN_"+Substr(aImpostos[nY][2],1,7)))
								If nPosSWN > 0
									If ( aImpostos[nY][5] $ "S1" )
										aCusto[1][1] += SWN->(FieldGet(nPosSWN))
									EndIf	
								EndIf
							Next nY
	        			EndIf
	                EndIf
	                nItem++
                    
					DbSelectArea("SF1")
					DbSetOrder(1)
					DbSeek(xFilial("SF1")+cNumRemito+cSerRemito)
					If !Found()
						RecLock("SF1",.T.)
						Replace F1_FILIAL	With xFilial("SF1")
						Replace F1_DOC		With cNumRemito
						Replace F1_SERIE	With cSerRemito
						Replace F1_FORNECE	With SWN->WN_FORNECE
						Replace F1_LOJA		With SWN->WN_LOJA
						Replace F1_TIPODOC	With "64"
						Replace F1_MOEDA	With nMoedaCor
						Replace F1_TXMOEDA	With RecMoeda(dDataBase,nMoedaCor)
						Replace F1_ESPECIE	With "RCN"
						Replace F1_TIPO		With "N"
						Replace F1_EMISSAO	With dDataBase
						Replace F1_DTDIGIT	With dDataBase
						Replace F1_HAWB     With SWN->WN_HAWB
						Replace F1_TIPO_NF	With SWN->WN_TIPO_NF
						MsUnLock()
					EndIf
						
					DbSelectArea("SD1")
					DbSetOrder(2)
					DbSeek(xFilial("SD1")+SWN->WN_PRODUTO+cNumRemito+cSerRemito)
					If ! Found()
						RecLock("SD1",.T.)
						Replace D1_FILIAL	With xFilial("SD1")
						Replace D1_DOC		With cNumRemito
						Replace D1_SERIE	With cSerRemito
						Replace D1_FORNECE	With SWN->WN_FORNECE
						Replace D1_LOJA		With SWN->WN_LOJA
						Replace	D1_DTDIGIT	With dDataBase
						MsUnLock()
					EndIf
					RecLock("SD1",.F.)	
					Replace D1_TIPO		With "N"
					Replace D1_ESPECIE	With "RCN"
					Replace D1_ITEM		With StrZero(nItem,4)
					Replace D1_COD      With SWN->WN_PRODUTO
					Replace D1_UM		With SB1->B1_UM
					Replace D1_SEGUM	With SB1->B1_SEGUM 
					If cPaisLoc == "ARG"
						Replace D1_QUANT	With D1_QUANT + If(SWN->WN_TIPO_NF=="5",SWN->WN_QUANT,0.00)
						Replace D1_QTSEGUM	With D1_QTSEGUM + If(SWN->WN_TIPO_NF=="5",SWN->WN_QTSEGUM,0.00)
					ElseIf cPaisLoc == "CHI"
						Replace D1_QUANT	With D1_QUANT + If(SWN->WN_TIPO_NF=="9",SWN->WN_QUANT,0.00)
						Replace D1_QTSEGUM	With D1_QTSEGUM + If(SWN->WN_TIPO_NF=="9",SWN->WN_QTSEGUM,0.00)
					EndIf						
					Replace D1_TOTAL	With D1_TOTAL + aCusto[1][1]
					Replace D1_VUNIT	With D1_TOTAL/D1_QUANT
					Replace D1_TES		With aTes[nE]
					Replace D1_CF		With SF4->F4_CF
					Replace D1_LOCAL	With If(SWN->(FieldPos("WN_LOCAL"))>0,SWN->WN_LOCAL,SB1->B1_LOCPAD)
					Replace D1_LOTECTL	With SWN->WN_LOTECTL
					Replace	D1_NUMLOTE	With SWN->WN_NUMLOTE
					Replace D1_DTVALID	With SWN->WN_DTVALID
					Replace D1_QTDACLA	With D1_QUANT
					Replace D1_TEC		With SWN->WN_TEC+SWN->WN_EX_NCM+SWN->WN_EX_NBM
					Replace D1_CONHEC	With SWN->WN_HAWB
					Replace D1_TIPO_NF	With SWN->WN_TIPO_NF
					Replace D1_NUMSEQ	With ProxNum()
					Replace	D1_EMISSAO	With dDataBase
                    MsUnLock()
                       
                    SF1->(DbSetOrder(1))
                    SF1->(DbSeek(xFilial("SF1")+cDoc+cSerie))
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Calcula o Custo de Entrada de Cada Item NBM                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aCusto[1][1] := SD1->D1_TOTAL
					aCustoRem := {}
					aCustoRem := RetCusEnt(,aCusto)
					RecLock("SD1",.F.)
					Replace D1_CUSTO	With aCustoRem[1][1]
					Replace D1_CUSTO2	With aCustoRem[1][2]
					Replace D1_CUSTO3	With aCustoRem[1][3]
					Replace D1_CUSTO4	With aCustoRem[1][4]
					Replace D1_CUSTO5	With aCustoRem[1][5]
					MsUnLock()
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualizar Saldos Fisico e Financeiro                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					B2AtuComD1()
															
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Calcula o Custo de Entrada de Cada Item NBM                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					DbSelectArea("SF1")
					DbSetOrder(1)
					If DbSeek(xFilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE)
						RecLock("SF1",.F.)		
						Replace	F1_VALMERC	With F1_VALMERC + SD1->D1_TOTAL
						Replace F1_VALBRUT	With F1_VALBRUT + SD1->D1_TOTAL
						MsUnLock()
					EndIf					
					/*					
					If lGeraLanc .And. VerPadrao("965")
						nTotal+=DetProva(nHdlPrv,"965",FunName(),cLoteCom,@nLinha)
					EndIf
					*/
					Exit
				EndIf
			Next nE		
		EndIf	
		DbSelectArea("SWN")
		DbSkip()
	End	
/*	If lGeraLanc .And. VerPadrao("960")
		nTotal+=DetProva(nHdlPrv,"960",FunName(),cLoteCom,@nLinha)
	EndIf
*/	
EndIf
/*
If aCfgNf[SaPergs][SlGerCtbil] .And. nHdlPrv > 0 .And. nTotalLcto > 0
	RodaProva(nHdlPrv, nTotalLcto)
	lLanctOk := cA100Incl(cArquivo,nHdlPrv,3,cLoteCom,aCfgNf[SaPergs][SlVerCtbil],aCfgNf[SaPergs][SlAglutina])
Endif
*/
RestArea(aAreaAnt)
Return aRecnoSD3

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ LocxNCPEic ³ Autor ³ Lucas            	³ Data ³ 31.05.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Generar NCP...                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LocxNCPEic(xAutoCab,xAutoItens,nOpcAuto                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function LocxNCPEic(xAutoCab,xAutoItens,nOpc)
LOCAL aAutoCab := xAutoCab
LOCAL aAutoItens := xAutoItens
LOCAL nTxCusEic := 0.00
LOCAL aTes := {}
LOCAL lDupl := .F.

nPosDoc   := Ascan(aAutoCab,{|x| Alltrim(x[1]) == "F2_DOC"})
nPosSerie := Ascan(aAutoCab,{|x| Alltrim(x[1]) == "F2_SERIE"})
nPosForn  := Ascan(aAutoCab,{|x| Alltrim(x[1]) == "F2_CLIENTE"})
nPosLoja  := Ascan(aAutoCab,{|x| Alltrim(x[1]) == "F2_LOJA"})
nPosCond  := Ascan(aAutoCab,{|x| Alltrim(x[1]) == "F2_COND"})
nPosValor := Ascan(aAutoCab,{|x| Alltrim(x[1]) == "F2_VALBRUT"})
nPosHawb  := Ascan(aAutoCab,{|x| Alltrim(x[1]) == "F2_HAWB"})

If nPosDoc > 0
	cNFiscal := aAutoCab[nPosDoc][2]
EndIf
If nPosSerie > 0
	cSerie := aAutoCab[nPosSerie][2]
EndIf
If nPosForn > 0
	cFornece := aAutoCab[nPosForn][2]
EndIf
If nPosLoja > 0
	cLoja := aAutoCab[nPosLoja][2]
EndIf
If nPosCond > 0
	cCond := aAutoCab[nPosCond][2]
EndIf
If nPosValor > 0
   nValDup := aAutoCab[nPosValor][2]
EndIf
If nPosHawb > 0
   cHawb := aAutoCab[nPosHawb][2]
EndIf

If nOpc == 3 //Inclusao	
	
	DbSelectArea("SF2")
	DbSetOrder(1)
	DbSeek(xFilial("SF2")+cNFiscal+cSerie+cFornece+cLoja)
	If Found()
		MsgStop("Nota de Credito ya existe!!!","Atencion")
		Return(.F.)
	EndIf

	DbSelectArea("SF2")
	RecLock("SF2",.T.)
	For nI := 1 To Len(aAutoCab)
		SF2->(FieldPut(FieldPos(AllTrim(aAutoCab[nI][1])),aAutoCab[nI][2]))
	Next nI
	Replace F2_FILIAL		 With xFilial("SF2")
	Replace F2_TIPODOC  With "07"
	Replace F2_PREFIXO	With F2_SERIE
	Replace F2_HAWB		With cHawb
	MsUnLock()

	For nI := 1 To Len(aAutoItens)
		RecLock("SD2",.T.)
		For nJ := 1 To Len(aAutoItens[nI])
			SD2->(FieldPut(FieldPos(AllTrim(aAutoItens[nI][nJ][1])),aAutoItens[nI][nJ][2]))
		Next nJ
		Replace D2_FILIAL		 With xFilial("SD2")
		
		SB1->(DbSetOrder(1))
		SB1->(DbSeek(xFilial("SB1")+SD2->D2_COD))
	
		AADD(aTes,SD2->D2_TES)
			
		Replace D2_ITEM		With StrZero(nI,Len(D2_ITEM))
		Replace D2_TIPO		With SF2->F2_TIPO
		Replace D2_FORMUL	With SF2->F2_FORMUL
		Replace D2_ESPECIE	With SF2->F2_ESPECIE
		Replace D2_TIPODOC	With "07"
		Replace D2_NUMSEQ	With ProxNum()
		Replace D2_UM		With SB1->B1_UM
		Replace D2_EST		With SF2->F2_EST
		MsUnLock()
	Next nI	
    
	For nI := 1 To Len(aTes)
		SF4->(DbSetOrder(1))
		SF4->(DbSeek(xFilial("SF4")+aTes[nI]))
		lDupl := If(SF4->F4_DUPLIC=="S",.T.,.F.)
		If lDupl
			nI := Len(aTes)
		EndIf	
	Next nI	
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quando impostos variaveis acrescentar o Array de impostos Variaveis ³
	//³ para a chamada fun‡„o Condicao                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÄÙ
	If SuperGetMV("MV_EASYFIN") == "N" .and. lDupl
		aVenc := Condicao(nValDup,cCond,0.00,dDataBase,0.00)
		nDup  := Len(aVenc)

		DbSelectArea("SE1")
		For nI := 1 To nDup
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ VerIfica moeda para deducao do arredondamento     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nValor := aVenc[nI][2]
		
			If nDup == 1
				cParcela := " "
			EndIf
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona o Arquivo de Proveedores                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SA2")
			DbSetOrder(1)
			DbSeek(xFilial("SA2")+cFornece+cLoja)
	
			DbSelectArea("SE2")
			RecLock("SE2",.T.)
			Replace	E2_FILIAL  With xFilial("SE2")     
			Replace E2_PREFIXO With cSerie
			Replace E2_EMISSAO With dDataBase
			Replace E2_EMIS1   With dDataBase
			Replace	E2_FORNECE With SA2->A2_COD
			Replace	E2_LOJA    With SA2->A2_LOJA
			Replace	E2_NOMFOR  With SA2->A2_NREDUZ
			Replace	E2_TIPO    With "NCP"             
			Replace E2_MOEDA   With SF2->F2_MOEDA   
			Replace	E2_LA      With "S"
			Replace E2_NUM     With cNFiscal
			Replace	E2_PARCELA With cParcela                      
			Replace	E2_VENCORI With aVenc[nI][1]             
			Replace	E2_VENCTO  With aVenc[nI][1]             
			Replace	E2_VENCREA With DataValida(aVenc[nI][1])                   
			Replace	E2_VALOR   With nValor
			Replace	E2_SALDO   With nValor 
			Replace	E2_NATUREZ With SF2->F2_NATUREZ  
			Replace	E2_ORIGEM  With "MATA466N"
	
			A050DupPag("MATA466",(nI==1),0)
			Replace E2_VLCRUZ  With Round(xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,,SF2->F2_TXMOEDA),MsDecimais(SF2->F2_TXMOEDA))	
		Next nI
    EndIf
    
	lQtdZero  := .T.
	aCusto    := {}
	aCM       := {}
	cTesEIC   := ""
	nTxCusEIC := 0.00
	aImposto  := {}
	nPosSWN   := 0

	DbSelectArea("SWN")
	DbSetOrder(2)
	If DbSeek(xFilial("SWN")+SF2->F2_DOC+SF2->F2_SERIE)
	   While !Eof() .and.;
			WN_FILIAL == xFilial("SWN") .and.;
	   		WN_DOC == SF2->F2_DOC .and.;
	   		WN_SERIE == SF2->F2_SERIE

			SB1->(DbSetOrder(1))
			SB1->(DbSeek(xFilial("SB1")+SWN->WN_PRODUTO))	   			   	
   	
	   		If WN_TIPO_NF == "N"	
		   	
		   		RecLock("SWN",.F.)
		   		Replace WN_NUMSEQ	With ProxNum()
		   		MsUnLock()
		   	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gravar no SD3 a 'DE8' para o Produto                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock('SD3',.T.)
				Replace D3_FILIAL  With xFilial('SD3')
				Replace D3_COD	   With SWN->WN_PRODUTO
				Replace D3_GRUPO   With SB1->B1_GRUPO
				Replace D3_TIPO    With SB1->B1_TIPO
				Replace D3_LOCAL   With SWN->WN_LOCAL
				Replace D3_UM	   With SB1->B1_UM
				Replace D3_CONTA   With SB1->B1_CONTA
				Replace D3_DOC	   With SWN->WN_DOC
				Replace D3_QUANT   With 0.00
				Replace D3_CF	   With 'DE8' 	//-- Identifica Movimentacao com Origem no SIGAEIC
				Replace D3_TM	   With '999'
				Replace D3_USUARIO With SubStr(cUsuario,7,15)
				Replace D3_NUMSEQ  With SWN->WN_NUMSEQ
				Replace D3_EMISSAO With dDataBase
				Replace D3_CHAVE   With 'E9' 	//-- N„o Alterar !!!
				Replace D3_QTSEGUM With SWN->WN_QTSEGUM
				Replace D3_SEGUM   With SB1->B1_SEGUM
				Replace D3_IDENT   With ""		//cNumSeqD1  //-- Diferencia as Movimentacoes
				If SD3->(FieldPos("D3_DOCSWN")) > 0
					Replace D3_DOCSWN  With SWN->WN_PO_NUM
				EndIf
				If SD3->(FieldPos("D3_ITEMSWN")) > 0	
					Replace D3_ITEMSWN With SWN->WN_ITEM
				EndIf	
				MsUnLock()
						   		   		
        	    aCusto := {SWN->WN_VALOR,0,0,0,0}
                
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pegar taxa das despesas para custeos em outras moedas.     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				SWD->(DbSetOrder(3))
       			If SWD->(DbSeek(xFilial("SWD")+SWN->WN_CODESP+SWN->WN_DOC+SWN->WN_HAWB))
				   nTxCusEIC := SWD->WD_TX_MOE	
     			EndIf    

				aCM := AClone(aCusto)
				
				For nI := 1 To Len(aCusto)
					cMoeda := Str(nI,1)
					If nI > 1 .and. !Empty(GetMV("MV_MOEDA"+cMoeda))
					    If Empty(nTxCusEic)
					    	nTxCusEic := RecMoeda(dDataBase,nI)	
					    EndIf					
					    aCM[nI] := aCM[1]/nTxCusEic
					EndIf
				Next nI		 

				aCusto := GravaCusD3(aCM,,,,lQtdZero)
				
				B2AtuComD3(aCusto,NIL,NIL,NIL,NIL,.T.)
				
			EndIf
		   	DbSelectArea("SWN")
			DbSkip()
		End
	EndIf
EndIf
If nOpc == 5	//Apagar

	lQtdZero  := .T.
	aCusto    := {}
	aCM       := {}
	cTesEIC   := ""
	nTxCusEIC := 0.00
	aImposto  := {}
	nPosSWN   := 0

	DbSelectArea("SF2")
	DbSetOrder(1)
	DbSeek(xFilial("SF2")+cNFiscal+cSerie+cFornece+cLoja)
	If !Found()
		MsgStop("Nota de Credito no existe!!!","Atencion")
		Return(.F.)
	EndIf

 	DbSelectArea("SWN")
	DbSetOrder(2)
	If DbSeek(xFilial("SWN")+SF2->F2_DOC+SF2->F2_SERIE)
		While !Eof() .and.;
			WN_FILIAL == xFilial("SWN") .and.;
		   	WN_DOC == SF2->F2_DOC .and.;
		   	WN_SERIE == SF2->F2_SERIE
		   	
		   	SB1->(DbSetOrder(1))
 			SB1->(DbSeek(xFilial("SB1")+SWN->WN_PRODUTO))
		   	
		   	SD2->(DbSetOrder(1))
 			SD2->(DbSeek(xFilial("SD2")+SWN->WN_DOC+SWN->WN_SERIE+SWN->WN_FORNECE+SWN->WN_LOJA))
 					
 			If WN_TIPO_NF == "N"
 		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gravar no SD3 a 'DE8' para o Produto                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock('SD3',.T.)
				Replace D3_FILIAL  With xFilial('SD3')
				Replace D3_COD	   With SWN->WN_PRODUTO
				Replace D3_GRUPO   With SB1->B1_GRUPO
				Replace D3_TIPO    With SB1->B1_TIPO
				Replace D3_LOCAL   With SWN->WN_LOCAL
				Replace D3_UM	   With SB1->B1_UM
				Replace D3_CONTA   With SB1->B1_CONTA
				Replace D3_DOC	   With SWN->WN_DOC
				Replace D3_QUANT   With 0.00
				Replace D3_CF	   With 'RE8' 	//-- Identifica Movimentacao com Origem no SIGAEIC
				Replace D3_TM	   With '499'
				Replace D3_USUARIO With SubStr(cUsuario,7,15)
				Replace D3_NUMSEQ  With SWN->WN_NUMSEQ
				Replace D3_EMISSAO With SD2->D2_EMISSAO
				Replace D3_CHAVE   With 'E9' 	//-- N„o Alterar !!!
				Replace D3_SEGUM   With SB1->B1_SEGUM
				Replace D3_IDENT   With ""		//cNumSeqD1  //-- Diferencia as Movimentacoes
				Replace D3_EMISSAO With dDataBase
				MsUnlock()
		
			    aCusto := {SWN->WN_VALOR,0,0,0,0}
                
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pegar taxa das despesas para custeos em outras moedas.     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				SWD->(DbSetOrder(3))
       			If SWD->(DbSeek(xFilial("SWD")+SWN->WN_CODESP+SWN->WN_DOC+SWN->WN_HAWB))
				   nTxCusEIC := SWD->WD_TX_MOE	
     			EndIf    

				aCM := AClone(aCusto)
				
				For nI := 1 To Len(aCusto)
					cMoeda := Str(nI,1)
					If nI > 1 .and. !Empty(GetMV("MV_MOEDA"+cMoeda))
					    If Empty(nTxCusEic)
					    	nTxCusEic := RecMoeda(dDataBase,nI)	
					    EndIf					
					    aCM[nI] := aCM[1]/nTxCusEic
					EndIf
				Next nI		 

				aCusto := GravaCusD3(aCM,,,,lQtdZero)
				
				B2AtuComD3(aCusto,NIL,NIL,NIL,NIL,.T.)
		
			EndIf
			DbSelectArea("SWN")
			DbSkip()
		End
	EndIf

	DbSelectArea("SWN")
	DbSetOrder(1)
	If DbSeek(xFilial("SWN")+SF2->F2_DOC+SF2->F2_SERIE)
		While !Eof() .and.;
			WN_FILIAL == xFilial("SWN") .and.;
		   	WN_DOC == SF2->F2_DOC .and.;
		   	WN_SERIE == SF2->F2_SERIE
		   	
			If WN_TIPO_NF == "N"
				DbSelectArea("SD3")
				If DbSeek(xFilial("SD3")+SWN->WN_DOC+SWN->WN_PRODUTO)
				    //If D3_DOCSWN == SWN->WN_PO_NUM
						RecLock('SD3',.F.)
						Replace D3_ESTORNO	With "S"
						MsUnlock()
					//EndIf
				EndIf								
			EndIf
	   		DbSelectArea("SWN")
			DbSkip()
		End
	EndIf

	If SuperGetMV("MV_EASYFIN") == "N"	
		DbSelectArea("SE2")
		DbSetOrder(1)
		DbSeek(xFilial("SE2")+SF2->F2_SERIE+SF2->F2_DOC)
		While !Eof() .and. E2_PREFIXO == SF2->F2_SERIE .and.;
			E2_NUM == SF2->F2_DOC
		
			If E2_FORNECE == SF2->F2_CLIENTE .and. E2_LOJA == SF2->F2_LOJA
				RecLock("SE2",.F.)
				DbDelete()
				MsUnLock()
			EndIf
			DbSkip()
		End		
	EndIf
			
	DbSelectArea("SD2")
    DbSetOrder(1)
    DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)
    While ! Eof() .and.;
    	D2_DOC == SF2->F2_DOC .and.;
    	D2_SERIE == SF2->F2_SERIE .and.;
    	D2_FORNECE == SF2->F2_CLIENTE .and.;
    	D2_LOJA == SF2->F2_LOJA
    	RecLock("SD2",.F.)
    	DbDelete()
    	MsUnLock()
    End	
	
	DbSelectArea("SF2")
	RecLock("SF2",.F.)
	DbDelete()
	MsUnLock()
EndIf		
Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ SetSX7Total ³ Autor ³ Bruno/Lucas       	³ Data ³ 25.06.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Devolver array com todos gatilhos que afetam o conteudo dos³±±
±±³          ³ campos de Totais (D1_TOTAL ou D2_TOTAL)...                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := SetSX7Total()                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function SetSX7Total()
LOCAL aCpos := {}
LOCAL cPrefixoCpo := PrefixoCpo(aCfgNf[SAliasCols])

SX3->(DbSetOrder(2))
SX7->(DbSetOrder(1))
SX7->(DbSeek(cPrefixoCpo)) 
While !SX7->(Eof()) .and. Substr(SX7->X7_CAMPO,1,2) == cPrefixoCpo
	IF SX3->(MSSEEK(SX7->X7_CDOMIN)).AND. 'MAFISREF'$UPPER(SX3->X3_VALID)
        Aadd(aCpos,{Alltrim("M->"+SX7->X7_CAMPO),Alltrim(SX7->X7_CDOMIN)})
	Endif
    SX7->(DbSkip())
End
Return  aCpos 


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LocxValNum() ³ Autor ³ Paulo Augusto     	   ³ Data ³ 01/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao para verificar a existencia da nf no momento da 	 ³±±
±±³          ³ digitacao doc campos de numero /Serie                   	 	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ 						                                     	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOCXNF                                                     	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function LocxValNum()
Local aArea     := GetArea()
Local Alias 	:= aCfgNF[SAliasHead]
Local cSerieNF	:= M->&(PrefixoCpo(aCfgNf[SAliasHead])+"_SERIE")
Local nNunNota	:= M->&(PrefixoCpo(aCfgNf[SAliasHead])+"_DOC")
Local cCliForn	:= If (Alias== "SF2" ,M->&(PrefixoCpo(aCfgNf[SAliasHead])+"_CLIENTE"),M->&(PrefixoCpo(aCfgNf[SAliasHead])+"_FORNECE") )
Local cLoj 		:= M->&(PrefixoCpo(aCfgNf[SAliasHead])+"_LOJA")
Local cEspec    := M->&(PrefixoCpo(aCfgNf[SAliasHead])+"_ESPECIE")
Local lExist	:= .F.
Local lReturn 	:= .T.
Local lExisteFin:= .F.
If !l103Class               
	/*	lExisteFin:= 	!aDupNaoExiste(Alias,cSerieNF,nNunNota,cCliForn,cLoj,aCfgNF[ScEspecie],aDupl)
		If lExisteFin
			lReturn:= .f.
		Else */
			lExist := !aNumNaoExiste(Alias,cSerieNF,nNunNota,cCliForn,cLoj,cEspec)
			If  lExist
				Aviso(STR0018,STR0092+"("+cnFiscal+" / "+cSerie+") " +STR0068 ,{STR0021}) //"ATENCAO"###"Documento no."### "ja existe "###"OK"
				lReturn 	:= .F.
			EndIf
	//	EndIF	
EndIf
RestArea( aArea )
Return (lReturn)
 
/*     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LocxFormP ºAutor  ³Julio Cesar         º Data ³  10/06/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Determina se a factur ou nota foi impressa em formulario    º±± 
±±º          ³proprio.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LocxFormP(cEspecie,cTipoMov,cTES,cFormul)

Local lRet := .F.

If Empty(cFormul)
	//Determina a especie da Factura ou Nota...
	cEspecie := GetSesNew(AllTrim(cEspecie),Iif(cTES >= "500",1,2))
	
	If (cEspecie$"NCI|NDI|NCC|NDC|CF") .Or. (cTipoMov == "V" .And. cEspecie == "NF")
		lRet := .T.
	EndIf
Else
	lRet := (AllTrim(cFormul) == "S")
EndIf

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LocxDelRem    ³ Autor ³ Lucas            ³ Data ³02/08/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Estornar as movimentações Internas-SD3 ou Remitos gerados  ³±±
±±³          ³ pelas Notas Fiscais de Importação.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA101N (Integracao com Modulo de Importacao)             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LocxDelRem(aRecImp)
Local lRet := .T.
Local aArea := GetArea()
Local aAreaSF1 := {}
Local aAreaSD1 := {}
Local cNumRemito := ""
Local cSerRemito := ""
Local aTES := {}
Local cTesDespacho := CriaVar("F4_CODIGO")
Local nPosTes:=0, nPosSWN:=0
Local aCusto:={}, aImpostos:={}, aCustoRem:={}
Local nE, nY
Local nQuantTmp, nQtSegUMTmp 
Local cDoc := SF1->F1_DOC
Local cSerie := SF1->F1_SERIE
Local lOutrasNF := .F.
Local lMovtaSD3 := GetNewPar("MV_CUSTIMP","1") == "1"
Local cLote		:=	""
Local cArquivo	:=	""
Local nHdlPrv	:=	0
Local nTotalLcto	:=	0
Local nPosAColsTes := AScan(aHeader,{|x| Upper(Alltrim(x[2]))$"D1_TES"})
Private lUsaCor:=.F.
DEFAULT aRecImp	 :=	{}

//Utilizacao do numero correlativo de compras 
lUsaCor:=.F.
lUsaCor:=CORR_USO()
lUsaCor:=lUsaCor .And. Strzero(aCfgNF[SnTipo],2)$"07|09|10|12|13|14"  //ncp|ndp|nf

lGeraLanc	:=	.F. //aCfgNf[SaPergs,2]
Begin Transaction
If lMovtaSD3	//Estornar Movimentações de SD3

	If SF1->F1_TIPO_NF != "5"
		DbSelectArea("SWN")
		DbSetOrder(2)
		If DbSeek(xFilial("SWN")+SF1->F1_DOC+SF1->F1_SERIE)
			While !EOF() .and. WN_FILIAL==xFilial("SWN") .and.;
				WN_DOC==SF1->F1_DOC .And. WN_SERIE == SF1->F1_SERIE 
            	             	
				If FieldPos("WN_LOCAL")>0
					MSGravaD3(WN_PRODUTO,subs(WN_PO_NUM,1,6),WN_ITEM,WN_QUANT,,.T.,WN_LOTECTL,WN_DTVALID,WN_QTSEGUM,WN_SEGUM,WN_LOCAL)
				Else
					MSGravaD3(WN_PRODUTO,subs(WN_PO_NUM,1,6),WN_ITEM,WN_QUANT,,.T.,WN_LOTECTL,WN_DTVALID,WN_QTSEGUM,WN_SEGUM)
		       	EndIf
				AAdd(aRecIMP,{SD3->(RECNO()),SWN->(RECNO())})
				DbSelectArea("SWN")
				DbSkip()
			EndDo
		EndIf
	EndIf	
	LibFatImp(.T.)	
Else		//Estornar ou apagar Remitos gerados pelas Class. NF de Importação

	cSerRemito := If(MsPaisSerie(),"R","")
	cNumRemito := Subs(AllTrim(SF1->F1_HAWB),1,TamSX3("F1_DOC")[1])

	aAreaSF1 := SF1->(GetArea())
	aAreaSD1 := SD1->(GetArea())
	
	DbSelectArea("SD1")
	DbSetOrder(1)
	If DbSeek(xFilial("SD1")+cNumRemito+cSerRemito)
		While !Eof() .and. D1_FILIAL == xFilial("SD1") .and.;
		    D1_DOC == cNumRemito .and. D1_SERIE == cSerRemito
		    If D1_TIPO_NF $ "6789A"
		    	lOutrasNF := .T.
		    EndIf
		    DbSkip()
		End    		
	    If lOutrasNF
			Aviso(STR0018,STR0192,{STR0021})			
	    	lRet := .F.
	    EndIf
	EndIf
	    	 
	If lRet		        	
	DbSelectArea("SWN")
	DbSetOrder(2)
	If DbSeek(xFilial("SWN")+SF1->F1_DOC+SF1->F1_SERIE)
		While !EOF() .and. WN_FILIAL==xFilial("SWN") .and.;
			WN_DOC == SF1->F1_DOC .and. WN_SERIE == SF1->F1_SERIE 
                        
			If WN_HAWB != SF1->F1_HAWB
				DbSelectArea("SWN")
				DbSkip()
			EndIf
									
			SB1->(DbSetOrder(1))
			SB1->(DbSeek(xFilial("SB1")+SWN->WN_PRODUTO))
    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posicionar os arquivos TES e PRODUTOS                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aTES := {}
			cTesDespacho := Space(3)
	
			If SWN->WN_TIPO_NF $ "5678"
				SYD->(MsSeek(xFilial("SYD")+SWN->WN_TEC+SWN->WN_EX_NCM+SWN->WN_EX_NBM))
				AADD(aTes,SYD->YD_TES)
			Else	
				SWW->(MsSeek(xFilial("SWW")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
				While ! SWW->(EOF()).AND.SWW->WW_FILIAL==xFilial("SWW") .AND.;
					SWW->WW_NF_COMP == SF1->F1_DOC .AND.;
		    		SWW->WW_SE_NFC  == SF1->F1_SERIE .AND.;
					SWW->WW_FORNECE == SF1->F1_FORNECE .AND.;
					SWW->WW_LOJA    == SF1->F1_LOJA
					SWD->(DbSetOrder(3))
		    		If SWD->(DbSeek(xFilial("SWD")+Left(SWW->WW_DESPESA,3)+SWW->WW_NF_COMP+SWW->WW_HAWB)) 
						DbSelectArea("SWD")
		    			While !Eof() .and.;
							WD_DESPESA == Left(SWW->WW_DESPESA,3) .and.;
		    				WD_DOCTO == SWW->WW_NF_COMP .and.;
							WD_HAWB == SWW->WW_HAWB
                    	   	nPosTes := Ascan(aTes,If(EMPTY(SWD->WD_TES),aCols[n][nPosAColsTes],SWD->WD_TES))
					       	If nPosTes == 0
		    					AADD(aTes,If(EMPTY(SWD->WD_TES),aCols[n][nPosAColsTes],SWD->WD_TES))
							EndIf	 			
				   			DbSkip()
						End
					EndIf 
					DbSelectArea("SWW")			   			
			   		DbSkip()
				End
			EndIf	

			DbSelectArea("SWN")
						     
			For nE := 1 To Len(aTes)
				SF4->(DbSeek(xFilial("SF4")+aTes[nE]))	
   		   		If !SF4->(Eof()) .And. SF4->F4_ESTOQUE == "S"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Obter o valor do Remito a estornar                              ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aCusto := {}
					If SWN->(FieldPos("WN_DESPSUB")) > 0
						AADD(aCusto,{WN_VALOR-WN_DESPSUB,{},0,"N","N","","",WN_PRODUTO,SB1->B1_LOCPAD,WN_QUANT})
					Else
						AADD(aCusto,{WN_VALOR,{},0,"N","N","","",WN_PRODUTO,SB1->B1_LOCPAD,WN_QUANT})
					EndIf			

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Somar impostos locais para Valor e Custo do Remito              ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  		
					aImpostos := DefImposto(aTes[nE]) 
					For nY:=1 to Len(aImpostos)
						nPosSWN := SWN->(FieldPos("WN_"+Substr(aImpostos[nY][2],1,7)))
						If nPosSWN > 0
							If ( aImpostos[nY][5] $ "S1" )
								aCusto[1][1] += SWN->(FieldGet(nPosSWN))
							EndIf
						EndIf
					Next nY     
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Somar impostos de importacao para Valor e Custo do Remito       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  		
					If SWN->WN_TIPO_NF $ "9"
						SYD->(MsSeek(xFilial("SYD")+SWN->WN_TEC+SWN->WN_EX_NCM+SWN->WN_EX_NBM))
						cTesDespacho := SYD->YD_TES
						If cTesDespacho != aTes[nE]
							aImpostos := DefImposto(cTesDespacho) 
							For nY:=1 to Len(aImpostos)
								nPosSWN := SWN->(FieldPos("WN_"+Substr(aImpostos[nY][2],1,7)))
								If nPosSWN > 0
									If ( aImpostos[nY][5] $ "S1" )
										aCusto[1][1] += SWN->(FieldGet(nPosSWN))
									EndIf	
								EndIf
							Next nY
		        		EndIf
		        	EndIf	
             
					DbSelectArea("SD1")
					DbSetOrder(2)
					If DbSeek(xFilial("SD1")+SWN->WN_PRODUTO+cNumRemito+cSerRemito)
						RecLock("SD1",.F.)
						If SWN->WN_TIPO_NF == "5"
							Replace D1_TES		With Soma1("5"+SubStr(SD1->D1_TES,2))
							Replace D1_CF			With "5"+Subs(SD1->D1_CF,2,2)
						Else	
							Replace D1_TES		With Soma1("5"+SubStr(SD1->D1_TES,2))
							Replace D1_CF			With "5"+Subs(SD1->D1_CF,2,2)
							Replace D1_TOTAL	With aCusto[1][1]
							Replace D1_VUNIT	With D1_TOTAL/D1_QUANT
				
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Recalcula o Custo de Entrada de Cada Item NBM                     ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							aCustoRem := {}
							aCustoRem := RetCusEnt(,aCusto)
							RecLock("SD1",.F.)
							Replace D1_CUSTO		With aCustoRem[1][1]
							Replace D1_CUSTO2	With aCustoRem[1][2]
							Replace D1_CUSTO3	With aCustoRem[1][3]
							Replace D1_CUSTO4	With aCustoRem[1][4]
							Replace D1_CUSTO5	With aCustoRem[1][5]
						EndIf
						MsUnLock()				

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Estornar Saldos Fisicos e Financeiros                           ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						B2AtuComD1(-1)					
						
						RecLock("SD1",.F.)
						If D1_TES >= "500"			
					     	DbDelete()
					    EndIf
					    MsUnLock()
					     	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Ajusta totais do Remito                                         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						DbSelectArea("SF1")
						DbSetOrder(1)
						If DbSeek(xFilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE)
							RecLock("SF1",.F.)
							Replace	F1_VALMERC	With F1_VALMERC - SD1->D1_TOTAL
							Replace F1_VALBRUT	With F1_VALBRUT - SD1->D1_TOTAL
							MsUnLock()
						EndIf	
					
						//If lGeraLanc .And. VerPadrao("735")
						//	nTotal+=DetProva(nHdlPrv,"735",FunName(),cLoteCom,@nLinha)
						//EndIf
						Exit
					EndIf                        
				EndIf
			Next nE
			DbSelectArea("SWN")
			DbSkip()
		End

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Borrar cabeçalho do Remito                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SF1")
		DbSetOrder(1)
		If DbSeek(xFilial("SF1")+cNumRemito+cSerRemito)
			RecLock("SF1",.F.)
			DbDelete()
			MsUnLock()
		EndIf    		
	EndIf
	
	EndIf
	RestArea(aAreaSF1)
	RestArea(aAreaSD1)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estornar ou apagar Livro Fiscal                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      					
DbSelectArea("SF3")
DbSetOrder(4)
If DbSeek(xFilial("SF3")+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_DOC+SF1->F1_SERIE)
	While !EOF() .and. F3_FILIAL==xFilial("SF3") .and.;
		F3_CLIEFOR==SF1->F1_FORNECE	.and. F3_LOJA==SF1->F1_LOJA	.and.;
		F3_NFISCAL==SF1->F1_DOC .And. F3_SERIE == SF1->F1_SERIE
								
		RecLock("SF3",.F.)
		DbDelete()
		MsUnLock()
		DbSkip()
	End
EndIf
						
If cPaisLoc == "ARG" .and. SF1->F1_TIPO_NF $ "9"
	MaFisF3Eic(2)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estornar ou apagar Livro Fiscal                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      					
DbSelectArea("SD1")
DbSetOrder(1)
If DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
	While !EOF() .and. D1_FILIAL==xFilial("SD1") .and.;
		D1_DOC==SF1->F1_DOC .and. D1_SERIE == SF1->F1_SERIE .and.;
		D1_FORNECE==SF1->F1_FORNECE	.and. D1_LOJA==SF1->F1_LOJA
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorna o pedido de compras                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		LxA103SC7(2,.F.)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estorna o Saldos de SB8, SD5...                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SF4->(DbSetOrder(1))
		SF4->(DbSeek(xFilial("SF4")+SD1->D1_TES))
										
		If D1_TIPO_NF $ "123459" .and. lMovtaSD3   //Lucas
			LxA103SB2(2,SD1->D1_LOCAL)
		EndIf	
							
		RecLock("SD1",.F.)
		Replace SD1->D1_TES		With " "
		Replace SD1->D1_CF		With " "
		MsUnLock()
		                    
		DbSelectArea("SD1")
		DbSkip()
	End
End
	
If lUsaCor //libera o numero correlativo
	CORR_EXCL(SF1->F1_DTDIGIT,SF1->F1_NUMCOR)
Endif						

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpar o Status no SF1.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      					
DbSelectArea("SF1")
DbSetOrder(1)
If DbSeek(xFilial("SF1")+cDoc+cSerie)
	RecLock("SF1",.F.)
	Replace SF1->F1_STATUS     With " "
	If lUsaCor
		Replace SF1->F1_NUMCOR With " "
	Endif
	MsUnLock()
EndIf
End Transaction

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetNumCFis   ºAutor  ³ Julio Cesar     ºFecha ³  08/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para buscar o numero do documento quando usa impressoº±±
±±º          ³ra fiscal Hasar (Loc. Argentina)                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetNumCFis(cSerie,cEspecie)

Local cNumNota := ""
Local cRet	   := ""
Local aRet     := {}
Local nRet     := 0
Local cPdv     := Space(TamSx3("L1_PDV")[1])

iRetorno := IFPegPDV(nHdlECF, @cPdv)
If L010AskImp(.F.,iRetorno)
   Return (.F.)
EndIf

nRet := IFStatus(nHdlECF, '17', @cRet)      

If nRet == 1 
   Return( .F. )
EndIf      
aRet := LjStr2Array( cRet )

Do Case
	Case AllTrim(cSerie) == "A" .And. AllTrim(cEspecie)$"NCC|NCE|NCP|NCI"
		cNumNota := cPdv + StrZero( Val( aRet[8] )+1, 8 )
	Case AllTrim(cSerie)$"B|C" .And. AllTrim(cEspecie)$"NCC|NCE|NCP|NCI"
	    cNumNota := cPdv + StrZero( Val( aRet[7] )+1, 8 )
	Case AllTrim(cSerie) == "A" .And. AllTrim(cEspecie)$"NF|CF|NDC|NDE|NDI|NDP"
	    cNumNota := cPdv + StrZero( Val( aRet[5] )+1, 8 )
	Case AllTrim(cSerie)$"B|C" .And. AllTrim(cEspecie)$"NF|CF|NDC|NDE|NDI|NDP"
		cNumNota := cPdv + StrZero( Val( aRet[3] )+1, 8 )		    
	OtherWise
		cNumNota := cPdv + StrZero( Val( aRet[9] )+1, 8 )			
EndCase

Return(cNumNota)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LocxCliSer   ºAutor  ³ Fernando MachimaºFecha ³  02/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao da serie da NF com o cliente(Loc. El Salvador)    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LocxCliSer(cSerieNF)

Local lRet       := .T.
Local lCredFisc  := .F.
Local cP1        := PrefixoCpo(aCfgNf[ScCliFor])+ "_"

If aCfgNF[SlFormProp]
	If Trim(aCfgNf[ScEspecie])=="NF"
		//Clientes Contribuintes e IVA Zero emitem Credito Fiscal
		lCredFisc  := &(aCfgNf[ScCliFor]+"->"+cP1+"TIPO") $ "1|4"
		If lCredFisc
			lRet  := Substr(cSerieNF,1,1) == "0"
		Else
			lRet  := Substr(cSerieNF,1,1) == "1"
		EndIf
	ElseIf Trim(aCfgNf[ScEspecie])$"RFN|RCN"
		lRet  := Substr(cSerieNF,1,1) == "2"
	ElseIf Trim(aCfgNf[ScEspecie])=="NCC"
		lRet  := Substr(cSerieNF,1,1) == "3"
	ElseIf Trim(aCfgNf[ScEspecie])=="NDC"
		lRet  := Substr(cSerieNF,1,1) == "4"
	EndIf
EndIf

Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FaVldTabPrc³ Autor ³Cristiano Denardi      ³ Data ³12.02.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao da tabela de precos na NF manual                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Usado em  ³MATA467N                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Tabela valida                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo da Tabela de Preco                            ³±±
±±³          ³ExpC2: Codigo da Condicao de Pagamento                      ³±±
±±³          ³ExpD3: Data de emissao da NF                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FaVldTabPrc(cCodTab,dDataVld)  

Local lVldTabPrc 	:= .T.     
Local cCondPag		:= ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Somente testa validacao qdo informado codigo da Tabela de Preco³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( Type("cFunName") == "C" ) .And. ( cFunName == "MATA467N" ) .And. ( !Empty(cCodTab) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Sempre testa conteudo da variavel cCondicao ( Condicao de Pagamento ) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( Type("cCondicao") <> "U" )
		cCondPag := cCondicao
	Else 
		cCondPag := ""
	Endif
    
	lVldTabPrc := MaVldTabPrc(cCodTab,cCondPag,,dDataVld)

Endif

Return( lVldTabPrc )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A467TrcVal³ Autor ³ Cristiano Denardi     ³ Data ³ 13.02.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Esta funcao corrige os valores dos produtos quando e'       ³±±
±±³          ³informado a Tabela de Precos ou removida do cadastro        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Sempre .T.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Usado em: ³MATA467N                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A467TrcVal()

Local aArea			:= GetArea()
Local aAreaSX3		:= SX3->(GetArea())
local lTabPrc		:= .T. // Indica se utiliza valores da Tabela de Preco (.T.) ou Cadastro SB1 (.F.)
Local aTabPrc		:= {}  // Array da Tabela de Preco (somente a informada no cadastro)
Local nCntFor 		:= 0
Local nProdTab		:= 0 // Posicao do produto no array da Tabela de Preco
Local nVlrTabela	:= 0 // Valor de venda pela Tabela de Preco
Local nPercDesc		:= 0 // Percentual de desconto
Local nMoeda		:= M->F2_MOEDA
Local nPProd		:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_COD"   })
Local nPQuant		:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_QUANT" })
Local nPPrcVen		:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_PRCVEN"})
Local nPPrcTab		:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_PRUNIT"})
Local nPPrcTot		:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_TOTAL" })
Local nPPrcDes		:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_DESC"  })

	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao faz nada para quando o valor de M->F2_TABELA       ³
//³nao foi trocado, porem, ao trocar valor, verifica onde ³
//³ira buscar o valor de produto, em seu cadastro (SB1) ou³
//³na Tabela de Preco (DA1) informada                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( Alltrim(cMTabPrc) <> Alltrim(M->F2_TABELA) )
	If Empty( M->F2_TABELA )
		lTabPrc := .F. // Precos de SB1
	Else
		lTabPrc := .T. // Precos de DA1
	Endif
Else
	Return (.T.)
Endif
cMTabPrc := M->F2_TABELA


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta array com dados da Tabela de Preco informada ³
//³ou entao com o preco no cadastro do produto           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTabPrc
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³TABELA DE PRECOS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "DA1" )
	DA1->( dbSetOrder( 1 ) )
	If DA1->( dbSeek( xFilial( "DA1" ) + M->F2_TABELA ) )
		While !DA1->( Eof() ) .And. xFilial("DA1")+M->F2_TABELA == DA1->DA1_FILIAL+DA1->DA1_CODTAB
			AAdd( aTabPrc, { DA1->DA1_CODPRO , DA1->DA1_PRCVEN , DA1->DA1_MOEDA } )
			DA1->( dbSkip() )          	
		EndDo 				
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³CADASTRO DE PRODUTOS ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "SB1" )
	SB1->( dbSetOrder( 1 ) )
	For nCntFor := 1 to Len(aCols)
		If ( nPProd > 0 )
			If SB1->( dbSeek( xFilial( "SB1" ) + aCols[nCntFor][nPProd] ) )
				AAdd( aTabPrc, { SB1->B1_COD , SB1->B1_PRV1 , 1 } )
			EndIf
		Endif
	Next nCntFor
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Corrige o preco dos produtos inseridos no aCols conforme Tabela de preco informada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( nPProd > 0 ) .And. ( Len(aTabPrc) > 0 )
	For nCntFor := 1 to Len(aCols)
		
		nProdTab := aScan(aTabPrc,{|x| AllTrim(x[1])==Alltrim(aCols[nCntFor][nPProd])})
	
		If ( nProdTab > 0 )
			nVlrTabela := aTabPrc[nProdTab][2]
		Else          
			nVlrTabela := -1 // Erro ( Nao encontrou )
		Endif
		
		If ( nVlrTabela <> -1 )                      
		

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Corrige dados da aCols³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( nPPrcVen > 0 )
				If ( nMoeda = aTabPrc[nProdTab][3] )
					aCols[nCntFor][nPPrcVen] := nVlrTabela
				Else
					aCols[nCntFor][nPPrcVen] := xMoeda(nVlrTabela,nMoeda,aTabPrc[nProdTab][3],dDataBase,MsDecimais(aTabPrc[nProdTab][3]))
				Endif
			EndIf
            If ( nPPrcDes > 0 ) .And. ( aCols[nCntFor][nPPrcDes] > 0 )
            	// Fator de multiplicacao para calculo do percentual de desconto
            	nPercDesc := (1-(aCols[nCntFor][nPPrcDes]/100))
            Else
            	nPercDesc := 0
            Endif
            If ( nPercDesc > 0 )        
            	aCols[nCntFor][nPPrcVen] := aCols[nCntFor][nPPrcVen]*nPercDesc
            Endif
            If ( nPPrcTab > 0 )
            	aCols[nCntFor][nPPrcTab] := aCols[nCntFor][nPPrcVen]
            Endif  
            If ( nPQuant > 0 ) .And. ( nPPrcTot > 0 )  
            	aCols[nCntFor][nPPrcTot] := aCols[nCntFor][nPQuant] * aCols[nCntFor][nPPrcVen]
            Endif			
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza telas ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If ( Type("oGetDados")<>"U" )
				oGetDados:oBrowse:Refresh()
			Endif
			MaColsToFis(aHeader,aCols,,"MT100",.T.,.F.)
			Eval(bDoRefresh)
			
		Endif
			
	Next nCntFor
Endif       
RestArea(aAreaSX3)
RestArea(aArea)
Return (.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ LocxMT119A ³ Autor ³ Lucas	     ³ Data ³ 12.05.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajustar a validação da 4a. pergunta do grupo MT119A, objetivo validar o TES digitado								     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Null	                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Usado em: ³ MATA101N                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LocxMT119A()
LOCAL aArea := GetArea()

DbSelectArea("SX1")
If DbSeek("MT119A04")
   RecLock("SX1",.F.)
   Replace X1_VALID With "MT119Perg4()"   //"ExistCpo('SF4') .and. &(ReadVar()) <= '500' "
   MsUnLock()
EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MT119Perg4 ³ Autor ³ Lucas	     ³ Data ³ 12.05.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar  4a. pergunta do grupo MT119A, objetivo validar o TES digitado considerando o preenchimento    ³±±
±±³                    ³ correcto dos campos na tablea SFC.																																    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Null	                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Usado em: ³ MATA101N                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MT119Perg4()
LOCAL aArea := GetArea()
LOCAL cTes := &(ReadVar()) 
LOCAL lRet := .T.
If ExistCpo("SF4") .and. cTes <= "500"
	DbSelectArea("SFC")
	DbSetOrder(1)
	If DbSeek(xFilial("SFC")+cTes)
		While !Eof() .and. FC_FILIAL == xFilial("SFC") .and.;
			FC_TES == cTes
			If Empty(FC_INCDUPL) .Or. Empty(FC_INCNOTA) .Or. Empty(FC_CREDITA) .Or. Empty(FC_CALCULO)
				lRet := .F.
				Exit
			EndIf	
			DbSkip()
		End
	EndIf		
EndIf 
RestArea(aArea)	
If !lRet
	Help("","1","TESINV")
EndIf	
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOCXINSDESºAutor  ³Marcello            ºFecha ³ 04/02/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LocxInsDes(ah,aC)
Local aArea			:= GetArea()
Local aAreaSB1		:= {}
Local aAreaSD1		:= {}
Local nPosItem 		:= aScan(aH,{|x| Trim(x[2])=="D1_ITEM"})
Local nPosCod 		:= aScan(aH,{|x| Trim(x[2])=="D1_COD"})
Local nPosUM		:= aScan(aH,{|x| Trim(x[2])=="D1_UM"})
Local nPosSegUM		:= aScan(aH,{|x| Trim(x[2])=="D1_SEGUM"})
Local nPosQuant		:= aScan(aH,{|x| Trim(x[2])=="D1_QUANT"})
Local nPosQtSeg		:= aScan(aH,{|x| Trim(x[2])=="D1_QTSEGUM"})
Local nPosLocal		:= aScan(aH,{|x| Trim(x[2])=="D1_LOCAL"})
Local nPosPrc		:= aScan(aH,{|x| Trim(x[2])=="D1_VUNIT"})
Local nPosTotal		:= aScan(aH,{|x| Trim(x[2])=="D1_TOTAL"})
Local nPosTes		:= aScan(aH,{|x| Trim(x[2])=="D1_TES"})
Local nPosCfo		:= aScan(aH,{|x| Trim(x[2])=="D1_CF"})
Local nPosConh		:= aScan(aH,{|x| Trim(x[2])=="D1_CONHEC"})
Local nRegSD1		:= 0
Local cProdDes		:= ""
Local cItem			:= ""
Local cTec			:= ""
Local cTes			:= ""
Local cCFO			:= ""
Local cFilSWN		:= ""
Local nTamAH		:= 0
Local nTamAC		:= 0
Local nG			:= 0
Local nTotal		:= 0

cProdDes:=SuperGetMV("MV_PRDDESP",,"")
If !Empty(cProdDes)
	DbSelectArea("SD1")
	aAreaSD1:=GetArea()
	nRegSD1:=Recno()
	DbSetOrder(1)
	If !DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA+cProdDes)
		SD1->(DbGoto(nRegSD1))
		aAreaSB1:=SB1->(GetArea())
		SB1->(DbSetOrder(1))
		SB1->(DbSeek(xFilial("SB1")+cProdDes))
		dbSelectArea("SWN")
		dbSetOrder(3)
		nTotal:=0
		cFilSWN:=xFilial("SWN")
		If DbSeek(cFilSWN+SD1->D1_CONHEC+SD1->D1_TIPO_NF)
			cTec:=WN_TEC+WN_EX_NCM+WN_EX_NBM
			While WN_FILIAL==cFilSWN .And. WN_HAWB==SD1->D1_CONHEC .And. WN_TIPO_NF==SD1->D1_TIPO_NF
				nTotal+=WN_CIF
				DbSkip()
			Enddo
		Endif
		DbSelectArea("SYD")
		If DbSeek(xFilial("SYD")+cTec)
			cTes:=YD_TES
		Endif
		SF4->(DbSeek(xFilial("SF4")+cTes))
		cCFO:=SF4->F4_CF
		DbSelectArea("SD1")
		nTamAC:=Len(aC)
		cItem:=aC[nTamAC,nPosItem]
		cItem:=Soma1(cItem)
		Aadd(aC,Array(Len(aH)+1))
		nTamAC:=Len(aC)
		aC[nTamAC,Len(aC[nTamAC])]:=.F.
		Begin Transaction
		RecLock("SD1",.T.)
		Replace D1_FILIAL With xFilial("SD1")
		For nG:=1 to Len(aH)
			Do Case
				Case nG==nPosItem
					aC[nTamAC,nPosItem]:=cItem
				Case nG==nPosCod
					aC[nTamAC,nPosCod]:=Padr(cProdDes,TamSX3("D1_COD")[1])
				Case nG==nPosUM
					aC[nTamAC,nPosUM]:=SB1->B1_UM
				Case nG==nPosSegUM
					aC[nTamAC,nPosSegUM]:=SB1->B1_SEGUM
				Case nG==nPosTes
					aC[nTamAC,nPosTes]:=cTes
				Case nG==nPosCfo
					aC[nTamAC,nPosCfo]:=cCFO
				Case nG==nPosQuant
					aC[nTamAC,nPosQuant]:=1
				Case nG==nPosQtSeg
					If !Empty(SB1->B1_CONV)              
					   If SB1->B1_TIPCONV == "M"
					      aC[nTamAC,nPosQtSeg]:= 1 * SB1->B1_CONV
					   Else
					      aC[nTamAC,nPosQtSeg]:= 1 / SB1->B1_CONV
					   EndIf
					Else
						aC[nTamAC,nPosQtSeg]:=0
					EndIf	
				Case nG==nPosPrc
					aC[nTamAC,nPosPrc]:=nTotal
				Case nG==nPosTotal
					aC[nTamAC,nPosTotal]:=nTotal
				OtherWise
					aC[nTamAC,nG]:=aC[1,nG]
			EndCase
			FieldPut(FieldPos(aH[nG,2]),aC[nTamAC,nG])
		Next
		FieldPut(FieldPos("D1_TESDES"),cTes)
		FieldPut(FieldPos("D1_TES")," ")
		FieldPut(FieldPos("D1_CF")," ")
		FieldPut(FieldPos("D1_COD"),Padr(cProdDes,TamSX3("D1_COD")[1]))
		FieldPut(FieldPos("D1_UM"),SB1->B1_UM)
		FieldPut(FieldPos("D1_SEGUM"),SB1->B1_SEGUM)
		FieldPut(FieldPos("D1_TP"),SB1->B1_TIPO)
		FieldPut(FieldPos("D1_DOC"),SF1->F1_DOC)
		FieldPut(FieldPos("D1_SERIE"),SF1->F1_SERIE)
		FieldPut(FieldPos("D1_FORNECE"),SF1->F1_FORNECE)
		FieldPut(FieldPos("D1_LOJA"),SF1->F1_LOJA)
		FieldPut(FieldPos("D1_ESPECIE"),SF1->F1_ESPECIE)
		FieldPut(FieldPos("D1_TIPO_NF"),SF1->F1_TIPO_NF)
		FieldPut(FieldPos("D1_TIPO"),SF1->F1_TIPO)
		FieldPut(FieldPos("D1_EMISSAO"),SF1->F1_EMISSAO)
		FieldPut(FieldPos("D1_DTDIGIT"),SF1->F1_DTDIGIT)
		FieldPut(FieldPos("D1_FORMUL"),SF1->F1_FORMUL)
		FieldPut(FieldPos("D1_TIPODOC"),SF1->F1_TIPODOC)
		SD1->(MsUnlock())
		SD1->(DbCommit())
		End Transaction
		RestArea(aAreaSB1)
		DbSelectArea("SD1")
		RestArea(aAreaSD1)
	Endif
Endif
RestArea(aArea)
Return
