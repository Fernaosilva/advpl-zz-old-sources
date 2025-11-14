// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 15     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼
#include "Ofipa910.ch"
#include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OFIPA910 ³ Autor ³  Andre                ³ Data ³ 01/12/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Substituicao de Itens Manual                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIPA910

DbSelectArea("VE9")
Private nNro    := '000001' //If(Eof() .and. Bof(),'000001',StrZero(reccount()+1,6))
Private nNro2   := FS_NUMSUB()
Private dDat    := dDataBase
Private aRotina := MenuDef()
Private cCadastro := OemToAnsi(STR0005) //"Substituicao de itens manual"
Private lGruNov := (VE9->(FieldPos("VE9_GRUNOV"))>0)

/////////////////////////////////////////////////////////////////////////////////////////////////////
// Valida se a empresa tem autorizacao para utilizar o modulo de Auto Peças                             //
/////////////////////////////////////////////////////////////////////////////////////////////////////
If !AMIIn(41) .or. !FMX_AMIIn({"OFIPA910" })
	Return()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse( 6, 1,22,75,"VE9")

DbSelectArea("SB1")
RetIndex("SB1")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SPEC910  ³ Autor ³  Andre                ³ Data ³ 01/12/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inclusao na Modelo 3 - Substituicao de Itens               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SPEC910(cAlias,nReg,nOpc)

Local   bCampo  := { |nCPO| Field(nCPO) }
Local nCntFor	:= 0
Local _ni		:= 0
Local i			:= 0

Private aCpSub1 := {}
Private aCpSub2 := {}
Private aQtdOut := {}
Private nIndex

nNro    := '000001' //If(Eof() .and. Bof(),'000001',StrZero(reccount()+1,6))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis M->????? da Enchoice                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory("VE9",.T.)
DbSelectArea("SX3")
DbSetOrder(1)

If !(Inclui)
	DbSelectArea("VE9")
	For nCntFor := 1 TO FCount()
		M->&(EVAL(bCampo,nCntFor)) := FieldGet(nCntFor)
	Next
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria aHeader e aCols da GetDados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nUsado:=0
dbSelectArea("SX3")
dbSeek("VE9")
aHeader:={}
While !Eof().And.(x3_arquivo=="VE9")
	If X3USO(x3_usado).And.cNivel>=x3_nivel.and.x3_campo$[VE9_NROSEQ#VE9_GRUITE#VE9_ITEANT#VE9_SITUAC#VE9_QTDADE#VE9_DESITE#VE9_DESGRU]// #VE9_GRUNOV]
		nUsado:=nUsado+1
		Aadd(aHeader,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal,x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context } )
		wVar := "M->"+x3_campo
		&wVar := CriaVar(x3_campo)
	EndIf
	DbSkip()
End

aCols:={Array(nUsado+1)}
aCols[1,nUsado+1]:=.F.
For _ni:=1 to nUsado
	aCols[1,_ni]:=CriaVar(aHeader[_ni,2])
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa a Modelo 3                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitulo    := OemToAnsi(STR0006) //"Substituicao de itens"
cAliasGetD := "VE9"
cLinOk     := "FS_PEGANRO(),FS_VALLIN()"
cTudOk     := "FS_VALSUB()"
cFieldOk   := "FG_MEMVAR() .and. FS_ALTCPO()"

If inclui
	nNro2 := FS_NUMSUB()
EndIf

_lRet := Mod3Pec910(cTitulo,cAliasGetD,,cLinOk,cTudOk,nOpc,nOpc,cFieldOk)

If _lRet
	
	DbSelectArea("VE9")
	If nOpc == 3
		If Len(aCpSub1) > Len(aCpSub2)
			For i:=1 to Len(aCpSub1)
				RecLock("VE9",.t.)
				FG_GRAVAR("VE9",aCols,aHeader,i)
				VE9->VE9_FILIAL := xFilial("VE9")
				VE9->VE9_NROSEQ := aCpSub1[i,1]
				VE9->VE9_DATSUB := dDat
				VE9->VE9_NROSUB := nNro2
				VE9->VE9_GRUITE := aCpSub1[i,2]
				VE9->VE9_ITEANT := aCpSub1[i,3]
				VE9->VE9_ITENOV := aCpSub2[1,3]
				VE9->VE9_QTDADE := aCpSub1[i,5]
				VE9->VE9_QTDSUB := aQtdOut[i,2]
				If FieldPos("VE9_SEGMEN") > 0
					VE9->VE9_SEGMEN := "04"//Substituicao manual - Rubens
				EndIf
				If lGruNov
					VE9->VE9_GRUNOV := aCpSub2[i,2]
				endif
				MsUnlock()
			Next
			DbSelectArea("SB1")
			DbSetOrder(7)
			If DbSeek(xFilial("SB1")+aCpSub1[1,2]+aCpSub1[1,3])
				RecLock("SB1",.f.)
				SB1->B1_DATASUB := dDat
				MsUnlock()
			EndIf
		ElseIf Len(aCpSub1) < Len(aCpSub2)
			For i:=1 to Len(aCpSub2)
				RecLock("VE9",.t.)
				FG_GRAVAR("VE9",aCols,aHeader,i)
				VE9->VE9_FILIAL := xFilial("VE9")
				VE9->VE9_NROSEQ := aCpSub2[i,1]
				VE9->VE9_DATSUB := dDat
				VE9->VE9_NROSUB := nNro2
				VE9->VE9_GRUITE := aCpSub2[i,2]
				VE9->VE9_ITEANT := aCpSub1[1,3]
				VE9->VE9_ITENOV := aCpSub2[i,3]
				VE9->VE9_QTDADE := aCpSub2[i,5]
				VE9->VE9_QTDSUB := aQtdOut[1,2]
				If FieldPos("VE9_SEGMEN") > 0
					VE9->VE9_SEGMEN := "04"//Substituicao manual - Rubens
				EndIf
				If lGruNov
					VE9->VE9_GRUNOV := aCpSub2[i,2]
				endif
				MsUnlock()
			Next
			DbSelectArea("SB1")
			DbSetOrder(7)
			If DbSeek(xFilial("SB1")+aCpSub2[1,2]+aCpSub1[1,3])
				RecLock("SB1",.f.)
				SB1->B1_DATASUB := dDat
				MsUnlock()
			EndIf
		Else
			RecLock("VE9",.t.)
			FG_GRAVAR("VE9",aCols,aHeader,1)
			VE9->VE9_FILIAL := xFilial("VE9")
			VE9->VE9_NROSEQ := aCpSub1[1,1]
			VE9->VE9_DATSUB := dDat
			VE9->VE9_NROSUB := nNro2
			VE9->VE9_GRUITE := aCpSub1[1,2]
			VE9->VE9_ITEANT := aCpSub1[1,3]
			VE9->VE9_ITENOV := aCpSub2[1,3]
			VE9->VE9_QTDADE := aCpSub2[1,5]
			VE9->VE9_QTDSUB := aQtdOut[1,2]
			If FieldPos("VE9_SEGMEN") > 0
				VE9->VE9_SEGMEN := "04"//Substituicao manual - Rubens
			EndIf 
			If lGruNov
				VE9->VE9_GRUNOV := aCpSub2[1,2]
			endif
			MsUnlock()
			DbSelectArea("SB1")
			DbSetOrder(7)
			If DbSeek(xFilial("SB1")+aCpSub1[1,2]+aCpSub1[1,3])
				RecLock("SB1",.f.)
				SB1->B1_DATASUB := dDat
				MsUnlock()
			EndIf
		EndIf
	EndIf
