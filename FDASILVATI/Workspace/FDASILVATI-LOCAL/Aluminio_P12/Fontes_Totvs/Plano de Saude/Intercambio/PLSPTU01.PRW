#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "PLSMGER.CH"

STATIC cPathIn    := 'c:\olentrada\'    		  // Path dos arquivos de entrada
STATIC cPathEnd   := 'c:\olsaida\'				  // Path dos arquivos de saida
STATIC cPathProc  := PLSMUDSIS('\ptu_proc\') 	  // Path dos arquivos em processamento
STATIC cPathOut   := PLSMUDSIS('\ptu_out\')  	  // Path dos arquivos de saida
STATIC cPathRec   := PLSMUDSIS('\ptu_rec\')
STATIC cPathRIn   := PLSMUDSIS('\ptu_rec\in\')
STATIC cPathROu   := PLSMUDSIS('\ptu_rec\out\')
STATIC cDriveProc := 'c:\mp8\'
STATIC cFileLog	  := "\LOGPLS\"+DtoS(Date())+"\plsptu.log"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSPTU01  ³ Autor ³ Eduardo Motta         ³ Data ³ 12.02.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Programa para tratamento de PTU online (RECEBIMENTO)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PLSPTU01()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
CONFIGURAR NO SX6
MV_PTUIN  => CAMINHO ONDE SERA GRAVADO O ARQUIVO DE SOLICITACAO = 'M:\PTU_ONLINE\'
MV_PTUDRV => substituido porque busca automaticamente do MP8SRV.INI o ROOTPATH   //CAMINHO DO ROOTPATH DO PROTHEUS = 'C:\MP8'
MV_LAYPTU => CODIGO DO LAYOUT DO PTU = '900000'
/*/
Function PlsPtuRout()
LOCAL oDlg
LOCAL oFont
LOCAL cPIn
LOCAL cPOut
LOCAL cCodLay
LOCAL oButLog
LOCAL oButALog
LOCAL cEmpPtu
LOCAL cFilPtu
PRIVATE oMemo
PRIVATE oButIni
PRIVATE oButFin
PRIVATE oButJob
PRIVATE oButApl
PRIVATE cMemo 	  := ""
PRIVATE lExit 	  := .F.
PRIVATE lFinaliza := .T.
PRIVATE lEnvio    := .F.
PRIVATE lRetorno  := .F.
                                      
DEFINE FONT oFont NAME "Arial" size 0,-12 BOLD

//PREPARE ENVIRONMENT EMPRESA '99' FILIAL '01'
aEmp 	:= GetEmpPtu()
cEmpPtu := aEmp[1]
cFilPtu := aEmp[2]
RpcSetEnv( cEmpPtu, cFilPtu,,,'PLS',, )

cPIn    := PadR(GetMV("MV_PTUIN",,cPathIn),50)
cPOut   := PadR(GetMV("MV_PTUOUT",,cPathEnd),50)
cCodLay := GetMV("MV_LAYPTU",,'900000')
FErase(cFileLog)
                        
AjustaSX()                

DEFINE MSDIALOG oDlg FROM 0,0 TO 400,600  Pixel TITLE OemToAnsi("PTU Online (Recebimento) - Ambiente: "+GetEnvServer())
oDlg:lEscClose := .F.

oButIni := TButton():New( 005, 005, "Iniciar"	, oDlg, {|| lExit:=.F.,oButIni:Hide(),ProcessMessage(),Route()}, 70, 20,,oFont, .F., .T., .F.,, .F.,,, .F. )
oButFin := TButton():New( 005, 005, "Finalizar", oDlg, {|| lExit:=.T.}, 70, 20,,oFont, .F., .T., .F.,, .F.,,, .F. )
oButJob := TButton():New( 032, 005, "JOB"		, oDlg, {|| IniciaJob(),oButJob:Hide()}, 70, 20,,oFont, .F., .T., .F.,, .F.,,, .F. )
oButIni:Show()
oButFin:Hide()

@ 05,090 Say "Entrada " PIXEL
@ 15,090 MsGet cPIn Size 100,10 pixel
@ 30,090 Say "Saida   " PIXEL
@ 40,090 MsGet cPOut Size 100,10 pixel
@ 55,090 Say "LayOut  " PIXEL
@ 65,090 MsGet cCodLay  F3 "DE0"  Pict "@!" Size 30,10 pixel
oButApl := TButton():New( 060, 005, "Gravar", oDlg, {|| GravaPar(Lower(cPIn),Lower(cPOut),cCodLay)}, 70, 20,,oFont, .F., .T., .F.,, .F.,,, .F. )

@ 80,00 GET oMemo  VAR cMemo MEMO SIZE 300,100 OF oDlg PIXEL
oButALog := TButton():New( 180, 005, "Atualiza LOG", oDlg, {|| cMemo := MemoRead(cFileLog),oMemo:Refresh()}, 70, 20,,oFont, .F., .T., .F.,, .F.,,, .F. )
oButLog := TButton():New( 180, 230, "Apaga LOG", oDlg, {|| FErase(cFileLog)}, 70, 20,,oFont, .F., .T., .F.,, .F.,,, .F. )

ACTIVATE MSDIALOG oDlg CENTERED VALID lFinaliza

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PLsPtuLog ³ Autor ³ Eduardo Motta         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o Log com a descricao do HELP.						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ PlsPtuLog(cLogErro)   									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ cLogErro - Texto a ser gravado no arquivo.				  ³±±
±±³			 ³ o ARQUIVO DEFAULT E DE USO EXCLUSIVO DO PTU ONLINE         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsPtuLog(cLogErro,cArqlog)    
DEFAULT cArqlog := "plsptu.log"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vai gerar arquivos conforme a database e a thread							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If AllTrim(cArqlog) == "plsptu.log"
	PlsLogFil(cLogErro,"plsptutra",,.T.)
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Este log nao pode mudar o nome do arquivo pq este arquivo e exibido na apl   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PlsLogFil(cLogErro,cArqlog)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina																 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³GravaPar	³ Autor ³ Eduardo Motta         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria parametros											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaPar(cPIn,cPOut,cCodLay)        

If !GetMv("MV_PTUIN",.T.)
   SX6->(RecLock("SX6",.T.))
   SX6->X6_FIL := xFilial("SX6")
   SX6->X6_VAR := "MV_PTUIN"
   SX6->X6_TIPO := "C"
   SX6->(MsUnlock())
EndIf
If !GetMv("MV_PTUOUT",.T.)
   SX6->(RecLock("SX6",.T.))
   SX6->X6_FIL := xFilial("SX6")
   SX6->X6_VAR := "MV_PTUOUT"
   SX6->X6_TIPO := "C"
   SX6->(MsUnlock())
EndIf
If !GetMv("MV_LAYPTU",.T.)
   SX6->(RecLock("SX6",.T.))
   SX6->X6_FIL := xFilial("SX6")
   SX6->X6_VAR := "MV_LAYPTU"
   SX6->X6_TIPO := "C"
   SX6->(MsUnlock())
EndIf
PutMV("MV_PTUIN",cPIn)
PutMV("MV_PTUOUT",cPOut)
PutMV("MV_LAYPTU",cCodLay)
Return .t.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³IniciaJob	³ Autor ³ Eduardo Motta         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara o ambiente										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IniciaJob()

StartJob("PLSPTUPROC",GetEnvServer(),.F.)

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Route		³ Autor ³ Eduardo Motta         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Leitura de transacoes Online								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function Route()
LOCAL aFiles    := {}  	
LOCAL nI		:= 0
local nTotFiles	:= 0
local nH		:= 0
LOCAL nHPtu		:= 0
LOCAL nCont 	:= 0
LOCAL cResposta := ""
LOCAL cBytes	:= ""

cResposta := "00501-00413-00419-00607-00310-00309-00361-02361-00807"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Set																		 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Set Century On
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Diretorio de entrada e saida											 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPathIn    := PLSMUDSIS( Lower(GetMV("MV_PTUIN",,cPathIn) ) )
cPathEnd   := PLSMUDSIS( Lower(GetMV("MV_PTUOUT",,cPathEnd) ) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define drive															 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDriveProc := PLSMUDSIS( AllTrim( Lower( GetMV("MV_PTUDRV",,"ERRO") ) ) )
If cDriveProc == "erro"
   cDriveProc := AllTrim(GetPvProfString( GetEnvServer(), "RootPath", "ERROR", GetADV97() ))
   If SubStr(cDriveProc,Len(cDriveProc),1) $ "\/"
      cDriveProc := SubStr(cDriveProc,1,Len(cDriveProc)-1)
   EndIf
EndIf   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Informativo																 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PlsPtuLog("Drive de Processamento definido = "+cDriveProc)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria diretorios se nao existir											 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MakeDir(cPathOut) == 3
   Return
EndIf
If MakeDir(cPathProc) == 3
   Return
EndIf
If MakeDir(cPathRec) == 3
   Return
EndIf
If MakeDir(cPathRIn) == 3
   Return
EndIf
If MakeDir(cPathROu) == 3
   Return
EndIf
If !File(SubStr(cPathIn,1,Len(cPathIn)-1))
   MsgAlert( "Diretorio não encontrado -> "+SubStr(cPathIn,1,Len(cPathIn)-1) )
   Return
EndIf
If !File(SubStr(cPathEnd,1,Len(cPathEnd)-1))
   MsgAlert( "Diretorio não encontrado -> "+SubStr(cPathEnd,1,Len(cPathEnd)-1) )
   Return
EndIf
lFinaliza := .F.
oButFin:Show()
oButIni:Hide() 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se ja esta em execucao													 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While nCont <= 10
   nH := fcreate('ptufroute.tmp')
   If nH == -1
      nCont++
      Sleep(100)
      Loop
   EndIf   
   Exit
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se ja esta executando													 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nH == -1
   PlsPtuLog('JOB PlsPtuRout em execução.')
   return
Else
   PlsPtuLog('Iniciando [PLSPTUROUT] Pasta Entrada ['+AllTrim(cPathIn)+"]  Saida ["+cPathEnd+"]")
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Procurando arquivo na pasta de entrada									 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFiles := {}
If ExistBlock("PLSARQPTU")
   aFiles := ExecBlock("PLSARQPTU",.F.,.F.,{cPathIn,cDriveProc})
EndIf
nTotFiles := len(aFiles)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Elimina possiveis pendencias											 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 to nTotFiles
   PlsPtuLog("eliminando pendencias => "+cPathIn+aFiles[nI][1])
   FErase(cPathIn+aFiles[nI][1])
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Aguarda ate retornar ok ou time-out										 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !KillApp() .And. !lExit
	 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	 //³ Atualiza memo														      |
	 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 ProcessMessage()
	 cMemo := MemoRead(cFileLog)
	 oMemo:Refresh()
	 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	 //³ Procurando arquivo na pasta de entrada									  |
	 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 aFiles := {}
	 If ExistBlock("PLSARQPTU")
	    aFiles := ExecBlock("PLSARQPTU",.F.,.F.,{cPathIn,cDriveProc})
	 EndIf
	 nTotFiles := Len(aFiles)
	 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	 //³ Arquivo de na pasta de entrada processamento							  |
	 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 For nI := 1 to nTotFiles
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Abre arquivo															 |
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    nHPTU := fOpen(cPathIn+aFiles[nI][1],FO_READ + FO_EXCLUSIVE)
	    If nHPtu == -1
	       PlsPtuLog("Arquivo ainda em processo "+cPathIn+aFiles[nI][1])
	       Loop
	    EndIf 
	    FClose(nHPtu)
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Deleta arquivo															 |
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If FErase(cDriveProc+cPathProc+aFiles[nI][1]) == 0
	       PlsPtuLog("Arquivo ja processado deletado "+cDriveProc+cPathProc+aFiles[nI][1])
	    EndIf 
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Tenta renomear															 |
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If fREname(cPathIn+aFiles[nI][1] , cDriveProc+cPathProc+aFiles[nI][1] ) == -1
	       PlsPtuLog('Falha ao Mover '+cPathIn+aFiles[nI][1]+' para '+cPathProc)
	    Else
	       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Abre o arquivo e grava o conteudo										|
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	       PlsPtuLog('Nome do Arquivo '+cPathProc+aFiles[nI][1])
	       nHPtu 	:= FOpen(cPathProc+aFiles[nI][1])
	       cBytes 	:= Space(70)
	       FRead(nHPtu,@cBytes,70)
	       FClose(nHPtu)
	       PlsPtuLog("************************")  
	       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Verifica se e uma resposta												|
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	       PlsPtuLog(cBytes)
	       PlsPtuLog(SubStr(cBytes,1,5))
	       If !Empty(SubStr(cBytes,1,5)) 
		       If At(SubStr(cBytes,1,5),cResposta) > 0  
		          PlsPtuLog("Resposta") 
		       Else
		          PlsPtuLog("Solicitacao") 
		       EndIf   
	       Else
	           PlsPtuLog("arquivo movido para "+cPathRIn+aFiles[nI][1])
	           FErase(cPathRIn+aFiles[nI][1])
	           FRename(cPathProc+aFiles[nI][1],cPathRIn+aFiles[nI][1])
		       PlsPtuLog("Erro no arquivo de RESPOSTA")
		       Exit                       
	       EndIf
	       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   //³ Vai preparar o arquivo de resposta recebido coloca na pasta correta para   |
		   //³ para liberar o processo da funcao plsptuoln While !File(cPathRIn+cNameFile)|
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	       PlsPtuLog( "00"+PlsIntPad() )
	       If At( SubStr(cBytes,1,5),cResposta ) > 0
	          PlsPtuLog("arquivo movido para "+cPathRIn+aFiles[nI][1])
	          FErase(cPathRIn+aFiles[nI][1])
	          FRename(cPathProc+aFiles[nI][1],cPathRIn+aFiles[nI][1])
	       Else       
	          nCont := 0
		      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  //³ Possivel sobre carga														 |
			  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	          While !(lCall := IpcGo('PLSPTUPROC',cPathProc+aFiles[nI][1] )) .And. !lExit
	             ProcessMessage()
	             PlsPtuLog(procname(0)+' Falha de PLSPTUPROC Chamada IPC - Arq '+cPathIn+aFiles[nI][1])
	             Sleep(100)
	             nCont++
	             IF killapp()
	                EXIT
	             Endif
	             If nCont > 30
	                PlsPtuLog("***************************************************")
	                PlsPtuLog("Iniciando novo job para tratar solicitacoes")
	                PlsPtuLog("***************************************************")
	                ProcessMessage()
	                cMemo := MemoRead(cFileLog)
	                oMemo:Refresh()
	                nCont := 0
	                IniciaJob()
	                Sleep(2000)
	             EndIf
	          Enddo
	       EndIf   
	    Endif
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  	//³ Interronpe o processo se possivel										   |
	  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If KillApp()                                  
	       EXIT
	    Endif
	 Next
	 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	 //³ Copia o arquivo para uma subpasta de bkp \out								|
	 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 If ExistBlock("PLSENDPTU")
	    ExecBlock("PLSENDPTU",.F.,.F.,{cDriveProc,cPathOut,cPathEnd})
	 EndIf
	 Sleep(250)
Enddo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Informativo																   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PlsPtuLog('Finalizando [PLSPTUROUT] em '+dtos(date())+' '+time())
oButFin:Hide()
oButIni:Show()                 
lFinaliza := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Informativo																   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PlsPtuLog('Finalizando [PlsPtuProc] em '+dtos(date())+' '+time())
oButJob:Show() 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra no memo												  			   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMemo := MemoRead(cFileLog)
oMemo:Refresh()
ProcessMessage()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Libera semáforo do Routeador											   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FClose(nH) 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSPTUOLN ³ Autor ³ Eduardo Motta         ³ Data ³ 08.03.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Programa para tratamento de PTU online (ENVIO)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PLSPTUOLN()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsPtuOln(aCab,aIte,cNomArq,lWaitRet,lWeb,aGrvTraPTU,aQuimio,aRadio,cMsgXsdErr)
LOCAL cUniDom
LOCAL cLineRet   := ""
LOCAL cNameFile  := ""
LOCAL cCodLay    := GetMV("MV_LAYPTU",,'900000')
LOCAL nHOut      := 0
LOCAL cFileIn    := ""
LOCAL nTamFileIn := 0
LOCAL cBufferIn  := ""
LOCAL cLinha     := ""
LOCAL nHIn       := 0
LOCAL aRet       := {}
LOCAL nCont      := 0
LOCAL cMsg       := ""
LOCAL lMsg   	 := .T.
LOCAL nSegundos  := GetNewPar("MV_PTUTIME",60) * 10
LOCAL lWebServ   := (GetNewPar("MV_PTUVEON","50") >= "60")
PRIVATE nContW   := 100
PRIVATE nContT   := 0
PRIVATE lEnvio   := .F.
PRIVATE lRetorno := .F.
PRIVATE lInterc  := .T.
PRIVATE aDados   := aCab
PRIVATE aItens   := aIte
PRIVATE aCabDE1  := {}
PRIVATE aDadDE1  := {}
PRIVATE aTrabDE1 := {}
PRIVATE aCabDE0  := {}
PRIVATE aDadDE0  := {}
PRIVATE aTrabDE0 := {}
PRIVATE cDelimit := ""   
PRIVATE lAnexo   := .F.
DEFAULT lWaitRet := .T.                           
DEFAULT lWeb	 := .T.
DEFAULT aGrvTraPTU := {} 
DEFAULT cMsgXsdErr := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se tem anexo  														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If PlsPtuGet("CD_TRANS",aCab) $ "00600/00605"
	For nCont :=1 to len(aIte) 
		If PlsPtuGet("TP_ANEXO",aIte[nCont]) $ "1,2,3"
			lAnexo := .T.
			Exit	
		EndIf	
	Next
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Msg																			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lWeb
	MsProcTxt( 'Iniciando...' )
Else
   ConOut( 'Iniciando...' )
EndIf	
ProcessMessages()

If !lWebServ
	If MakeDir(cPathOut) == 3
	   Return(aRet)
	EndIf
	If MakeDir(cPathRec) == 3
	   Return(aRet)
	EndIf
	If MakeDir(cPathRIn) == 3
	   Return(aRet)
	EndIf
	If MakeDir(cPathROu) == 3
	   Return(aRet)
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta itens solicitados verificando se ha caracteres nao permitidos       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjusCarEsp(@aCab)
If Valtype(aIte) == 'A'
	For nCont :=1 to len(aIte)   
		AjusCarEsp(@aIte[nCont])	
	Next
EndIf

//Grava arquivo B0T														   
// **** verificar a necessidade de gravar novamente os dados da transacao ****
If Len(aGrvTraPTU) > 0          
    PLPTGRVREN(aCab,;              // Cabecalho
               aIte,;              // Itens
               aGrvTraPTU[1],;     // Cod da Transacao
               aGrvTraPTU[2],;     // Tipo 
               aGrvTraPTU[3],;     // Cod Unimed Solicitante    
               aGrvTraPTU[4],;     // Cod Unimed Destino
               "1",;               // 1-Envio /2 - Recebimento
               aGrvTraPTU[5],;      // Nome Usuario 
               iif(len(aGrvTraPTU)>5,aGrvTraPTU[6],nil) ,; //aQuimio
               iif(len(aGrvTraPTU)>6,aGrvTraPTU[7],nil) )  //aRadio
Endif     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama funcao para WebService PTU Online ou superior						   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	 
If lWebServ
    aRet := PLPTUONCOM(aCab,aIte,aQuimio,aRadio,cNomArq,@cMsgXsdErr)
	Return aRet
EndIf				   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega layout															   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCodLay := GetMV("MV_LAYPTU",,'900000')
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ DE0																		   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Store Header "DE0" to aCabDE0 For AllTrim(SX3->X3_CAMPO) $ "DE0_CODAY/DE0_CODREG/DE0_COND/DE0_STATUS/DE0_NOMARQ/DE0_TAMREG/DE0_CODRCP"
DbSelectArea("DE0")
DbSetOrder(1)
MsSeek(xFilial("DE0")+cCodLay)
Store COLS "DE0" TO aDadDE0 FROM aCabDE0 VETTRAB aTrabDE0 While xFilial("DE0") == DE0->DE0_FILIAL .and. cCodLay == DE0->DE0_CODLAY
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ DE1																		   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Store Header "DE1" to aCabDE1 For AllTrim(SX3->X3_CAMPO) $ "DE1_CODREG/DE1_POSINI/DE1_LAYTAM/DE1_CAMPO/DE1_REGRA/DE1_SEQUEN"
DbSelectArea("DE1")
DbSetOrder(2)
MsSeek(xFilial("DE1")+cCodLay)
Store COLS "DE1" TO aDadDE1 FROM aCabDE1 VETTRAB aTrabDE1 While xFilial("DE1") == DE1->DE1_FILIAL .and. cCodLay == DE1->DE1_CODLAY
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis de processo DE0												   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lEnvio   := .F.
lRetorno := .T.

If !lWeb
	MsProcTxt( 'Carregando Layout...' )
Else
    ConOut( 'Carregando Layout...' )
EndIf
ProcessMessages()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa matriz pelo layout												   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLineRet := RetLayOut(aDados,aItens,cCodLay,@cNomArq,,aQuimio,aRadio)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Elimina possivel pendencia												   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FErase(cPathRIn+cNomArq) # -1
   PlsPtuLog("pendencia eliminada "+cPathRIn+cNomArq)
EndIf                           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza tela ou console												   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lWeb
	MsProcTxt( 'Aguarde...' )
Else 
    ConOut( 'Aguarde...' )
EndIf   
ProcessMessages()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara o arquivo para envio											   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNameFile := cNomArq
If !Empty(cNameFile)
   nHOut := FCreate(cPathOut+cNameFile)
   FWrite(nHOut,cLineRet,Len(cLineRet))
   PlsPtuLog("Gerando arquivo "+cPathOut+cNameFile)
   FClose(nHOut)
   If ExistBlock("PLSPTUENV")
      ExecBlock("PLSPTUENV",.F.,.F.,{cNameFile,cPathOut,lWeb})
   EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ lAguard se for .T. e pq ja aguardou a execucao do comando no PLSTRTPTU_SCS2 ³
//³ funcao PlsPtuRun															³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lWaitRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se teve retorno												   |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !File(cPathRIn+cNameFile) .And. nContT < nSegundos //quantidade de segundos (padrao 60 = 1 min)
	   If !lWeb
	   	   If nSegundos == 600 
	   	   	   MsProcTxt( 'Aguardando comunicação  [ 00:00:'+StrZero( INT((600-nContT)/10),2)+' ]' )  	 	
	   	   Else
	   	       MsProcTxt( 'Aguardando comunicação '+StrZero( INT((nSegundos-nContT)/10),3)+' segundos' )
		   EndIf
	   Else
		  If (nContW/nContT) == 1
		       nContW += 100
		       If nSegundos == 600 
		           ConOut( 'Aguardando comunicação  [ 00:00:'+StrZero( INT((600-nContT)/10),2)+' ]' )
		       Else
		           ConOut( 'Aguardando comunicação '+StrZero( INT((nSegundos-nContT)/10),3)+' segundos' )
		  	   EndIf
		  EndIf    
	   EndIf	   
	   If KillApp()
	      EXIT
	   Endif   
	   ProcessMessages()
	   Sleep(100)
	   nContT++
	EndDo                  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Possivel time-out														   |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nContT >= nSegundos 
	   lComunica := .F.
	   If !lWeb
		   MsProcTxt( 'Time-Out...' )           
	   Else 
		   ConOut( 'Time-Out...' )
	   EndIf	   
	   ProcessMessages()
	   PlsPtuLog("Critica ( Time-Out )")
	Else
	   lComunica := .T.
	   If !lWeb
		   MsProcTxt( 'Processando Arquivo...' )
	   Else 
	       ConOut( 'Processando Arquivo...' )
	   EndIf
	   ProcessMessages()
	   lEnvio   := .T.
	   lRetorno := .F.
	   nHIn 	:= fOpen(cPathRIn+cNameFile,FO_READ)
	   
	   If nHIn < 0
	      plsptulog("falha ao abrir "+cPathRIn+cNameFile)
	   EndIf
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Grava arquivo															  |
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	   nTamFileIn := fseek(nHIn,0,2)
	   fseek(nHIn,0)
	   PlsPtuLog("Tamanho : "+StrZero(nTamFileIn,6))
	   cBufferIn := Space(nTamFileIn)
	   fRead(nHIn,@cBufferIn,nTamFileIn)
	   fClose(nHIn)
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Elimina arquivo															  |
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	   FErase(cPathROu+cNameFile)
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Renomeia																	  |
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	   FRename(cPathRIn+cNameFile,cPathROu+cNameFile)
	   PlsPtuLog("processado PTU ONLINE de ENVIO.")
	   PlsPtuLog("renomeado para "+cPathROu+cNameFile)
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Linha de resposta														  |
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	   cLinha := cBufferIn
	   If Chr(10) $ cLinha .and. ! Chr(13) $ cLinha
	      cLinha := StrTran(cLinha,Chr(10),Chr(10)+Chr(13))
	   EndIf  
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Trata linha conforme layout												  |
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	   lEnvio   := .T.
	   lRetorno := .F.      
	   cLinha   := AcertaLinha(cLinha)
	   aRet     := ProcLayOut(cCodLay,cLinha)
	   PlsPtuLog("FINALIZADO.")
	EndIf   
Else          
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Informativo																   |
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
    PlsPtuLog("processado PTU ONLINE de ENVIO.")
    PlsPtuLog("renomeado para "+cPathROu+cNameFile)
    cMsg := "TRANSACAO FINALIZADA COM SUCESSO!"
    aRet := {.T.,cMsg}
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return aRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PlsPtuConn³ Autor ³ Eduardo Motta         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se esta ativo									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsPtuConn()
LOCAL lRet := .T.
LOCAL nH

nH := fcreate('ptufroute.tmp')
If nH # -1
   FClose(nH)   
   lRet := .F.
EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PlsPtuDbg ³ Autor ³ Eduardo Motta         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ JOB PARA PROCESSAMENTO DO(S) ARQUIVO(S)					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsPtuDbg()
	PlsPtuProc(cPathIn+"entrada.txt")
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PlsPtuProc³ Autor ³ Eduardo Motta         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsPtuProc(cFIn)
LOCAL nStatus		:= 0
LOCAL nHIn			:= 0 	
local nTamFileIn 	:= 0
LOCAL nHOut			:= 0
local cBufferIn		:= ''
LOCAL aRet   		:= {}
LOCAL cLinha 		:= ''
LOCAL cLineRet 		:= ''
LOCAL cNameFile		:= ''
LOCAL cCodLay		:= ''
LOCAL nH			:= 0
LOCAL nI			:= 0
LOCAL cNomArq 		:= ''
LOCAL cPath			:= ''
LOCAL cRet			:= ''
LOCAL cEmpPtu		:= ''
LOCAL cFilPtu		:= ''
LOCAL nTry			:= 0
LOCAL lOSAutori  	:= .f. 
LOCAL nPosIDIte  	:= 0
LOCAL aDadosOS   	:= {}
LOCAL aItensOS   	:= {}
local nPosTran	 	:= 0
local nPosUS 	 	:= 0
local nPosUB 	 	:= 0
local lOrdemServico	:= .f.
local aDadosAux 	:= {}
local aIteOS 		:= {}
local cTranOri   	:= ""
local cTraPrest 	:= ""
local cTraOriBen 	:= ""
local cDtValOS 	    := ""
local cdUniSol 	    := ""

PRIVATE aDados   := {}
PRIVATE aItens   := {}
PRIVATE aCabDE0  := {}
PRIVATE aDadDE0  := {}
PRIVATE aTrabDE0 := {}
PRIVATE aCabDE1  := {}
PRIVATE aDadDE1  := {}
PRIVATE aTrabDE1 := {}
PRIVATE cFileIn
PRIVATE cDelimit := Chr(13)+Chr(10)
PRIVATE lEnvio   := .F.
PRIVATE lRetorno := .F.
PRIVATE lInterc  := .F.
PRIVATE lTimeOut := .F.
PRIVATE lAnexo   := .T.
PRIVATE lQuimioImp := .F.
PRIVATE lRadioImp  := .F.
Default cFIn := ''

If MakeDir(cPathOut) == 3
   Return(aRet)
EndIf

Set Century On

cFileIn := PLSMUDSIS(cFIn)

While Empty(cFileIn) .And. (nH := fcreate('ptufroute.tmp'))#-1 .And. !killapp()
   FClose(nh)
   Sleep(500)
EndDo   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01'							   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
aEmp    := GetEmpPtu()
cEmpPtu := aEmp[1]
cFilPtu := aEmp[2]
PlsPtuLog("Empresa/Filial : "+cEmpPtu+"/"+cFilPtu)
RpcSetEnv( cEmpPtu, cFilPtu,,,'PLS',, )
cCodLay := GetMV("MV_LAYPTU",,'900000')    

Store Header "DE0" to aCabDE0 For AllTrim(SX3->X3_CAMPO) $ "DE0_CODAY/DE0_CODREG/DE0_COND/DE0_STATUS/DE0_NOMARQ/DE0_TAMREG/DE0_CODRCP"
DbSelectArea("DE0")
DbSetOrder(1)
MsSeek(xFilial("DE0")+cCodLay)
Store COLS "DE0" TO aDadDE0 FROM aCabDE0 VETTRAB aTrabDE0 While xFilial("DE0") == DE0->DE0_FILIAL .and. cCodLay == DE0->DE0_CODLAY

Store Header "DE1" to aCabDE1 For AllTrim(SX3->X3_CAMPO) $ "DE1_CODREG/DE1_POSINI/DE1_LAYTAM/DE1_CAMPO/DE1_REGRA/DE1_SEQUEN"
DbSelectArea("DE1")
DbSetOrder(2)
MsSeek(xFilial("DE1")+cCodLay)
Store COLS "DE1" TO aDadDE1 FROM aCabDE1 VETTRAB aTrabDE1 While xFilial("DE1") == DE1->DE1_FILIAL .and. cCodLay == DE1->DE1_CODLAY

PlsPtuLog('Iniciando [PlsPtuProc] '+dtos(date())+' '+time())
 
While !killapp() .And. (nH := fcreate('ptufroute.tmp'))== -1 
 
   If !Empty(cFileIn) .Or. IpcWaitEx('PLSPTUPROC',1000,@cFileIn)
   
      cNomArq := SubStr(cFileIn,Rat(PLSMUDSIS("\"),cFileIn)+1)
      cPath   := cPathOut
  
      PlsPtuLog('Chamada [PlsPtuProc] '+cFileIn)
  
      For nTry := 1 to 5
         nHIn := fopen(cFileIn,FO_READ + FO_EXCLUSIVE)
         If nHIn <> -1
            EXIT
         Endif
         sleep(100)
      Next
  
      IF nHIn == -1
         USerEXception('Nao consegui abrir '+cFileIn)
      Endif
  
      nTamFileIn := fseek(nHIn,0,2)
      fseek(nHIn,0)
      
      cBufferIn := space(nTamFileIn)
      
      fRead(nHIn,@cBufferIn,nTamFileIn)
      fClose(nHIn)
      
      cLinha   := cBufferIn
      lEnvio   := .T.
      lRetorno := .F.                 
      cLinha   := AcertaLinha(cLinha)
      aRet     := ProcLayOut(cCodLay,cLinha)
      aDados   := aClone(aRet[1])
      aItens   := aClone(aRet[2])   
      aQuimio  := aClone(aRet[3])   
      aRadio   := aClone(aRet[4])   
      
      nPosTran 	:= aScan(aDados,{|x|x[1] == "CD_TRANS"})
      
      If aDados[nPosTran][2] == "00806"
          aDadosOS   := aClone(aRet[1])
          aadd(aDadosOS,{"TIPGUI","01"})// Sempre uma solicitação 
          aadd(aDadosOS,{"IMPXML",.T.}) // vindo de um arquivo TXT 
          aadd(aDadosOS,{"IMPTXT",.F.}) // forcando para não gerar criticas desnessaria e gerar bd7

          aItensOS   := aClone(aRet[2]) 
      EndIf
      
      lTimeOut	:= .F.   
      dDataBase := date()//tenho que atualizar a data pois se o job foi iniciado em um dia anterior e ainda nao caiu o sistema nao atualizada a data e fica com a data do dia anterior
      
      If ExistBlock("PLSTRTPTU")
			aRetDad := ExecBlock("PLSTRTPTU",.F.,.F.)
      EndIf   
                          	
      If !lTimeOut
      
         lEnvio   := .F.
         lRetorno := .T.
         cLineRet := RetLayOut(aDados,aItens,cCodLay,@cNomArq)

         cNameFile := cNomArq
         If !Empty(cNameFile)
         
            nHOut := FCreate(cPathOut+cNameFile)
            FWrite(nHOut,cLineRet,Len(cLineRet))
         
            PlsPtuLog("PROCESSADO arquivo "+cPathOut+cNameFile)
         
            FClose(nHOut)
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera resposta 00804 ao receber uma Resposta de Auditoria de triangulacao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
            If Type("aRetDad")=="A" .and. len(aRetDad)>1 .and. len(aRetDad[2])>0
				
				//Vou aguardar 5 segundos para primeiramente responder o 00807
				sleep(5000)
					
				aDadosAux 	:= aRetDad[2,1]
				aIteOS 	:= aRetDad[2,2]
				cTranOri 	:= aRetDad[2,3]
				cTraPrest 	:= aRetDad[2,4]
				cTraOriBen	:= aRetDad[2,5]
				cDtValOS 	:= aRetDad[2,6]
				cdUniSol 	:= aRetDad[2,7] 
					
				PTUAUTOSV5(aDadosAux,aIteOS,cTranOri,cTraPrest,cTraOriBen,cDtValOS,cdUniSol)
			EndIf
				
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera Guia da Solicitacao de OS para posteriormente solicitar um 00600    ³
			//³ Somente quando Ordem de Servico da versao 5.0 (00806)					 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
			If len(aDadosOS) > 0   
				lOSAutori := .F.    
			
				For nI := 1 to len(aItens)
					
					nPosIDIte := Ascan(aItens[nI],{|x|Alltrim(x[1]) == "ID_STATUS"})  
			
					If Alltrim(aItens[nI][nPosIDIte][2]) == "2" 
						lOSAutori := .t.
						Exit
					EndIf
					
				Next   
			 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se houve pelo menos um item autorizado gera guia para posterior          ³
		   		//³ solicitacao                                          					 ³
		  		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
				If lOSAutori 
				
					//Vou aguardar 10 segundos para primeiramente responder o 00807
			 		sleep(10000)
					
					PTUOSV50(aDadosOS,aItensOS)
					
					aDadosOS := {}
					aItensOS := {}
				Endif	
				
			
			EndIf
			
         EndIf   
      EndIf   
      cFileIn := ""
   Endif
Enddo     

FClose(nh)
 
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AcertaLinha³ Autor ³ Alexander santos     ³ Data ³ 01/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajusta linha												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AcertaLinha(cLinha)

LOCAL cLin := ""

While At(Chr(13),cLinha) > 0 .Or. At(Chr(10),cLinha) > 0
	If At(Chr(13)+Chr(10),cLinha) == 0 .And. At(Chr(10)+Chr(13),cLinha) == 0
	   If At(Chr(13),cLinha) > 0
		  cLin   := cLin + SubStr(cLinha,1,At(Chr(13),cLinha)-1)+Chr(13)+Chr(10)
	  	  cLinha := SubStr(cLinha,At(Chr(13),cLinha)+1,Len(cLinha))
	   ElseIf At(Chr(10),cLinha) > 0
		  cLin   := cLin + SubStr(cLinha,1,At(Chr(10),cLinha)-1)+Chr(13)+Chr(10)
		  cLinha := SubStr(cLinha,At(Chr(10),cLinha)+1,Len(cLinha))
	   EndIf	  
	Else
	   Exit   
	EndIf
EndDo	         

If !Empty(cLin)
   cLinha := cLin
EndIf

Return cLinha
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ProcLayOut³ Autor ³ Eduardo Motta         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Leitura da linha de texto pelo layout					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcLayOut(cCodLay,cLinha,cReg,lRepItem)
LOCAL cVal
LOCAL nI
LOCAL nX
LOCAL cCodReg
LOCAL nPos
LOCAL nPosReg
LOCAL nColIni
LOCAL nLayTam
LOCAL cCampo
LOCAL nTamLine
LOCAL cRegItem
LOCAL nPosIte
LOCAL nPosRegDE0
LOCAL nDec
LOCAL nPosIni	:= 0
LOCAL nPosAnexo := 0
LOCAL cCondicao := ""
LOCAL aRet		:= {}
LOCAL aItens	:= {}
LOCAL aRetIte	:= {}
LOCAL aQuim     := {}
Local aRad      := {}
LOCAL nTamReg   := 0
LOCAL cSequen   := ""   
LOCAL cLinha1   := ""
LOCAL cLinha2   := ""  
LOCAL cTempLinha:= ""
LOCAL lPtuOn50  := .T.
DEFAULT lRepItem  := .T.

PRIVATE cLinTXT := cLinha
PRIVATE cRegOri := Space(06)
PRIVATE lItem 	:= (cReg#NIL)

If cReg # NIL
   cRegOri := cReg
EndIf

nPosReg    := GDFieldPos("DE1_CODREG",aCabDE1)
nPosRegDE0 := GDFieldPos("DE0_CODREG",aCabDE0)
For nI := 1 to Len(aDadDE0)
   cCondicao := AllTrim(GDFieldGet("DE0_COND",nI,,aCabDE0,aDadDE0))
   If GDFieldGet("DE0_STATUS",nI,,aCabDE0,aDadDE0) # "1" .Or. (!Empty(cCondicao) .And. !&cCondicao)
      Loop
   EndIf
   cCodReg  := GDFieldGet("DE0_CODREG",nI,,aCabDE0,aDadDE0)
   nTamLine := GDFieldGet("DE0_TAMREG",nI,,aCabDE0,aDadDE0)
   cRegItem := GDFieldGet("DE0_CODRCP",nI,,aCabDE0,aDadDE0)
   nPos     := aScan(aDadDE1,{|x|x[nPosReg]==cCodReg } )
   If nPos > 0
 	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Quimio ou Radio deve vir somente com um linefeed qdo nao corresponder ao tipo do arquivo ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  	
   	  If (Substr(cCodReg,1,2) == "QM" .And. !lQuimioImp) .Or. (Substr(cCodReg,1,2) == "RD" .And. !lRadioImp) .And. Substr(cRegItem,3,3) $ "600/605"
          nColIni := 1
          nLayTam := GDFieldGet("DE0_TAMREG",nI,,aCabDE0,aDadDE0)	 
          cTempLinha := Substr(cLinha,nColIni,len(cLinha))  
		  nTamReg    := At(Chr(13),cTempLinha) //Busca linefeed final da linha 
		  //Verifica qual caracter vem primeiro, Chr(10) ou Chr(13)
		  If (At(Chr(10),cTempLinha) < nTamReg) .And. (At(Chr(10),cTempLinha) > 0)    
		      nTamReg := At(Chr(10),cTempLinha)
		  EndIf    
	     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	     //³ Como o anexo pode vir somente com linefeed, completo para o tamanho da linha  ³
		 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		 If nTamReg < nLayTam .Or. nTamReg == nLayTam //Completa o registro com espacos 
			 cLinha1 := Substr(cLinha,nColIni+nTamReg,Len(cLinha)) 
			 cLinha  := Space(nLayTam-1)+ cLinha1
	     EndIf            
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Monta array com os dados do registro                                          ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      Else
	      While nPos <= Len(aDadDE1) .And. aDadDE1[nPos,nPosReg] == cCodReg
		     nDec	 := 0
	         nColIni := Val(GDFieldGet("DE1_POSINI",nPos,,aCabDE1,aDadDE1))
	         nLayTam := GDFieldGet("DE1_LAYTAM",nPos,,aCabDE1,aDadDE1)
	         cCampo  := AllTrim(GDFieldGet("DE1_CAMPO",nPos,,aCabDE1,aDadDE1))
	         cSequen := AllTrim(GDFieldGet("DE1_SEQUEN",nPos,,aCabDE1,aDadDE1))  
	     
	         If AllTrim( Str( ( nColIni-At(Chr(13),cLinha) ) ) )  $ '1,2' 
		         nDec++
	         EndIf
	         If AllTrim( Str( ( nColIni-At(Chr(10),cLinha) ) ) ) $ '1,2'
			     nDec++
			 EndIf    
			 
			 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			 //³ Verifica se o registro tem tamanho variavel                              ³
			 //³ IMPORTANTE: Sempre que um campo do layout tiver tamanho variavel, e      ³
			 //³ necessario defini-lo na funcao "FieldVrvl" para tratamento diferenciado  ³
			 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 		     
	         If !FieldVrvl(cCodReg,cSequen)
	    		 cVal := SubStr(StrTran(StrTran(cLinha,Chr(13),""),Chr(10),""),(nColIni-nDec),nLayTam)            
	             cVal := StrTran(StrTran(cVal,Chr(13),""),Chr(10),"")   
	             //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			 	 //³ Verifico o tipo de Anexo - Versao 5.0                                    ³
			 	 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			 	 If cCampo == "TP_ANEXO" .And. Substr(cRegItem,3,3) $ "600/605"
			 	 	If cVal == "1" //1 = Indicador de Quimioterapia  
			 	 		lQuimioImp := .T.  
			 	 	ElseIf cVal == "2" //2 = Indicador de Radioterapia 	
			 	 	    lRadioImp  := .T.
			 	 	EndIf    
			 	 EndIf
			 Else 
			     cTempLinha := Substr(cLinha,nColIni,len(cLinha))  
			     nTamReg    := At(Chr(13),cTempLinha)
			     //Verifica qual caracter vem primeiro, Chr(10) ou Chr(13)
			     If (At(Chr(10),cTempLinha) < nTamReg) .And. (At(Chr(10),cTempLinha) > 0)    
			         nTamReg := At(Chr(10),cTempLinha)
			     EndIf    
			     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			     //³ Tratamento para registros com tamanho variavel, sera completado o        ³
			     //³ tamanho do registro com espacos, ou realizado o Substr para adequa-lo    ³
			     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			     If nTamReg < nLayTam .Or. nTamReg == nLayTam //Completa o registro com espacos 
			         cLinha1 := Substr(cLinha,1,nColIni+nTamReg)
			         cLinha2 := Substr(cLinha,nColIni+nTamReg,Len(cLinha)) 
			         cLinha1 += Space(nLayTam-nTamReg)  
			         cLinha  := cLinha1 + cLinha2
			         cVal := SubStr(cLinha,nColIni,nLayTam)
	                 cVal := StrTran(StrTran(cVal,Chr(13),""),Chr(10),"")
				 ElseIf nTamReg > nLayTam //Adequa o tamanho do registro
				     cLinha1 := Substr(cLinha,1,nColIni+nLayTam)
				     cLinha2 := Substr(cLinha,nColIni+nTamReg,Len(cLinha))   
				     cLinha  := cLinha1 + cLinha2
			         cVal := SubStr(cLinha,nColIni,nLayTam)
	                 cVal := StrTran(StrTran(cVal,Chr(13),""),Chr(10),"")
				 EndIf
			 EndIf
	            
	         If cCampo == 'CRLF'
	         	cVal := Chr(13)+Chr(10)
	         EndIf
	         PlsPTUPut(cCampo,cVal,aRet)
	         nPos++
	      EndDo   
	  EndIf      
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Versao 4.0 tem tratamento diferenciado e utiliza varios layouts para o   ³
      //³ mesmo arquivo                                                            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
      If !Empty(cRegItem) .And. lRepItem 
          nPosIni := nTamLine
          lRepItem := .T.
          While nPosIni <= Len(cLinha) .And. lRepItem
            
              nPosIte  := aScan(aDadDE0,{|x|x[nPosRegDE0]==cRegItem } )
              
              If !Empty(AllTrim(StrTran(StrTran(SubStr(cLinha,nPosIni),Chr(13),""),Chr(10),"") ))
                
	              aRetIte  := ProcLayOut(cCodLay,SubStr(cLinha,nPosIni),AllTrim(cCodReg),Iif(Substr(cRegItem,1,2)=="IT" .And. lPtuOn50,.F.,.T.))
	              
	              If Len(aRetIte[1]) > 0
	               
	                  If Substr(cRegItem,1,2) <> "IT"  .And. !Substr(cRegItem,1,2) $ "QM/RD"
	                  
	                      For nX := 1 to Len(aRetIte[1])
	                          AaDd(aRet,aRetIte[1][nX]) 
	                      Next       
	                          
	                      For nX := 1 to Len(aRetIte[2])
	                          AaDd(aItens,aRetIte[2][nX]) 
	                      Next  
	                      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
              			  //³ No PTU 5.0 preciso alimentar os arrays de Quimio e Radio separadamente   ³
              			  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	                      If lPtuOn50 
		                      aQuim := aRetIte[3]
		                      aRad  := aRetIte[4]
	                      EndIf
	                      
	                  ElseIf Substr(cRegItem,1,2) $ "QM/RD"
	                  	  If Substr(cRegItem,1,2) == "QM"  
	                          aQuim := aRetIte[1] 
	                      ElseIf Substr(cRegItem,1,2) == "RD"
	                      	  aRad  :=  aRetIte[1]
	                      EndIf           

	                  Else    
	                      AaDd(aItens,aRetIte[1]) 
	                  Endif
                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         		  //³ No PTU 5.0 preciso alimentar os arrays de Quimio e Radio separadamente   ³
              	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
                  ElseIf len(aRetIte[3]) > 0 .Or. len(aRetIte[4]) > 0  
                      If len(aRetIte[3]) > 0
                          aQuim := aRetIte[3]
                      EndIf
                      If len(aRetIte[4]) > 0    
		                  aRad  := aRetIte[4]   
		              EndIf    
	              EndIf   
	              nTamLine := GDFieldGet("DE0_TAMREG",nPosIte,,aCabDE0,aDadDE0)
	          EndIf    
              nPosIni+=nTamLine 
              If AllTrim(StrTran(StrTran(SubStr(cLinha,nPosIni),Chr(13),""),Chr(10),"") ) == 'FIM$'
			      nPosIni := Len(cLinha)+1	            
              EndIf     
              //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
              //³ Finaliza While dos itens se for PTU 5.0                                  ³
              //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
              If Substr(AllTrim(StrTran(StrTran(SubStr(cLinha,nPosIni),Chr(13),""),Chr(10),"") ),1,9) == "FIMBLOCO$" .And. lPtuOn50 .And. ;
                  Substr(cRegItem,1,2) == "IT" .And. Substr(cCodReg,3,3) $ "600/605"
                  
                  lRepItem := .F.  
                  cLinha := SubStr(cLinha,nPosIni+11)//Adiciona 9 caracteres referente ao FIMBLOCO$ + CR + LF (Carriage return e Line Feed). 	  
              EndIf
              //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
              //³ So faz a repeticao para registros de itens de layout                     ³
              //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
              If Substr(cRegItem,1,2) <> "IT"
                  lRepItem := .F.
              EndIf
          EndDo
      EndIf    
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Faz o While dos Anexos se houver                                         ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
      If Substr(cRegItem,1,2) == "IT"  .And. Substr(cCodReg,3,3) $ "600/605" .And. !(AllTrim(StrTran(StrTran(SubStr(cLinha,nPosIni),Chr(13),""),Chr(10),"") ) == 'FIM$')
          nPosIni := 1
          If !Empty(AllTrim(StrTran(StrTran(SubStr(cLinha,nPosIni),Chr(13),""),Chr(10),"") ))  
	          aRetIte  := ProcLayOut(cCodLay,SubStr(cLinha,nPosIni),AllTrim(cRegItem))
	          If Len(aRetIte[1]) > 0 
	              For nX := 1 to Len(aRetIte[1])
	                  AaDd(aRet,aRetIte[1][nX]) 
	              Next       
	                        
	              For nX := 1 to Len(aRetIte[2])
	                  AaDd(aItens,aRetIte[2][nX]) 
	              Next     
	              aQuim := aRetIte[3]
			      aRad  := aRetIte[4]
              EndIf   
	      EndIf    
      EndIf
   EndIf
Next      

Return {aRet,aItens,aQuim,aRad}
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³RetLayOut ³ Autor ³ Eduardo Motta         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Leitura da matriz pelo layout							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetLayOut(aDad,aIte,cCodLay,cFile,cReg,aQuimio,aRadio,aDadOri,lLooping)
LOCAL nI
LOCAL cCodReg
LOCAL nPos
LOCAL nPosReg
LOCAL nPosRegDE0
LOCAL cRegItem
LOCAL nCont
LOCAL nLayTam
LOCAL cCondicao := ""
LOCAL cRet := ""    
LOCAL aAuxDad   := {}
LOCAL lItemOk   := .F.
LOCAL lVerPtu50 := IF(AllTrim(GETNEWPAR("MV_PTUVEON","40"))=="50",.T.,.F.)    
DEFAULT aQuimio := {}
DEFAULT aRadio  := {}
DEFAULT aDadOri := aDad
DEFAULT lLooping := .F.

PRIVATE cCpo
PRIVATE aDadosPOS 	:= aClone(aDad)
PRIVATE cLinTXT 	:= ""
PRIVATE cNomArq 	:= IIF(!Empty(cFile),LOWER(cFile),cFile)
PRIVATE cRegOri 	:= Space(06)
PRIVATE lItem   	:= (cReg#NIL)  
PRIVATE lQuimio     := .F.
PRIVATE lRadio      := .F.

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
   If !Empty(GDFieldGet("DE0_NOMARQ",nI,,aCabDE0,aDadDE0))
      cNomArq := &(AllTrim(GDFieldGet("DE0_NOMARQ",nI,,aCabDE0,aDadDE0)))
   EndIf
   cCodReg  := GDFieldGet("DE0_CODREG",nI,,aCabDE0,aDadDE0)
   cRegItem := GDFieldGet("DE0_CODRCP",nI,,aCabDE0,aDadDE0)
   nPos     := aScan(aDadDE1,{|x|x[nPosReg]==cCodReg } )
   If nPos > 0
   	 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	 //³ Troco o array para Radio ou Quimio                                       ³
	 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	  If lVerPtu50
   	      If Substr(cCodReg,1,2) == "QM"	
   	          aDadosPOS 	:= aClone(aQuimio)		
   	      ElseIf Substr(cCodReg,1,2) == "RD"	
   	          aDadosPOS 	:= aClone(aRadio)
   	      EndIf
   	  EndIf 
   	 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	 //³ Anexos nao utilizados somente indico linefeeds                           ³
	 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
      If Substr(cCodReg,1,2) == "QM" .And. len(aQuimio) == 0
          cRet := CHR(13)+CHR(10)	
      ElseIf Substr(cCodReg,1,2) == "RD" .And. len(aRadio) == 0 
	      cRet := CHR(13)+CHR(10)
	      cRet += 'FIM$'	    	
      Else
      	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	 	//³ Gero linha com todos os registros                                        ³
	 	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	      While nPos <= Len(aDadDE1) .and. aDadDE1[nPos,nPosReg] == cCodReg
	         cCpo := PlsPTUGet(GDFieldGet("DE1_CAMPO",nPos,,aCabDE1,aDadDE1))
			 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			 //³ Neste ponto que e feita a troca do numero da transacao de retorno        ³
			 //³ E importante ter o registro DE1_CAMPO diferente na resposta para que ele ³
			 //³ entre aqui																  ³
			 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	         If Empty(cCpo) .Or. AllTrim(GDFieldGet("DE1_CAMPO",nPos,,aCabDE1,aDadDE1)) == "RESERVADO"
	            If !Empty(GDFieldGet("DE1_REGRA",nPos,,aCabDE1,aDadDE1))
	               cCpo := &(AllTrim(GDFieldGet("DE1_REGRA",nPos,,aCabDE1,aDadDE1)))
	            Else
	               cCpo := ""
	            EndIf
	         EndIf
	         nLayTam := GDFieldGet("DE1_LAYTAM",nPos,,aCabDE1,aDadDE1)
	         cCpo += cDelimit
	         cCpo := PadR(cCpo,nLayTam)
	         cRet += cCpo
	         nPos++
	      EndDo
      EndIf
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Tratamento para registros de itens                                       ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
      If !Empty(cRegItem) .And. Substr(cRegitem,1,2) == "IT" .And. !lLooping  
          nCont := 1
          While nCont <= Len(aIte)           
              aDadOri := aDad //Faz backup do aDados Original	
              cRet+=RetLayOut(aIte[nCont],,cCodLay,,AllTrim(cCodReg),aQuimio,aRadio,aDadOri,.T.)
              nCont++
              If nCont > Len(aIte)
              	  If lVerPtu50 .And. Substr(cRegItem,3,3) $ "600/605"    
              	      If lAnexo
              	          cRet+="FIMBLOCO$"+CHR(13)+CHR(10)
              	      Else
              	          cRet+="FIM$"+CHR(13)+CHR(10)
              	      EndIf
              	  Else    
                      cRet+="FIM$"+CHR(13)+CHR(10)
                  EndIf    
              EndIf	
              lItemOk := .T.
          EndDo   
          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³ Tratamento para registros complementares (tamanho variavel)              ³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
      ElseIf !Empty(cRegItem) .And. !lLooping            
      	  aDad := aDadOri	
      	  cQuiRadOpm := ""	
      
          cRet += RetLayOut(aDad,aIte,cCodLay,nil,AllTrim(cCodReg),aQuimio,aRadio,nil,nil)   
      EndIf 
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Preciso fazer o looping caso seja um registro de item na versao 5.0      ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
      If !Empty(cRegItem) .And. lItemOk .And. lAnexo
          aDad := aDadOri	
          cRet += RetLayOut(aDad,aIte,cCodLay,,AllTrim(cRegItem),aQuimio,aRadio,aDadOri)   
      EndIf 
   EndIf
Next
cFile := IIF(!Empty(cNomArq),LOWER(cNomArq),cNomArq)
Return cRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PlsPTUGet ³ Autor ³ Eduardo Motta         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Le um campo de uma matriz								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsPTUGet(cVar,aDad)
LOCAL cVal:=""
LOCAL nPos
LOCAL aDadBase := {}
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
EndIf
Return cVal
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PlsPTUPut ³ Autor ³ Eduardo Motta         ³ Data ³ 12/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Coloca um valor em um campo da matriz					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsPTUPut(cVar,uVal,aDadBase)
LOCAL cVal:=""
LOCAL nPos
nPos := aScan(aDadBase,{|x|AllTrim(x[1])==AllTrim(cVar)})
If nPos > 0
   aDadBase[nPos,2] := uVal
Else
   aadd(aDadBase,{cVar,uVal})
EndIf
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PlsSCS2    ³ Autor ³ Alexander           ³ Data ³ 09.08.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ PARAMETRO QUE IDENTIFICA O PATH QUE ESTA INSTALADO O SCS3  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsSCS2()
Return !Empty(GetNewPar("MV_PTUSCS",""))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GetEmpPtu  ³ Autor ³ Alexander           ³ Data ³ 09.08.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ define o arquivo de ini									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetEmpPtu()
LOCAL cIniFile := PLSMUDSIS("\plsptu.ini")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega o conteudo da chave na enviroment correspondente em um arquivo		   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
cEmpPos  := GetPvProfString( "SETUP", "Empresa"	, "01", cIniFile )
cFilPos  := GetPvProfString( "SETUP", "Filial" 	, "01", cIniFile )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o conteudo da chave na enviroment correspondente em um arquivo	   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
Return {cEmpPos,cFilPos}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AjustaSX	  ³ Autor ³ Microsiga           ³ Data ³ 09.08.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ajusta o dicionário de dados 							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()

dbSelectArea("SX6")
SX6->(dbSetOrder(1))                             
      
lRet :=	(GetMv("MV_PTUIN" ,.T.) .And.;
		 GetMv("MV_PTUOUT",.T.) .And.;
		 GetMv("MV_PTUDRV",.T.) .And.;
		 GetMv("MV_PTUSCS",.T.))

                           
If SX6->(dbSeek(xFilial("SX6")+"MV_PTU")) .And. !lRet
	While !SX6->(Eof()) .And. SubStr(SX6->X6_VAR,1,6) == "MV_PTU"
		If !(SX6->X6_VAR $ "MV_PTUTRAN,MV_PTUVERS")
			SX6->(RecLock("SX6",.F.))
				SX6->(dbDelete())
			SX6->(MsUnlock())
		EndIf                
		SX6->(dbSkip())
	EndDo
EndIf 

If !GetMv("MV_PTUIN",.T.)
   SX6->(RecLock("SX6",.T.))
   SX6->X6_FIL 		:= xFilial("SX6")
   SX6->X6_VAR 		:= "MV_PTUIN"
   SX6->X6_DESCRIC 	:= "CAMINHO ONDE SERA GRAVADO O ARQUIVO DE SOLICITACAO"
   SX6->X6_TIPO 	:= "C"
   SX6->(MsUnlock())
EndIf
If !GetMv("MV_PTUOUT",.T.)
   SX6->(RecLock("SX6",.T.))
   SX6->X6_FIL 		:= xFilial("SX6")
   SX6->X6_VAR 		:= "MV_PTUOUT"
   SX6->X6_DESCRIC 	:= "CAMINHO ONDE SERA GRAVADO O ARQUIVO DE SAIDA"
   SX6->X6_TIPO 	:= "C"
   SX6->(MsUnlock())
EndIf
If !GetMv("MV_PTUDRV",.T.)
   SX6->(RecLock("SX6",.T.))
   SX6->X6_FIL 		:= xFilial("SX6")
   SX6->X6_VAR 		:= "MV_PTUDRV"
   SX6->X6_DESCRIC 	:= "Diretorio de processamento"
   SX6->X6_TIPO 	:= "C"
   SX6->(MsUnlock())
EndIf
If !GetMv("MV_PTUSCS",.T.)
   SX6->(RecLock("SX6",.T.))
   SX6->X6_FIL 		:= xFilial("SX6")
   SX6->X6_VAR 		:= "MV_PTUSCS"       
   SX6->X6_DESCRIC 	:= "Caminho do SCS3"
   SX6->X6_TIPO 	:= "C"
   SX6->(MsUnlock())
EndIf                  
DbSelectArea("SX3")
dbSetorder(2)
If SX3->(dbSeek("B4A_PESO"))
	SX3->(Reclock("SX3",.F.))
	
		SX3->X3_PICTURE:="@E 99,999,999,999.99"
			
	SX3->(MsUnlock())
Endif

DbSelectArea("SX3")
dbSetorder(2)
If SX3->(dbSeek("B4A_SUPCOR"))
	SX3->(Reclock("SX3",.F.))
	
		SX3->X3_PICTURE:="@E 99,999,999,999.99"
			
	SX3->(MsUnlock())
Endif
         
DbSelectArea("SX3")
dbSetorder(2)
If SX3->(dbSeek("B4A_ALTURA"))
	SX3->(Reclock("SX3",.F.))
	
		SX3->X3_PICTURE:="@E 99,999,999,999.99"
			
	SX3->(MsUnlock())
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FieldVrvl ³ Autor ³ Microsiga             ³ Data ³ 08/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna se e um campo tem tamanho variavel (PTU Online)    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                
Static Function FieldVrvl(cCodReg,cSequen) 
LOCAL lRet := .F.                                
DEFAULT cCodReg := ""
DEFAULT cSequen := ""

Do Case   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ 00600 - Pedido de Autorização   										   | 
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case Alltrim(cCodReg) $ "01600" .And. cSequen $ "001"
		lRet := .T.
	Case Alltrim(cCodReg) $ "02600" .And. cSequen $ "001"
		lRet := .T.
	Case Alltrim(cCodReg) $ "03600" .And. cSequen $ "001"
		lRet := .T.		 
	Case Alltrim(cCodReg) $ "04600" .And. cSequen $ "001"
		lRet := .T.			   
	Case Alltrim(cCodReg) $ "05600" .And. cSequen $ "001"
		lRet := .T.			   
	Case Alltrim(cCodReg) $ "06600" .And. cSequen $ "001"
		lRet := .T.			   
	Case Alltrim(cCodReg) $ "07600" .And. cSequen $ "001"                              	
		lRet := .T.			   
	Case Alltrim(cCodReg) $ "08600" .And. cSequen $ "001"
		lRet := .T.			   
	Case Alltrim(cCodReg) $ "09600" .And. cSequen $ "001"
		lRet := .T.			   
	Case Alltrim(cCodReg) $ "10600" .And. cSequen $ "001"
		lRet := .T.			   
	Case Alltrim(cCodReg) $ "11600" .And. cSequen $ "001"
		lRet := .T.		
	Case Alltrim(cCodReg) $ "12600" .And. cSequen $ "001"
		lRet := .T.			   
	Case Alltrim(cCodReg) $ "13600" .And. cSequen $ "001"
		lRet := .T.						
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ 00501 - Resposta de Pedido de Autorização								   | 
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	Case Alltrim(cCodReg) $ "01501" .And. cSequen $ "001"
		lRet := .T.	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ 00605 - Pedido de Complementação de Autorização							   | 
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	Case Alltrim(cCodReg) $ "01605" .And. cSequen $ "001"
		lRet := .T.
	Case Alltrim(cCodReg) $ "02605" .And. cSequen $ "001"
		lRet := .T. 
	Case Alltrim(cCodReg) $ "03605" .And. cSequen $ "001"
		lRet := .T.	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ 00302 - Solicitação de Revisao da Auditoria								   | 
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	Case Alltrim(cCodReg) $ "01302" .And. cSequen $ "001"
		lRet := .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ 00404 - Resposta de Auditoria											   | 
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	Case Alltrim(cCodReg) $ "01404" .And. cSequen $ "001"
		lRet := .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ 00606 - Requisição de Ordem de Serviço									   | 
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	Case Alltrim(cCodReg) $ "01606" .And. cSequen $ "001"
		lRet := .T.
	Case Alltrim(cCodReg) $ "02606" .And. cSequen $ "001"
		lRet := .T.	  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ 00806 - Requisição de Ordem de Serviço									   | 
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	Case Alltrim(cCodReg) $ "01806" .And. cSequen $ "001"
		lRet := .T.
	Case Alltrim(cCodReg) $ "02806" .And. cSequen $ "001"
		lRet := .T.		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ 00607 - Resposta de Requisição de Ordem de Serviço 						   | 
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	Case Alltrim(cCodReg) $ "01607" .And. cSequen $ "001"
		lRet := .T.   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ 00807 - Resposta de Requisição de Ordem de Serviço 						   | 
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	Case Alltrim(cCodReg) $ "01807" .And. cSequen $ "001"
		lRet := .T.  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ 00804 - Resposta de Requisição de Ordem de Serviço 						   | 
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	Case Alltrim(cCodReg) $ "01804" .And. cSequen $ "001"
		lRet := .T.    	 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ 00361 - Resposta do Status da Transacao          						   | 
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
    Case Alltrim(cCodReg) $ "01361" .And. cSequen $ "001"   
       	lRet := .T.  
EndCase

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AjusCarEsp³ Autor ³ Microsiga             ³ Data ³ 04/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Remove caracteres invalidos no envio do PTU Online         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                
Static Function AjusCarEsp(aDados) 
Local nI   
Local nF
Local cCar    := ""
Local cString := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retira caracteres invalidos                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
For nF:=1 to len (aDados)
	cString := aDados[nF][2]
	If !Empty(cString) .And. ValType(cString) == "C"
		For nI:=1 To Len(cString) 
		    cCar := SubStr(cString,nI,1)
		    If !Upper(cCar) $ " ABCDEFGHIJKLMNOPQRSTUVXYWZ1234567890!@#$%&*()-+={}[]<>:?,.;/\'_|"
				cString := StrTran( cString,cCar,Space(1)) 
			EndIf	
		Next
        aDados[nF][2] := cString
    EndIf     	        
Next

Return
