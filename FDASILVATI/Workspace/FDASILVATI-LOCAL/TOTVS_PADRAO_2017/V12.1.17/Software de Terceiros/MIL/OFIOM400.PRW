#include "Ofiom400.ch"
#include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OFIOM400  ºAutor  ³Fabio               º Data ³  02/28/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Transferencia de pecas e servicos entre OS.                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOM400()

Private oOk     := LoadBitmap( GetResources(), "LBOK" )
Private oNo     := LoadBitmap( GetResources(), "LBNO" )
Private aVetCampos := {}, aAltera := {}
Private aHeader := {}, aSrv := {}
Private cOSOrigem := Space(8), cOSDestino := Space(8)
Private nOpc := 4, nOpcG := 4
Private lPecas := .f.
Private lSrv   := .f.

aRotina := { { "" ,"" , 0 , 1},;
{ "" ,"" , 0 , 2},;
{ "" ,"" , 0 , 3},;
{ "" ,"" , 0 , 4},;
{ "" ,"" , 0 , 5},;
{ "" ,"" , 0 , 6}}

// Cria Arquivo de Trabalho Pecas
aVetCampos := {}
aadd(aVetCampos,{ "PEC_TIPTEM" , "C" , 4  , 0 })  // Tipo de tempo
aadd(aVetCampos,{ "PEC_CODCLI" , "C" , 6  , 0 })  // Codigo do Cliente
aadd(aVetCampos,{ "PEC_LOJCLI" , "C" , 2  , 0 })  // Loja do Cliente
aadd(aVetCampos,{ "PEC_GRUITE" , "C" , 4  , 0 })  // Grupo
aadd(aVetCampos,{ "PEC_CODIGO" , "C" , 27 , 0 })  // codigo
aadd(aVetCampos,{ "PEC_DESCRI" , "C" , 30 , 0 })  // Descricao
aadd(aVetCampos,{ "PEC_QTDREQ" , "N" , 8  , 2 })  // Quantidade Requisitada
aadd(aVetCampos,{ "PEC_QTDITE" , "N" , 8  , 2 })  // Quantidade
aadd(aVetCampos,{ "PEC_FLAG"   , "L" , 1  , 0 })  // Valida se esta excluido

If ( "PEC" $ cFOPENed )
	DbSelectArea("PEC")
	PEC->(DbCloseArea())
EndIf

cArqPec := CriaTrab(aVetCampos, .T.)   // Cria arquivo de trabalho

DbUseArea( .T.,, cArqPec , "PEC", .f. , .f. )

// Cria registro em branco
RecLock("PEC",.T.)
MsUnLock()

// Cria vetor da Msgetdb Pecas
AADD(aHeader , { TRIM(STR0001)  , "PEC_TIPTEM", "@!S4" 					   ,	4 , 0 , "" , "" , "C" , "PEC" , "V" } ) //"Tp Tempo"
AADD(aHeader , { TRIM(STR0002)	, "PEC_CODCLI", "@!" 						,	6 , 0 , "" , "" , "C" , "PEC" , "V" } ) //"Codigo cliente"
AADD(aHeader , { TRIM(STR0003)  	, "PEC_LOJCLI", "@!" 						,	2 , 0 , "" , "" , "C" , "PEC" , "V" } ) //"Loja"
AADD(aHeader , { TRIM(STR0004) 	, "PEC_GRUITE", "@!" 						,	4 , 0 , "" , "" , "C" , "PEC" , "V" } ) //"Grupo"
AADD(aHeader , { TRIM(STR0005)  	, "PEC_CODIGO", "@!S20" 					,	27, 0 , "" , "" , "C" , "PEC" , "V" } ) //"Codigo"
AADD(aHeader , { TRIM(STR0006)	, "PEC_DESCRI", "@!" 						,	15, 0 , "" , "" , "C" , "PEC" , "V" } ) //"Descricao"
AADD(aHeader , { TRIM(STR0007) 	, "PEC_QTDREQ", "@E 99999.99" 			,	8 , 2 , "" , "" , "N" , "PEC" , "V" } )  //"Quantidade Requisitada"
AADD(aHeader , { TRIM(STR0008)	, "PEC_QTDITE", "@E 99999.99" 			,	8 , 2 , "" , "" , "N" , "PEC" , "V" } )  //"Quantidade"

// Monta campos que serao alterados.
Aadd( aAltera , "PEC_QTDITE" )

If Len(aSrv) == 0
	Aadd( aSrv, { .f., "","","","","" })
