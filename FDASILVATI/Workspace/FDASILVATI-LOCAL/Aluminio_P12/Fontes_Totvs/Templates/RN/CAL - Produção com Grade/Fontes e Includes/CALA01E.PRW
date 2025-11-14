#INCLUDE "CALA01E.ch"
#include "fivewin.ch"

/*
CALA01E.PRW
Cadastramento da Ficha Tecnica dos produtos - Combinacao de Cores
entre os Materiais e Produtos acabados
*/

Template Function CALA01E()

Local aCbxCorPA := {}, oBox, cCorPA := Space(Len(SBV->BV_CHAVE + "-" + SBV->BV_DESCRI))
Private oGrdML
Private pLAK_COMPON := 0
Private pLF0_DESCRI := 0
Private pBV_DESCRI  := 0
Private pLAK_MP     := 0
Private pLAK_CCOORD := 0
Private pB1_UM      := 0
Private pB1_DESC    := 0

CHKTEMPLATE("CAL")

cCodRef  := Left(Sb4->B4_COD, Tamp)
cTabCor  := Left(GetMv("MV_TABCOR"), 2)
aCols    := {}
aTCores  := aClone(aHeader)
aCores   := {}
aHeader  := {}

aAdd(aHeader, {"PA"          , "LAK_COMPON", "@S15", 15, 0, ".T.", " ", "C", "LF0"}) 
aAdd(aHeader, {STR0001, "LF0_DESCRI" , "@S20", 20, 0, ".F.", " ", "C", ""   }) //"Descricao PA"
aAdd(aHeader, {"MP"          , "LAK_MP"    , "@S15", 20, 0, ".T.", " ", "C", "SB1"})
aAdd(aHeader, {STR0002      , "LAK_CCOORD", "@S6" ,  6, 0, ".T.", " ", "C", "L37"}) //"Cor MP"
aAdd(aHeader, {STR0003 , "BV_DESCRI", "@S15" , 15, 0, ".F.", " ", "C", ""}) //"Descricao Cor"
aAdd(aHeader, {"UM MP"       , "B1_UM"     , "@S2" ,  2, 0, ".F.", " ", "C", ""   })
aAdd(aHeader, {STR0004, "B1_DESC"   , "@S40", 40, 0, ".F.", " ", "C", ""   }) //"Descricao MP"

pLAK_COMPON := aScan(aHeader, {|aVet| Upper(AllTrim(aVet[2])) == "LAK_COMPON"})
pLF0_DESCRI  := aScan(aHeader, {|aVet| Upper(AllTrim(aVet[2])) == "LF0_DESCRI" })
pLAK_MP     := aScan(aHeader, {|aVet| Upper(AllTrim(aVet[2])) == "LAK_MP"    })
pLAK_CCOORD := aScan(aHeader, {|aVet| Upper(AllTrim(aVet[2])) == "LAK_CCOORD"})
pBV_DESCRI  := aScan(aHeader, {|aVet| Upper(AllTrim(aVet[2])) == "BV_DESCRI"   })
pB1_UM      := aScan(aHeader, {|aVet| Upper(AllTrim(aVet[2])) == "B1_UM"     })
pB1_DESC    := aScan(aHeader, {|aVet| Upper(AllTrim(aVet[2])) == "B1_DESC"   })

DbselectArea("SB1")
DbSetorder(1)
DbSeek( xFilial("SB1") + cCodRef )
While !Eof() .And. SB1->B1_Filial == xFilial("SB1") .And. Left(SB1->B1_Cod, TamP) == cCodRef
	If Substr(SB1->B1_Cod, Tamp + 1,Taml + TamC) <> ZeroLin + ZeroCol
		DbSelectArea("SBV")
		DbSetOrder(1)
		DbSeek(xFilial("SBV") + Sb4->B4_LINHA + SubStr(SB1->B1_COD, Tamp + 1, TamL))
		If Found()
			aAdd(aCbxCorPA, SBV->BV_CHAVE + "-" + SBV->BV_DESCRI)
		Endif
	Endif
	
	DbSelectArea("SB1")
	wCod := Left(b1_cod , Tamp + Taml)
	While !eof() .and. wCod == Left(b1_cod , Tamp + Taml)
		DbSkip()
	End
End

