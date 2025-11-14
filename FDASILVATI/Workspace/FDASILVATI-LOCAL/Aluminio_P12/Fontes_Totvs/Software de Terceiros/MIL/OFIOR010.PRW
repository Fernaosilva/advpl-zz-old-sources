// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 08     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#Include "protheus.ch"
#Include "FileIO.ch"
#INCLUDE "ofior010.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OFIOR010 ³ Autor ³  Emilton              ³ Data ³ 01/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Copia da Ordem de Servico                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOR010

Private aRotina := MenuDef()
Private cCadastro := OemToAnsi(STR0004) //"Copia da Ordem de Servico"
Private cFinSrv := .f.
Private cKeyAce := ""
Private nFormul := 0
Private lSaiVei := .f.
Private lPerVei := .f.
Private nNroLin := 0
Private lDisponibilizou

Private cIndex, cChave, cCond
Private lLIBVOO := VOO->(FieldPos("VOO_LIBVOO")) > 0

VO1->(dbsetorder(1))
mBrowse( 6, 1,22,75,"VO1")

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ OFIOR010N  ³ Autor ³ Emilton               ³ Data ³ 01/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pede Impressao de Formulario Normal                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Local                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOR010N()

nFormul := 1
FG_PEDORD(VO1->VO1_NUMOSV,"N","N")   // "  Formulario Normal  "

Return .t.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ OFIOR010E  ³ Autor ³ Emilton               ³ Data ³ 01/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pede Imperssao de Formulario Especifico                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Local                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOR010E(cAlias, nReg, nOpc)