EndIf

DEFINE MSDIALOG oDlg400 FROM 001,000 TO 033,080 TITLE STR0009 OF oMainWnd

@ 007,004 SAY STR0010 OF oDlg400 PIXEL COLOR CLR_BLUE
@ 006,035 MSGET oOSOrigem VAR cOSOrigem PICTURE "@!" F3 "VO1" VALID FS_VALOSV(1) OF oDlg400 PIXEL COLOR CLR_BLACK

@ 028,004 SAY STR0011 OF oDlg400 PIXEL COLOR CLR_BLUE
@ 027,035 MSGET oOSDestino VAR cOSDestino PICTURE "@!" F3 "VO1" VALID FS_VALOSV(2) OF oDlg400 PIXEL COLOR CLR_BLACK

DEFINE SBUTTON oBtOK     FROM 006,284 TYPE 1  ACTION ( If(FS_GRVTRANS(),oDlg400:End(),.f.) ) ENABLE OF oDlg400
DEFINE SBUTTON oBtCancel FROM 018,284 TYPE 2  ACTION ( oDlg400:End() ) ENABLE OF oDlg400

@ 055,001 FOLDER oFolder SIZE 316,185 OF oDlg400 PROMPTS STR0012,STR0013 PIXEL
// Abas do Folder
FG_INIFOLDER("oFolder")

// Lista Pecas
@ 001, 006 CHECKBOX oRPecas VAR lPecas PROMPT STR0014 OF oFolder:aDialogs[1] ON CLICK ( FS_TIKSTRU("1") , oLbaPec:oBrowse:Refresh() ) SIZE 40,10 PIXEL

DbSelectArea("PEC")
oLbaPec := MSGetDB():New(010, 003, 170 , 312, 6,"AllwaysTrue()","AllwaysTrue()",,.t.,aAltera,,.t.,,"PEC","FS_OM400VAL()",,,oFolder:aDialogs[1])

// Lista Srv
@ 001, 006 CHECKBOX oRSrv VAR lSrv PROMPT STR0014 OF oFolder:aDialogs[2] ON CLICK ( FS_TIKSTRU("2") , oLbSrv:SetFocus(), oLbSrv:Refresh() ) SIZE 40,10 PIXEL

@ 010,.1 LISTBOX oLbSrv FIELDS HEADER;
OemToAnsi(""),;
OemToAnsi(STR0015),;
OemToAnsi(STR0016),;
OemToAnsi(STR0017),;
OemToAnsi(STR0018),;
OemToAnsi(STR0019);
COLSIZES 10,10,20,20,70,70;
SIZE 316,160 OF oFolder:aDialogs[2] PIXEL ON DBLCLICK FS_MARCASRV()

oLbSrv:SetArray(aSrv)
oLbSrv:bLine := { || { If( aSrv[oLbSrv:nAt,1] , oOk , oNo ) ,;
aSrv[oLbSrv:nAt,2] ,;
aSrv[oLbSrv:nAt,3] ,;
aSrv[oLbSrv:nAt,4] ,;
aSrv[oLbSrv:nAt,5] ,;
aSrv[oLbSrv:nAt,6] } }

ACTIVATE MSDIALOG oDlg400 CENTER

PEC->(DbCloseArea())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_ARQ400 ºAutor  ³Fabio               º Data ³  02/28/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega arquivo de pecas                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_ARQ400()

Local aPecas := {}, nPosPec := 0

aSrv := {}
DbSelectArea("PEC")
Zap

