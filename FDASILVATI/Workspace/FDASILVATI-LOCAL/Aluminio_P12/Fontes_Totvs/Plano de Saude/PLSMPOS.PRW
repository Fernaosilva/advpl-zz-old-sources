#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "PLSMGER.CH"
#INCLUDE "FOLDER.CH"


STATIC cPathIn   := 'M:\LINUX\'   // Path dos arquivos de entrada
STATIC cPathProc := '\POS_PROC\' // Path dos arquivos em processamento
STATIC cPathOut  := '\POS_OUT\'  // Path dos arquivos de saida
STATIC cDriveProc := 'M:\AP6'
STATIC cStartPath  := '\SIGAADV'


/*

Sugestão de INI

[ONSTART]
JOBS=UNI_VERFILES,UNI_PROCFILES
REfreshRate=30 ;; a cada 30 segundos o protheus verifica se os jobs estão no ar.
;; se não estiver , o proprio protheus coloca no ar de novo
c
[UNI_VERFILES]
Environment=STRESS
main=PlsPosRout

[UNI_PROCFILES]
Environment=STRESS
main=PlsPosProc
instances=10

*/


/*
===============================================================================
JOB PRINCIPAL "ROTEADOR"
===============================================================================
*/
Function PlsPosRout()
Local oDlg
Local oFont
Local cPIn
Local cCodLay
Local oButLog
Local oButALog
Local oIni
Local cEmpPos
Local cFilPos
Local aEmp
Local lIniAut := .F.
Local oFolder
Private oListBox
Private aList := {{0,"","","",""}}
Private lExit := .F.
Private lFinaliza := .T.
Private oButIni
Private oButFin
Private oButJob
Private oButApl
Private oMemo
Private cMemo := ""


DEFINE FONT oFont NAME "Courier New" size 0,-26 BOLD

aEmp := GetEmpPos()
cEmpPos := aEmp[1]
cFilPos := aEmp[2]
// PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01'
RpcSetEnv( cEmpPos, cFilPos,,,'PLS',, )

