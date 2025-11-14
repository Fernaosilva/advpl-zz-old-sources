#INCLUDE "FiveWin.ch"
#INCLUDE "Siga.ch"
Static oWnd

TEMPLATE FUNCTION SIGAAUTO(cRDMAKE,cArqAuto,cParametro,cPergunte)  
LOCAL oTimer,oIni
Private cRx:="",cTx:="",cOn:="",cPass:="",cFOpened:=""
Private cEmpresa:="",_cFilial:="",cTimeRead
Private dDataBase := Date(),AdvFont , aDataFim , aDataIni , aTabela22
Private cArqEmp := "SIGAMAT.EMP",cEmpAnt:="99",cNumEmp:="  "
Private cFilAnt := "  ",cArqTab:="",nModulo:=97,__cInterNet := "AUTOMATICO"
Private lMSHelpAuto := .t.
Private cFilAut,cEmpAut,MV_PRECISAO
Private cModulo:="ESP",cusuario := "AUTO  "+Padr("Administrador",15)+repl("S",512)
Private cNivel := 9, cAcesso := repl("S",512)
Private aTrigger := {}
Private _NOMEEXEC := "SIGAAUTO.EXE"
Private cSenha := "", cMestra := "" //Varaveis de senha
Private lMSErroAuto := .F. //Variavel de Erro - Somente para rotina automatica
cArqHlp := "SIGAADV" + RetExtHlp()		// Nome do arquivo de HELP
Help	    := .F.					// Help ja/nao ativo

GeraLog("Declarou as variaveis como private")

SetHandleCount(255)

xRet := SetHideInd(.T.)

SetsDefault()

GeraLog("Verificando a existencia do incauto")
If ( Upper(cRDMAKE) == "INCAUTO" )
	GeraLog("Entrou na verificacao do incauto e esta verificando se existe o arquivo texto")
	If valType(cArqAuto) == "U"
		AutoGRLog(repl("-",79))
		AutoGRLog("O nome do arquivo nao foi informado")
		AutoGRLog(repl("-",79))
		Return
	EndIf
	If ( ! file(cArqAuto) )
		AutoGRLog(repl("-",79))
		AutoGRLog("Arquivo "+cArqAuto+" nao encontrado ")
		AutoGRLog(repl("-",79))
		Return
	EndIf
	clin1  := Lelinha1(cArqAuto)
Else
	clin1  := "XXXXXXXX" + cArqAuto
EndIf

GeraLog("Carregando as variaveis de empresa")

cPrg   := Left(cLin1,08)    
cEmpAnt:= Subs(cLin1,09,2)  
cEmpAut:= Subs(cLin1,09,2)  
cNumEmp:= Subs(cLin1,09,2)  
cFilAnt:= Subs(cLin1,11,2)  
cFilAut:= Subs(cLin1,11,2)  
cRotMen:= alltrim(cPrg)
cFOpened := LeStrMnu()
cVersao := cVer

#IFDEF CDX
	#IFDEF AXS
		RddSetDefault("DBFCDXAX")
	#ELSE
		RddSetDefault("DBFCDX")
	#ENDIF
	SET AUTORDER TO 1
/*
#ELSE
	#IFDEF AXS
		RddSetDefault("DBFNTXAX")
		Ax_RightsCheck(.F.)
	#ENDIF
*/
#ENDIF
GeraLog("Abrindo conexao com servidor AS400, SQL Server, ...")
Connect()
IniAuto(cRotMen)
SetHandleCount(255)
CriaPublic()
GeraLog("Abrindo arquivos...")
OpenFile(cEmpAnt,,.T.)
GeraLog("Passou pela abertura de arquivos")

aDataFim  := DataFinal()
aDataIni  := DataInicio()
aTabela22 := DataTabela()

MV_PRECISAO := GETMV("MV_PRECISA")

GeraLog("Executando RDMAKE...")
If ( Upper(cRDMAKE) == "INCAUTO" )
	X:=ExecBlock(cRDMAKE,.F.,.F.,cArqAuto)