aCols := {}
aAdd(aCols, {Space(Len(LAK->LAK_COMPON)), Space(Len(SBV->BV_DESCRI)), Space(Len(LAL->LAL_COD)), Space(6),Space(15),Space(Len(SB1->B1_UM)), Space(Len(SB1->B1_DESC)), .F.})
n := 1
DEFINE MSDIALOG DCal0012 TITLE STR0005 FROM 100, 100 TO 600, 810 OF oMainWnd PIXEL //"(( Coordenacao de Cores )) - Ligacao dos componente c/ as cores"
@ 002, 002 SAY "PA        :" + cCodRef + "-" + SB4->B4_DESC Of DCal0012 PIXEL
@ 012, 002 SAY STR0006 SIZE 100, 27 Of DCal0012 PIXEL //"Cor do PA :"
@ 011, 031 MSCOMBOBOX oBox VAR cCorPA ITEMS aCbxCorPA SIZE 145, 27 ON CHANGE Cal_MontaCor(SubStr(cCorPa, 1, At("-", cCorPa) - 1)) OF DCal0012 PIXEL
oGrdML := GRADE_ML(022, 002, 235, 355, .T., .T., "AllwaysTrue()"/*"DlgRefresh(DCal0012)"*/, 2, "T_CALA01E_OK()")
Cal_MontaCor(SubStr(cCorPa, 1, At("-", cCorPa) - 1))
DEFINE SBUTTON FROM 237, 10 TYPE 1 ACTION (fGravaC(SubStr(cCorPa, 1, At("-", cCorPa) - 1))) ENABLE OF DCal0012
DEFINE SBUTTON FROM 237, 50 TYPE 2 ACTION (DCal0012:End()) ENABLE OF DCal0012
ACTIVATE MSDIALOG DCal0012 CENTERED
aHeader := aClone(aTCores)
Return(Nil)

Static Function FGravaC(cCorPA)
Local nACols := 1, lExistLAL := .F.

Begin Transaction

//.. Gravando os Lancamentos de combinacoes de cores
dbSelectArea( "LAK")
dbSetorder(1)
dbSeek(xFilial("LAK") + PadR(cCodRef, Len(LAK->LAK_CODREF)) + cCorPA)
While ! EoF() .And. LAK->LAK_FILIAL == xFilial("LAK") .And. ;
	LAK->LAK_CODREF == PadR(cCodRef, Len(LAK->LAK_CODREF)) .And. ;
	LAK->LAK_CORCAB == cCorPA
	RecLock("LAK", .F.)
	dbDelete()
	MsUnLock()
	dbSkip()
End

For nACols := 1 To Len(aCols)
	If ! aCols[nACols, 8]
		DbSelectArea("LAL")
		DbSetOrder(1)
		DbSeek(xFilial("LAL") + PadR(cCodRef, Len(LAL->LAL_CODREF)) + aCols[nACols, pLAK_COMPON])
		While !Eof() .And.  xFilial("LAL")                                                == LAL->LAL_FILIAL .And. ;
			PadR(cCodRef, Len(LAL->LAL_CODREF))      == LAL->LAL_CODREF .And. ;
			PadR(aCols[nACols, pLAK_COMPON], Len(LAL->LAL_COMPON)) == LAL->LAL_COMPON
			
			If PadR(aCols[nACols, pLAK_MP], Len(LAL->LAL_COD)) == LAL->LAL_COD
				lExistLAL := .T.
				Exit
			Else
				lExistLAL := .F.
			EndIf
			DbSkip()
		End
		
		
		DbSelectArea("LAK")
		RecLock("LAK", .T.)
		LAK->LAK_FILIAL     := xFilial("LAK")
		LAK->LAK_CODREF := cCodRef
		LAK->LAK_CORCAB := cCorPA
		LAK->LAK_COMPON := aCols[nACols, pLAK_COMPON]
		LAK->LAK_CCOORD := aCols[nACols, pLAK_CCOORD]
		LAK->LAK_MP          := aCols[nACols, pLAK_MP]
		MsUnLock()
	Endif
Next


MsgStop(STR0007 + cCodRef + STR0008 + cCorPA + STR0009) //"Gravação do PA "###" Cor "###" concluida com sucesso..."
End Transaction
Return

Static Function Cal_MontaCor(cCorPA)
aCols := {}