EndIf
//
If ExistBlock("OPA910DINC")
	ExecBlock("OPA910DINC",.f.,.f.)
EndIf
//
nNro2 := FS_NumSub()

Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MOD3PEC910³ Autor ³  Andre                ³ Data ³ 01/12/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Modelo 3                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Mod3Pec910(cTitulo,cAlias2,aMyEncho,cLinOk,cTudoOk,nOpcE,nOpcG,cFieldOk,lVirtual,nLinhas,aAltEnchoice,nFreeze)
//variaveis controle de janela
Local aObjects := {} , aPosObj := {} , aPosObjApon := {} , aInfo := {}
Local aSizeAut := MsAdvSize(.T.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local nCntFor := 0
////////////////////////////////////////////////////////////////////////////////////////////

Local lRet, nOpca := 0,cSaveMenuh,nReg:=("VE9")->(Recno()),oDlg

Private Altera:=.t.,Inclui:=.t.,lRefresh:=.t.,aTELA:=Array(0,0),aGets:=Array(0),;
bCampo:={|nCPO|Field(nCPO)},nPosAnt:=9999,nColAnt:=9999
Private cSavScrVT,cSavScrVP,cSavScrHT,cSavScrHP,CurLen,nPosAtu:=0

nOpcE := If(nOpcE==Nil,3,nOpcE)
nOpcG := If(nOpcG==Nil,3,nOpcG)

lVirtual := IIf(lVirtual==Nil,.F.,lVirtual)
nLinhas  := 2 //IIf(nLinhas==Nil,99,nLinhas) - limitado aguardando deficicao da rotina
dDat     := dDataBase

// Configura os tamanhos dos objetos
aObjects := {}
AAdd( aObjects, { 05, 15 , .T., .F. } )  //Cabecalho
AAdd( aObjects, { 1, 10, .T. , .T. } )  //list box superior
//AAdd( aObjects, { 1, 10, .T. , .T. } )  //list box superior
//AAdd( aObjects, { 10, 10, .T. , .F. } )  //list box inferior
//tamanho para resolucao 1024*768
//aSizeAut[3]:= 508
//aSizeAut[5]:= 1016
// Fator de reducao de 0.8
//for nCntFor := 1 to Len(aSizeAut)
//	aSizeAut[nCntFor] := INT(aSizeAut[nCntFor] * 0.8)
//next

aInfo := {aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
aPosObj := MsObjSize (aInfo, aObjects,.F.)

DEFINE MSDIALOG oDlg TITLE cTitulo From aSizeAut[7],000 to aSizeAut[6],aSizeAut[5] of oMainWnd PIXEL

@ aPosObj[1,1]+003, 007 SAY STR0007 OF oDlg PIXEL //"Numero"
@ aPosObj[1,1]+002, 035 MSGET oNro VAR nNro2 PICTURE "9999999999" SIZE 40,4  OF oDlg PIXEL  COLOR CLR_BLUE WHEN .F.

@ aPosObj[1,1]+003, 089 SAY STR0008 OF oDlg PIXEL //"Data"
@ aPosObj[1,1]+002, 112 MSGET oDat VAR dDat PICTURE "@D" SIZE 40,4  OF oDlg PIXEL  COLOR CLR_BLUE When .f.

oGetDados  := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcG,cLinOk,cTudoOk,"",.T.,,nFreeze,,nLinhas,cFieldOk)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca:=1,If(FS_VALLIN().and.oGetDados:TudoOk(),oDlg:End(),nOpca := 0)},{||nOpca:=0,oDlg:End()})

If nOpca == 1
	wReturn := .t.
Else
	wReturn := .f.
EndIf

Return(wReturn)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FS_PEGANRO ³ Autor ³  Andre              ³ Data ³ 01/12/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pega numero.										          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_PEGANRO()

// nNro := StrZero(val(nNro)+1,6)

nNro := StrZero(Len(aCols)+1,6)

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FS_NUMSUB ³ Autor ³  Andre               ³ Data ³ 01/12/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pega maior numero.								          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_NUMSUB()
//Local i := 0
Local cQryAlias := "SQLVE9"
Local cQuery    := ""

Private lMsHelpAuto := .t., lMsFinalAuto := .f.

cQuery := "SELECT MAX(VE9.VE9_NROSUB) AS NMAXVAL FROM "+RetSqlName("VE9")+" VE9"
//
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQryAlias , .F., .T. )
//
nRetSub :=	StrZero(val( (cQryAlias)->(NMAXVAL)) + 1,10)
//
( cQryAlias )->( dbCloseArea() )

DbSelectArea("VE9")
DbSetOrder(1)
Return(nRetSub)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FS_VALSUB ³ Autor ³  Andre               ³ Data ³ 01/12/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Substituicao do item.    						          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_VALSUB(lExclui)
Local nOpca := 0
Local wCampo
Local a1 := 0  //Substituido
Local a2 := 0  //substituto
Local cTexto
Local aSaldos
Local i := 0
Local i_ := 0
Local nwnk := 0

aCpSub1 := {}
aCpSub2 := {}

If lExclui == Nil
	lExclui := .f.
EndIf

wCampo := {}
aadd(wCampo,aCols[1,FG_POSVAR("VE9_GRUITE")])
If !lGruNov
	For i:=1 to Len(aCols)
		If !aCols[i,Len(aCols[i])]
			If ascan(wCampo,aCols[i,FG_POSVAR("VE9_GRUITE")]) == 0
				MsgInfo(STR0009,STR0010) //"Grupo do item tem que ser igual..."###"Atencao"
				Return .f.
			EndIf
		EndIf
	Next