Else
	If ( cParametro != Nil .and. subs(cParametro,1,1) == "@" )
		aParametros := MontPar(cParametro)
		X:=ExecBlock(cRDMAKE,.F.,.F.,aParametro)
	Else 
		X:=ExecBlock(cRDMAKE,.F.,.F.,cParametro)
	EndIf
EndIf

//x := DebugIXB(cRDMAKE,.F.,.F.,cArqAuto)

If ( (ValType(cPergunte) == "C") .and. (upper(cPergunte) == "S") )
	msgalert("Acabou . . .")
EndIf
GeraLog("Finalizano SIGAAUTO")
GeraLog("FECHAR AUTO")
RETURN(.t.)

/*
Function GetTail()
Return "SIGAAUTO.EXE"
*/
/*
Static Function LeStrMnu(cPrg)
Local nHandle 
Local cLine
Local nAt

if (nHandle:= FT_FUse("SIGAAUTO" + RetExtMnu())) == -1
   Return
endif   

FT_FGotop()
While ! FT_FEof() 
   cline:=FT_FReadLN()   
	nAt := At(Chr(10),cline)
	If ( nAt ) # 0
		cLine := Stuff(cline,nAt,1,"")
	EndIf
	nAt := At(Chr(13),cline)
	If ( nAt ) # 0
		cLine := Stuff(cline,nAt,1,"")
	EndIf
    
   If (Upper(alltrim(Left(cLine,10))) == Upper(alltrim(cPrg)))
	   FT_FUse()
      Return Subs(cLine,11)
	EndIf
   FT_FSkip()
End   
FT_FUse()
Return ""
*/

Static Function LeStrMnu()
Local nHandle 
Local cLine
Local cArqsTemp :=""
Local cArqs     :=""
Local cArquivo	 :=""

Local nAt,nX1

if (nHandle:= FT_FUse("SIGAAUTO" + RetExtMnu())) == -1
   Return
endif   

FT_FGotop()
While ! FT_FEof() 
   cline:=FT_FReadLN()   
   cArqsTemp:=Subs(cLine,11)
	For nX1 := 1 To Len(cArqsTemp) Step 3
	   cArquivo := Subs(cArqsTemp,nX1,3)
		If ( chr(13) $ cArquivo ) .or. ( chr(10) $ cArquivo )
			Exit
		EndIf
		If ! ( cArquivo $ cArqs ) .and. ! empty(cArquivo)
		   cArqs += cArquivo
/*			If ( ! file("D:\MATDATA\"+CARQUIVO+"990" + GetDBExtension()) )
			   MSGALERT(CARQUIVO)
         EndIf
*/			
		EndIf
	Next
   FT_FSkip()
End   
FT_FUse()
Return cArqs



Static Function LeLinha1(cArq)
Local nHandle 
Local cLine := ""
Local nAt

if (nHandle:= FT_FUse(cArq)) == -1
   Return
endif   

FT_FGotop()
IF ! FT_FEof() 
   cLine := FT_FReadLN()   
End   
FT_FUse()
Return cLine

Static Function GeraLog(cTexto)
Local cNomeArq 
cNomeArq := "PASSOAUT.LOG"
If ! File(cNomeArq)
	nHandle := FCreate(Alltrim(cNomeArq),0)
	FWrite(nHandle,cTexto+ chr(13)+chr(10))
Else
	nHandle := FOpen(Alltrim(cNomeArq),2)
	nPos := FSeek(nHandle,0,2)
	FWrite(nHandle,cTexto+ chr(13)+chr(10))
EndIf

FClose(nHandle)   

If ( Upper(cTexto) == "FECHAR AUTO" )
	Ferase(cNomeArq)
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ MontPar  ³ Autor ³ Fernando A. Bernardes ³ Data ³ 6/1/2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta array contendo parametros vindo do arquivo texto     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaAuo                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MontPar(Arquivo)
Local nHa
Local Vetor := {}
If (nHa := FT_FUse(subs(AllTrim(Arquivo),2)))== -1
   help(" ",1,"NOFILEIMPOR")
	Return
EndIf
FT_FGOTOP()
While !FT_FEOF()
   AADD(Vetor,FT_FREADLN())
   FT_FSKIP()
End
FT_FUSE()

Return Vetor