DbSelectArea("LAK")
DbSetOrder(1)
DbSeek(xFilial("LAK") + cCodRef)
While !eof() .and. Left(LAK->LAK_CODREF, TamP) == cCodRef
	If LAK->LAK_CORCAB == cCorPA
		SBV->(DbSeek(xFilial("SBV")+ cTabCor + LAK->LAK_CCOORD))
		cDescrCor  := SubStr(SBV->BV_Descri,1,20)
		LF0->(DbSeek(xFilial("LF0") + LAK->LAK_COMPON))
		SB1->(Dbseek(xFilial("SB1") + LAK->LAK_MP))
		aAdd(aCols, {LAK->LAK_COMPON, LF0->LF0_DESCRI, LAK->LAK_MP, LAK->LAK_CCOORD, cDescrCor,SB1->B1_UM, SB1->B1_DESC, .F.})
	EndIf
	DbSkip()
End

If Len(aCols) = 0
	DbSelectArea( "LAL")
	DbSeek(xFilial("LAL") + cCodRef)
	While !eof() .and. cCodRef == Left(LAL_CodRef, TamP)
		SBV->(DbSeek(xFilial("SBV") +cTabCor + LAK->LAK_CCOORD))
		cDescrCor  := SubStr(SBV->BV_Descri,1,20)
		LF0->(DbSeek(xFilial("LF0") + LAL->LAL_COMPON))
		SB1->(Dbseek(xFilial("SB1") + LAL->LAL_COD))
		aAdd(aCols, {LAL->LAL_COMPON, LF0->LF0_DESCRI, LAL->LAL_COD, IIF(SB1->B1_TPGRADE == "V", Space(Len(LAK->LAK_CCOORD)), Replicate("0", TamL)), cDescrCor ,SB1->B1_UM, SB1->B1_DESC, .F.})
		DbSelectArea("LAL")
		dbSkip()
	End
	aSort( aCols,,,{ |X,Y| X[4]+X[1] < y[4]+y[1] } )
EndIf

oGrdML:oBrowse:Refresh()
Return(.T.)

Template Function CALA01E_OK()
Local lRet := .F.
If ReadVar() == "M->LAK_COMPON"
	LF0->(DbSeek(xFilial("LF0") + M->LAK_COMPON))
	IF LF0->(Found())
		aCols[n, pLF0_DESCRI] := LF0->LF0_DESCRI
		lRet := .T.
	Else
		MsgStop(STR0010) //"Componente não cadastrado..."
		lRet := .F.
	EndIf
ElseIf ReadVar() == "M->LAK_MP"
	SB1->(Dbseek(xFilial("SB1") + M->LAK_MP))
	IF SB1->(Found())
		aCols[n, pB1_UM  ] := SB1->B1_UM
		aCols[n, pB1_DESC] := SB1->B1_DESC
		lRet := .T.
	Else
		MsgStop(STR0010) //"Componente não cadastrado..."
		lRet := .F.
	EndIf
ElseIf ReadVar() == "M->LAK_CCOORD"
	SB1->(Dbseek(xFilial("SB1") + aCols[n, pLAK_MP]))
	If SB1->B1_TPGRADE == "V"
		lRet := .T.
	Else
		MsgStop(STR0011) //"Componente não possui variação de cores..."
		lRet := .F.
	EndIf
	lRet             := .F.
	cCor            := &(ReadVar())
	
	dbSelectArea("SB1")
	dbSetorder(1)
	dbSeek(xFilial("SB1")+SubStr(aCols[n,3],1,TamP)+Alltrim(cCor),.T.)
	If !  Eof() .And. SB1->B1_Filial  ==xFilial("SB1") .And. ;
		SubStr(SB1->B1_Cod,1,TamP+TamL)==SubStr(aCols[n,3],1,TamP)+Alltrim(cCor)
		lRet:= .T.
		SBV->(DbSeek(xFilial("SBV") +cTabCor+cCor))
		aCols[n,pBV_DESCRI] :=SubStr(SBV->BV_Descri,1,20)
	Endif
	
	If ! lRet
		MsgStop(STR0012) //"Cor Nao Cadastrada para esta MP"
	Endif
Else
	lRet := .T.
EndIf
oGrdML:oBrowse:Refresh()
Return(lRet)