DbSelectArea("VO2")
DbSetOrder(1)
DbSeek( xFilial("VO2") + cOSOrigem )
Do While !Eof() .And. VO2->VO2_FILIAL+VO2->VO2_NUMOSV == xFilial("VO2") + cOSOrigem
	
	DbSelectArea("VO3")
	DbSetOrder(1)
	DbSeek( xFilial("VO3") + VO2->VO2_NOSNUM )
	Do While !Eof() .And. VO3->VO3_FILIAL+VO3->VO3_NOSNUM == xFilial("VO3") + VO2->VO2_NOSNUM
		
		DbSelectArea("SB1")
		DbSetOrder(7)
		DbSeek( xFilial("SB1") + VO3->VO3_GRUITE + VO3->VO3_CODITE )
		
		If ( Len(aPecas) == 0 .Or. ( nPosPec := Ascan(aPecas, {|x| x[1]+x[4]+x[5] == VO3->VO3_TIPTEM+VO3->VO3_GRUITE+VO3->VO3_CODITE  } ) ) == 0	 )
			Aadd( aPecas, { VO3->VO3_TIPTEM, VO3->VO3_FATPAR, VO3->VO3_LOJA, VO3->VO3_GRUITE, VO3->VO3_CODITE, SB1->B1_DESC, 0 } )
			nPosPec := Len(aPecas)
		EndIf
		
		If VO2->VO2_DEVOLU == "0"
			
			aPecas[nPosPec,7] -= VO3->VO3_QTDREQ
			
		ElseIf VO2->VO2_DEVOLU == "1"
			
			aPecas[nPosPec,7] += VO3->VO3_QTDREQ
			
		EndIf
		
		DbSelectArea("VO3")
		DbSkip()
		
	EndDo
	
	DbSelectArea("VO4")
	DbSetOrder(1)
	DbSeek( xFilial("VO4") + VO2->VO2_NOSNUM )
	Do While !Eof() .And. VO4->VO4_FILIAL+VO4->VO4_NOSNUM == xFilial("VO4") + VO2->VO2_NOSNUM
		
		If ( Len(aSrv) == 0 .Or. ( nPosSrv := Ascan(aSrv, {|x| x[2]+x[5] == VO4->VO4_TIPTEM+VO4->VO4_CODSER  } ) ) == 0	 )
			Aadd( aSrv, { .F., VO4->VO4_TIPTEM, VO4->VO4_FATPAR, VO4->VO4_LOJA, VO4->VO4_CODSER, VO6->VO6_DESSER } )
			nPosSrv := Len(aSrv)
		EndIf
		
		DbSelectArea("VO4")
		DbSkip()
		
	EndDo
	
	DbSelectArea("VO2")
	DbSkip()
	
EndDo

For nPosPec := 1 to Len(aPecas)
	
	DbSelectArea("PEC")
	If ( RecCount() == 1 .And. Empty(PEC->PEC_TIPTEM) )
		RecLock("PEC",.F.)
	Else
		RecLock("PEC",.T.)
	EndIf
	
	PEC->PEC_TIPTEM := aPecas[nPosPec,1]
	PEC->PEC_CODCLI := aPecas[nPosPec,2]
	PEC->PEC_LOJCLI := aPecas[nPosPec,3]
	PEC->PEC_GRUITE := aPecas[nPosPec,4]
	PEC->PEC_CODIGO := aPecas[nPosPec,5]
	PEC->PEC_DESCRI := aPecas[nPosPec,6]
	PEC->PEC_QTDREQ := aPecas[nPosPec,7]
	
	MsUnLock()
	
Next

If Len(aSrv) == 0
	Aadd( aSrv, { .f., "","","","","" })
EndIf

oLbSrv:SetArray(aSrv)
oLbSrv:bLine := { || { If( aSrv[oLbSrv:nAt,1] , oOk , oNo ) ,;
aSrv[oLbSrv:nAt,2] ,;
aSrv[oLbSrv:nAt,3] ,;
aSrv[oLbSrv:nAt,4] ,;
aSrv[oLbSrv:nAt,5] ,;
aSrv[oLbSrv:nAt,6] } }
oLbSrv:Refresh()
oLbaPec:oBrowse:Refresh()

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_MARCABOºAutor  ³Fabio               º Data ³  11/16/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Controla marcador de box                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Oficina                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_MARCASRV()
If FS_OM400VAL("2")
	lConsidera := .t.
	if VOI->(FieldPos("VOI_CONVOW")) > 0
		VOI->(DbSetOrder(1))
		VOI->(DbSeek( xFilial("VOI") + aSrv[oLbSrv:nAt,2] ))
		if VOI->VOI_CONVOW == "0"
			lConsidera := .f.
		endif
	endif
	DbSelectArea("VOW")
	DbSetOrder(1)
	If!( DbSeek( xFilial("VOW") + Posicione("VAI",4,xFilial("VAI")+__cUserID,"VAI_CODTEC") + aSrv[oLbSrv:nAt,2] )) .and. lConsidera
		Help(" ",1,"TPPRODUT")
	Else
		aSrv[oLbSrv:nAt,1] := !aSrv[oLbSrv:nAt,1]
		oLbSrv:Refresh()
	EndIf
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_VALOSV ºAutor  ³Fabio               º Data ³  05/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida OS                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_VALOSV(nTip)
If nTip == 1
	If !Empty(cOSOrigem)
		cOSOrigem := right(Alltrim("00000000"+cOSOrigem),8)
		oOSOrigem:Refresh()
	EndIf