//variaveis controle de janela
Local aObjects := {} , aPosObj := {} , aPosObjApon := {} , aInfo := {}
Local aSizeAut := MsAdvSize(.T.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
////////////////////////////////////////////////////////////////////////////////////////////

Local bCampo   := { |nCPO| Field(nCPO) }
Local oSitOsv
Local nCntFor  := 0
Private aTELA[0][0], aGETS[0], oDlgCopOsv, cTitle
Private oOk := LoadBitmap( GetResources(), "LBOK" )
Private oNo := LoadBitmap( GetResources(), "LBNO" )

cTitle := OemToAnsi(STR0004) //"Copia da Ordem de Servico"

nOpc  := 2     // Visualizar
nOpcE := 2     // Visualizar
nOpcG := 2     // Visualizar
nFormul := 2


DbSelectArea("VO1")
For nCntFor := 1 TO FCount()
	&( "M->"+EVAL(bCampo,nCntFor) ) := FieldGet(nCntFor)
Next

dbSelectArea("SX3")
dbSeek("VO1")
aCpoEnchoice := {}

While x3_arquivo == "VO1" .and. !eof()

	if X3USO(x3_usado) .and. cNivel>=x3_nivel .and. !(X3_CAMPO $ "VO1_FILIAL/VO1_GETKEY/VO1_CODMOT/VO1_NOMMOT/VO1_DATENT/VO1_HORENT/VO1_STATUS/VO1_TEMGAR/VO1_TEMLIB/VO1_MECREQ/VO1_EXPGAR/VO1_SITGAR/VO1_CODMAR/VO1_MOTIVO/VO1_DESMOT")

		aAdd(aCpoEnchoice,x3_campo)

		If x3_context == "V"
			&("M->"+Alltrim(x3_campo) ) := CriaVar(x3_campo)
		EndIf

	Endif

	dbSkip()

EndDo

aSitOsv := {}
aValOsv := {}

If !FS_LEVOSV010()
	return .t.
EndIf

cLinOk     := "AllwaysTrue()"
cTudOOk    := "AllwaysTrue()"
cFieldOk   := "AllwaysTrue()"
nLinhas    := 99

dbSelectArea("VO1")
dbSetOrder(1)

// Configura os tamanhos dos objetos
aObjects := {}
AAdd( aObjects, { 05, 130, .T. , .F. } )  //Cabecalho
AAdd( aObjects, { 01, 010, .T. , .T. } )  //list box superior
//

aInfo := {aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
aPosObj := MsObjSize (aInfo, aObjects,.F.)

DEFINE MSDIALOG oDlgCopOsv TITLE cTitle  From aSizeAut[7],000 to aSizeAut[6],aSizeAut[5] of oMainWnd PIXEL

EnChoice("VO1", nReg, nOpc, , , ,aCpoEnchoice,{aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4]})


oSitOsv := TWBrowse():New(aPosObj[2,1],aPosObj[2,2],(aPosObj[2,4]-2),(aPosObj[2,3]-aPosObj[1,3]-2),,,,oDlgCopOsv,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
oSitOsv:nAt := 1
oSitOsv:SetArray(aSitOsv)

oSitOsv:addColumn( TCColumn():New( ""      , { || IIf(aSitOsv[oSitOsv:nAt,1],oOk,oNo) 					},,,,"LEFT"  ,05,.T.,.F.,,,,.F.,) )
oSitOsv:addColumn( TCColumn():New( STR0005 , { || aSitOsv[oSitOsv:nAt,2] 								},,,,"LEFT"  ,10,.F.,.F.,,,,.F.,) ) // "Tipo de Tempo"
If lLIBVOO
	oSitOsv:addColumn( TCColumn():New( RetTitle("VOO_LIBVOO"), { || aSitOsv[oSitOsv:nAt,10]				},,,,"LEFT"  ,40,.F.,.F.,,,,.F.,) )	// Numero da Liberação
EndIf
oSitOsv:addColumn( TCColumn():New( STR0006 , { || aSitOsv[oSitOsv:nAt,3] +"-" + aSitOsv[oSitOsv:nAt,9]	},,,,"LEFT"  ,25,.F.,.F.,,,,.F.,) ) // "Cliente"
oSitOsv:addColumn( TCColumn():New( STR0007 , { || aSitOsv[oSitOsv:nAt,4]								},,,,"LEFT"  ,95,.F.,.F.,,,,.F.,) ) // "Nome do Cliente"
oSitOsv:addColumn( TCColumn():New( STR0008 , { || Transform(aSitOsv[oSitOsv:nAt,5],"@E 99,999.99")		},,,,"RIGHT" ,45,.F.,.F.,,,,.F.,) ) // "Total de Pecas"
oSitOsv:addColumn( TCColumn():New( STR0009 , { || Transform(aSitOsv[oSitOsv:nAt,6],"@R 999:99")			},,,,"RIGHT" ,35,.F.,.F.,,,,.F.,) ) // "Horas Padrao"
oSitOsv:addColumn( TCColumn():New( STR0010 , { || Transform(aSitOsv[oSitOsv:nAt,7],"@R 999:99")			},,,,"RIGHT" ,35,.F.,.F.,,,,.F.,) ) // "Horas Trab."
oSitOsv:addColumn( TCColumn():New( STR0011 , { || Transform(aSitOsv[oSitOsv:nAt,8],"@E 99,999.99")		},,,,"RIGHT" ,45,.F.,.F.,,,,.F.,) ) // "Total de Servicos"
oSitOsv:bLDblClick := { || IIf(aSitosv[oSitOsv:nAt,1],aSitOsv[oSitOsv:nAt,1] := .f.,FS_VAL010(oSitOsv:nAt)) }
oSitOsv:Refresh()

ACTIVATE MSDIALOG oDlgCopOsv ON INIT (EnchoiceBar(oDlgCopOsv,{|| nOpca := 1,If(FS_PEDORD(),oDlgCopOsv:End(),.t.)},{|| nOpca := 0,oDlgCopOsv:End()}))

dbSelectArea("VO1")
dbSetOrder(1)

Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_VAL010   ³ Autor ³ Rubens                ³ Data ³ 23/02/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao na selecao do Tipo de Tempo                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Local                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_VAL010(nNroLin)

SA1->(DbSetOrder(1))
SA1->(MsSeek( xFilial("SA1") + aSitOsv[nNroLin,3] + aSitOsv[nNroLin,9] ))
If SA1->A1_MSBLQL == "1"
	MsgStop(STR0021+CHR(13)+CHR(10)+CHR(13)+CHR(10)+SA1->A1_COD+"-"+SA1->A1_LOJA+" "+SA1->A1_NOME,STR0022) // Cliente bloqueado! / Atencao
	Return(.f.)
EndIf

aSitOsv[nNroLin,1] := .t.

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FS_LEVOSV010³ Autor ³ Emilton               ³ Data ³ 01/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria Vetor para listbox na tela                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Local                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION FS_LEVOSV010()

Local aPeca
Local aSrvc

Local nRegCop := 0
Local aCodSer := {}

Local nCont

/* Analisa Pecas ... */
aPeca := FMX_CALPEC( VO1->VO1_NUMOSV ,;
					 /* cTipTem */,;
					 /* cGruIte */,;
					 /* cCodIte */,;
					 .f. /* lMov */,;
					 .t. /* lNegoc */,;
					 .f. /* lReqZerada */,;
					 .t. /* lRetAbe */,;
					 .t. /* lRetLib */,;
					 .t. /* lRetFec */,;
					 .f. /* lRetCan */,;
					  /* cLibVOO */,;
					  /* cFiltroSQL */ )

For nCont := 1 to Len(aPeca)

	// Base com liberacao parcial de TT
	If lLIBVOO .and. Len(aPeca[nCont]) >= 25
		nRegCop := aScan( aSitOsv,{|x| x[2] == aPeca[nCont,03] .and. x[10] == aPeca[nCont,25] } )
	Else
		nRegCop := aScan( aSitOsv,{|x| x[2] == aPeca[nCont,03] } )
	EndIf
	If nRegCop == 0

		DbSelectArea("SA1")
		SA1->(DbSetOrder(1))
		SA1->(MsSeek( xFilial("SA1") + aPeca[nCont,15] + aPeca[nCont,16] ))

		AADD( aSitOsv , Array(10) )
		nRegCop := Len(aSitOsv)

		aSitOsv[nRegCop,01] := .f.
		aSitOsv[nRegCop,02] := aPeca[nCont,03]	// Tipo de Tempo
		aSitOsv[nRegCop,03] := aPeca[nCont,15]	// Cliente
		aSitOsv[nRegCop,04] := SA1->A1_NREDUZ
		aSitOsv[nRegCop,05] := 0
		aSitOsv[nRegCop,06] := 0
		aSitOsv[nRegCop,07] := 0
		aSitOsv[nRegCop,08] := 0
		aSitOsv[nRegCop,09] := aPeca[nCont,16]	// Loja
		aSitOsv[nRegCop,10] := ""				// Liberacao de Tipo de Tempo

		If lLIBVOO .and. Len(aPeca[nCont]) >= 25
			aSitOsv[nRegCop,10] := aPeca[nCont,25]
		EndIf
	EndIf

	aSitOsv[nRegCop,05] += aPeca[nCont,10] - aPeca[nCont,07]

Next nCont



/* Analisa Servicos */
aSrvc := FMX_CALSER( VO1->VO1_NUMOSV ,;
					 /* cTipTem */,;
					 /* cGruSer */,;
					 /* cCodSer */,;
					 .f. /* lApont */,;
					 .t. /* lNegoc */,;
					 .t. /* lRetAbe */,;
					 .t. /* lRetLib */,;
					 .t. /* lRetFec */,;
					 .f. /* lRetCan */,;
					 /* cLibVOO */,;
					 /* cFiltroSQL */)

For nCont := 1 to Len(aSrvc)

	// Base com liberacao parcial de TT
	If lLIBVOO .and. Len(aSrvc[nCont]) >= 38
		nRegCop := aScan( aSitOsv,{|x| x[2] == aSrvc[nCont,04] .and. x[10] == aSrvc[nCont,38] } )
	Else
		nRegCop := aScan( aSitOsv,{|x| x[2] == aSrvc[nCont,04] } )
	EndIf
	If nRegCop == 0

		DbSelectArea("SA1")
		SA1->(DbSetOrder(1))
		SA1->(MsSeek( xFilial("SA1") + aSrvc[nCont,20] + aSrvc[nCont,21] ))

		AADD( aSitOsv , Array(10) )
		nRegCop := Len(aSitOsv)

		aSitOsv[nRegCop,01] := .f.
		aSitOsv[nRegCop,02] := aSrvc[nCont,04]	// Tipo de Tempo
		aSitOsv[nRegCop,03] := aSrvc[nCont,20]	// Cliente
		aSitOsv[nRegCop,04] := SA1->A1_NREDUZ
		aSitOsv[nRegCop,05] := 0
		aSitOsv[nRegCop,06] := 0
		aSitOsv[nRegCop,07] := 0
		aSitOsv[nRegCop,08] := 0
		aSitOsv[nRegCop,09] := aSrvc[nCont,21]	// Loja
		aSitOsv[nRegCop,10] := ""				// Liberacao de Tipo de Tempo

		If lLIBVOO .and. Len(aSrvc[nCont]) >= 38
			aSitOsv[nRegCop,10] := aSrvc[nCont,38]
		EndIf

	EndIf

	aSitOsv[nRegCop,06] += aSrvc[nCont,10] // tempo padrao
	aSitOsv[nRegCop,07] += aSrvc[nCont,11] // tempo trabalhado
	aSitOsv[nRegCop,08] += aSrvc[nCont,09] // Valor Srv

Next nCont

If Empty(aSitOsv)
	AADD( aSitOsv , Array(10) )
	nRegCop := Len(aSitOsv)
	aSitOsv[nRegCop,01] := .t.
	aSitOsv[nRegCop,02] := ""	// Tipo de Tempo
	aSitOsv[nRegCop,03] := ""	// Cliente
	aSitOsv[nRegCop,04] := ""
	aSitOsv[nRegCop,05] := 0
	aSitOsv[nRegCop,06] := 0
	aSitOsv[nRegCop,07] := 0
	aSitOsv[nRegCop,08] := 0
	aSitOsv[nRegCop,09] := ""	// Loja
	aSitOsv[nRegCop,10] := ""	// Liberacao de Tipo de Tempo
EndIf

Return .t.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FS_PEDORD  ³ Autor ³ Emilton               ³ Data ³ 01/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria Vetor para listbox na tela                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Local                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION FS_PEDORD()

local ix1

If aScan(aSitOsv, { |x| x[1] } ) == 0 .or. ( Len(aSitOsv) == 1 .and. Empty(aSitOsv[1,2]) )
	Help(" ",1,"R010SEMORD")  && Nao Existe Nenhum Tipo de Tempo Selecionado
	Return .f.
EndIf


for ix1 := 1 to len(aSitOSv)
	If aSitOsv[ix1,1]
		FG_PEDORD(VO1->VO1_NUMOSV,"E",aSitOSv[ix1,2])
	EndIf
Next

Return .t.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef    ³ Autor ³ Emilton               ³ Data ³ 01/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu								                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Local                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()

Local aRotina := {	{ STR0001 ,   "AxPesqui",0,1},; //"Pesquisar"
					{ STR0002 , "OFIOR010N" ,0,2},; //"For. Normal"
					{ STR0003 , "OFIOR010E" ,0,2} } //"For. Espec."

Return aRotina
