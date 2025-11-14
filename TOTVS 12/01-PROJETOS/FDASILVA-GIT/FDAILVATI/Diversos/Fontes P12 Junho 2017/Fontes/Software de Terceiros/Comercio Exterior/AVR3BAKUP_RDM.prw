//Autor....: Aelx Wallauer (AWR)
//Data.....: 09/02/2006
//Objetivo.: Limpar historicos de transações do SAP

//#include "rwmake.ch"
#include "FiveWin.ch"
#include "topconn.ch"

*---------------------------*
USER Function AvR3Bakup()
*---------------------------*
LOCAL nLinGet  := 20
LOCAL nColGet1 := 10
LOCAL nColGet2 := 50
PRIVATE lTemFilial  := ZZ1->(FIELDPOS("ZZ1_FILIAL")) # 0
PRIVATE lTodasFilial:= lSair := .T.
PRIVATE dDataInicial:= CTOD("")
PRIVATE cPatProducao:= GetMV("MV_SAPBKPO",,"\SIGAADV\INTERFAC\")
PRIVATE cPatBakup := GetMV("MV_SAPBKPD",,"\SIGAADV\SAPBAKUP\")
PRIVATE dDataFinal:= dDataBase-90
PRIVATE cMensagem := "Todos os usuarios devem sair do Sistema e o Servico ou Agendamento do EASY-SAP devem ser parado."
PRIVATE nArquivo  := 1
PRIVATE bCancel   := {|| lSair:= .T. , oDlg:END() }
PRIVATE bOk       := {|| lSair:= .F. , oDlg:END() }

Msginfo(cMensagem)

If !lIsDir(cPatProducao)
   Msginfo("Diretorio: "+cPatProducao+" nao existe.","MV_SAPBKPO")
   RETURN .F.
Endif
If !lIsDir(cPatBakup)
   Msginfo("Diretorio: "+cPatBakup+" nao existe, será criado","MV_SAPBKPD")
   MakeDir(cPatBakup)
Endif
DO WHILE .T.

   nLinGet  := 20

   Define MsDialog oDlg Title "Data Final do Backup" From 0,0 To 300,310 Of oMainWnd Pixel

      @ nLinGet,nColGet1  RADIO nArquivo ITEMS "Fazer Backup e Limpar o Arquivo de Historico (ZZ1)",;
                                               "Limpar o Arquivo de Log (ZZ2)",;
                                               "Recuperar Backup do Arquivo de Historico (ZZ1)" SIZE 199,10 UPDATE OF oDlg PIXEL  ON CHANGE (BakupCheck())
      nLinGet += 40

      @ nLinGet,nColGet1 Say "Data Inicial:" Size 45,11 PIXEL
      @ nLinGet,nColGet2 MSGET oDataInicial VAR dDataInicial Size 50,08 PIXEL WHEN nArquivo = 3 VALID NaoVazio()
      nLinGet += 20

      @ nLinGet,nColGet1 Say "Ate a Data:" Size 45,11 PIXEL
      @ nLinGet,nColGet2 MSGET oDataFinal   VAR dDataFinal   Size 50,08 PIXEL WHEN nArquivo # 2 VALID NaoVazio()
      nLinGet += 20
      IF lTemFilial
         @ nLinGet,nColGet1 CHECKBOX oFilial VAR lTodasFilial PROMPT "Todas as filiais" SIZE 45,10 OF oDlg  PIXEL WHEN nArquivo # 2
      ENDIF

   Activate MsDialog oDlg On Init EnchoiceBar(oDlg,bOk,bCancel) Centered

   IF lSair
      Return .F.
   ENDIF

   IF ZZ1->( dbSeek(xFilial("ZZ1")+"P") )// Verifica se está processando alguma transacao
      MsgStop("A transacao "+Alltrim(ZZ1->ZZ1_TRANS)+" esta sendo processada no momento.")
      MsgStop(cMensagem)
      RETURN .F.
   ENDIF

   nRecnoSM0:=SM0->(RECNO())//AWR - 29/12/2005
   SM0->(DBGOTOP())
   DO WHILE !SM0->(EOF())
      If ZZ1->(dbSeek(SM0->M0_CODFIL+"P"))// VerIfica se já não existe algum em processameto
         MsgStop("A transacao "+Alltrim(ZZ1->ZZ1_TRANS)+" esta sendo processada no momento.")
         MsgStop(cMensagem)
         RETURN .F.
      EndIf
      SM0->(DBSKIP())
   ENDDO
   SM0->(DBGOTO(nRecnoSM0))//AWR - 29/12/2005

   IF SX2->(DBSEEK("ZZ1"))
      cArqZZ1:=ALLTRIM(SX2->X2_ARQUIVO)
   ELSE
      cArqZZ1:="ZZ1"+SM0->M0_CODIGO+"0"
   ENDIF

   If nArquivo = 1//Limpar o Arquivo de Historico (ZZ1)

      Avr3BKPZZ1()

   ELSEIf nArquivo = 3//Recuperar Arquivo de Historico (ZZ1)

      Avr3RecupZZ1()

   ELSE//Limpar o Arquivo de Log (ZZ2) em definitivo

      cArqLog := "ZZ2" + AllTrim(SM0->M0_CODIGO) + "0"

      If File(cArqLog+".Dbf")

         IF SELECT("Work_Log") # 0
            Work_Log->(DBCLOSEAREA())
         ENDIF

         DbUseArea(.T.,,cArqLog,"Work_Log",.F.)  //abre Exclusivo
         If !Used()
            MsgStop("Nao foi possivel abrir o arquivo "+cArqLog+" exclusivo.")
            MsgStop(cMensagem)
         Return .F.
      Endif

      ZAP

      Work_Log->(DBCLOSEAREA())

      DBSELECTAREA("ZZ1")

   Else

      MsgStop("Arquivo de Log: " + cArqLog + ", não encontrado." ,"Atencao")
      RETURN .F.

   EndIf

   Msginfo("Limpeza Arquivo de Log (ZZ2) Concluida.","Atencao")

ENDIF

ENDDO

Return .T.

*------------------------------*
STATIC FUNCTION BakupCheck()
*------------------------------*
If nArquivo = 1//Limpar o Arquivo de Historico (ZZ1)
   oFilial:ENABLE()
   oDataInicial:DISABLE()
   oDataFinal:ENABLE()
ELSEIf nArquivo = 2//Limpar o Arquivo de Log (ZZ2) em definitivo
   oFilial:DISABLE()
   oDataInicial:DISABLE()  
   oDataFinal:DISABLE()
ELSEIf nArquivo = 3//Recuperar Arquivo de Historico (ZZ1)
   oFilial:ENABLE()
   oDataInicial:ENABLE()
   oDataFinal:ENABLE()
ENDIF


RETURN .T.
*---------------------------*
STATIC Function Avr3BKPZZ1()
*---------------------------*
IF SELECT("ZZ1") # 0
   ZZ1->(DBCLOSEAREA())
ENDIF

IF !Chkfile("ZZ1",.T.)
   MsgStop("Nao foi possivel abrir o arquivo ZZ1 exclusivo.")
   MsgStop(cMensagem)
   Return .F.
Endif   

IF !MSFILE(cArqZZ1+"BKP",,"TOPCONN")
   MSGINFO("O arquivo "+cArqZZ1+"BKP"+" nao existe no Banco de Dados, será criado.")

   aStru:=ZZ1->(DBSTRUCT())
   dbCreate(cArqZZ1+"BKP", aStru, "TOPCONN")
   dbUseArea(.T.,"TOPCONN",cArqZZ1+"BKP","ZZ1BKP",.F.)

   IF !USED()
      MSGINFO("Arquivo ZZ1BKP esta sendo usado.")
      RETURN .F.
   ENDIF

ENDIF

IF SELECT("ZZ1BKP") = 0

   dbUseArea(.T.,"TOPCONN",cArqZZ1+"BKP","ZZ1BKP",.F.)
   IF !USED()
      MSGINFO("Arquivo ZZ1BKP esta sendo usado.")
      RETURN .F.
   ENDIF

ENDIF

Processa( {|| Avr3LerZZ1() } ,"Limpando ZZ1" )

ZZ1BKP->(DBCLOSEAREA())
ZZ1->(DBCLOSEAREA())
   
Chkfile("ZZ1")

Return .T.

*---------------------------*
STATIC Function Avr3LerZZ1()
*---------------------------*
cFilZZ1:=xFilial("ZZ1")
cTime:=TIME()

ProcRegua(2)

cQuery1:=" SELECT COUNT(*) TOTAL FROM "+cArqZZ1+" WHERE "
cQuery2:=" SELECT R_E_C_N_O_ REGISTRO FROM "+cArqZZ1+" WHERE "
cQuery :=" ZZ1_DTCRIA <= '"+DTOS(dDataFinal)+"' AND "
IF !lTodasFilial
   cQuery +=" ZZ1_FILIAL  = '"+cFilZZ1+"'  AND "
ENDIF
cQuery+=" D_E_L_E_T_ <> '*' "

IncProc("Lendo Historicos...")
IF !GerTCQuery(cQuery1+cQuery,"Q_ZZ1")
   RETURN .F.
ENDIF

nTotal:=Q_ZZ1->TOTAL

cQuery+=" ORDER BY ZZ1_DTCRIA "

IncProc("Lendo Historicos...")
IF !GerTCQuery(cQuery2+cQuery,"Q_ZZ1")
   RETURN .F.
ENDIF

ProcRegua(nTotal)

cTotal:=" / "+ALLTRIM( STR(nTotal,12) )
nCont:=0
Q_ZZ1->(DBGOTOP())
ZZ1->(DBGOTO(Q_ZZ1->REGISTRO))
dDtIncial:=ZZ1->ZZ1_DTCRIA

DO WHILE Q_ZZ1->(!EOF())
   nCont++
   IncProc("Lendo Data: "+DTOC(ZZ1->ZZ1_DTCRIA)+" de "+STR(nCont,12)+cTotal)

   ZZ1->(DBGOTO(Q_ZZ1->REGISTRO))
   If !Empty(ZZ1->ZZ1_ARQUI)
      
      FOR B := 1 TO 2
          IF B = 1
             cExt:=".ORI"
          ELSE
             cExt:=".Dbf"
          ENDIF
          cOrigem := cPatProducao+AllTrim(ZZ1->ZZ1_ARQUI)+cExt
          If File(cOrigem)
             
             cDestino := cPatBakup+AllTrim(ZZ1->ZZ1_ARQUI)+cExt
             If File(cDestino)
                fErase(cDestino) //Para manter o mais atual
             EndIf
             AvCpyFile(cOrigem,cDestino) //Copia para o SAPBAKUP
             fErase(cOrigem) // Apaga do SIGAADV\INTERFAC
          
          EndIf
      NEXT

   EndIf

   ZZ1BKP->(DBAPPEND())
   AVREPLACE("ZZ1","ZZ1BKP")
   IF lTemFilial
      ZZ1BKP->ZZ1_FILIAL:=ZZ1->ZZ1_FILIAL
   ENDIF

   ZZ1->(RecLock("ZZ1",.f.))
   ZZ1->(DBDELETE())
   ZZ1->(MsUnlock())

   Q_ZZ1->(DBSKIP())

ENDDO

Q_ZZ1->(DBSKIP(-1))
dDtFinal:=ZZ1->ZZ1_DTCRIA
Q_ZZ1->(DBCLOSEAREA())
DBSELECTAREA("ZZ1")
PACK

Msginfo("Limpeza do historico Concluida:"+CHR(13)+CHR(10)+;
        "Periodo de datas feitas no Bakup:"+CHR(13)+CHR(10)+;
        "Data Incial.: "+DTOC(dDtIncial)+CHR(13)+CHR(10)+;
        "Data Final..: "+DTOC(dDtFinal)+CHR(13)+CHR(10)+;
        "Tempo de processamento:"+CHR(13)+CHR(10)+;
        "Hora Incial.: "+cTime+CHR(13)+CHR(10)+;
        "Hora Final..: "+TIME())

RETURN .T.

*------------------------------*
STATIC Function Avr3RecupZZ1()
*------------------------------*

IF !MSFILE(cArqZZ1+"BKP",,"TOPCONN")
   MSGINFO("O arquivo "+cArqZZ1+"BKP"+" nao existe no Banco de Dados, será criado.")

   aStru:=ZZ1->(DBSTRUCT())
   dbCreate(cArqZZ1+"BKP", aStru, "TOPCONN")
   dbUseArea(.T.,"TOPCONN",cArqZZ1+"BKP","ZZ1BKP",.F.)

   IF !USED()
      MSGINFO("Arquivo ZZ1BKP esta sendo usado.")
      RETURN .F.
   ENDIF

ENDIF

IF SELECT("ZZ1BKP") = 0

   dbUseArea(.T.,"TOPCONN",cArqZZ1+"BKP","ZZ1BKP",.F.)
   IF !USED()
      MSGINFO("Arquivo ZZ1BKP esta sendo usado.")
      RETURN .F.
   ENDIF

ENDIF

ZZ1BKP->(DBGOTOP())
IF ZZ1BKP->(EOF()) .AND. ZZ1BKP->(BOF())
   MSGINFO("Arquivo de Bakup (ZZ1BKP) esta vazio.")
   RETURN .F.
ENDIF

Processa( {|| Avr3GrvZZ1() } ,"Recuperando ZZ1..." )

ZZ1BKP->(DBCLOSEAREA())

Return .T.

*---------------------------*
STATIC Function Avr3GrvZZ1()
*---------------------------*
cFilZZ1:=xFilial("ZZ1")
cTime:=TIME()

ProcRegua(2)

cQuery1:=" SELECT COUNT(*) TOTAL FROM "+cArqZZ1+"BKP"+" WHERE "

cQuery2:=" SELECT R_E_C_N_O_ REGISTRO FROM "+cArqZZ1+"BKP"+" WHERE "

cQuery :=" ZZ1_DTCRIA >= '"+DTOS(dDataInicial)+"' AND "
cQuery +=" ZZ1_DTCRIA <= '"+DTOS(dDataFinal)+"' AND "
IF !lTodasFilial
   cQuery +=" ZZ1_FILIAL  = '"+cFilZZ1+"' AND "
ENDIF
cQuery+=" D_E_L_E_T_ <> '*' "

IncProc("Lendo Historicos...")
IF !GerTCQuery(cQuery1+cQuery,"Q_ZZ1")
   RETURN .F.
ENDIF

nTotal:=Q_ZZ1->TOTAL

cQuery+=" ORDER BY ZZ1_DTCRIA "

IncProc("Lendo Historicos...")
IF !GerTCQuery(cQuery2+cQuery,"Q_ZZ1")
   RETURN .F.
ENDIF

ProcRegua(nTotal)

cTotal:=" / "+ALLTRIM( STR(nTotal,12) )
nCont:=0
Q_ZZ1->(DBGOTOP())
ZZ1BKP->(DBGOTO(Q_ZZ1->REGISTRO))
dDtIncial:=ZZ1BKP->ZZ1_DTCRIA

DO WHILE Q_ZZ1->(!EOF())
   nCont++
   IncProc("Lendo Data: "+DTOC(ZZ1->ZZ1_DTCRIA)+" de "+STR(nCont,12)+cTotal)

   ZZ1BKP->(DBGOTO(Q_ZZ1->REGISTRO))

   If !Empty(ZZ1BKP->ZZ1_ARQUI)
      
      FOR B := 1 TO 2
          IF B = 1
             cExt:=".ORI"
          ELSE
             cExt:=".DBF"
          ENDIF
          cOrigem := cPatBakup+AllTrim(ZZ1BKP->ZZ1_ARQUI)+cExt
          If File(cOrigem)
             
             cDestino := cPatProducao+AllTrim(ZZ1BKP->ZZ1_ARQUI)+cExt
             If File(cDestino)
                fErase(cDestino) //Para manter o mais atual
             EndIf
             AvCpyFile(cOrigem,cDestino) //Copia para o SAPBAKUP
             fErase(cOrigem) // Apaga do SIGAADV\INTERFAC
          
          EndIf
      NEXT

   EndIf

   ZZ1->(RecLock("ZZ1",.T.))
   AVREPLACE("ZZ1BKP","ZZ1")
   ZZ1->(MsUnlock())

   ZZ1BKP->(RecLock("ZZ1BKP",.F.))
   ZZ1BKP->(DBDELETE())
   ZZ1BKP->(MsUnlock())

   Q_ZZ1->(DBSKIP())

ENDDO

Q_ZZ1->(DBSKIP(-1))
dDtFinal:=ZZ1BKP->ZZ1_DTCRIA
Q_ZZ1->(DBCLOSEAREA())
DBSELECTAREA("ZZ1BKP")
PACK

Msginfo("Limpeza do historico Concluida:"+CHR(13)+CHR(10)+;
        "Periodo de datas recuperadas:"+CHR(13)+CHR(10)+;
        "Data Incial.: "+DTOC(dDtIncial)+CHR(13)+CHR(10)+;
        "Data Final..: "+DTOC(dDtFinal)+CHR(13)+CHR(10)+;
        "Tempo de processamento:"+CHR(13)+CHR(10)+;
        "Hora Incial.: "+cTime+CHR(13)+CHR(10)+;
        "Hora Final..: "+TIME())

RETURN .T.

*------------------------------------------------------------*
STATIC FUNCTION GerTCQuery(cQuery,cAlias)
*------------------------------------------------------------*
cQuery:=ChangeQuery(cQuery)    

nCod:=FCREATE("cQuery.TXT")
IF nCod # -1
   FWRITE(nCod,cQuery)
   Fclose(nCod)
ENDIF

IF SELECT(cAlias) # 0
   (cAlias)->(DBCLOSEAREA())
ENDIF

TcQuery cQuery ALIAS (cAlias) NEW

IF !USED()
   MSGSTOP("Nao foi possivel executar a QUERY : "+ALLTRIM(cQuery)+", Verificar Arquivo: cQuery.TXT")
   RETURN .F.
ENDIF

(cAlias)->(DBGOTOP())
IF (cAlias)->(EOF()) .AND. (cAlias)->(BOF())
   MSGINFO("Nao existe registros para essa selecao.")
   RETURN .F.
ENDIF


RETURN .T.
