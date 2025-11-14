#INCLUDE "rwmake.ch"
#define GD_INSERT	1
#define GD_UPDATE	2
#define GD_DELETE	4

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TIWBtPerg º Autor ³Carlos A. Gomes Jr. º Data ³  10/25/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Botao de Perguntas relacionada.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7 - TIW - Templates de Implantacao Wizard                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function TIWBtPerg(nOpc)

Local	aEncBtn	:= {}
Local	oDlg3	, oGDLV
Local	nTop	:= 0, nBottom := 0, nLeft := 0, nRight := 0
Local	nGetd	:= 0

Private	aHeadLDX:= {}, aColsLDX := {}

If Empty(M->LDP_CLASSE)
	Aviso("Atenção","Para cadastrar as respostas, selecione uma Classe primeiro!",{"Ok"})
	Return .F.
ElseIf LDT->(DbSeek(xFilial("LDT")+M->LDP_CLASSE)) .And. LDT->LDT_PERGUN != "1"
	Aviso("Atenção","A classe "+Trim(LDT->LDT_DESCRI)+" não permite respostas. Escolha outra classe ou habilite as respostas no cadastro da mesma.",{"Ok"})
	Return .F.
EndIf

DEFINE MSDIALOG oDlg3 TITLE "Respostas" FROM 5,30 TO 25,80

aHeadLDX:= MntaHeadLDX(aHeadLDX)
AADD(aColsLDX,Array(Len(aHeadLDX)+1))

If Len(aResp) == 0
	If !Inclui
		LDX->(DbSetOrder(1))
		If LDX->(DbSeek(xFilial("LDX")+M->LDP_CODIGO))
			Do While !LDX->(EOF()) .And. M->LDP_CODIGO == LDX->LDX_CODIGO
				For nLDX := 1 To Len(aHeadLDX)
					aColsLDX[Len(aColsLDX),nLDX] := &("LDX->"+aHeadLDX[nLDX,2])
				Next
				aColsLDX[Len(aColsLDX),Len(aHeadLDX)+1] := .F.
				LDX->(DbSkip())
				If !LDX->(Eof()) .And. LDP->LDP_CODIGO == LDX->LDX_CODIGO
					AADD(aColsLDX,Array(Len(aHeadLDX)+1))
				EndIf
			EndDo
		Else
			For nLDX:= 1 To Len(aHeadLDX)
				aColsLDX[Len(aColsLDX),nLDX] := CriaVar(aHeadLDX[nLDX,2])
			Next 
			aColsLDX[Len(aColsLDX),Len(aHeadLDX)+1] := .F.
			aColsLDX[1,1]	:= "1"
		EndIf
	Else
		For nLDX:= 1 To Len(aHeadLDX)
			aColsLDX[Len(aColsLDX),nLDX] := CriaVar(aHeadLDX[nLDX,2])
		Next
		aColsLDX[Len(aColsLDX),Len(aHeadLDX)+1] := .F.
		aAdd(aColsLDX, aClone(aColsLDX[1]))
		aColsLDX[1,1]	:= "1"
		aColsLDX[1,2]	:= "Nao Utiliza"
		aColsLDX[2,1]	:= "2"
		aColsLDX[2,2]	:= "Utiliza" + Space(Len(LDX->LDX_DESCRI) - Len("Utiliza"))
	EndIf
	aAdd( aResp, aHeadLDX)
	aAdd( aResp, aColsLDX)
Else
	aColsLDX := aClone(aResp[2])
EndIf

nTop	:= 12
nLeft	:= 1
nBottom	:= __DlgHeight(oDlg3)
nRight	:= __DlgWidth(oDlg3)

If nOpc == 3 .Or. nOpc == 4
	nGetd	:= GD_UPDATE+GD_INSERT+GD_DELETE
Else
	nGetd	:= 0
EndIf

oGDLDX	:= MsNewGetDados():New(nTop,nLeft,nBottom,nRight,nGetd,,,"+LDX_SEQUEN",,,9999,,,"U_VLDDel()",oDlg3,aHeadLDX,aColsLDX)

ACTIVATE MSDIALOG oDlg3 ON INIT EnchoiceBar(oDlg3,{|| lOkResp:=.T.,aResp[2]:=aClone(oGDLDX:aCols),oDlg3:End()},{|| oDlg3:End()},,)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          ºAutor  ³ Carlos A. Gomes Jr.º Data ³  10/23/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta aHeader do LDQ                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MntaHeadLDX(aHeadLDX)

Local xAreaSX3 := SX3->(GetArea())

SX3->(DbSetOrder(1))
SX3->(DbSeek("LDX"))
Do While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == "LDX"
	
	If !x3uso(SX3->X3_USADO)
		SX3->(DbSkip())
		Loop
	EndIf
	
	Aadd(aHeadLDX,{Trim(SX3->X3_TITULO),SX3->X3_CAMPO,SX3->X3_PICTURE,			;
	SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,	;
	SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO,SX3->X3_WHEN,		;
	SX3->X3_VISUAL,SX3->X3_VLDUSER,SX3->X3_PICTVAR,SX3->X3_OBRIGAT				})
	
	SX3->(DbSkip())
	
EndDo

Return aHeadLDX