Else // nTip == 2
	If !Empty(cOSDestino)
		cOSDestino := right(Alltrim("00000000"+cOSDestino),8)
		oOSDestino:Refresh()
	EndIf
EndIf
If cOSOrigem == cOSDestino
	MsgStop(STR0020,STR0021)
	Return(.f.)
EndIf
If Upper(ReadVar()) == Upper("cOSOrigem") .And. !Empty(cOSOrigem)
	If !VO1->(DbSeek(xFilial("VO1")+cOSOrigem))
		MsgStop(STR0024+CHR(13)+CHR(10)+CHR(13)+CHR(10)+cOSOrigem,STR0021)
		Return(.f.)
	EndIf
	If VO1->VO1_STATUS # "A"
		MsgStop(STR0022+VO1->VO1_NUMOSV+STR0023,STR0021)
		Return(.f.)
	EndIf
	Processa({|| FS_ARQ400() })
EndIf
If Upper(ReadVar()) == Upper("cOSDestino") .And. !Empty(cOSDestino)
	If !VO1->(DbSeek(xFilial("VO1")+cOSDestino))
		MsgStop(STR0024+CHR(13)+CHR(10)+CHR(13)+CHR(10)+cOSDestino,STR0021)
		Return(.f.)
	EndIf
	If VO1->VO1_STATUS # "A"
		MsgStop(STR0022+VO1->VO1_NUMOSV+STR0023,STR0021)
		Return(.f.)
	EndIf
EndIf
Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_GRVTRANºAutor  ³Fabio               º Data ³  05/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava a tranferencia                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_GRVTRANS()

Local nSrv := 0, nPec := 0, nCampos := 0, lRegPec := .f.
Private aHeaderSrv := {} , aHeaderIniFim := {} , aHeader := {}, aImpFatPar := {}
Private Inclui := .t., aPec := {}

// Monta aHeader's
FS_MTAHEADER()

aColsSrv    := {}
aColsIniFim := {}
aCols       := {}
aSitMec     := {}

Begin Transaction

// Estorna servico da OS Original
DbSelectArea("VO1")
DbSetOrder(1)
DbSeek( xFilial("VO1") + cOSOrigem )

DbSelectArea("VO2")
DbSetOrder(1)
If DbSeek( xFilial("VO2") + cOSOrigem + "S" )
	
	For nSrv := 1 to Len(aSrv)
		
		If aSrv[nSrv,1]
			
			DbSelectArea("VO4")
			DbSetOrder(4)
			If DbSeek( xFilial("VO4") + aSrv[nSrv,5] + VO2->VO2_NOSNUM )
				
				Aadd( aColsSrv , Array(Len(aHeaderSrv)+1) )
				
				For nCampos := 1 to Len(aHeaderSrv)
					
					If VO4->( FieldPos(aHeaderSrv[nCampos,2]) ) # 0
						
						aColsSrv[Len(aColsSrv),nCampos] := VO4->( &(aHeaderSrv[nCampos,2]) )
						
					EndIf
					
				Next
				
				aColsSrv[Len(aColsSrv), Len(aHeaderSrv)+1 ] := .T.
				
				For nCampos := 1 to Len(aHeaderSrv)
					
					If aColsSrv[Len(aColsSrv),nCampos] == NIL
						&("M->"+aHeaderSrv[nCampos,2]) := aColsSrv[Len(aColsSrv),nCampos] := CriaVar(aHeaderSrv[nCampos,2])
					EndIf
					
				Next
				
				DbSelectArea("VO4")
				Do While !Eof() .And. VO4->VO4_FILIAL+VO4->VO4_CODSER+VO4->VO4_NOSNUM == xFilial("VO4") + aSrv[nSrv,5] + VO2->VO2_NOSNUM
					
					Aadd( aColsIniFim , Array(Len(aHeaderIniFim)+1) )
					
					For nCampos := 1 to Len(aHeaderIniFim)
						
						If VO4->( FieldPos(aHeaderIniFim[nCampos,2]) ) # 0
							
							aColsIniFim[Len(aColsIniFim),nCampos] := VO4->( &(aHeaderIniFim[nCampos,2]) )
							
						EndIf
						
					Next
					
					aColsIniFim[Len(aColsIniFim), Len(aHeaderIniFim)+1 ] := .T.
					
					For nCampos := 1 to Len(aHeaderIniFim)
						
						If aColsIniFim[Len(aColsIniFim),nCampos] == NIL
							&("M->"+aHeaderIniFim[nCampos,2]) := aColsIniFim[Len(aColsIniFim),nCampos] := CriaVar(aHeaderIniFim[nCampos,2])
						EndIf
						
					Next
					
					DbSelectArea("VO4")
					DbSkip()
					
				EndDo
				
			EndIf
			
		EndIf
		
	Next
	
	If Len(aColsSrv) # 0
		FS_GRVO4()
	EndIf
	
