#include "rwmake.ch"
#include "kexa800.ch"
                                                   

#DEFINE LOCALFILES  "LocalFiles"
#DEFINE RPODB       "RPODB"
#DEFINE CODEBASE    "Codebase"
#DEFINE RpoLanguage "RpoLanguage"
#DEFINE StartPath   "StartPath"
#DEFINE SourcePath  "SourcePath"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ Kexa800  บ Autor ณ Almeida            บ Data ณ  19/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ INICIALIZACAO DA TELA.                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function Kexa800()

Local Kodak_Dat   := "20070309   -   PATCH : 20070619"      							// Data do RPO

Local nY          := 0                													// Controle do loop    
Local nLin        := 0                                     								// Numero de linha
Local cEnvSrv     := GetEnvServer()   													// Verifica o Environment em uso

Local cLocalFiles := GetPvProfString( cEnvSrv, LOCALFILES , CODEBASE, GetADV97())		// Local dos arquivos
Local cRpoDb      := GetPvProfString( cEnvSrv, RPODB , CODEBASE, GetADV97())          	// Rpo
Local cRpoLanguage:= GetPvProfString( cEnvSrv, RpoLanguage , CODEBASE, GetADV97())		// Linguagem
Local cSourcePath := GetPvProfString( cEnvSrv, SourcePath , CODEBASE, GetADV97())		// Path
Local cStartPath  := GetPvProfString( cEnvSrv, StartPath , CODEBASE, GetADV97())		// Start Path

// Filtro os arquivos mais importantes e junto em uma unica matriz

Local aTodos       := {}
Local aAp5Srv      := Directory(Left(cSourcePath,7)+"BIN\SERVER\ap7srvwin.exe")
Local aAp5Rmt      := Directory(GetClientDir()+"AP7RMT.EXE")
Local aRpo         := Directory(cSourcePath+"\*.RPO")
Local aPatch       := Directory(cSourcePath+"\*.PAT")
Local aSx          := Directory(cStartPath+"sx*.dbf")

Private  oGet
Private  aCampos   := {}
Private  aHeader   := {}
Private  aCols     := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriar os campos de cabecalho do  oGet     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AADD(aHeader,{OemtoAnsi("Arquivo"),"cTeste1","@!",19,0,"","","C",})
AADD(aHeader,{OemtoAnsi("Tamanho"),"cTeste2","@!",14,0,"","","C",})
AADD(aHeader,{OemtoAnsi("Data")   ,"cTeste3","@!",8 ,0,"","","D",})
AADD(aHeader,{OemtoAnsi("Horario"),"cTeste4","@!",8 ,0,"","","C",})

For nY := 1 to Len(aAp5Srv)
	AADD(aTodos,Array(Len(aHeader)))
	nLin:=Len(aTodos)
	aTodos[nLin,1]:=aAp5Srv[nY,1]
	aTodos[nLin,2]:=aAp5Srv[nY,2]
	aTodos[nLin,3]:=aAp5Srv[nY,3]
	aTodos[nLin,4]:=aAp5Srv[nY,4]
Next nY

For nY := 1 to Len(aAp5Rmt)
	AADD(aTodos,Array(Len(aHeader)))
	nLin:=Len(aTodos)
	aTodos[nLin,1]:=aAp5Rmt[nY,1]
	aTodos[nLin,2]:=aAp5Rmt[nY,2]
	aTodos[nLin,3]:=aAp5Rmt[nY,3]
	aTodos[nLin,4]:=aAp5Rmt[nY,4]
Next nY

For nY := 1 to Len(aRpo)
	AADD(aTodos,Array(Len(aHeader)))
	nLin:=Len(aTodos)
	aTodos[nLin,1]:=aRpo[nY,1]
	aTodos[nLin,2]:=aRpo[nY,2]
	aTodos[nLin,3]:=aRpo[nY,3]
	aTodos[nLin,4]:=aRpo[nY,4]
Next nY

For nY := 1 to Len(aPatch)
	AADD(aTodos,Array(Len(aHeader)))
	nLin:=Len(aTodos)
	aTodos[nLin,1]:=aPatch[nY,1]
	aTodos[nLin,2]:=aPatch[nY,2]
	aTodos[nLin,3]:=aPatch[nY,3]
	aTodos[nLin,4]:=aPatch[nY,4]
Next nY

For nY := 1 to Len(aSx)
	AADD(aTodos,Array(Len(aHeader)))
	nLin:=Len(aTodos)
	aTodos[nLin,1]:=aSx[nY,1]
	aTodos[nLin,2]:=aSx[nY,2]
	aTodos[nLin,3]:=aSx[nY,3]
	aTodos[nLin,4]:=aSx[nY,4]
Next nY

For nY := 1 to Len(aTodos)
	AADD(aCols,Array(Len(aHeader)+1))
	nLin := Len(aCols)
	aCols[nLin,Len(aHeader)+1] := .F.
	
	aCols[nLin,1] := aTodos[nY,1]
	aCols[nLin,2] := Transform(aTodos[nY,2],"@E 999,999,999.999")
	aCols[nLin,3] := aTodos[nY,3]
	aCols[nLin,4] := aTodos[nY,4]
Next nY

//cCombo1 := OemToAnsi(STR0001) 			// Aumentar
//aAdd(aCombo1,OemToAnsi(STR0001))      // Aumentar
//aAdd(aCombo1,OemToAnsi(STR0002))      // Diminuir
//@ 050,010 Say "Empresas/Filiais:  " +                    SIZE 165,10
//@ 050,035 ComboBox cCombo1 Items aCombo1                 Size 165,10

@ 190,304 To 345+240,700 Dialog oDlg Title STR0001 //		#define STR0001 "Informacoes sobre o Krms"

@ 010,010 Say STR0002           SIZE 165,10        //		#define STR0002 "Modulo"
@ 010,050 Say " SIGA"+ cModulo  SIZE 165,10

@ 020,010 Say STR0003           SIZE 165,10        //  	#define STR0003 "Versao"

@ 020,050 Say GetVersao()       SIZE 165,10

@ 030,010 Say "Rpo"             SIZE 165,10
@ 030,050 Say cRpoDb            SIZE 165,10

@ 040,010 Say "LocalFiles"      SIZE 165,10
@ 040,050 Say cLocalFiles       SIZE 165,10

@ 050,010 Say "RpoLanguage"     SIZE 165,10
@ 050,050 Say cRpoLanguage      SIZE 165,10

@ 060,010 Say "Build"			SIZE 165,10
@ 060,050 Say GetBuild()		SIZE 165,10		//Build do server

@ 070,010 Say STR0004           SIZE 165,10       //		#define STR0004 "Controle"
@ 070,050 Say Kodak_Dat         SIZE 165,10

@ 080,6 TO 175,195       MULTILINE Object oGet

@ 185,150 BmpButton Type 1 Action (oDlg:End(), nOp := 1)

ACTIVATE DIALOG oDlg CENTERED

Return (NIL)