endif
wCampo := {}
For i:=1 to Len(aCols)
	If !aCols[i,Len(aCols[i])]
		If ascan(wCampo,aCols[i,FG_POSVAR("VE9_ITEANT")]) == 0
			aadd(wCampo,aCols[i,FG_POSVAR("VE9_ITEANT")])
		Else
			MsgInfo(STR0011,STR0010) //"Item duplicado..."###"Atencao"
			Return .f.
		EndIf
	EndIf
Next

For i:=1 to Len(aCols)
	If !aCols[i,Len(aCols[i])]
		If aCols[i,FG_POSVAR("VE9_SITUAC")] == "1"
			aadd(aCpSub1,{aCols[i,FG_POSVAR("VE9_NROSEQ")],aCols[i,FG_POSVAR("VE9_GRUITE")],aCols[i,FG_POSVAR("VE9_ITEANT")],aCols[i,FG_POSVAR("VE9_SITUAC")],aCols[i,FG_POSVAR("VE9_QTDADE")],aCols[i,FG_POSVAR("VE9_DESITE")],aCols[i,FG_POSVAR("VE9_DESGRU")]})
			a1++
		Else
			aadd(aCpSub2,{aCols[i,FG_POSVAR("VE9_NROSEQ")],aCols[i,FG_POSVAR("VE9_GRUITE")],aCols[i,FG_POSVAR("VE9_ITEANT")],aCols[i,FG_POSVAR("VE9_SITUAC")],aCols[i,FG_POSVAR("VE9_QTDADE")],aCols[i,FG_POSVAR("VE9_DESITE")],aCols[i,FG_POSVAR("VE9_DESGRU")]})
			a2++
		EndIf
	EndIf
Next

If a1 # 1
	If a2 # 1
		MsgInfo(STR0012,STR0010) //"Itens com Situacao informada incorreta..."###"Atencao"
		Return .f.
	EndIf
EndIf

If (a1 == 0) .or. (a2 == 0)
	MsgInfo(STR0013,STR0010) //"Informar item substituido e item substituto..."###"Atencao"
	Return .f.
EndIf

aSaldos := {}
nQtdCP1 := 0
For i_ := 1 to Len(aCpSub1)
	DbSelectArea("SB1")
	DbSetOrder(7)
	DbSeek(xFilial("SB1")+aCpSub1[i_,2]+aCpSub1[i_,3])
	DbSelectArea("SB2")
	DbSetOrder(1)
	If DbSeek(xFilial("SB2")+SB1->(B1_COD+SB1->B1_LOCPAD))
		nQtd := SaldoSb2()
	Else
		nQtd := 0
	Endif
	nQtdCP1 += nQtd
	aadd(aSaldos,{SB1->B1_GRUPO +" "+SB1->B1_CODITE+" - "+SB1->B1_DESC,SB1->B1_LOCPAD,nQtd})
Next
nQtdCP2 := 0
For i_ := 1 to Len(aCpSub2)
	DbSelectArea("SB1")
	DbSetOrder(7)
	DbSeek(xFilial("SB1")+aCpSub2[i_,2]+aCpSub2[i_,3])
	DbSelectArea("SB2")
	DbSetOrder(1)
	nQtdCP2 += aCpSub2[i_,5]
	If DbSeek(xFilial("SB2")+SB1->(B1_COD+SB1->B1_LOCPAD))
		nQtd := SaldoSb2()
	Else
		nQtd := 0
	Endif
	aadd(aSaldos,{SB1->B1_GRUPO +" "+SB1->B1_CODITE+" - "+SB1->B1_DESC,SB1->B1_LOCPAD,nQtd})
Next
If nQtdCP1 < nQtdCP2
	MsgInfo(STR0036,STR0010)  //A quantidade total a subistituir e maior que a quantidade disponivel no item # Atencao
Endif
//Mostra os Saldos de Cada Item Substituido na Tela

DEFINE MSDIALOG oDlg TITLE STR0014 From 9,15 to 31,95	of oMainWnd //"Saldos"

@ 014,000 LISTBOX oLbxIte FIELDS HEADER ;
OemToAnsi(STR0015),;  //"Item"
OemToAnsi(STR0016),; //"Almoxarifado"
OemToAnsi(STR0017); //"Quantidade"
COLSIZES 50,50,30 SIZE 314,154 OF oDlg PIXEL

oLbxIte:SetArray(aSaldos)
oLbxIte:bLine := { || { aSaldos[oLbxIte:nAt,1],;
aSaldos[oLbxIte:nAt,2],;
aSaldos[oLbxIte:nAt,3]}}

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca:=1,oDlg:End()},{||nOpca:=0,oDlg:End()}) CENTER
If nQtdCP1 < nQtdCP2
	MsgStop(STR0037,STR0010)//Nao sera possivel concluir a substituicao # Atencao
	Return .f.
Endif
If !lExclui
	cTexto := OemToAnsi(STR0018) //"Confirma substituicao?"
Else
	cTexto := OemToAnsi(STR0019) //"Confirma cancelamento da substituicao?"
EndIf
If nOpca  # 1
	Return (.f.)
EndIf

If !MsgYesNo(cTexto,OemToAnsi(STR0010)) //"Atencao"
	Return (.f.)
EndIf

//Integracao
lMsErroAuto := .f.
lMsHelpAuto := .t.

Begin Transaction

aMovto1 := {}