EndIf

// Requisita servico na OS Destino
DbSelectArea("VO1")
DbSetOrder(1)
DbSeek( xFilial("VO1") + cOSDestino )

DbSelectArea("VV1")
DbSetOrder(1)
DbSeek( xFilial("VV1") + VO1->VO1_CHAINT )

For nSrv := 1 to Len(aColsSrv)
	
	aImpFatPar := {"","",""}
	FG_TIPTPFAT( aColsSrv[nSrv,FG_POSVAR("VO4_TIPTEM","aHeaderSrv")] ,"aImpFatPar[1]","aImpFatPar[2]","aImpFatPar[3]",VV1->VV1_CODMAR,, cOSDestino,.f.,)
	
	aColsSrv[nSrv,FG_POSVAR("VO4_FATPAR","aHeaderSrv")] := aImpFatPar[1]
	aColsSrv[nSrv,FG_POSVAR("VO4_LOJA"  ,"aHeaderSrv")] := aImpFatPar[2]
	aColsSrv[nSrv,FG_POSVAR("VO4_NOMCLI","aHeaderSrv")] := aImpFatPar[3]
	
	aColsSrv[nSrv,(Len(aHeaderSrv)+1)] := .F.
	
Next

For nSrv := 1 to Len(aColsIniFim)
	
	aColsIniFim[nSrv,(Len(aHeaderIniFim)+1)] := .F.
	
Next

If Len(aColsSrv) # 0
	FS_GRVO4()
EndIf


// Devolve as pecas da OS de Origem
DbSelectArea("VO1")
DbSetOrder(1)
DbSeek( xFilial("VO1") + cOSOrigem )

DbSelectArea("VV1")
DbSetOrder(1)
DbSeek( xFilial("VV1") + VO1->VO1_CHAINT )

DbSelectArea("PEC")
DbGoTop()
Do While !Eof()
	
	If !Empty( PEC->PEC_QTDITE )
		
		lRegPec := .f.
		
		DbSelectArea("VO2")
		DbSetOrder(1)
		If DbSeek( xFilial("VO2") + cOSOrigem + "P" )
			
			Do While !Eof() .And. VO2->VO2_FILIAL+VO2->VO2_NUMOSV+VO2->VO2_TIPREQ == xFilial("VO2") + cOSOrigem + "P"
				
				DbSelectArea("VO3")
				DbSetOrder(2)
				If DbSeek( xFilial("VO3") + PEC->PEC_GRUITE + PEC->PEC_CODIGO + VO2->VO2_NOSNUM )
					
					Do While !Eof() .And. VO3->VO3_FILIAL+VO3->VO3_GRUITE+VO3->VO3_CODITE+VO3->VO3_NOSNUM == xFilial("VO3") + PEC->PEC_GRUITE + PEC->PEC_CODIGO + VO2->VO2_NOSNUM
						
						If VO3->VO3_TIPTEM == PEC->PEC_TIPTEM
							
							aAdd( aPec, { VO3->VO3_TIPTEM, VO3->VO3_FATPAR, VO3->VO3_LOJA, VO3->VO3_GRUITE, VO3->VO3_CODITE, PEC->PEC_QTDITE, PEC->PEC_QTDITE, VO3->VO3_FORMUL, VO3->VO3_VALPEC , "", VO3->VO3_GRUINC, VO3->VO3_CODINC, VO3->VO3_PROREQ , .T. } )
							lRegPec := .t.
							Exit
							
						EndIf
						
						DbSelectArea("VO3")
						DbSkip()
						
					EndDo
					
				EndIf
				
				If lRegPec
					Exit
				EndIf
				
				DbSelectArea("VO2")
				DbSkip()
				
			EndDo
			
		EndIf
		
	EndIf
	
	DbSelectArea("PEC")
	DbSkip()
	
EndDo

If Len(aPec) # 0
	// Grava Pecas
	// Grava Pecas Requisitados
	FS_GRVO3( aPec , 3 )