cPIn    := PadR(Lower(GetNewPar("MV_POSIN",'M:\LINUX\')),50)
cCodLay := GetNewPar("MV_LAYPOS",'800000')
lIniAut := (GetNewPar("MV_PLSPOSA",'0')=="1")
FErase('plspos.log')

DEFINE MSDIALOG oDlg FROM 0,0 TO 400,600  Pixel TITLE OemToAnsi("Gerenciador POS")
oDlg:lEscClose := .F.

oButIni := TButton():New( 005, 005, "Iniciar", oDlg, {|| lExit:=.F.,oButIni:Hide(),ProcessMessage(),Route()}, 70, 20,,oFont, .F., .T., .F.,, .F.,,, .F. )
oButFin := TButton():New( 005, 005, "Finalizar", oDlg, {|| oButFin:Hide(),lExit:=.T.}, 70, 20,,oFont, .F., .T., .F.,, .F.,,, .F. )
oButJob := TButton():New( 032, 005, "JOB", oDlg, {|| oButJob:Hide(),IniciaJob(.t.)}, 70, 20,,oFont, .F., .T., .F.,, .F.,,, .F. )
oButIni:Show()
oButFin:Hide()

@ 05,090 Say "Entrada " PIXEL
@ 15,090 Get cPIn  Pict "@!" Size 100,10 pixel
@ 30,090 Say "Lay-Out " PIXEL
@ 40,090 MsGet cCodLay  F3 "DE0"  Pict "@!" Size 30,10 pixel
oButApl := TButton():New( 060, 005, "Gravar", oDlg, {|| GravaPar(cPIn,cCodLay)}, 70, 20,,oFont, .F., .T., .F.,, .F.,,, .F. )

@ 80,01 FOLDER oFolder SIZE 300,100 OF oDlg PIXEL PROMPTS "Log","Historico de Processos"

@ 0,00 GET oMemo  VAR cMemo MEMO SIZE 300,90 OF oFolder:aDialogs[1] PIXEL

@ 0,00 LISTBOX oListBox FIELDS Header "Processo","Tempo","Inicio","Termino","TimeOut"	SIZE 295,85 Of oFolder:aDialogs[2] PIXEL
		
oListBox:SetArray(aList)
oListBox:bLine := { || { Str(aList[oListBox:nAt,1],6),aList[oListBox:nAt,2],aList[oListBox:nAt,3],aList[oListBox:nAt,4],aList[oListBox:nAt,5] } }


oButALog := TButton():New( 180, 005, "Atualiza LOG", oDlg, {|| cMemo := MemoRead('PlsPos.log'),oMemo:Refresh()}, 70, 20,,oFont, .F., .T., .F.,, .F.,,, .F. )
oButLog := TButton():New( 180, 230, "Apaga LOG", oDlg, {|| FErase('PLSPOS.LOG')}, 70, 20,,oFont, .F., .T., .F.,, .F.,,, .F. )

ACTIVATE MSDIALOG oDlg ON INIT (If(lIniAut,(Eval(oButJob:bAction),Eval(oButIni:bAction)),NIL )) CENTERED VALID lFinaliza

Return

Static Function GravaPar(cPIn,cCodLay)
If !GetMv("MV_POSIN",.t.)
	SX6->(RecLock("SX6",.T.))
	SX6->X6_FIL := xFilial("SX6")
	SX6->X6_VAR := "MV_POSIN"
	SX6->X6_TIPO := "C"
	SX6->(MsUnlock())
EndIf
If !GetMv("MV_CODLAY",.t.)
	SX6->(RecLock("SX6",.T.))
	SX6->X6_FIL := xFilial("SX6")
	SX6->X6_VAR := "MV_CODLAY"
	SX6->X6_TIPO := "C"
	SX6->(MsUnlock())
EndIf
PutMV("MV_POSIN",cPIn)
PutMV("MV_LAYPOS",cCodLay)
Return .t.


Static Function IniciaJob(lOpenFiles)
Local cFile := ""
Local nCont := 0
DEFAULT lOpenFiles := .T.

If ExistBlock("PLSPOSJOB")
	ExecBlock("PLSPOSJOB",.F.,.F.,{cStartPath})
EndIf

StartJob("PLSPOSPROC",GetEnvServer(),.F.,{nil,lOpenFiles})
While nCont < 600
   ProcessMessage()
   cMemo := MemoRead('PlsPos.log')
   oMemo:Refresh()
   Sleep(100)
   If File(cFile)
      Exit
   EndIf
   nCont++
EndDo  

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PLsPosLog ³ Autor ³ Eduardo Motta         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o Log com a descricao do HELP.						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ PlsPosLog(cLogErro)   									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ cLogErro - Texto a ser gravado no arquivo.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsPosLog(cLogErro, lLinha)

Local cArqlog:= "PlsPos.Log"
Local nHdlLog

Default lLinha	:= .T.	// Define se pula linha no log.

If !File(cArqLog)
	If (nHdlLog := FCreate(cArqlog,0)) == -1
		Return
	EndIf
Else
	If (nHdlLog := FOpen(cArqlog,2)) == -1
		Return
	EndIf
EndIf
FSeek(nHdlLog,0,2)
FWrite(nHdlLog, cLogErro + IIF(lLinha,CRLF,"") )
FClose(nHdlLog)
conout(cLogErro)
If PLSLGPLS()
   If cLogErro # "."
      PlsLogFil(cLogErro,__PLSFLOGX)
   EndIf   
EndIf
Return(.T.)


Static Function Route()
Local aFiles      // Array de Arquivos encontrados na Pasta
Local nI , nTotFiles , nH
Local nCont := 0
Local nErro
Local aArqLog
Local cDif,cTmpIni,cTmpFin,cTimeOut
Local bLineLog
Local nProLog
Local nHdlLog
Set Century On

//Aqui ! Colocar a preparação de ambiente
cPathIn    := Lower(GetNewPar("MV_POSIN",'M:\LINUX\'))
cDriveProc := AllTrim(Upper(GetNewPar("MV_POSDRV",'ERRO')))
cStartPath := RetStartPath()
If cDriveProc == "ERRO"
   cDriveProc := AllTrim(GetPvProfString( GetEnvServer(), "RootPath", "ERROR", GetADV97() ))
   If SubStr(cDriveProc,Len(cDriveProc),1) $ "\/"
   	cDriveProc := SubStr(cDriveProc,1,Len(cDriveProc)-1)
   EndIf
   cDriveProc += cStartPath
EndIf   
PlsPosLog("Drive de Processamento definido = "+cDriveProc)
If "/" $ cDriveProc
   cPathProc := StrTran(cPathProc,"\","/")
EndIf

If !File(cStartPath+"\pos_out")
	makedir(cStartPath+"\pos_out")
EndIf
If !File(cStartPath+"\pos_proc")
	makedir(cStartPath+"\pos_proc")
EndIf
makedir(SubStr(cPathIn,1,Len(cPathIn)-1))
makedir(cStartPath+"\pos_proc\log")
makedir(cStartPath+"\pos_proc\online")
makedir(cStartPath+"\pos_out\timeout")
makedir(cStartPath+"\pos_out\log")

lFinaliza := .F.
oButFin:Show()
oButIni:Hide()

// Monta semáforo para não chamar mais que um routeador !!!
While nCont <= 10
	nH := fcreate('POSFROUTE.TMP')
	If nH == -1
		nCont++
		Sleep(100)
		Loop
	EndIf
	Exit
EndDo
If nH == -1
	PlsPosLog("*****************************************")
	PlsPosLog("Servico ja esta iniciado em outra Thread e nao sera iniciado novamente.")
	PlsPosLog("*****************************************")
	RETURN
Else
	PlsPosLog("Aguarde, iniciando serviço de autorização...", .F.)
Endif
// verifica antes se tem algum arquivo pendente, se tiver ele apaga porque e' sugeira.
aFiles := {}
If ExistBlock("PLSARQPOS")
	aFiles := ExecBlock("PLSARQPOS",.F.,.F.,{cPathIn,cDriveProc})
EndIf
nTotFiles := len(aFiles)

For nI := 1 to nTotFiles
	PlsPosLog(".", .F.)
	FErase(cPathIn+aFiles[nI][1])
Next
PlsPosLog(".")
PlsPosLog("Serviço iniciado com sucesso! Pronto para iniciar JOB...")

While !KillApp() .and. !lExit
	
	ProcessMessage()
	SysRefresh()
	cMemo := MemoRead('PlsPos.log')
	oMemo:Refresh()
	aArqLog := Directory(cStartPath+"\POS_PROC\LOG\*.tmp")
	For nI := 1 to Len(aArqLog)
   	   If (nHdlLog := FOpen(cStartPath+"\POS_PROC\LOG\"+aArqLog[nI,1],2)) == -1
	      Loop
	   EndIf
	   FClose(nHdlLog)
	   cArqLog := MemoRead(cStartPath+"\POS_PROC\LOG\"+aArqLog[nI,1])
	   If FErase(cStartPath+"\POS_PROC\LOG\"+aArqLog[nI,1])== -1
	      Loop
	   EndIf   
	   cTmpIni := SubStr(cArqLog,1,8)
	   cTmpFin := SubStr(cArqLog,9,8)
	   cTimeOut := SubStr(cArqLog,17,1)
	   If cTimeOut == "T"
	      cTimeOut := "SIM"
	   Else
	      cTimeOut := "   "
	   EndIf
	   plslogfil("horario inicio ElapTime "+time(),"plsrout.log")
	   plslogfil("cTmpIni ["+cTmpIni+"]","plsrout.log")
	   plslogfil("cTmpFin ["+cTmpFin+"]","plsrout.log")
	   cDif := ElapTime(cTmpIni,cTmpFin)
	   plslogfil("horario fim ElapTime "+time(),"plsrout.log")
	   nProLog := aList[1,1]+1
	   If Len(aList) < 50
  	      aSize(aList,Len(aList)+1)
  	   EndIf   
	   aIns(aList,1)
	   aList[1]:={nProLog,cDif,cTmpIni,cTmpFin,cTimeOut}
	   bLineLog := oListBox:bLine
       oListBox:SetArray(aList)
       oListBox:bLine := bLineLog
	   oListBox:Refresh()
	Next
	// Localiza arquivos na pasta de Entrada
	aFiles := {}
	
	If ExistBlock("PLSARQPOS")
		aFiles := ExecBlock("PLSARQPOS",.F.,.F.,{cPathIn,cDriveProc})
	EndIf
	
	// aFiles := Directory(cPathIn+'*.in')
	// aFiles2:= Directory(cPathIn+'*.conf')
	// For nI := 1 to Len(aFiles2)
	//     aadd(aFiles,aFiles2[nI])
	// Next nI
	// Determina total de arquivos
	nTotFiles := len(aFiles)
	
	For nI := 1 to nTotFiles
		If aFiles[nI,2] == 0
		   Loop
		EndIf   
		// Chama o Job para processamento independente
		// Mover para a pasta de parquivos em processamento
		// E passa o nome do arquivo para a função de processamento
		FErase(cDriveProc+cPathProc+aFiles[nI][1])
		nErro := fREname(cPathIn+aFiles[nI][1] , cDriveProc+cPathProc+aFiles[nI][1] )
		If nErro <> -1
            nCont := 0
			While !(lCall := IpcGo('PLSPOSPROC',cStartPath+cPathProc+aFiles[nI][1] ))
                ProcessMessage()
   	            If ExistBlock("PLSENDPOS")
		           ExecBlock("PLSENDPOS",.F.,.F.,{cDriveProc,cPathOut,cPathIn})
	            EndIf
				Sleep(50)
				nCont++
				IF killapp()
					EXIT
				Endif
                If nCont > 30
                   PlsPtuLog("***************************************************")
                   PlsPtuLog("Iniciando novo job para tratar solicitacoes")
                   PlsPtuLog("***************************************************")
                   ProcessMessage()
                   cMemo := MemoRead('PlsPos.log')
                   oMemo:Refresh()
                   nCont := 0
                   IniciaJob(.f.)
                EndIf
			Enddo
	    Else
	       PlsPosLog("Falha ao renomear: "+cPathIn+aFiles[nI][1]+" para "+cDriveProc+cPathProc+aFiles[nI][1])
	       PlsPosLog("ERRO : "+Str(nErro,6))
		Endif
   	    If ExistBlock("PLSENDPOS")
		   ExecBlock("PLSENDPOS",.F.,.F.,{cDriveProc,cPathOut,cPathIn})
	    EndIf
		If KillApp()
			EXIT
		Endif
		
	Next
    If ExistBlock("PLSENDPOS")
	   ExecBlock("PLSENDPOS",.F.,.F.,{cDriveProc,cPathOut,cPathIn})
    EndIf
	
	
	// Espera 1/4 de segundo para procurar por novos arquivos
	sleep(100)
	
Enddo

oButFin:Hide()
oButIni:Show()
lFinaliza := .T.

fclose(nH) // Libera semáforo do Routeador

Return

/* ===============================================================================
JOB PARA PROCESSAMENTO DO(S) ARQUIVO(S)
=============================================================================== */

Function PlsPosDebug()
PlsPosProc("\pos_in\entrada.txt")
Return

Function PlsPosProc(cFIn,lOpenFiles)
Local nTry
Local nStatus
Local nHIn , nTamFileIn , cBufferIn
Local nHOut
Local aRet   := {}
Local cLinha
Local cLineRet := ""
Local cNameFile
Local cCodLay
Local nH
Local nI
Local cNomArq
Local cPath
Local cRet
Local aEmp
Local cEmpPos
Local cFilPos
Local cTmpIni
Local nHLog
Local nCont
Local nIdPos
Local nHId
Local cFileId := ""
Local cFileIdF := ""
Local cFilLogAnt := ""
Private aDados := {}
Private aItens := {}
Private aCabDE0 := {}
Private aDadDE0 := {}
Private aTrabDE0 := {}
Private aCabDE1 := {}
Private aDadDE1 := {}
Private aTrabDE1 := {}
Private cFileIn
Private cDelimit := Chr(13)+Chr(10)
Private lEnvio   := .F.
Private lRetorno := .F.
Private lUltimo  := .F.
Private lTimeOut := .F.

Default cFIn := ''
Default lOpenFiles := .T.

If ValType(cFIn) == "A"
   lOpenFiles := cFIn[2]
   cFIn := ""
EndIf

Set Century On

cFileIn := cFIn

While Empty(cFileIn) .and. (nH := fcreate('POSFROUTE.TMP'))#-1 .and. !killapp()
	FClose(nh)
	Sleep(500)
EndDo

//PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01'
aEmp := GetEmpPos()
cEmpPos := aEmp[1]
cFilPos := aEmp[2]
RpcSetEnv( cEmpPos, cFilPos,,,'PLS',, )
If lOpenFiles
   AbreArq()
EndIf
cStartPath := RetStartPath()
cCodLay := GetNewPar("MV_LAYPOS",'800000')    //"800000"  // depois colocar em parametros

Store Header "DE0" to aCabDE0 For AllTrim(SX3->X3_CAMPO) $ "DE0_CODAY/DE0_CODREG/DE0_COND/DE0_STATUS/DE0_NOMARQ/DE0_TAMREG/DE0_CODRCP"
DbSelectArea("DE0")
DbSetOrder(1)
MsSeek(xFilial("DE0")+cCodLay)
Store COLS "DE0" TO aDadDE0 FROM aCabDE0 VETTRAB aTrabDE0 While xFilial("DE0") == DE0->DE0_FILIAL .and. cCodLay == DE0->DE0_CODLAY

Store Header "DE1" to aCabDE1 For AllTrim(SX3->X3_CAMPO) $ "DE1_CODREG/DE1_POSINI/DE1_LAYTAM/DE1_CAMPO/DE1_REGRA/"
DbSelectArea("DE1")
DbSetOrder(2)
MsSeek(xFilial("DE1")+cCodLay)
Store COLS "DE1" TO aDadDE1 FROM aCabDE1 VETTRAB aTrabDE1 While xFilial("DE1") == DE1->DE1_FILIAL .and. cCodLay == DE1->DE1_CODLAY

//Aqui ! Colocar a preparação de ambiente
//RpcSetType(3)
nIdPos := GetIDPos(cStartPath,@cFileId)
nHId := FCreate(cFileId)
cFileIdF := StrTran(cFileId,".POS",".FIM")
FErase(cFileIdF)

PlsPosLog("JOB ["+StrZero(nIdPos,8)+"] iniciado com sucesso! Autorizador em operação...")
PlsPosLog("")
PlsPosLog("")
PlsPosLog("")

While !killapp() .and. (nH := fcreate('POSFROUTE.TMP'))== -1 .and. !File(cFileIdF)
	lUltimo := .F.
	// Espera por 1 segundo uma chamada ...
	If !Empty(cFileIn) .or. IpcWait(1000,@cFileIn)
	    cTmpIni := Time()
		cNomArq := SubStr(cFileIn,Rat("\",cFileIn)+1)
		For nTry := 1 to 5
			nHIn := fopen(cFileIn,FO_READ + FO_EXCLUSIVE)
			If nHIn <> -1
				EXIT
			Endif
			sleep(100)
		Next
		
		IF nHIn == -1
			// tentou 5 vezes e nao deu ...
			USerEXception('Nao consegui abrir '+cFileIn)
		Endif
		
		// Lê o arquivo de entrada na variável cBufferIn
		nTamFileIn := fseek(nHIn,0,2)
		fseek(nHIn,0)
		cBufferIn := space(nTamFileIn)
		fRead(nHIn,@cBufferIn,nTamFileIn)
		fClose(nHIn)
		
		cLinha   := cBufferIn
		lEnvio   := .T.
		lRetorno := .F.
		aRet     := ProcLayOut(cCodLay,cLinha)
		aDados   := aClone(aRet[1])
		aItens   := aClone(aRet[2])
		lTimeOut := .F.
		PlsPosLog("*** Executando rdmake de tratamento")
		cFilLogAnt := PlsFilePos()
		PlsFilePos(cStartPath+cPathOut+"log\"+cNomArq+".LOG")
		If ExistBlock("PLSTRTPOS")
			ExecBlock("PLSTRTPOS",.F.,.F.)
		EndIf
		PlsFilePos(cFilLogAnt)
		If !lTimeOut .and. !File(cFileIdF)
  	       lEnvio   := .F.
		   lRetorno := .T.
		   cLineRet := RetLayOut(aDados,aItens,cCodLay,@cNomArq)
		
		   cNameFile := cNomArq
		   If !Empty(cNameFile)
		      nHOut := FCreate(cStartPath+cPathOut+cNameFile)
			  FWrite(nHOut,cLineRet,Len(cLineRet))
			  FClose(nHOut)
		   EndIf
		ElseIf lTimeOut
	        nHOut := FCreate(cStartPath+cPathOut+"timeout\"+cNomArq)
		    FWrite(nHOut,cBufferIn,Len(cBufferIn))
		    FClose(nHOut)
		EndIf
		cFileIn := ""
		nCont := 1
		While .T.
		   If File(cStartPath+cPathProc+"LOG\"+StrZero(nCont,8)+".TMP")
		      nCont++
		      Loop
		   EndIf  
		   Exit
		EndDo
		nHLog := FCreate(cStartPath+cPathProc+"LOG\"+StrZero(nCont,8)+".TMP")
		FWrite(nHLog,cTmpIni+Time()+If(lTimeOut .or. File(cFileIdF),"T","F"))
		FClose(nHLog)
		PlsPosLog("Log gerado em "+cStartPath+cPathProc+"LOG\"+StrZero(nCont,8)+".TMP")
	Endif
Enddo
FClose(nHId)
FErase(cFileId)
FErase(cFileIdF)
PlsPosLog("JOB ["+StrZero(nIdPos,8)+"] Finalizado...")

/*
Aqui ! FEcha o ambiente
RESET ENVIRONMENT
*/

Return

Static Function GetIdPos(cStartPath,cFile)
Local nCont := 1
cFile := ""

While .T.
   cFile := cStartPath+"\POS_PROC\ONLINE\"+StrZero(nCont,8)+".POS"
   If File(cFile)
      If FErase(cFile) == -1
         nCont++
         Loop
      EndIf   
   EndIf
   Exit
EndDo

Return nCont

Static Function ProcLayOut(cCodLay,cLinha,cReg,nTam)
Local cVal
Local nI
Local cCondicao := ""
Local cCodReg
Local nPos
Local nPosReg
Local nColIni
Local nTamLine
Local nLayTam
Local cCampo
Local aRet   := {}
Local aItens := {}
Local cRegItem
Local nPosIni
Local nPosIte
Local aRetIte := {}
Local nPosRegDE0
Local cResto
Local nUltCol
Local nPosCol
Private cLinTXT := cLinha
Private cRegOri := Space(06)
Private lItem := (cReg#NIL)




If cReg # NIL
	cRegOri := cReg
EndIf

nPosReg    := GDFieldPos("DE1_CODREG",aCabDE1)
nPosRegDE0 := GDFieldPos("DE0_CODREG",aCabDE0)
For nI := 1 to Len(aDadDE0)
	cCondicao := AllTrim(GDFieldGet("DE0_COND",nI,,aCabDE0,aDadDE0))
	If GDFieldGet("DE0_STATUS",nI,,aCabDE0,aDadDE0) # "1" .or. (!Empty(cCondicao) .and. ! &cCondicao)
		Loop
	EndIf
	cCodReg  := GDFieldGet("DE0_CODREG",nI,,aCabDE0,aDadDE0)
	nTamLine := GDFieldGet("DE0_TAMREG",nI,,aCabDE0,aDadDE0)
	cRegItem := GDFieldGet("DE0_CODRCP",nI,,aCabDE0,aDadDE0)
	nPos     := aScan(aDadDE1,{|x|x[nPosReg]==cCodReg } )
	If nPos > 0
	    nUltCol := 0
		While nPos <= Len(aDadDE1) .and. aDadDE1[nPos,nPosReg] == cCodReg
			nColIni := Val(GDFieldGet("DE1_POSINI",nPos,,aCabDE1,aDadDE1))
			nLayTam := GDFieldGet("DE1_LAYTAM",nPos,,aCabDE1,aDadDE1)
			cCampo  := AllTrim(GDFieldGet("DE1_CAMPO",nPos,,aCabDE1,aDadDE1))
			If nLayTam # 0
  			   cVal := SubStr(cLinha,nColIni,nLayTam)
            Else
               cResto  := SubStr(cLinha,nUltCol+1)
               nPosCol := At(Chr(10),cResto)
               If nPosCol == 0
                  nPosCol := Len(cResto)
               EndIf
               cVal    := SubStr(cResto,1,nPosCol-1)
               nUltCol+=nPosCol
            EndIf
			cVal := StrTran(cVal,Chr(13),"")
			cVal := StrTran(cVal,Chr(10),"")
			aadd(aRet,{cCampo,cVal})
			nPos++
		EndDo
		If nUltCol # 0
		   nTamLine := nUltCol
		   nTam     := nTamLine
		EndIf
		If !Empty(cRegItem)
			nPosIni := nTamLine+1
			While nPosIni <= Len(cLinha)
				nPosIte  := aScan(aDadDE0,{|x|x[nPosRegDE0]==cRegItem } )
				nTam     := NIL
				aRetIte  := ProcLayOut(cCodLay,SubStr(cLinha,nPosIni),cCodReg,@nTam)
				If Len(aRetIte[1])>0
					aadd(aItens,aRetIte[1])
				EndIf
				If nTam == NIL
  				   nTamLine := GDFieldGet("DE0_TAMREG",nPosIte,,aCabDE0,aDadDE0)
  				Else 
  				   nTamLine := nTam
  				EndIf   
				nPosIni+=nTamLine
			EndDo
		EndIf
	EndIf
Next
Return {aRet,aItens}

Function PlsPOSGet(cVar,aDad,uDef)
Local cVal:=""
Local nPos
Local aDadBase := {}
DEFAULT uDef := ""
If aDad # NIL
	aDadBase := aClone(aDad)
Else
	If Type("aDadosPOS")=="A"
		aDadBase := aClone(aDadosPOS)
	EndIf
EndIf
nPos := aScan(aDadBase,{|x|AllTrim(x[1])==AllTrim(cVar)})
If nPos > 0
	cVal := aDadBase[nPos,2]
ElseIf uDef # NIL
	cVal := uDef
EndIf
Return cVal

Function PlsPOSPut(cVar,uVal,aDadBase)
Local cVal:=""
Local nPos
nPos := aScan(aDadBase,{|x|AllTrim(x[1])==AllTrim(cVar)})
If nPos > 0
	aDadBase[nPos,2] := uVal
Else
	aadd(aDadBase,{cVar,uVal})
EndIf
Return



Static Function RetLayOut(aDad,aIte,cCodLay,cFile,cReg)
Local cRet := ""
Local nI
Local cCondicao := ""
Local cCodReg
Local nPos
Local nPosReg
Local nPosRegDE0
Local cRegItem
Local nCont
Private aDadosPOS := aClone(aDad)
Private cCpo
Private cLinTXT := ""
Private cNomArq := cFile
Private cRegOri := Space(06)
Private lItem := (cReg#NIL)

If cReg # NIL
	cRegOri := cReg
EndIf

nPosReg := GDFieldPos("DE1_CODREG",aCabDE1)
nPosRegDE0 := GDFieldPos("DE0_CODREG",aCabDE0)

For nI := 1 to Len(aDadDE0)
	cCondicao := AllTrim(GDFieldGet("DE0_COND",nI,,aCabDE0,aDadDE0))
	If GDFieldGet("DE0_STATUS",nI,,aCabDE0,aDadDE0) # "1" .or. (!Empty(cCondicao) .and. ! &cCondicao)
		Loop
	EndIf
	If !Empty(GDFieldGet("DE0_NOMARQ",nI,,aCabDE0,aDadDE0))
		cNomArq := &(AllTrim(GDFieldGet("DE0_NOMARQ",nI,,aCabDE0,aDadDE0)))
	EndIf
	cCodReg  := GDFieldGet("DE0_CODREG",nI,,aCabDE0,aDadDE0)
	cRegItem := GDFieldGet("DE0_CODRCP",nI,,aCabDE0,aDadDE0)
	nPos     := aScan(aDadDE1,{|x|x[nPosReg]==cCodReg } )
	If nPos > 0
		While nPos <= Len(aDadDE1) .and. aDadDE1[nPos,nPosReg] == cCodReg
			cCpo := PlsPOSGet(GDFieldGet("DE1_CAMPO",nPos,,aCabDE1,aDadDE1))
			If cCpo == NIL
				cCpo := ""
			EndIf
			If !Empty(GDFieldGet("DE1_REGRA",nPos,,aCabDE1,aDadDE1))
				cCpo := &(AllTrim(GDFieldGet("DE1_REGRA",nPos,,aCabDE1,aDadDE1)))
			EndIf
			cCpo += cDelimit
			cRet+=cCpo
			nPos++
		EndDo
		If !Empty(cRegItem)
			nCont := 1
			While nCont <= Len(aIte)
				If nCont == Len(aIte)
					lUltimo := .T.
				Else
					lUltimo := .F.
				EndIf
				cRet+=RetLayOut(aIte[nCont],,cCodLay,,cCodReg)
				nCont++
			EndDo
		EndIf
	EndIf
Next

cFile := cNomArq

Return cRet


Static Function AbreArq()
LOCAL cArqs := __cPLSArqs //__cPLSArqs esta no plsmger.ch
LOCAL nFor
LOCAL cAlias  


PlsPosLog("Aguarde, iniciando JOB de autorização...", .F.)	// ok
For nFor := 1 To Len(cArqs) STEP 3
	cAlias := Subs(cArqs,nFor,3)
	PlsPosLog(".", .F.)	// ok
	ChkFile(cAlias)
Next
PlsPosLog(".")	// ok

Return

Function PlsPosUlt()
Return lUltimo

Static Function GetEmpPos()
Local cIniFile := "\PLSPOS.INI"

cEmpPos  := GetPvProfString( "SETUP", "Empresa" , "01", cIniFile )
cFilPos  := GetPvProfString( "SETUP", "Filial" , "01", cIniFile )
WritePPros( "SETUP", "Empresa"		, cEmpPos 			, cIniFile )
WritePPros( "SETUP", "Filial"		, cFilPos 			, cIniFile )

Return {cEmpPos,cFilPos}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PlsGetBSA ³ Autor ³ Eduardo Motta         ³ Data ³ 14/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Carrega aCab e aIte de acordo com BSA					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ PlsGetBSA(cNumSeq)    									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ cNumSeq - Numero da requisicao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsGetBSA(cNumSeq,cOpeSol)
Local aCab  := {}
Local aIte  := {}
Local aItem := {}
Local cItem := ""     
LOCAL nTam  := TamSX3("BSA_NUMSEQ")[1]
DEFAULT cOpeSol := ''

If Len(cNumSeq) < nTam
   cNumSeq := cNumSeq + Space( nTam - Len(cNumSeq) )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Procuro primeiramente com o codigo da operadora						     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BSA->(DbSetOrder(1))
If BSA->(MsSeek(xFilial()+cNumSeq+"CAB"+cOpeSol))
	While !BSA->(Eof()) .and. xFilial("BSA")+cNumSeq+"CAB" == BSA->(BSA_FILIAL+BSA_NUMSEQ+BSA_IDENT)
	   If Alltrim(BSA->BSA_CONTEU) == ".T."
	       aadd(aCab,{BSA->BSA_VARIAV,.T.}) 
	   ElseIf Alltrim(BSA->BSA_CONTEU) == ".F."
	  	   aadd(aCab,{BSA->BSA_VARIAV,.F.})
	   Else
	       aadd(aCab,{BSA->BSA_VARIAV,RTrim(BSA->BSA_CONTEU)})      
	   EndIf     
	   BSA->(DbSkip())
	EndDo
	
	BSA->(DbSetOrder(1))
	BSA->(MsSeek(xFilial()+cNumSeq))
	While !BSA->(Eof()) .and. xFilial("BSA")+cNumSeq == BSA->(BSA_FILIAL+BSA_NUMSEQ)
	   If BSA->BSA_IDENT#"CAB"
	      cItem := BSA->BSA_IDENT
	      aItem := {}
	      BSA->(MsSeek(xFilial()+cNumSeq+cItem))
	      While !BSA->(Eof()) .and. xFilial("BSA")+cNumSeq+cItem == BSA->(BSA_FILIAL+BSA_NUMSEQ+BSA_IDENT)
	         aadd(aItem,{BSA->BSA_VARIAV,RTrim(BSA->BSA_CONTEU)})
	         BSA->(DbSkip())
	      EndDo      
	      If Len(aItem) > 0
	         aadd(aIte,aClone(aItem))
	      EndIf
	   Else
	      BSA->(DbSkip())   
	   EndIf   
	EndDo   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao achou, busco com espacos (manter legado)                 	     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
ElseIf BSA->(MsSeek(xFilial()+cNumSeq+"CAB"+Space(4)))
	While !BSA->(Eof()) .and. xFilial("BSA")+cNumSeq+"CAB" == BSA->(BSA_FILIAL+BSA_NUMSEQ+BSA_IDENT)
	   If Alltrim(BSA->BSA_CONTEU) == ".T."
	       aadd(aCab,{BSA->BSA_VARIAV,.T.}) 
	   ElseIf Alltrim(BSA->BSA_CONTEU) == ".F."
	  	   aadd(aCab,{BSA->BSA_VARIAV,.F.})
	   Else
	       aadd(aCab,{BSA->BSA_VARIAV,RTrim(BSA->BSA_CONTEU)})      
	   EndIf     
	   BSA->(DbSkip())
	EndDo

	BSA->(DbSetOrder(1))
	BSA->(MsSeek(xFilial()+cNumSeq))
	While !BSA->(Eof()) .and. xFilial("BSA")+cNumSeq == BSA->(BSA_FILIAL+BSA_NUMSEQ)
	   If BSA->BSA_IDENT#"CAB"
	      cItem := BSA->BSA_IDENT
	      aItem := {}
	      BSA->(MsSeek(xFilial()+cNumSeq+cItem))
	      While !BSA->(Eof()) .and. xFilial("BSA")+cNumSeq+cItem == BSA->(BSA_FILIAL+BSA_NUMSEQ+BSA_IDENT)
	         aadd(aItem,{BSA->BSA_VARIAV,RTrim(BSA->BSA_CONTEU)})
	         BSA->(DbSkip())
	      EndDo      
	      If Len(aItem) > 0
	         aadd(aIte,aClone(aItem))
	      EndIf
	   Else
	      BSA->(DbSkip())   
	   EndIf   
	EndDo
EndIf

Return {aCab,aIte}


Static Function RetStartPath()
Local cStartPath := AllTrim(GetPvProfString( GetEnvServer(), "StartPath", "", GetADV97() ))
If SubStr(cStartPath,Len(cStartPath),1) == "\"
	cStartPath := SubStr(cStartPath,1,Len(cStartPath)-1)
EndIf

Return cStartPath


Function PlsFilePos(cFile)
Static cFileLog 

cFileLog := "PLSXMOV_"+DToS(Date())+"_"+AllTrim(Str(ThReadID()))+"_"+ALLTRIM(GetComputerName())+".LOG"

If ValType(cFile) == "C"
   cFileLog := cFile   
   ConOut("LOG redefinido para "+cFileLog)
EndIf
Return cFileLog