If a1 == 1 .and. a2 == 1
	
	DbSelectArea("SB1")
	DbSetOrder(7)
	If DbSeek(xFilial("SB1")+aCpSub1[1,2]+aCpSub1[1,3])
		DbSelectArea("SB5")
		DbSetOrder(1)
		DbSeek(xFilial("SB5")+SB1->B1_COD)
		DbSelectArea("SB1")
		
		If !lExclui
			aadd(aQtdOut,{SB1->B1_COD,aCpSub1[1,5]})
		EndIf
		
		nQtdade := 0
		cTipo1  := GetMv("MV_SAIDA")
		cTipo2  := GetMv("MV_ENTRADA")
		If !lExclui
			nQtdade := aCpSub2[1,5] // tirar as pecas deste
		Else
			cTipo1  := GetMv("MV_ENTRADA")
			cTipo2  := GetMv("MV_SAIDA")
			nQtdade := aCpSub2[1,5]
		EndIf
		If nQtdade > 0
			aMovto := {{"D3_TM"	    		,cTipo1           	,NIL},;
			{"D3_COD"   	,SB1->B1_COD	    ,NIL},;
			{"D3_UM"	    ,SB1->B1_UM	     	,NIL},;
			{"D3_QUANT"  	,nQtdade           	,NIL},;
			{"D3_LOCAL"  	,SB1->B1_LOCPAD	  	,NIL},;
			{"D3_LOCALIZ"	,FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2")	,NIL},;
			{"D3_EMISSAO"	,dDat     	        ,NIL}}
			DbSetOrder(1)
			If lExclui
				MSExecAuto({|x| MATA240(x)},aMovto,5)
			Else
				MSExecAuto({|x| MATA240(x)},aMovto)
			EndIf
		EndIf
	Endif
	If lMsErroAuto
		DisarmTransaction()
		Break
	EndIf
	
	DbSelectArea("SB1")
	DbSetOrder(7)
	If DbSeek(xFilial("SB1")+aCpSub2[1,2]+aCpSub2[1,3])
		DbSelectArea("SB5")
		DbSetOrder(1)
		DbSeek(xFilial("SB5")+SB1->B1_COD)
		DbSelectArea("SB1")
		If nQtdade > 0
			aMovto := {{"D3_TM"     ,cTipo2              ,NIL},;
			{"D3_COD"    ,SB1->B1_COD	        ,NIL},;
			{"D3_UM"     ,SB1->B1_UM		     ,NIL},;
			{"D3_QUANT"  ,nQtdade              ,NIL},;
			{"D3_LOCAL"  ,SB1->B1_LOCPAD      ,NIL},;
			{"D3_LOCALIZ",FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2")     ,NIL},;
			{"D3_EMISSAO",dDat     	           ,NIL}}
			DbSetOrder(1)
			If lExclui
				MSExecAuto({|x| MATA240(x)},aMovto,5)
			Else
				MSExecAuto({|x| MATA240(x)},aMovto)
			EndIf
		Endif
		If lExclui
			DbselectArea("SB1")
			Reclock("SB1",.F.)
			SB1->B1_DATASUB := cTod("")
			MsUnLock()
		Endif
	EndIf
	
	If lMsErroAuto
		DisarmTransaction()
		Break
	EndIf
	
ElseIf a1 == 1 .and. a2 > 1
	
	DbSelectArea("SB1")
	DbSetOrder(7)
	nQtd := 0
	For nwnk := 1 to Len(aCpSub2)
		nQtd += aCpSub2[nwnk,5]
	Next
	
	If DbSeek(xFilial("SB1")+aCpSub1[1,2]+aCpSub1[1,3])
		DbSelectArea("SB5")
		DbSetOrder(1)
		DbSeek(xFilial("SB5")+SB1->B1_COD)
		DbSelectArea("SB1")
		
		If !lExclui
			aadd(aQtdOut,{SB1->B1_COD,nQTd})
		EndIf
		
		nQtdade := 0
		cTipo1  := GetMv("MV_SAIDA")
		cTipo2  := GetMv("MV_ENTRADA")
		If !lExclui
			nQtdade := nQTd
		Else
			cTipo1  := GetMv("MV_ENTRADA")
			cTipo2  := GetMv("MV_SAIDA")
			nQtdade := nQtd
		EndIf
		If nQtdade > 0
			aMovto := {{"D3_TM"	    ,cTipo1           ,NIL},;
			{"D3_COD"    ,SB1->B1_COD	     ,NIL},;
			{"D3_UM"	    ,SB1->B1_UM	     ,NIL},;
			{"D3_QUANT"  ,nQtdade           ,NIL},;
			{"D3_LOCAL"  ,SB1->B1_LOCPAD	  ,NIL},;
			{"D3_LOCALIZ",FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2")  ,NIL},;
			{"D3_EMISSAO",dDat     	        ,NIL}}
			DbSetOrder(1)
			If lExclui
				MSExecAuto({|x| MATA240(x)},aMovto,5)
			Else
				MSExecAuto({|x| MATA240(x)},aMovto)
			EndIf
		Endif
		If lExclui
			DbselectArea("SB1")
			Reclock("SB1",.F.)
			SB1->B1_DATASUB := cTod("")
			MsUnLock()
		Endif
		
		
	EndIf
	
	If lMsErroAuto
		DisarmTransaction()
		Break
	EndIf
	
	For i:=1 to Len(aCpSub2)
		nQtdIte := aCpSub2[i,5]
		DbSelectArea("SB1")
		DbSetOrder(7)
		If DbSeek(xFilial("SB1")+aCpSub2[i,2]+aCpSub2[i,3])
			DbSelectArea("SB5")
			DbSetOrder(1)
			DbSeek(xFilial("SB5")+SB1->B1_COD)
			DbSelectArea("SB1")
			If nQtdIte > 0
				aMovto := {{"D3_TM"     ,cTipo2              ,NIL},;
				{"D3_COD"	  ,SB1->B1_COD	        ,NIL},;
				{"D3_UM"	  ,SB1->B1_UM		     ,NIL},;
				{"D3_QUANT"  ,nQtdIte            ,NIL},;
				{"D3_LOCAL"  ,SB1->B1_LOCPAD     ,NIL},;
				{"D3_LOCALIZ",FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2")    ,NIL},;
				{"D3_EMISSAO",dDat     	        ,NIL}}
				DbSetOrder(1)
				If lExclui
					MSExecAuto({|x| MATA240(x)},aMovto,5)
				Else
					MSExecAuto({|x| MATA240(x)},aMovto)
				EndIf
			Endif
		EndIf
		
		If lMsErroAuto
			DisarmTransaction()
			Break
		EndIf
	Next
	
Else
	
	aCp1 := aClone(aCpSub1)
	aSld := aClone(aSaldos)
	nQtd := 0
	
	If !lExclui
		
		While .t.
			lOk := .t.
			For i:=1 to Len(aCp1)
				If aCp1[i,5] > aSld[i,3]
					lOk := .f.
				EndIf
			Next
			If lOk
				nQtd++
				For i:=1 to Len(aCp1)
					aSld[i,3] := aSld[i,3] - aCp1[i,5]
				Next
			Else
				Exit
			EndIf
		Enddo
		
		aRest := {}
		
		For i_ := 1 to Len(aCpSub1)
			DbSelectArea("SB1")
			DbSetOrder(7)
			DbSeek(xFilial("SB1")+aCpSub1[i_,2]+aCpSub1[i_,3])
			DbSelectArea("SB2")
			DbSetOrder(1)
			DbSeek(xFilial("SB2")+SB1->B1_LOCPAD)
			aadd(aRest,{SB1->B1_GRUPO +" "+SB1->B1_CODITE+" - "+SB1->B1_DESC,SB1->B1_LOCPAD,aCpSub1[i_,5]})
		Next
		
		DEFINE MSDIALOG oDlg TITLE STR0020 From 9,15 to 31,95	of oMainWnd //"Saldos Restantes"
		
		@ 015,001 LISTBOX oLbxIte FIELDS HEADER ;
		OemToAnsi(STR0015),; //"Item"
		OemToAnsi(STR0016),; //"Almoxarifado"
		OemToAnsi(STR0021); //"Quantidade Restante"
		COLSIZES 50,50,30 SIZE 314,140 OF oDlg PIXEL
		
		oLbxIte:SetArray(aRest)
		oLbxIte:bLine := { || { aRest[oLbxIte:nAt,1],;
		aRest[oLbxIte:nAt,2],;
		aRest[oLbxIte:nAt,3]}}
		
		@ 156, 001 Say STR0022 + Str(nQtd) SIZE 290,08 OF oDlg PIXEL COLOR CLR_BLUE //"Qtdade de itens que poderao ser montados ..: " //"Qtdade de itens que poderao ser montados ..: "
		
		ACTIVATE MSDIALOG oDlg CENTER ON INIT EnchoiceBar(oDlg,{||nOpca:=1,If(oGetDados:TudoOk(),oDlg:End(),nOpca := 0)},{||oDlg:End()})
		
		If nQtd == 0
			Return(.t.)
		EndIf
		
	Else
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quantidade de itens a voltar p/ a original         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nQtd := aQtdOut[1,1] / aCp1[1,5]
		
	EndIf
	
	For i:=1 to Len(aCpSub1)
		
		cTipo1  := GetMv("MV_SAIDA")
		cTipo2  := GetMv("MV_ENTRADA")
		If lExclui
			cTipo1  := GetMv("MV_ENTRADA")
			cTipo2  := GetMv("MV_SAIDA")
		EndIf
		
		If !lExclui
			nQtdIte := aSaldos[i,3] - aRest[i,3]
		Else
			nQtdIte := aQtdOut[i,1]
		EndIf
		
		DbSelectArea("SB1")
		DbSetOrder(7)
		If DbSeek(xFilial("SB1")+aCpSub1[i,2]+aCpSub1[i,3])
			DbSelectArea("SB5")
			DbSetOrder(1)
			DbSeek(xFilial("SB5")+SB1->B1_COD)
			DbSelectArea("SB1")
			If !lExclui
				aadd(aQtdOut,{SB1->B1_COD,nQtdIte})
			EndIf
			If nQtdIte > 0
				aMovto := {{"D3_TM"	  ,cTipo1            ,NIL},;
				{"D3_COD"    ,SB1->B1_COD	   ,NIL},;
				{"D3_UM"	  ,SB1->B1_UM	      ,NIL},;
				{"D3_QUANT"  ,nQtdIte         ,NIL},;
				{"D3_LOCAL"  ,SB1->B1_LOCPAD  ,NIL},;
				{"D3_LOCALIZ",FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2") ,NIL},;
				{"D3_EMISSAO",dDat            ,NIL}}
				DbSetOrder(1)
				MSExecAuto({|x| MATA240(x)},aMovto)
			Endif
		EndIf
		
		If lMsErroAuto
			DisarmTransaction()
			Break
		EndIf
		
	Next
	
	DbSelectArea("SB1")
	DbSetOrder(7)
	If DbSeek(xFilial("SB1")+aCpSub2[1,2]+aCpSub2[1,3])
		DbSelectArea("SB5")
		DbSetOrder(1)
		DbSeek(xFilial("SB5")+SB1->B1_COD)
		DbSelectArea("SB1")
		If nQtd > 0
			aMovto := {{"D3_TM"	    ,cTipo2              ,NIL},;
			{"D3_COD"    ,SB1->B1_COD		    ,NIL},;
			{"D3_UM"	    ,SB1->B1_UM		    ,NIL},;
			{"D3_QUANT"  ,nQtd                ,NIL},;
			{"D3_LOCAL"  ,SB1->B1_LOCPAD      ,NIL},;
			{"D3_LOCALIZ",FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2")     ,NIL},;
			{"D3_EMISSAO",dDat     		       ,NIL}}
			DbSetOrder(1)
			MSExecAuto({|x| MATA240(x)},aMovto)
		Endif
	EndIf
	
EndIf

If lMsErroAuto
	DisarmTransaction()
	Break
EndIf

End Transaction
lMsHelpAuto := .f.

If lMsErroAuto
	MostraErro()
	Return (.f.)
EndIf

//Faz a Redistribuicao dos itens
Processa( {|| FS_ENDERECO(lExclui) })

Return (.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FS_VALLIN ³ Autor ³  Andre               ³ Data ³ 01/12/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da linha.	    						          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_VALLIN()

If aCols[n,Len(aCols[n])]
	Return .t.
EndIf

If !lGruNov
	If aCols[1,FG_POSVAR("VE9_GRUITE")] # aCols[n,FG_POSVAR("VE9_GRUITE")]
		MsgInfo(STR0009,STR0010) //"Grupo do item tem que ser igual..."###"Atencao"
		Return .f.
	EndIf
endif

If aCols[n,fg_posvar("VE9_SITUAC")] == "1"
	If Empty(aCols[n,fg_posvar("VE9_GRUITE")])
		MsgInfo(STR0023,STR0010) //"Grupo do item deve ser informado..."###"Atencao"
		Return .f.
	ElseIf Empty(aCols[n,fg_posvar("VE9_ITEANT")])
		MsgInfo(STR0024,STR0010) //"Codigo do item deve ser informado..."###"Atencao"
		Return .f.
	Endif
ElseIf aCols[n,fg_posvar("VE9_SITUAC")] == "2"
	If Empty(aCols[n,fg_posvar("VE9_GRUITE")])
		MsgInfo(STR0023,STR0010) //"Grupo do item deve ser informado..."###"Atencao"
		Return .f.
	ElseIf Empty(aCols[n,fg_posvar("VE9_ITEANT")])
		MsgInfo(STR0024,STR0010) //"Codigo do item deve ser informado..."###"Atencao"
		Return .f.
	EndIf
Else
	If !Empty(aCols[n,fg_posvar("VE9_ITEANT")])
		MsgInfo(STR0026+aCols[n,fg_posvar("VE9_GRUITE")]+" - "+aCols[n,fg_posvar("VE9_ITEANT")]+" >>",STR0010) //"Informe a situacao do item << "###"Atencao"
	EndIf
	Return .f.
EndIf

Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_ALTCPO ³ Autor ³  Andre                ³ Data ³ 01/12/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Controla a alteracao na GetDados                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_ALTCPO()

Local	wNomeVar := ReadVar()
Local	wCodItem := &wNomeVar

If ReadVar() == "M->VE9_ITEANT"
	
	DbSelectArea("SB1")
	DbSetOrder(7)
	If DbSeek(xFilial("SB1")+M->VE9_GRUITE+wCodItem)
		If !Empty(B1_DATASUB)
			MsgInfo(STR0027,STR0028) //"Item ja foi substituido..."###"Antencao"
			Return .f.
		EndIf
	EndIf
	
	DbSelectArea("VO3")
	DbSetOrder(2)
	DbSeek(xFilial("VO3")+M->VE9_GRUITE+M->VE9_ITEANT)
	Do while !EOF() .and. xFilial("VO3") == VO3->VO3_FILIAL .and. VO3->VO3_GRUITE == M->VE9_GRUITE .and. VO3->VO3_CODITE == M->VE9_ITEANT
		
		DbSelectArea("VO2")
		DbSetOrder(2)
		DbSeek(xFilial("VO2")+VO3->VO3_NOSNUM)
		
		DbSelectArea("VO1")
		DbSetOrder(1)
		DbSeek(xFilial("VO1")+VO2->VO2_NUMOSV)
		
		If VO1->VO1_STATUS == "A"
			MsgInfo(STR0029,STR0028) //"Item esta requisitado em uma OS aberta..."###"Antencao"
			Return .f.
		EndIf
		
		DbSelectArea("VO3")
		DbSkip()
		
	Enddo
	
Elseif ReadVar()=="M->VE9_QTDADE"
	If M->VE9_QTDADE <= 0 .and. aCols[n,fg_posvar("VE9_SITUAC")] == "1"
		MsgInfo(STR0025,STR0010) //"Quantidade do item deve ser informado..."###"Atencao"
		Return .f.
	Endif
EndIf

Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ EXCL910  ³ Autor ³  Andre                ³ Data ³ 01/12/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exclui Substituicao de Itens Manual                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function EXCL910()

Local n_ := 0
Local _ni := 0
Local i := 0
Private oGetH
Private oGetD
Private oGetT
Private oDlgLayOut
Private oLbHeader
Private oLbDetail
Private oLbTrail
Private oBarHeader
Private oBarDetail
Private oBarTrail
Private aTELA[0][0],aGETS[0]
Private nHeader     := 0
Private nTree       := 0
Private oOk         := LoadBitmap( GetResources(), "LBOK" )
Private aItem       := {}
Private aQtdOut     := {}
Private aCpSub1     := {}
Private aCpSub2     := {}
Private wNroSub     := VE9_NROSUB
Private dDat        := VE9_DATSUB
Private lMsErroAuto := .f.

cTitulo := STR0006 //"Substituicao de itens"
nNro    := '000001' //If(Eof() .and. Bof(),'000001',StrZero(reccount()+1,6))

nOpca := 0

DEFINE MSDIALOG oDlg TITLE cTitulo From 9,15 to 31,95	of oMainWnd

@ 018, 002 SAY STR0007 OF oDlg PIXEL //"Numero"
@ 018, 030 MSGET oNro VAR wNroSub PICTURE "9999999999" SIZE 40,4  OF oDlg PIXEL  COLOR CLR_BLUE WHEN .F.

@ 018, 084 SAY STR0008 OF oDlg PIXEL //"Data"
@ 018, 110 MSGET oDat VAR dDat PICTURE "@D" SIZE 40,4  OF oDlg PIXEL  COLOR CLR_BLUE WHEN .F.

DbSelectArea("VE9")
DbSetOrder(2)
DbGotop()
If DbSeek(xFilial("VE9")+wNroSub)
	Do While !EOF()
		If VE9->VE9_NROSUB == wNroSub
			if !lGruNov
				aadd(aItem,{VE9_GRUITE,VE9_ITEANT,VE9_ITENOV,STR(VE9_QTDADE,7)})
			else
				aadd(aItem,{VE9_GRUITE,VE9_ITEANT,VE9_GRUNOV, VE9_ITENOV,STR(VE9_QTDADE,7)})
			endif
		Else
			Exit
		EndIf
		DbSkip()
	Enddo
Else
	aadd(aItem,{" "," "," "," "})
EndIf

if lGruNov
	@ 038, 001 LISTBOX oLbHeader2 FIELDS HEADER	OemToAnsi(STR0030),; //"Grupo item "
	OemToAnsi(STR0031),; //"Item antigo"
	OemToAnsi(STR0030),;
	OemToAnsi(STR0032),; //"Item novo  "
	OemToAnsi(STR0033); //"Quantidade "
	COLSIZES 24,48,24,48,48;
	SIZE 316,129 OF oDlg PIXEL
	
	oLbHeader2:SetArray(aItem)
	oLbHeader2:bLine := { || { aItem[oLbHeader2:nAt,1] ,;
	aItem[oLbHeader2:nAt,2] ,;
	aItem[oLbHeader2:nAt,3] ,;
	aItem[oLbHeader2:nAt,4] ,;
	aItem[oLbHeader2:nAt,5] }}
else
	@ 038, 001 LISTBOX oLbHeader2 FIELDS HEADER	OemToAnsi(STR0030),; //"Grupo item "
	OemToAnsi(STR0031),; //"Item antigo"
	OemToAnsi(STR0032),; //"Item novo  "
	OemToAnsi(STR0033); //"Quantidade "
	COLSIZES 48,48,48,48;
	SIZE 316,129 OF oDlg PIXEL
	
	oLbHeader2:SetArray(aItem)
	oLbHeader2:bLine := { || { aItem[oLbHeader2:nAt,1] ,;
	aItem[oLbHeader2:nAt,2] ,;
	aItem[oLbHeader2:nAt,3] ,;
	aItem[oLbHeader2:nAt,4] }}
endif

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca:=1,oDlg:End()},{||nOpca:=0,oDlg:End()}) CENTER

If nOpca == 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria aHeader e aCols da GetDados                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nUsado:=0
	DbSelectArea("SX3")
	DbSeek("VE9")
	aHeader:={}
	While !Eof().And.(x3_arquivo=="VE9")
		If X3USO(x3_usado).And.cNivel>=x3_nivel.and.x3_campo$[VE9_NROSEQ#VE9_GRUITE#VE9_ITEANT#VE9_SITUAC#VE9_QTDADE#VE9_DESITE#VE9_DESGRU#VE9_GRUNOV]
			nUsado:=nUsado+1
			Aadd(aHeader,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal,x3_valid,;
			x3_usado, x3_tipo, x3_arquivo, x3_context } )
			wVar := "M->"+x3_campo
			&wVar := CriaVar(x3_campo)
		EndIf
		DbSkip()
	End
	
	lKit := .f.
	cVar := " "
	nQtK := 1
	For n_:=1 to Len(aItem)
		If cVar == aItem[n_,3]
			nQtK++
			lKit := .t.
		Else
			cVar := aItem[n_,3]
		EndIf
	Next
	
	If !lKit
		aCols := {}
		For n_:=1 to Len(aItem)
			aColsTmp1 :=Array(nUsado+1)
			aColsTmp2 :=Array(nUsado+1)			
			for _ni := 1 to Len(aHeader)
				if aHeader[_ni,2] =="VE9_GRUITE" //1
					aColsTmp1[_ni] := aItem[n_,1]
					if lGruNov
						aColsTmp2[_ni] := aItem[n_,3]
					else
						aColsTmp2[_ni] := aItem[n_,1]
					endif
				elseif aHeader[_ni,2] == "VE9_ITEANT" //2
					aColsTmp1[_ni] := aItem[n_,2]
					if lGruNov
						aColsTmp2[_ni] := aItem[n_,4]
					else
						aColsTmp2[_ni] := aItem[n_,3]
					endif
				elseif aHeader[_ni,2] == "VE9_QTDADE" //4
					aColsTmp1[_ni] := VAL(IIF(lGruNov, aItem[n_,5], aItem[n_,4]))
					aColsTmp2[_ni] := VAL(IIF(lGruNov, aItem[n_,5], aItem[n_,4]))					
				elseif aHeader[_ni,2] == "VE9_SITUAC"
					aColsTmp1[_ni] := "1"
					aColsTmp2[_ni] := "2"
				endif
			next
			aAdd(aCols, aColsTmp1)
			aAdd(aCols, aColsTmp2)			
		Next
	Else
		aCols := {}
		For n_:=1 to Len(aItem)
			If n_ <= nQtK
				if lGruNov
					aadd(aCols,{StrZero(n_,3),aItem[n_,1],"","",aItem[n_,2],"","1",val(aItem[n_,4]),.F.})
				else
					aadd(aCols,{StrZero(n_,3),aItem[n_,1],"",aItem[n_,2],"","1",val(aItem[n_,4]),.F.})
				endif
				If n_ < nQtK
					Loop
				EndIf
			EndIf
			if lGruNov
				aadd(aCols,{StrZero(n_,3),aItem[n_,1],"","",aItem[n_,3],"","2",val(aItem[n_,4]),.F.})
			else
				aadd(aCols,{StrZero(n_,3),aItem[n_,1],"",aItem[n_,3],"","2",val(aItem[n_,4]),.F.})
			endif
		Next
	EndIf
	
	DbSelectArea("VE9")
	DbSetOrder(2)
	If DbSeek(xFilial("VE9")+wNroSub)
		Do While !EOF()
			If VE9->VE9_NROSUB == wNroSub
				aadd(aQtdOut,{VE9->VE9_QTDSUB})
			Else
				Exit
			EndIf
			DbSkip()
		Enddo
	EndIf
	
	If Len(aCols) == 0
		aCols:={Array(nUsado+1)}
		aCols[1,nUsado+1]:=.F.
		For _ni:=1 to nUsado
			aCols[1,_ni]:=CriaVar(aHeader[_ni,2])
		Next
	EndIf
	
	If !FS_VALSUB(.t.) //Exclui
		Return(.f.)
	EndIf
	
	If lMsErroAuto
		Return(.f.)
	EndIf
	
	DbSelectArea("VE9")
	DbSetOrder(2)
	DbGotop()
	DbSeek(xFilial("VE9")+wNroSub)
	While !eof() .and. VE9_NROSUB == wNroSub
		wRecno := Recno()
		wItem  := VE9_ITENOV
		DbSetOrder(3)
		If DbSeek(xFilial("VE9")+wItem)
			MsgStop(STR0034,STR0010) //"Item nao pode ser excluido..."###"Atencao"
			Return .f.
		EndIf
		DbGoto(wRecno)
		DbSkip()
	Enddo
	
	DbSetOrder(2)
	DbGotop()
	DbSeek(xFilial("VE9")+wNroSub)
	While !eof() .and. VE9_NROSUB == wNroSub
		RecLock("VE9",.f.,.t.)
		DbDelete()
		MsUnlock()
		DbSkip()
	Enddo
	// limpa os relacionados do kit
	For i:=1 to Len(aItem)
		DbSelectArea("SB1")
		DbSetOrder(7)
		If DbSeek(xFilial("SB1")+aItem[i,1]+aItem[i,3])
			RecLock("SB1",.f.)
			SB1->B1_DATASUB := CtoD("")
			MsUnlock()
		EndIf
	Next
	// limpa os substituidos
	For i:=1 to Len(aCpSub1)
		DbSelectArea("SB1")
		DbSetOrder(7)
		If DbSeek(xFilial("SB1")+aCpSub1[i,2]+aCpSub1[i,3])
			RecLock("SB1",.f.)
			SB1->B1_DATASUB := CtoD("")
			MsUnlock()
		EndIf
	Next
	// limpa os substitutos
	For i:=1 to Len(aCpSub2)
		DbSelectArea("SB1")
		DbSetOrder(7)
		If DbSeek(xFilial("SB1")+aCpSub2[i,2]+aCpSub2[i,3])
			RecLock("SB1",.f.)
			SB1->B1_DATASUB := CtoD("")
			MsUnlock()
		EndIf
	Next
	
EndIf

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_MOVEST ³ Autor ³  Andre                ³ Data ³ 01/12/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Movimenta Estoque                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_MOVEST(aMovto1)

aMovto2 := {}
aadd(aMovto2,{"D3_TM"      ,aMovto1[1],Nil})        //1 = TES Tipo de Entrada e Saida
aadd(aMovto2,{"D3_COD"     ,aMovto1[2],Nil})        //2 = Codigo do Item
aadd(aMovto2,{"D3_UM"      ,aMovto1[3],Nil})        //3 = Unidade
aadd(aMovto2,{"D3_QUANT"   ,aMovto1[4],Nil})        //4 = Quantidade de Item
aadd(aMovto2,{"D3_LOCAL"   ,aMovto1[5],Nil})        //5 = Local do Item
aadd(aMovto2,{"D3_EMISSAO" ,aMovto1[4],Nil})        //6 = Emissao

If aMovto1[4] > 0
	MATA240(aMovto2)
Endif

Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_MOVEST ³ Autor ³  Andre                ³ Data ³ 01/12/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Movimenta Estoque                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_CONS910()

nNro    := '000001' //If(Eof() .and. Bof(),'000001',StrZero(reccount()+1,6))

FG_CONS910()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    | FS_ENDERECO ³ Autor ³  Andre             ³ Data ³ 01/12/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Movimenta Estoque                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_ENDERECO(lExclui)

Local aSlvaRot := aClone(aRotina)
Local n_ := 0

Private lMen        := .f.
Private lMsErroAuto := .f.
Private lMsHelpAuto := .t.
Private aRotina     := { { "","", 0 , 1},;
{ "","", 0 , 2}}

// Cria Arquivo de Trabalho
aVetCampos := {}
aadd(aVetCampos,{ "TMP_PRODUT" , "C" , 15 , 0 })
aadd(aVetCampos,{ "TMP_LOCAL"  , "C" , 2  , 0 })
aadd(aVetCampos,{ "TMP_NUMSEQ" , "C" , 6  , 0 })
aadd(aVetCampos,{ "TMP_DOC" 	 , "C" , 9  , 0 })
aadd(aVetCampos,{ "TMP_LOCALI" , "C" , 15 , 0 })
aadd(aVetCampos,{ "TMP_SALDO" , "N"  , 12 , 2 })

cArqTra := CriaTrab(aVetCampos, .T.)   && Cria arquivo de trabalho

DbUseArea( .T.,, cArqTra , "TMP", .f. , .f. )

// Filtro
DbSelectArea("SDA")
cIndSDA := CriaTrab(Nil, .F.)
cChave  := IndexKey()
cCond   := "SDA->DA_SALDO > 0"        // A = OS Aberta
IndRegua("SDA",cIndSDA,cChave,,cCond,OemToAnsi(STR0035) ) //"Selecionando itens"
DbSelectArea("SDA")
nIndSDA := RetIndex("SDA")+1
#IfNDEF TOP
	DbSetIndex(cIndSDA+ordBagExt())
#ENDIf
DbSetOrder(nIndSDA)

aVet := {}
If lExclui
	aVet := aclone(aCpSub1)
Else
	aVet := aclone(aCpSub2)
EndIf

For n_ := 1 to Len(aVet)
	DbSelectArea("SB1")
	DbSetOrder(7)
	DbSeek(xFilial("SB1")+aVet[n_,2]+aVet[n_,3])
	DbSeek( xFilial("SDA")+SB1->B1_COD )
	DbSelectArea("SB5")
	DbSetOrder(1)
	If DbSeek( xFilial("SB5") + SDA->DA_PRODUTO )
		DbSelectArea("TMP")
		RecLock("TMP",	.t.)
		TMP->TMP_PRODUT  :=	SDA->DA_PRODUTO
		TMP->TMP_LOCAL   :=	SDA->DA_LOCAL
		TMP->TMP_NUMSEQ  :=	SDA->DA_NUMSEQ
		TMP->TMP_DOC     :=	SDA->DA_DOC
		TMP->TMP_LOCALI  :=	FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2")
		TMP->TMP_SALDO  :=	SDA->DA_SALDO
		MsUnLock()
	EndIf
Next

DbSelectArea("SB1")
DbSetOrder(1)

DbSelectArea("TMP")
ProcRegua( RecCount() )

Begin Transaction

DbGoTop()

Do While !Eof()
	
	If !Empty( TMP->TMP_LOCALI )
		
		IncProc( OemtoAnsi( TMP->TMP_PRODUT ) )
		
		aCAB  :={{"DA_PRODUTO", TMP->TMP_PRODUT	 , nil},;
		{"DA_LOCAL"   , TMP->TMP_LOCAL	 , nil} ,;
		{"DA_NUMSEQ"  , TMP->TMP_NUMSEQ	 , nil} ,;
		{"DA_DOC"     , TMP->TMP_DOC		 , nil} }
		
		aITENS:={{{"DB_ITEM"  , "001"     			 , nil},;
		{"DB_LOCALIZ" , TMP->TMP_LOCALI , nil},;
		{"DB_QUANT"   , TMP->TMP_SALDO	 , nil},;
		{"DB_DATA"    , dDATABASE			 , nil}}}

		MsExecAuto({|x,y|mata265(x,y)},aCab,aItens)
		
		DbSelectArea("TMP")
		RecLock("TMP",	.f. , .t.)
		DbDelete()
		MsUnLock()
	Else
		lMen := .t.
	EndIf
	
	DbSelectArea("TMP")
	DbSkip()
	
EndDo

End Transaction

If lMen
	Help("  " ,1,"LOCALIZOBR")
EndIf

DbSelectArea("SDA")
DbSetOrder(nIndSDA)

DbSelectArea("TMP")
TMP->(DbCloseArea())
aRotina := aClone(aSlvaRot)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FS_AVALEST ³ Autor ³  Andre              ³ Data ³ 01/12/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da linha.	    						          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_AVALEST()

Local lRet := .t., nwnk := 0
Local nPosSit := FG_POSVAR("VE9_SITUAC")
Local nGru    := FG_POSVAR("VE9_GRUITE")
Local nIte    := FG_POSVAR("VE9_ITEANT")
Local cItem := ""

DbSelectArea("SB1")
DbSetOrder(7)

For nwnk := 1 to Len(aCols)
	If acols[nwnk,nPosSit]=="1" .and. !aCols[nwnk,Len(aCols[nwnk])]
		cItem := aCols[nwnk,nGru]+aCols[nwnk,nIte]
		Exit
	Endif
Next
If !Empty(cItem)
	If DbSeek(xFilial("SB1")+cItem)
		DbSelectArea("SB2")
		DbSetOrder(1)
		DbSeek(xFilial("SB2")+SB1->B1_COD+SB1->B1_LOCPAD)
		nSaldo := SaldoSB2()
		if M->VE9_QTDADE > nSaldo
			MsgInfo(STR0038,STR0010) //Quantidade em estoque e menor que a informada... # Atencao!
			lRet := .f.
		Endif
	Endif
Else
	MsgStop(STR0039,STR0010) //Ainda nao foi informado o item substituido # Atencao
	lRet := .F.
Endif

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FS_AVALEST ³ Autor ³  Andre              ³ Data ³ 01/12/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Menu.				    						          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
Local aRotina := {{ STR0001 ,"axPesqui"  , 0 , 1},; //"Pesquisar"
{ STR0002 ,"FS_CONS910", 0 , 2},; //"Visualizar"
{ STR0003 ,"SPEC910"   , 0 , 3},; //"Incluir"
{ STR0004 ,"EXCL910"   , 0 , 5}}  //"Excluir"
Return aRotina