EndIf

// Requisita peca na OS Destino
DbSelectArea("VO1")
DbSetOrder(1)
DbSeek( xFilial("VO1") + cOSDestino )

DbSelectArea("VV1")
DbSetOrder(1)
DbSeek( xFilial("VV1") + VO1->VO1_CHAINT )

For nPec := 1 to Len(aPec)
	
	aImpFatPar := {"","",""}
	FG_TIPTPFAT( aPec[nPec,1] ,"aImpFatPar[1]","aImpFatPar[2]","aImpFatPar[3]",VV1->VV1_CODMAR,, cOSDestino ,.f.,)
	
	aPec[nPec,2]                := aImpFatPar[1]
	aPec[nPec,3]                := aImpFatPar[2]
	
	aPec[nPec,Len(aPec[nPec])] := .F.
	
Next

If Len(aPec) # 0
	// Grava Pecas
	// Grava Pecas Requisitados
	FS_GRVO3( aPec , 3 )
EndIf

End Transaction

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_GRVO4  ºAutor  ³Fabio               º Data ³  07/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava Sevicos da Ordem de Servico VO4                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Oficina                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_GRVO4()

// Grava Cabecalho de Servico
IncProc( OemtoAnsi( STR0025 ) )    //"Gerando Cabecalho Ordem de Servico"

DbSelectArea("VO2")
DbSetOrder(1)
DbSeek(xFilial("VO2") + VO1->VO1_NUMOSV + "S" )

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("VO2")
Do While !Eof() .And. x3_Arquivo == "VO2"
	
	&("M->"+x3_campo) := CriaVar(x3_campo)
	
	If Alltrim(x3_campo) $ "VO2_NOSNUM"
		&( "M->"+Alltrim(x3_campo) ) := If(!VO2->(Found()),GetSxeNum("VO2",x3_campo) , VO2->VO2_NOSNUM )
		ConfirmSx8()
	EndIf
	
	DbSelectArea("SX3")
	DbSkip()
	
EndDo

If Len(aColsSrv) # 0
	
	// Grava Servicos
	FS_GRSRVs(.t.)
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_GRVO3  ºAutor  ³Microsiga           º Data ³  05/26/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_GRVO3( aItens , nOpc )

Local nPosPec := 0, lRet := .f., nCol := 0

Private aColsDReqPec := {}, aHeaderDReqPec := {}
Private aColsReqPec  := {}, aHeaderReqPec  := {}
Private aCols   := {}, aHeader := {},	cReqDev := "1"

