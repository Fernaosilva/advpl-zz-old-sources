#include "protheus.ch"
Static oMeter, nAtual, nBmp, oText
Static nTotal, nMeterDif
//-----------------------------------------------------------------------//
Function Processa( bAction, cTitle ,cMsg,lAbort)

Local oDlg, oTimer, oBMP
Local lEnd := .f.
Local nVal := 0
Local aSaves := {}

AADD(aSaves,oMeter)
AADD(aSaves,nAtual)
AADD(aSaves,nBMP)
AADD(aSaves,otext)
AADD(aSaves,nTotal)
AADD(aSaves,nMeterDif)

nAtual:= 0
nMeterDif:= 0

DEFAULT bAction := { || nil }, cMsg := "Processando...", cTitle := "Aguarde" //
DEFAULT lAbort := .f.

DEFINE MSDIALOG oDlg FROM 0,0 TO 160,323 TITLE OemToAnsi(cTitle) STYLE DS_MODALFRAME STATUS PIXEL
  @ 08,20 SAY oText VAR cMsg SIZE 130,10 OF oDlg FONT oDlg:oFont PIXEL
  @ 20,05 TO 45,155 OF oDlg PIXEL
  @ 29,10 METER oMeter VAR nVal TOTAL 10 SIZE 140, 10 OF oDlg BARCOLOR GetSysColor(13),GetSysColor() PIXEL
  IF lAbort
    DEFINE SBUTTON FROM 55,125 TYPE 2 ACTION (lAbortPrint := .t.,lEnd := .t.) ENABLE OF oDlg PIXEL
  Else
    DEFINE SBUTTON FROM 55,125 TYPE 2 OF oDlg PIXEL
  Endif
  oDlg:bStart:= { || Eval( bAction, @lEnd ),lEnd := .t., oDlg:End() }
ACTIVATE DIALOG oDlg VALID lEnd CENTERED
oMeter := aSaves[1]
nAtual := aSaves[2]
nBMP := aSaves[3]
oText := aSaves[4]
nTotal := aSaves[5]
nMeterDif := aSaves[6]
Return nil
//-----------------------------------------------------------------------//
Function ProcRegua(nTot)

nTotal:= nTot

if nTotal<100
  oMeter:nTotal:= nTotal
  nMeterDif:= 1
else
  oMeter:nTotal:= 25
  nMeterDif:= (oMeter:nTotal) / nTotal
endif
  
nAtual := 0

Return nil

//-----------------------------------------------------------------------//
Function IncProc(cMsg)

Default cMsg := ""
	// implementaçao interna (c++) da IncProc ...
	IntIncProc( cMsg )
return NIL