If Len(aItens) # 0
	
	aCols   := {}
	aHeader := {}
	cReqDev := "1"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria variaveis M->????? da Enchoice                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegToMemory("VO2",.T.)
	
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("VO2")
	While !Eof().and.(x3_arquivo=="VO2")
		
		&( "M->"+Alltrim(x3_campo) ) := CriaVar(x3_campo)
		
		dbSkip()
	End
	
	RegToMemory("VO3",.T.)
	
	// Monta aHeader's Pecas
	FS_MTPECAAHEAD()
	
	For nPosPec := 1 To Len(aItens)
		
		If aItens[nPosPec,Len(aItens[nPosPec])] // Devolucao
			
			Aadd( aColsDReqPec , Array(Len(aHeader)+1) )
			If FG_POSVAR("VO3_GRUINC","aHeader") # 0
				aColsDReqPec[Len(aColsDReqPec),FG_POSVAR("VO3_GRUINC","aHeader")] := aItens[nPosPec,11]
			EndIf
			If FG_POSVAR("VO3_CODINC","aHeader") # 0
				aColsDReqPec[Len(aColsDReqPec),FG_POSVAR("VO3_CODINC","aHeader")] := aItens[nPosPec,12]
			EndIf
			aColsDReqPec[Len(aColsDReqPec),FG_POSVAR("VO3_TIPTEM","aHeader")] := aItens[nPosPec,1]
			aColsDReqPec[Len(aColsDReqPec),FG_POSVAR("VO3_FATPAR","aHeader")] := aItens[nPosPec,2]
			aColsDReqPec[Len(aColsDReqPec),FG_POSVAR("VO3_LOJA"  ,"aHeader")] := aItens[nPosPec,3]
			aColsDReqPec[Len(aColsDReqPec),FG_POSVAR("VO3_GRUITE","aHeader")] := aItens[nPosPec,4]
			aColsDReqPec[Len(aColsDReqPec),FG_POSVAR("VO3_CODITE","aHeader")] := aItens[nPosPec,5]
			aColsDReqPec[Len(aColsDReqPec),FG_POSVAR("VO3_QTDREQ","aHeader")] := aItens[nPosPec,7]
			aColsDReqPec[Len(aColsDReqPec),FG_POSVAR("VO3_PROREQ","aHeader")] := aItens[nPosPec,13]
			aColsDReqPec[Len(aColsDReqPec),FG_POSVAR("VO3_FORMUL","aHeader")] := aItens[nPosPec,8]
			aColsDReqPec[Len(aColsDReqPec),FG_POSVAR("VO3_VALPEC","aHeader")] := aItens[nPosPec,9]
			// Carrega campos NIL
			For nCol := 1 to Len(aHeader)
				If aColsDReqPec[Len(aColsDReqPec),nCol] == NIL
					aColsDReqPec[Len(aColsDReqPec),nCol] := CriaVar( aHeader[nCol,2] )
				EndIf
			Next
			aColsDReqPec[Len(aColsDReqPec),Len( aColsDReqPec[Len(aColsDReqPec)] )] := .F.
			
		Else  // Requisicao
			
			Aadd( aColsReqPec , Array(Len(aHeader)+1) )
			If FG_POSVAR("VO3_GRUINC","aHeader") # 0
				aColsReqPec[Len(aColsReqPec),FG_POSVAR("VO3_GRUINC","aHeader")] := aItens[nPosPec,11]
			EndIf
			If FG_POSVAR("VO3_CODINC","aHeader") # 0
				aColsReqPec[Len(aColsReqPec),FG_POSVAR("VO3_CODINC","aHeader")] := aItens[nPosPec,12]
			EndIf
			aColsReqPec[Len(aColsReqPec),FG_POSVAR("VO3_TIPTEM","aHeader")] := aItens[nPosPec,1]
			aColsReqPec[Len(aColsReqPec),FG_POSVAR("VO3_FATPAR","aHeader")] := aItens[nPosPec,2]
			aColsReqPec[Len(aColsReqPec),FG_POSVAR("VO3_LOJA"  ,"aHeader")] := aItens[nPosPec,3]
			aColsReqPec[Len(aColsReqPec),FG_POSVAR("VO3_GRUITE","aHeader")] := aItens[nPosPec,4]
			aColsReqPec[Len(aColsReqPec),FG_POSVAR("VO3_CODITE","aHeader")] := aItens[nPosPec,5]
			aColsReqPec[Len(aColsReqPec),FG_POSVAR("VO3_QTDREQ","aHeader")] := aItens[nPosPec,6]
			aColsReqPec[Len(aColsReqPec),FG_POSVAR("VO3_PROREQ","aHeader")] := aItens[nPosPec,13]
			aColsReqPec[Len(aColsReqPec),FG_POSVAR("VO3_FORMUL","aHeader")] := aItens[nPosPec,8]
			aColsReqPec[Len(aColsReqPec),FG_POSVAR("VO3_VALPEC","aHeader")] := aItens[nPosPec,9]
			aColsReqPec[Len(aColsReqPec),FG_POSVAR("VO3_CODCAM","aHeader")] := aItens[nPosPec,10]
			// Carrega campos NIL
			For nCol := 1 to Len(aHeader)
				If aColsReqPec[Len(aColsReqPec),nCol] == NIL
					aColsReqPec[Len(aColsReqPec),nCol] := CriaVar( aHeader[nCol,2] )
				EndIf
			Next
			aColsReqPec[Len(aColsReqPec),Len( aColsReqPec[Len(aColsReqPec)] )] := .F.
			
		EndIf
		
	Next
	
EndIf

If Len( aColsReqPeq ) # 0
	
	cReqDev := "1"
	
	aCols         := aClone(aColsReqPec)
	M->VO2_NOSNUM := GetSXENum("VO2","VO2_NOSNUM")
	ConfirmSx8()
	
	lRet := FS_GRAREQ(,,.F.)
	
	If !lRet
		
		DisarmTransaction()
		Break
		
	EndIf
	
EndIf

If Len(aColsDReqPec) # 0
	
	cReqDev := "0"
	
	aCols         := aClone(aColsDReqPec)
	M->VO2_NOSNUM := GetSXENum("VO2","VO2_NOSNUM")
	ConfirmSx8()
	
	lRet := FS_GRAREQ( aColsDReqPec , aHeader ,.F.)
	
	If !lRet
		
		DisarmTransaction()
		Break
		
	EndIf
	
EndIf

If lRet
	FS_ORDBUSCA()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_OM400VAºAutor  ³Fabio               º Data ³  05/16/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida transferencia                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_OM400VAL(cPecSrv)
Default cPecSrv := "1"
If cPecSrv == "1"
	If ( !FG_MNU( cUserName , 2 , "OFIOM020" ) )
		MsgStop(STR0026,STR0021)
		Return(.f.)
	EndIf
	If ReadVar() == "M->PEC_QTDITE"
		If M->PEC_QTDITE > 0
			lConsidera := .t.
			if VOI->(FieldPos("VOI_CONVOW")) > 0
				VOI->(DbSetOrder(1))
				VOI->(DbSeek( xFilial("VOI") + PEC->PEC_TIPTEM ))
				if VOI->VOI_CONVOW == "0"
					lConsidera := .f.
				endif
			endif
			DbSelectArea("VOW")
			DbSetOrder(1)
			If!( DbSeek( xFilial("VOW") + Posicione("VAI",4,xFilial("VAI")+__cUserID,"VAI_CODTEC") + PEC->PEC_TIPTEM )) .and. lConsidera
				Help(" ",1,"TPPRODUT")
				Return(.f.)
			EndIf
		EndIf
		If ( M->PEC_QTDITE < 0 .Or. M->PEC_QTDITE > PEC->PEC_QTDREQ )
			MsgStop(STR0027,STR0021)
			Return(.f.)
		EndIf
	Else
		If lPecas
			lConsidera := .t.
			if VOI->(FieldPos("VOI_CONVOW")) > 0
				VOI->(DbSetOrder(1))
				VOI->(DbSeek( xFilial("VOI") + PEC->PEC_TIPTEM ))
				if VOI->VOI_CONVOW == "0"
					lConsidera := .f.
				endif
			endif
			DbSelectArea("VOW")
			DbSetOrder(1)
			If!( DbSeek( xFilial("VOW") + Posicione("VAI",4,xFilial("VAI")+__cUserID,"VAI_CODTEC") + PEC->PEC_TIPTEM )) .and. lConsidera
				Help(" ",1,"TPPRODUT")
				Return(.f.)
			EndIf
		EndIf
	EndIf
ElseIf cPecSrv == "2"
	If ( !FG_MNU( cUserName , 2 , "OFIOM030" ) )
		MsgStop(STR0026,STR0021)
		Return(.f.)
	EndIf
EndIf
Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_TIKSTRUºAutor  ³Fabio               º Data ³  05/16/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca todos                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_TIKSTRU(cPecSrv)

Local nRegPEC := PEC->(Recno())
Local nSrv := 0
Local lMostraMsg := .f.
Default cPecSrv := "1"

If !FS_OM400VAL(cPecSrv)
	Return
EndIf

If cPecSrv == "1"
	
	DbSelectArea("PEC")
	DbGoTop()
	Do While !Eof()
		
		RecLock("PEC",.F.)
		
		PEC->PEC_QTDITE := If( lPecas , PEC->PEC_QTDREQ , 0 )
		
		MsUnLock()
		
		DbSelectArea("PEC")
		DbSkip()
		
	EndDo
	
	DbGoTo(nRegPEC)
	
ElseIf cPecSrv == "2"
	
	For nSrv := 1 to Len(aSrv)
		If lSrv
			lConsidera := .t.
			if VOI->(FieldPos("VOI_CONVOW")) > 0
				VOI->(DbSetOrder(1))
				VOI->(DbSeek( xFilial("VOI") + aSrv[nSrv,2] ))
				if VOI->VOI_CONVOW == "0"
					lConsidera := .f.
				endif
			endif
			DbSelectArea("VOW")
			DbSetOrder(1)
			If!( DbSeek( xFilial("VOW") + Posicione("VAI",4,xFilial("VAI")+__cUserID,"VAI_CODTEC") + aSrv[nSrv,2] )) .and. lConsidera
				lMostraMsg := .t.
				aSrv[nSrv,1] := .f.
			Else
				aSrv[nSrv,1] := .t.
			EndIf
		Else
			aSrv[nSrv,1] := .f.
		EndIf
	Next
	
	If lMostraMsg
		Help(" ",1,"TPPRODUT")
	EndIf
	
	oLbSrv:SetFocus()
	oLbSrv:Refresh()
	
EndIf

Return
